// Runtime for freestanding Kern programs on RV32 (no C library). Same interface as runtime.c:
// every value is 64 bits. Output goes to a console register, memory comes from a bump allocator.
// Temporary, like runtime.c.
#include <stdint.h>
#include <stddef.h>

typedef int64_t value;
typedef struct { int64_t length; char *bytes; } String;
typedef struct { int64_t length, capacity; value *items; } List;
typedef struct { int64_t count, capacity; String **keys; value *values; } Map;

#define CONSOLE ((volatile uint32_t *)0x10000000)
#define EXIT ((volatile uint32_t *)0x10000004)

extern char _heap_start[], _bss_start[], _bss_end[];
static char *heap_next;

void *memcpy(void *d, const void *s, size_t n) { char *a = d; const char *b = s; while (n--) *a++ = *b++; return d; }
void *memmove(void *d, const void *s, size_t n) {
    char *a = d; const char *b = s;
    if (a < b) { while (n--) *a++ = *b++; } else { a += n; b += n; while (n--) *--a = *--b; }
    return d;
}
void *memset(void *d, int c, size_t n) { char *a = d; while (n--) *a++ = (char)c; return d; }
int memcmp(const void *x, const void *y, size_t n) {
    const unsigned char *a = x, *b = y;
    for (; n; n--, a++, b++) if (*a != *b) return *a < *b ? -1 : 1;
    return 0;
}

// 64-bit division and conversions that RV32 lacks, by shifting and subtracting.
static uint64_t divide_unsigned(uint64_t n, uint64_t d, uint64_t *remainder) {
    uint64_t q = 0, r = 0;
    for (int i = 63; i >= 0; i--) {
        r = (r << 1) | ((n >> i) & 1);
        if (r >= d) { r -= d; q |= (uint64_t)1 << i; }
    }
    if (remainder) *remainder = r;
    return q;
}
uint64_t __udivdi3(uint64_t n, uint64_t d) { return divide_unsigned(n, d, 0); }
uint64_t __umoddi3(uint64_t n, uint64_t d) { uint64_t r; divide_unsigned(n, d, &r); return r; }
int64_t __divdi3(int64_t n, int64_t d) {
    uint64_t q = divide_unsigned(n < 0 ? -(uint64_t)n : (uint64_t)n, d < 0 ? -(uint64_t)d : (uint64_t)d, 0);
    return (n < 0) != (d < 0) ? -(int64_t)q : (int64_t)q;
}
int64_t __moddi3(int64_t n, int64_t d) {
    uint64_t r;
    divide_unsigned(n < 0 ? -(uint64_t)n : (uint64_t)n, d < 0 ? -(uint64_t)d : (uint64_t)d, &r);
    return n < 0 ? -(int64_t)r : (int64_t)r;
}
static float float_from_bits(uint32_t b) { float f; memcpy(&f, &b, 4); return f; }
static uint32_t bits_from_float(float f) { uint32_t b; memcpy(&b, &f, 4); return b; }
// Rounds to nearest even, as the hardware conversion does.
float __floatundisf(uint64_t u) {
    if ((u >> 32) == 0) return (float)(uint32_t)u;
    int length = 64;
    while (!((u >> (length - 1)) & 1)) length--;
    int shift = length - 24;
    uint64_t mantissa = u >> shift, rest = u & (((uint64_t)1 << shift) - 1), half = (uint64_t)1 << (shift - 1);
    if (rest > half || (rest == half && (mantissa & 1))) {
        mantissa++;
        if (mantissa >> 24) { mantissa >>= 1; shift++; }
    }
    return float_from_bits(((uint32_t)(127 + 23 + shift) << 23) | ((uint32_t)mantissa & 0x7FFFFF));
}
float __floatdisf(int64_t a) { return a < 0 ? -__floatundisf(-(uint64_t)a) : __floatundisf((uint64_t)a); }
int64_t __fixsfdi(float f) {
    uint32_t b = bits_from_float(f);
    int exponent = (int)((b >> 23) & 0xFF) - 127;
    if (exponent < 0) return 0;
    uint64_t mantissa = (b & 0x7FFFFF) | 0x800000;
    uint64_t magnitude = exponent >= 23 ? mantissa << (exponent - 23) : mantissa >> (23 - exponent);
    return (b >> 31) ? -(int64_t)magnitude : (int64_t)magnitude;
}

// Double to float, rounding to nearest even; tiny results become zero.
float __truncdfsf2(double d) {
    uint64_t b;
    memcpy(&b, &d, 8);
    uint32_t sign = (uint32_t)(b >> 63) << 31;
    int exponent = (int)((b >> 52) & 0x7FF);
    uint64_t mantissa = b & 0xFFFFFFFFFFFFFull;
    if (exponent == 0x7FF) return float_from_bits(sign | 0x7F800000 | (mantissa ? 0x400000 : 0));
    int e = exponent - 1023 + 127;
    if (e >= 0xFF) return float_from_bits(sign | 0x7F800000);
    if (e <= 0) return float_from_bits(sign);
    uint32_t m = (uint32_t)(mantissa >> 29), rest = (uint32_t)(mantissa & 0x1FFFFFFF);
    if (rest > 0x10000000 || (rest == 0x10000000 && (m & 1))) {
        m++;
        if (m >> 23) { m = 0; e++; if (e >= 0xFF) return float_from_bits(sign | 0x7F800000); }
    }
    return float_from_bits(sign | ((uint32_t)e << 23) | m);
}

static void put(char c) { *CONSOLE = (uint32_t)(unsigned char)c; }

void kern_exit(value code) { *EXIT = (uint32_t)code; for (;;) {} }

// Jobs run one after another in the same memory, so allocations are zeroed explicitly.
value kern_allocate(int64_t size) {
    char *p = heap_next;
    int64_t rounded = (size + 7) & ~7;
    heap_next += rounded;
    memset(p, 0, (size_t)rounded);
    return (value)(uintptr_t)p;
}

static void put_text(const char *t) { while (*t) put(*t++); }

void kern_panic(value message) {
    String *s = (String *)(uintptr_t)message;
    put_text("panic: ");
    for (int64_t i = 0; i < s->length; i++) put(s->bytes[i]);
    put('\n');
    kern_exit(101);
}

static void panic_text(const char *text) { put_text("panic: "); put_text(text); put('\n'); kern_exit(101); }

static String *make_string(const char *bytes, int64_t length) {
    String *s = (String *)(uintptr_t)kern_allocate(sizeof(String));
    s->bytes = (char *)(uintptr_t)kern_allocate(length + 1);
    memcpy(s->bytes, bytes, (size_t)length);
    s->length = length;
    return s;
}

#define STRING(v) ((String *)(uintptr_t)(v))
#define LIST(v) ((List *)(uintptr_t)(v))
#define MAP(v) ((Map *)(uintptr_t)(v))
#define VALUE(p) ((value)(uintptr_t)(p))

value kern_string_literal(const char *bytes, int64_t length) { return VALUE(make_string(bytes, length)); }

value kern_string_concat(value a, value b) {
    String *x = STRING(a), *y = STRING(b);
    String *s = (String *)(uintptr_t)kern_allocate(sizeof(String));
    s->length = x->length + y->length;
    s->bytes = (char *)(uintptr_t)kern_allocate(s->length + 1);
    memcpy(s->bytes, x->bytes, (size_t)x->length);
    memcpy(s->bytes + x->length, y->bytes, (size_t)y->length);
    return VALUE(s);
}

value kern_string_compare(value a, value b) {
    String *x = STRING(a), *y = STRING(b);
    int64_t n = x->length < y->length ? x->length : y->length;
    int c = memcmp(x->bytes, y->bytes, (size_t)n);
    if (c != 0) return c < 0 ? -1 : 1;
    return x->length < y->length ? -1 : (x->length > y->length ? 1 : 0);
}

value kern_string_length(value a) { return STRING(a)->length; }

value kern_string_byte(value a, value index) {
    String *s = STRING(a);
    if (index < 0 || index >= s->length) panic_text("string index out of range");
    return (unsigned char)s->bytes[index];
}

value kern_string_slice(value a, value start, value end) {
    String *s = STRING(a);
    if (start < 0 || end > s->length || start > end) panic_text("string slice out of range");
    return VALUE(make_string(s->bytes + start, end - start));
}

value kern_string_from_int(value n) {
    char buffer[24];
    int i = 23;
    uint64_t u = n < 0 ? -(uint64_t)n : (uint64_t)n;
    do { uint64_t r; u = divide_unsigned(u, 10, &r); buffer[--i] = (char)('0' + r); } while (u);
    if (n < 0) buffer[--i] = '-';
    return VALUE(make_string(buffer + i, 23 - i));
}

// Floats are printed as the hexadecimal bits of their double; programs on the device print integers.
value kern_string_from_float(value bits) {
    char buffer[18] = "0x";
    for (int i = 0; i < 16; i++) buffer[2 + i] = "0123456789abcdef"[(bits >> (60 - 4 * i)) & 15];
    return VALUE(make_string(buffer, 18));
}

value kern_string_from_bool(value b) { return b ? VALUE(make_string("true", 4)) : VALUE(make_string("false", 5)); }

value kern_character(value code) { char c = (char)code; return VALUE(make_string(&c, 1)); }

value kern_string_join(value list, value separator) {
    List *l = LIST(list);
    String *sep = STRING(separator);
    int64_t total = 0;
    for (int64_t i = 0; i < l->length; i++) total += STRING(l->items[i])->length + (i ? sep->length : 0);
    String *s = (String *)(uintptr_t)kern_allocate(sizeof(String));
    s->bytes = (char *)(uintptr_t)kern_allocate(total + 1);
    char *p = s->bytes;
    for (int64_t i = 0; i < l->length; i++) {
        if (i) { memcpy(p, sep->bytes, (size_t)sep->length); p += sep->length; }
        String *part = STRING(l->items[i]);
        memcpy(p, part->bytes, (size_t)part->length);
        p += part->length;
    }
    s->length = total;
    return VALUE(s);
}

value kern_parse_float(value text) { (void)text; panic_text("parse_float is not available on the device"); return 0; }

void kern_print(value a) {
    String *s = STRING(a);
    for (int64_t i = 0; i < s->length; i++) put(s->bytes[i]);
    put('\n');
}

void kern_print_error(value a) { kern_print(a); }

value kern_list_new(void) { return kern_allocate(sizeof(List)); }

void kern_list_append(value list, value item) {
    List *l = LIST(list);
    if (l->length == l->capacity) {
        int64_t capacity = l->capacity ? l->capacity * 2 : 8;
        value *items = (value *)(uintptr_t)kern_allocate(capacity * (int64_t)sizeof(value));
        if (l->length) memcpy(items, l->items, (size_t)l->length * sizeof(value));
        l->items = items;
        l->capacity = capacity;
    }
    l->items[l->length++] = item;
}

value kern_list_length(value list) { return LIST(list)->length; }

value kern_list_get(value list, value index) {
    List *l = LIST(list);
    if (index < 0 || index >= l->length) panic_text("list index out of range");
    return l->items[index];
}

void kern_list_set(value list, value index, value item) {
    List *l = LIST(list);
    if (index < 0 || index >= l->length) panic_text("list index out of range");
    l->items[index] = item;
}

value kern_list_pop(value list) {
    List *l = LIST(list);
    if (l->length == 0) panic_text("pop from an empty list");
    return l->items[--l->length];
}

static uint32_t hash(String *s) {
    uint32_t h = 2166136261u;
    for (int64_t i = 0; i < s->length; i++) h = (h ^ (unsigned char)s->bytes[i]) * 16777619u;
    return h;
}

static int64_t slot(Map *m, String *key) {
    uint32_t mask = (uint32_t)m->capacity - 1;
    for (uint32_t i = hash(key) & mask;; i = (i + 1) & mask) {
        String *k = m->keys[i];
        if (!k || (k->length == key->length && memcmp(k->bytes, key->bytes, (size_t)key->length) == 0)) return i;
    }
}

value kern_map_new(void) {
    Map *m = (Map *)(uintptr_t)kern_allocate(sizeof(Map));
    m->capacity = 16;
    m->keys = (String **)(uintptr_t)kern_allocate(16 * (int64_t)sizeof(String *));
    m->values = (value *)(uintptr_t)kern_allocate(16 * (int64_t)sizeof(value));
    return VALUE(m);
}

void kern_map_set(value map, value key, value item) {
    Map *m = MAP(map);
    if ((m->count + 1) * 2 > m->capacity) {
        Map bigger = { 0, m->capacity * 2, 0, 0 };
        bigger.keys = (String **)(uintptr_t)kern_allocate(bigger.capacity * (int64_t)sizeof(String *));
        bigger.values = (value *)(uintptr_t)kern_allocate(bigger.capacity * (int64_t)sizeof(value));
        for (int64_t i = 0; i < m->capacity; i++) {
            if (m->keys[i]) {
                int64_t j = slot(&bigger, m->keys[i]);
                bigger.keys[j] = m->keys[i];
                bigger.values[j] = m->values[i];
                bigger.count++;
            }
        }
        *m = bigger;
    }
    int64_t i = slot(m, STRING(key));
    if (!m->keys[i]) { m->keys[i] = STRING(key); m->count++; }
    m->values[i] = item;
}

value kern_map_contains(value map, value key) { Map *m = MAP(map); return m->keys[slot(m, STRING(key))] != 0; }

value kern_map_get(value map, value key) {
    Map *m = MAP(map);
    int64_t i = slot(m, STRING(key));
    if (!m->keys[i]) panic_text("key not in map");
    return m->values[i];
}

value kern_map_keys(value map) {
    Map *m = MAP(map);
    value list = kern_list_new();
    for (int64_t i = 0; i < m->capacity; i++) if (m->keys[i]) kern_list_append(list, VALUE(m->keys[i]));
    return list;
}

value kern_map_count(value map) { return MAP(map)->count; }

value kern_read_file(value path) { (void)path; return 0; }

// There are no files on the device: the text goes to the console.
value kern_write_file(value path, value text) {
    (void)path;
    String *s = STRING(text);
    for (int64_t i = 0; i < s->length; i++) put(s->bytes[i]);
    return 1;
}

value kern_run(value command) { (void)command; return -1; }

extern value kern_main(value arguments);

// The simulator writes the arguments at 0x00FF0000: a 32-bit count, then NUL-terminated strings.
void kern_start(void) {
    memset(_bss_start, 0, (size_t)(_bss_end - _bss_start));
    heap_next = _heap_start;
    const char *p = (const char *)0x00FF0000;
    uint32_t count = *(const uint32_t *)p;
    p += 4;
    value arguments = kern_list_new();
    for (uint32_t i = 0; i < count; i++) {
        int64_t length = 0;
        while (p[length]) length++;
        kern_list_append(arguments, VALUE(make_string(p, length)));
        p += length + 1;
    }
    kern_exit(kern_main(arguments));
}

__attribute__((naked, section(".text.start"))) void _start(void) {
    __asm__ volatile("la sp, _stack_top\n call kern_start\n1: j 1b\n");
}
