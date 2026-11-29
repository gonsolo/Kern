// Stage 0 runtime: strings, lists, maps, files, processes. Every value is 64 bits.
// Nothing is freed. Stage 1 replaces this file with Kern code.
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>

typedef int64_t value;

typedef struct { int64_t length; char *bytes; } String;
typedef struct { int64_t length, capacity; value *items; } List;
typedef struct { int64_t count, capacity; String **keys; value *values; } Map;

value kern_allocate(int64_t size) {
    void *memory = calloc(1, size > 0 ? (size_t)size : 1);
    if (!memory) { fputs("out of memory\n", stderr); exit(70); }
    return (value)memory;
}

void kern_panic(value message) {
    String *s = (String *)message;
    fprintf(stderr, "panic: %.*s\n", (int)s->length, s->bytes);
    exit(101);
}

static void panic_text(const char *text) {
    fprintf(stderr, "panic: %s\n", text);
    exit(101);
}

static String *make_string(const char *bytes, int64_t length) {
    String *s = (String *)kern_allocate(sizeof(String));
    s->bytes = (char *)kern_allocate(length + 1);
    memcpy(s->bytes, bytes, (size_t)length);
    s->length = length;
    return s;
}

value kern_string_literal(const char *bytes, int64_t length) {
    return (value)make_string(bytes, length);
}

value kern_string_concat(value a, value b) {
    String *x = (String *)a, *y = (String *)b;
    String *s = (String *)kern_allocate(sizeof(String));
    s->length = x->length + y->length;
    s->bytes = (char *)kern_allocate(s->length + 1);
    memcpy(s->bytes, x->bytes, (size_t)x->length);
    memcpy(s->bytes + x->length, y->bytes, (size_t)y->length);
    return (value)s;
}

value kern_string_compare(value a, value b) {
    String *x = (String *)a, *y = (String *)b;
    int64_t n = x->length < y->length ? x->length : y->length;
    int c = memcmp(x->bytes, y->bytes, (size_t)n);
    if (c != 0) return c < 0 ? -1 : 1;
    return x->length < y->length ? -1 : (x->length > y->length ? 1 : 0);
}

value kern_string_length(value a) { return ((String *)a)->length; }

value kern_string_byte(value a, value index) {
    String *s = (String *)a;
    if (index < 0 || index >= s->length) panic_text("string index out of range");
    return (unsigned char)s->bytes[index];
}

value kern_string_slice(value a, value start, value end) {
    String *s = (String *)a;
    if (start < 0 || end > s->length || start > end) panic_text("string slice out of range");
    return (value)make_string(s->bytes + start, end - start);
}

value kern_string_from_int(value n) {
    char buffer[32];
    int length = snprintf(buffer, sizeof buffer, "%lld", (long long)n);
    return (value)make_string(buffer, length);
}

value kern_string_from_float(value bits) {
    double d;
    memcpy(&d, &bits, sizeof d);
    char buffer[64];
    int length = snprintf(buffer, sizeof buffer, "%.17g", d);
    if (!strpbrk(buffer, ".eEn")) length = snprintf(buffer, sizeof buffer, "%.1f", d);
    return (value)make_string(buffer, length);
}

value kern_string_from_bool(value b) {
    return b ? (value)make_string("true", 4) : (value)make_string("false", 5);
}

value kern_string_join(value list, value separator) {
    List *l = (List *)list;
    String *sep = (String *)separator;
    int64_t total = 0;
    for (int64_t i = 0; i < l->length; i++) total += ((String *)l->items[i])->length + (i ? sep->length : 0);
    String *s = (String *)kern_allocate(sizeof(String));
    s->bytes = (char *)kern_allocate(total + 1);
    char *p = s->bytes;
    for (int64_t i = 0; i < l->length; i++) {
        if (i) { memcpy(p, sep->bytes, (size_t)sep->length); p += sep->length; }
        String *part = (String *)l->items[i];
        memcpy(p, part->bytes, (size_t)part->length);
        p += part->length;
    }
    s->length = total;
    return (value)s;
}

value kern_parse_float(value text) {
    String *s = (String *)text;
    char buffer[128];
    int64_t n = s->length < 127 ? s->length : 127;
    memcpy(buffer, s->bytes, (size_t)n);
    buffer[n] = 0;
    double d = strtod(buffer, 0);
    value bits;
    memcpy(&bits, &d, sizeof bits);
    return bits;
}

value kern_character(value code) {
    char c = (char)code;
    return (value)make_string(&c, 1);
}

void kern_print(value a) {
    String *s = (String *)a;
    fwrite(s->bytes, 1, (size_t)s->length, stdout);
    fputc('\n', stdout);
}

void kern_print_error(value a) {
    String *s = (String *)a;
    fwrite(s->bytes, 1, (size_t)s->length, stderr);
    fputc('\n', stderr);
}

value kern_list_new(void) {
    return kern_allocate(sizeof(List));
}

void kern_list_append(value list, value item) {
    List *l = (List *)list;
    if (l->length == l->capacity) {
        int64_t capacity = l->capacity ? l->capacity * 2 : 8;
        value *items = (value *)kern_allocate(capacity * (int64_t)sizeof(value));
        if (l->length) memcpy(items, l->items, (size_t)l->length * sizeof(value));
        l->items = items;
        l->capacity = capacity;
    }
    l->items[l->length++] = item;
}

value kern_list_length(value list) { return ((List *)list)->length; }

value kern_list_get(value list, value index) {
    List *l = (List *)list;
    if (index < 0 || index >= l->length) panic_text("list index out of range");
    return l->items[index];
}

void kern_list_set(value list, value index, value item) {
    List *l = (List *)list;
    if (index < 0 || index >= l->length) panic_text("list index out of range");
    l->items[index] = item;
}

value kern_list_pop(value list) {
    List *l = (List *)list;
    if (l->length == 0) panic_text("pop from an empty list");
    return l->items[--l->length];
}

static uint64_t hash(String *s) {
    uint64_t h = 1469598103934665603ull;
    for (int64_t i = 0; i < s->length; i++) h = (h ^ (unsigned char)s->bytes[i]) * 1099511628211ull;
    return h;
}

static int64_t slot(Map *m, String *key) {
    uint64_t mask = (uint64_t)m->capacity - 1;
    for (uint64_t i = hash(key) & mask;; i = (i + 1) & mask) {
        String *k = m->keys[i];
        if (!k || (k->length == key->length && memcmp(k->bytes, key->bytes, (size_t)key->length) == 0))
            return (int64_t)i;
    }
}

value kern_map_new(void) {
    Map *m = (Map *)kern_allocate(sizeof(Map));
    m->capacity = 16;
    m->keys = (String **)kern_allocate(16 * (int64_t)sizeof(String *));
    m->values = (value *)kern_allocate(16 * (int64_t)sizeof(value));
    return (value)m;
}

void kern_map_set(value map, value key, value item) {
    Map *m = (Map *)map;
    if ((m->count + 1) * 2 > m->capacity) {
        Map bigger = { 0, m->capacity * 2, 0, 0 };
        bigger.keys = (String **)kern_allocate(bigger.capacity * (int64_t)sizeof(String *));
        bigger.values = (value *)kern_allocate(bigger.capacity * (int64_t)sizeof(value));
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
    int64_t i = slot(m, (String *)key);
    if (!m->keys[i]) { m->keys[i] = (String *)key; m->count++; }
    m->values[i] = item;
}

value kern_map_contains(value map, value key) {
    Map *m = (Map *)map;
    return m->keys[slot(m, (String *)key)] != 0;
}

value kern_map_get(value map, value key) {
    Map *m = (Map *)map;
    int64_t i = slot(m, (String *)key);
    if (!m->keys[i]) panic_text("key not in map");
    return m->values[i];
}

value kern_map_keys(value map) {
    Map *m = (Map *)map;
    value list = kern_list_new();
    for (int64_t i = 0; i < m->capacity; i++)
        if (m->keys[i]) kern_list_append(list, (value)m->keys[i]);
    return list;
}

value kern_map_count(value map) { return ((Map *)map)->count; }

static char *c_string(value a) {
    String *s = (String *)a;
    char *c = (char *)kern_allocate(s->length + 1);
    memcpy(c, s->bytes, (size_t)s->length);
    return c;
}

// Returns a String, or 0 when the file cannot be read.
value kern_read_file(value path) {
    FILE *f = fopen(c_string(path), "rb");
    if (!f) return 0;
    fseek(f, 0, SEEK_END);
    long size = ftell(f);
    fseek(f, 0, SEEK_SET);
    String *s = (String *)kern_allocate(sizeof(String));
    s->bytes = (char *)kern_allocate(size + 1);
    s->length = (int64_t)fread(s->bytes, 1, (size_t)size, f);
    fclose(f);
    return (value)s;
}

value kern_write_file(value path, value text) {
    FILE *f = fopen(c_string(path), "wb");
    if (!f) return 0;
    String *s = (String *)text;
    size_t written = fwrite(s->bytes, 1, (size_t)s->length, f);
    fclose(f);
    return written == (size_t)s->length;
}

value kern_run(value command) {
    fflush(stdout);
    int status = system(c_string(command));
    return status == -1 ? -1 : (status >> 8) & 0xff;
}

void kern_exit(value code) {
    fflush(stdout);
    exit((int)code);
}

value kern_float_from_int(value n) {
    double d = (double)n;
    value bits;
    memcpy(&bits, &d, sizeof bits);
    return bits;
}

value kern_int_from_float(value bits) {
    double d;
    memcpy(&d, &bits, sizeof d);
    return (value)d;
}

// Device files for drivers: words and bytes at an offset of a shared memory file.
value kern_device_open(value path) { return open(c_string(path), O_RDWR); }

value kern_device_read_word(value device, value offset) {
    uint32_t word = 0;
    if (pread((int)device, &word, 4, (off_t)offset) != 4) return -1;
    return word;
}

value kern_device_write_word(value device, value offset, value word) {
    uint32_t w = (uint32_t)word;
    return pwrite((int)device, &w, 4, (off_t)offset) == 4;
}

value kern_device_write_bytes(value device, value offset, value bytes) {
    String *s = (String *)bytes;
    return pwrite((int)device, s->bytes, (size_t)s->length, (off_t)offset) == s->length;
}

value kern_device_read_words(value device, value offset, value count) {
    uint32_t *words = (uint32_t *)kern_allocate(count * 4);
    value list = kern_list_new();
    if (pread((int)device, words, (size_t)count * 4, (off_t)offset) == count * 4)
        for (int64_t i = 0; i < count; i++) kern_list_append(list, words[i]);
    return list;
}

value kern_sleep(value microseconds) { usleep((useconds_t)microseconds); return 0; }

extern value kern_main(value arguments);

int main(int argc, char **argv) {
    value arguments = kern_list_new();
    for (int i = 1; i < argc; i++) kern_list_append(arguments, (value)make_string(argv[i], (int64_t)strlen(argv[i])));
    value code = kern_main(arguments);
    fflush(stdout);
    return (int)code;
}
