declare double @llvm.sqrt.f64(double)
declare float @llvm.sqrt.f32(float)
declare float @llvm.minnum.f32(float, float)
declare float @llvm.maxnum.f32(float, float)
declare float @llvm.fma.f32(float, float, float)
declare i32 @llvm.fptosi.sat.i32.f32(float)
declare i32 @llvm.fptoui.sat.i32.f32(float)
declare i64 @kern_allocate(i64)
declare void @kern_panic(i64)
declare i64 @kern_string_literal(ptr, i64)
declare i64 @kern_string_concat(i64, i64)
declare i64 @kern_string_compare(i64, i64)
declare i64 @kern_string_length(i64)
declare i64 @kern_string_byte(i64, i64)
declare i64 @kern_string_slice(i64, i64, i64)
declare i64 @kern_string_from_int(i64)
declare i64 @kern_string_from_float(i64)
declare i64 @kern_string_from_bool(i64)
declare i64 @kern_character(i64)
declare i64 @kern_string_join(i64, i64)
declare i64 @kern_parse_float(i64)
declare void @kern_print(i64)
declare void @kern_print_error(i64)
declare i64 @kern_list_new()
declare void @kern_list_append(i64, i64)
declare i64 @kern_list_length(i64)
declare i64 @kern_list_get(i64, i64)
declare void @kern_list_set(i64, i64, i64)
declare i64 @kern_list_pop(i64)
declare i64 @kern_map_new()
declare void @kern_map_set(i64, i64, i64)
declare i64 @kern_map_contains(i64, i64)
declare i64 @kern_map_get(i64, i64)
declare i64 @kern_map_keys(i64)
declare i64 @kern_map_count(i64)
declare i64 @kern_read_file(i64)
declare i64 @kern_write_file(i64, i64)
declare i64 @kern_run(i64)
declare void @kern_exit(i64)
declare i64 @kern_float_from_int(i64)
declare i64 @kern_int_from_float(i64)

@.string.0 = private constant [24 x i8] c"leanprover/lean4:v4.34.1"
@"constant.lean_toolchain" = internal global i64 zeroinitializer
@.string.1 = private constant [13 x i8] c"kern_allocate"
@.string.2 = private constant [3 x i8] c"i64"
@.string.3 = private constant [10 x i8] c"kern_panic"
@.string.4 = private constant [3 x i8] c"i64"
@.string.5 = private constant [19 x i8] c"kern_string_literal"
@.string.6 = private constant [8 x i8] c"ptr, i64"
@.string.7 = private constant [18 x i8] c"kern_string_concat"
@.string.8 = private constant [8 x i8] c"i64, i64"
@.string.9 = private constant [19 x i8] c"kern_string_compare"
@.string.10 = private constant [8 x i8] c"i64, i64"
@.string.11 = private constant [18 x i8] c"kern_string_length"
@.string.12 = private constant [3 x i8] c"i64"
@.string.13 = private constant [16 x i8] c"kern_string_byte"
@.string.14 = private constant [8 x i8] c"i64, i64"
@.string.15 = private constant [17 x i8] c"kern_string_slice"
@.string.16 = private constant [13 x i8] c"i64, i64, i64"
@.string.17 = private constant [20 x i8] c"kern_string_from_int"
@.string.18 = private constant [3 x i8] c"i64"
@.string.19 = private constant [22 x i8] c"kern_string_from_float"
@.string.20 = private constant [3 x i8] c"i64"
@.string.21 = private constant [21 x i8] c"kern_string_from_bool"
@.string.22 = private constant [3 x i8] c"i64"
@.string.23 = private constant [14 x i8] c"kern_character"
@.string.24 = private constant [3 x i8] c"i64"
@.string.25 = private constant [16 x i8] c"kern_string_join"
@.string.26 = private constant [8 x i8] c"i64, i64"
@.string.27 = private constant [16 x i8] c"kern_parse_float"
@.string.28 = private constant [3 x i8] c"i64"
@.string.29 = private constant [10 x i8] c"kern_print"
@.string.30 = private constant [3 x i8] c"i64"
@.string.31 = private constant [16 x i8] c"kern_print_error"
@.string.32 = private constant [3 x i8] c"i64"
@.string.33 = private constant [13 x i8] c"kern_list_new"
@.string.34 = private constant [0 x i8] c""
@.string.35 = private constant [16 x i8] c"kern_list_append"
@.string.36 = private constant [8 x i8] c"i64, i64"
@.string.37 = private constant [16 x i8] c"kern_list_length"
@.string.38 = private constant [3 x i8] c"i64"
@.string.39 = private constant [13 x i8] c"kern_list_get"
@.string.40 = private constant [8 x i8] c"i64, i64"
@.string.41 = private constant [13 x i8] c"kern_list_set"
@.string.42 = private constant [13 x i8] c"i64, i64, i64"
@.string.43 = private constant [13 x i8] c"kern_list_pop"
@.string.44 = private constant [3 x i8] c"i64"
@.string.45 = private constant [12 x i8] c"kern_map_new"
@.string.46 = private constant [0 x i8] c""
@.string.47 = private constant [12 x i8] c"kern_map_set"
@.string.48 = private constant [13 x i8] c"i64, i64, i64"
@.string.49 = private constant [17 x i8] c"kern_map_contains"
@.string.50 = private constant [8 x i8] c"i64, i64"
@.string.51 = private constant [12 x i8] c"kern_map_get"
@.string.52 = private constant [8 x i8] c"i64, i64"
@.string.53 = private constant [13 x i8] c"kern_map_keys"
@.string.54 = private constant [3 x i8] c"i64"
@.string.55 = private constant [14 x i8] c"kern_map_count"
@.string.56 = private constant [3 x i8] c"i64"
@.string.57 = private constant [14 x i8] c"kern_read_file"
@.string.58 = private constant [3 x i8] c"i64"
@.string.59 = private constant [15 x i8] c"kern_write_file"
@.string.60 = private constant [8 x i8] c"i64, i64"
@.string.61 = private constant [8 x i8] c"kern_run"
@.string.62 = private constant [3 x i8] c"i64"
@.string.63 = private constant [9 x i8] c"kern_exit"
@.string.64 = private constant [3 x i8] c"i64"
@.string.65 = private constant [19 x i8] c"kern_float_from_int"
@.string.66 = private constant [3 x i8] c"i64"
@.string.67 = private constant [19 x i8] c"kern_int_from_float"
@.string.68 = private constant [3 x i8] c"i64"
@"constant.runtime_functions" = internal global i64 zeroinitializer
@.string.69 = private constant [5 x i8] c"print"
@.string.70 = private constant [6 x i8] c"String"
@.string.71 = private constant [4 x i8] c"Unit"
@.string.72 = private constant [10 x i8] c"kern_print"
@.string.73 = private constant [11 x i8] c"print_error"
@.string.74 = private constant [6 x i8] c"String"
@.string.75 = private constant [4 x i8] c"Unit"
@.string.76 = private constant [16 x i8] c"kern_print_error"
@.string.77 = private constant [9 x i8] c"character"
@.string.78 = private constant [3 x i8] c"Int"
@.string.79 = private constant [6 x i8] c"String"
@.string.80 = private constant [14 x i8] c"kern_character"
@.string.81 = private constant [10 x i8] c"write_file"
@.string.82 = private constant [6 x i8] c"String"
@.string.83 = private constant [6 x i8] c"String"
@.string.84 = private constant [4 x i8] c"Bool"
@.string.85 = private constant [15 x i8] c"kern_write_file"
@.string.86 = private constant [3 x i8] c"run"
@.string.87 = private constant [6 x i8] c"String"
@.string.88 = private constant [3 x i8] c"Int"
@.string.89 = private constant [8 x i8] c"kern_run"
@.string.90 = private constant [4 x i8] c"exit"
@.string.91 = private constant [3 x i8] c"Int"
@.string.92 = private constant [4 x i8] c"Unit"
@.string.93 = private constant [9 x i8] c"kern_exit"
@.string.94 = private constant [5 x i8] c"panic"
@.string.95 = private constant [6 x i8] c"String"
@.string.96 = private constant [4 x i8] c"Unit"
@.string.97 = private constant [10 x i8] c"kern_panic"
@.string.98 = private constant [4 x i8] c"join"
@.string.99 = private constant [12 x i8] c"List[String]"
@.string.100 = private constant [6 x i8] c"String"
@.string.101 = private constant [6 x i8] c"String"
@.string.102 = private constant [16 x i8] c"kern_string_join"
@"constant.builtins" = internal global i64 zeroinitializer
@.string.103 = private constant [4 x i8] c"sqrt"
@.string.104 = private constant [3 x i8] c"sin"
@.string.105 = private constant [3 x i8] c"cos"
@.string.106 = private constant [3 x i8] c"tan"
@.string.107 = private constant [3 x i8] c"pow"
@"constant.differentiable_externals" = internal global i64 zeroinitializer
@.string.108 = private constant [7 x i8] c"f32_add"
@.string.109 = private constant [4 x i8] c"fadd"
@.string.110 = private constant [3 x i8] c"f32"
@.string.111 = private constant [12 x i8] c"f32_subtract"
@.string.112 = private constant [4 x i8] c"fsub"
@.string.113 = private constant [3 x i8] c"f32"
@.string.114 = private constant [12 x i8] c"f32_multiply"
@.string.115 = private constant [4 x i8] c"fmul"
@.string.116 = private constant [3 x i8] c"f32"
@.string.117 = private constant [10 x i8] c"f32_divide"
@.string.118 = private constant [4 x i8] c"fdiv"
@.string.119 = private constant [3 x i8] c"f32"
@.string.120 = private constant [8 x i8] c"f32_sqrt"
@.string.121 = private constant [14 x i8] c"@llvm.sqrt.f32"
@.string.122 = private constant [3 x i8] c"f32"
@.string.123 = private constant [11 x i8] c"f32_minimum"
@.string.124 = private constant [16 x i8] c"@llvm.minnum.f32"
@.string.125 = private constant [3 x i8] c"f32"
@.string.126 = private constant [11 x i8] c"f32_maximum"
@.string.127 = private constant [16 x i8] c"@llvm.maxnum.f32"
@.string.128 = private constant [3 x i8] c"f32"
@.string.129 = private constant [16 x i8] c"f32_multiply_add"
@.string.130 = private constant [13 x i8] c"@llvm.fma.f32"
@.string.131 = private constant [3 x i8] c"f32"
@.string.132 = private constant [9 x i8] c"f32_equal"
@.string.133 = private constant [3 x i8] c"oeq"
@.string.134 = private constant [4 x i8] c"bool"
@.string.135 = private constant [8 x i8] c"f32_less"
@.string.136 = private constant [3 x i8] c"olt"
@.string.137 = private constant [4 x i8] c"bool"
@.string.138 = private constant [14 x i8] c"f32_less_equal"
@.string.139 = private constant [3 x i8] c"ole"
@.string.140 = private constant [4 x i8] c"bool"
@.string.141 = private constant [14 x i8] c"f32_from_int32"
@.string.142 = private constant [6 x i8] c"sitofp"
@.string.143 = private constant [3 x i8] c"f32"
@.string.144 = private constant [15 x i8] c"f32_from_uint32"
@.string.145 = private constant [6 x i8] c"uitofp"
@.string.146 = private constant [3 x i8] c"f32"
@.string.147 = private constant [12 x i8] c"f32_to_int32"
@.string.148 = private constant [24 x i8] c"@llvm.fptosi.sat.i32.f32"
@.string.149 = private constant [3 x i8] c"i32"
@.string.150 = private constant [13 x i8] c"f32_to_uint32"
@.string.151 = private constant [24 x i8] c"@llvm.fptoui.sat.i32.f32"
@.string.152 = private constant [3 x i8] c"i32"
@"constant.bits_operations" = internal global i64 zeroinitializer
@.string.153 = private constant [300 x i8] c"declare double @llvm.sqrt.f64(double)\0Adeclare float @llvm.sqrt.f32(float)\0Adeclare float @llvm.minnum.f32(float, float)\0Adeclare float @llvm.maxnum.f32(float, float)\0Adeclare float @llvm.fma.f32(float, float, float)\0Adeclare i32 @llvm.fptosi.sat.i32.f32(float)\0Adeclare i32 @llvm.fptoui.sat.i32.f32(float)"
@"constant.intrinsics" = internal global i64 zeroinitializer
@.string.154 = private constant [3 x i8] c"and"
@.string.155 = private constant [2 x i8] c"as"
@.string.156 = private constant [5 x i8] c"break"
@.string.157 = private constant [4 x i8] c"case"
@.string.158 = private constant [8 x i8] c"continue"
@.string.159 = private constant [2 x i8] c"do"
@.string.160 = private constant [4 x i8] c"else"
@.string.161 = private constant [4 x i8] c"enum"
@.string.162 = private constant [8 x i8] c"external"
@.string.163 = private constant [5 x i8] c"false"
@.string.164 = private constant [3 x i8] c"for"
@.string.165 = private constant [4 x i8] c"from"
@.string.166 = private constant [8 x i8] c"function"
@.string.167 = private constant [2 x i8] c"if"
@.string.168 = private constant [6 x i8] c"import"
@.string.169 = private constant [2 x i8] c"in"
@.string.170 = private constant [5 x i8] c"match"
@.string.171 = private constant [7 x i8] c"mutable"
@.string.172 = private constant [3 x i8] c"not"
@.string.173 = private constant [2 x i8] c"or"
@.string.174 = private constant [9 x i8] c"otherwise"
@.string.175 = private constant [5 x i8] c"owned"
@.string.176 = private constant [4 x i8] c"pass"
@.string.177 = private constant [5 x i8] c"proof"
@.string.178 = private constant [6 x i8] c"return"
@.string.179 = private constant [6 x i8] c"struct"
@.string.180 = private constant [7 x i8] c"theorem"
@.string.181 = private constant [7 x i8] c"through"
@.string.182 = private constant [4 x i8] c"true"
@.string.183 = private constant [5 x i8] c"until"
@.string.184 = private constant [5 x i8] c"while"
@.string.185 = private constant [4 x i8] c"with"
@"constant.keywords" = internal global i64 zeroinitializer
@.string.186 = private constant [2 x i8] c"=="
@.string.187 = private constant [2 x i8] c"!="
@.string.188 = private constant [2 x i8] c"<="
@.string.189 = private constant [2 x i8] c">="
@.string.190 = private constant [2 x i8] c"->"
@.string.191 = private constant [2 x i8] c"+="
@.string.192 = private constant [2 x i8] c"-="
@.string.193 = private constant [2 x i8] c"*="
@.string.194 = private constant [2 x i8] c"/="
@.string.195 = private constant [1 x i8] c"("
@.string.196 = private constant [1 x i8] c")"
@.string.197 = private constant [1 x i8] c"["
@.string.198 = private constant [1 x i8] c"]"
@.string.199 = private constant [1 x i8] c","
@.string.200 = private constant [1 x i8] c":"
@.string.201 = private constant [1 x i8] c"."
@.string.202 = private constant [1 x i8] c"+"
@.string.203 = private constant [1 x i8] c"-"
@.string.204 = private constant [1 x i8] c"*"
@.string.205 = private constant [1 x i8] c"/"
@.string.206 = private constant [1 x i8] c"%"
@.string.207 = private constant [1 x i8] c"<"
@.string.208 = private constant [1 x i8] c">"
@.string.209 = private constant [1 x i8] c"="
@"constant.operators" = internal global i64 zeroinitializer
@.string.210 = private constant [22 x i8] c": cannot read the file"
@.string.211 = private constant [1 x i8] c"/"
@.string.212 = private constant [1 x i8] c"/"
@.string.213 = private constant [5 x i8] c".kern"
@.string.214 = private constant [15 x i8] c"no case matched"
@.string.215 = private constant [1 x i8] c"."
@.string.216 = private constant [5 x i8] c".kern"
@.string.217 = private constant [3 x i8] c".ll"
@.string.218 = private constant [23 x i8] c": cannot write the file"
@.string.219 = private constant [21 x i8] c"clang -O1 -w -lm -o '"
@.string.220 = private constant [3 x i8] c"' '"
@.string.221 = private constant [3 x i8] c"' '"
@.string.222 = private constant [1 x i8] c"'"
@.string.223 = private constant [7 x i8] c"riscv32"
@.string.224 = private constant [120 x i8] c"clang --target=riscv32-unknown-elf -march=rv32im_zfinx -mabi=ilp32 -O2 -w -ffreestanding -nostdlib -fuse-ld=lld -Wl,-T,'"
@.string.225 = private constant [17 x i8] c"/riscv32.ld' -o '"
@.string.226 = private constant [7 x i8] c".elf' '"
@.string.227 = private constant [3 x i8] c"' '"
@.string.228 = private constant [44 x i8] c"/freestanding.c' && llvm-objcopy -O binary '"
@.string.229 = private constant [7 x i8] c".elf' '"
@.string.230 = private constant [5 x i8] c".bin'"
@.string.231 = private constant [4 x i8] c"host"
@.string.232 = private constant [15 x i8] c"unknown target "
@.string.233 = private constant [16 x i8] c"clang failed on "
@.string.234 = private constant [145 x i8] c"usage: kern parse FILE\E2\80\A6 | kern build FILE [-o OUTPUT] [--root DIRECTORY] [--runtime FILE] [--target host|riscv32] [--float32] | kern prove FILE"
@.string.235 = private constant [5 x i8] c"parse"
@.string.236 = private constant [2 x i8] c": "
@.string.237 = private constant [6 x i8] c" items"
@.string.238 = private constant [17 x i8] c"runtime/runtime.c"
@.string.239 = private constant [4 x i8] c"host"
@.string.240 = private constant [9 x i8] c"--float32"
@.string.241 = private constant [2 x i8] c"-o"
@.string.242 = private constant [6 x i8] c"--root"
@.string.243 = private constant [9 x i8] c"--runtime"
@.string.244 = private constant [8 x i8] c"--target"
@.string.245 = private constant [15 x i8] c"unknown option "
@.string.246 = private constant [15 x i8] c"unknown option "
@.string.247 = private constant [5 x i8] c"build"
@.string.248 = private constant [5 x i8] c"prove"
@.string.249 = private constant [2 x i8] c": "
@.string.250 = private constant [3 x i8] c"Int"
@.string.251 = private constant [4 x i8] c"Bool"
@.string.252 = private constant [33 x i8] c"proofs support Int and Bool, not "
@.string.253 = private constant [12 x i8] c"missing type"
@.string.254 = private constant [15 x i8] c"no case matched"
@.string.255 = private constant [0 x i8] c""
@.string.256 = private constant [1 x i8] c"("
@.string.257 = private constant [1 x i8] c")"
@.string.258 = private constant [1 x i8] c"-"
@.string.259 = private constant [2 x i8] c"(-"
@.string.260 = private constant [1 x i8] c")"
@.string.261 = private constant [2 x i8] c"(!"
@.string.262 = private constant [1 x i8] c")"
@.string.263 = private constant [1 x i8] c"+"
@.string.264 = private constant [1 x i8] c"-"
@.string.265 = private constant [1 x i8] c"*"
@.string.266 = private constant [1 x i8] c"("
@.string.267 = private constant [1 x i8] c" "
@.string.268 = private constant [1 x i8] c" "
@.string.269 = private constant [1 x i8] c")"
@.string.270 = private constant [1 x i8] c"/"
@.string.271 = private constant [10 x i8] c"(Int.tdiv "
@.string.272 = private constant [1 x i8] c" "
@.string.273 = private constant [1 x i8] c")"
@.string.274 = private constant [1 x i8] c"%"
@.string.275 = private constant [10 x i8] c"(Int.tmod "
@.string.276 = private constant [1 x i8] c" "
@.string.277 = private constant [1 x i8] c")"
@.string.278 = private constant [2 x i8] c"=="
@.string.279 = private constant [2 x i8] c"!="
@.string.280 = private constant [1 x i8] c"("
@.string.281 = private constant [1 x i8] c" "
@.string.282 = private constant [1 x i8] c" "
@.string.283 = private constant [1 x i8] c")"
@.string.284 = private constant [1 x i8] c"<"
@.string.285 = private constant [2 x i8] c"<="
@.string.286 = private constant [1 x i8] c">"
@.string.287 = private constant [2 x i8] c">="
@.string.288 = private constant [9 x i8] c"(decide ("
@.string.289 = private constant [1 x i8] c" "
@.string.290 = private constant [1 x i8] c" "
@.string.291 = private constant [2 x i8] c"))"
@.string.292 = private constant [3 x i8] c"and"
@.string.293 = private constant [1 x i8] c"("
@.string.294 = private constant [4 x i8] c" && "
@.string.295 = private constant [1 x i8] c")"
@.string.296 = private constant [2 x i8] c"or"
@.string.297 = private constant [1 x i8] c"("
@.string.298 = private constant [4 x i8] c" || "
@.string.299 = private constant [1 x i8] c")"
@.string.300 = private constant [1 x i8] c"="
@.string.301 = private constant [1 x i8] c"("
@.string.302 = private constant [3 x i8] c" = "
@.string.303 = private constant [1 x i8] c")"
@.string.304 = private constant [27 x i8] c" is not supported in proofs"
@.string.305 = private constant [42 x i8] c"this expression is not supported in proofs"
@.string.306 = private constant [15 x i8] c"no case matched"
@.string.307 = private constant [0 x i8] c""
@.string.308 = private constant [0 x i8] c""
@.string.309 = private constant [49 x i8] c"only plain function calls are supported in proofs"
@.string.310 = private constant [15 x i8] c"no case matched"
@.string.311 = private constant [17 x i8] c"unknown function "
@.string.312 = private constant [0 x i8] c""
@.string.313 = private constant [18 x i8] c" has no parameter "
@.string.314 = private constant [15 x i8] c"no case matched"
@.string.315 = private constant [0 x i8] c""
@.string.316 = private constant [1 x i8] c"("
@.string.317 = private constant [1 x i8] c" "
@.string.318 = private constant [1 x i8] c")"
@.string.319 = private constant [7 x i8] c" needs "
@.string.320 = private constant [0 x i8] c""
@.string.321 = private constant [55 x i8] c"a function in a proof must return a value on every path"
@.string.322 = private constant [5 x i8] c"(let "
@.string.323 = private constant [4 x i8] c" := "
@.string.324 = private constant [2 x i8] c"; "
@.string.325 = private constant [1 x i8] c")"
@.string.326 = private constant [4 x i8] c"(if "
@.string.327 = private constant [6 x i8] c" then "
@.string.328 = private constant [6 x i8] c" else "
@.string.329 = private constant [1 x i8] c")"
@.string.330 = private constant [15 x i8] c"no case matched"
@.string.331 = private constant [5 x i8] c"line "
@.string.332 = private constant [54 x i8] c": only bindings, if and return are supported in proofs"
@.string.333 = private constant [0 x i8] c""
@.string.334 = private constant [4 x i8] c"def "
@.string.335 = private constant [2 x i8] c" ("
@.string.336 = private constant [3 x i8] c" : "
@.string.337 = private constant [1 x i8] c")"
@.string.338 = private constant [61 x i8] c" is recursive; recursion in proofs needs a decreasing measure"
@.string.339 = private constant [3 x i8] c" : "
@.string.340 = private constant [6 x i8] c" :=\0A  "
@.string.341 = private constant [1 x i8] c"\0A"
@.string.342 = private constant [1 x i8] c"="
@.string.343 = private constant [15 x i8] c"no case matched"
@.string.344 = private constant [1 x i8] c"("
@.string.345 = private constant [8 x i8] c" = true)"
@.string.346 = private constant [15 x i8] c"no case matched"
@.string.347 = private constant [0 x i8] c""
@.string.348 = private constant [2 x i8] c" ("
@.string.349 = private constant [3 x i8] c" : "
@.string.350 = private constant [1 x i8] c")"
@.string.351 = private constant [5 x i8] c" \E2\86\92 "
@.string.352 = private constant [15 x i8] c"no case matched"
@.string.353 = private constant [8 x i8] c"theorem "
@.string.354 = private constant [39 x i8] c": equation chains are not supported yet"
@.string.355 = private constant [2 x i8] c", "
@.string.356 = private constant [20 x i8] c"intros\0A  simp only ["
@.string.357 = private constant [153 x i8] c"] at *\0A  first\0A    | omega\0A    | decide\0A    | (simp at *; done)\0A    | (simp at *; omega)\0A    | (simp at *; (repeat' split) <;> (try simp at *) <;> omega)"
@.string.358 = private constant [0 x i8] c""
@.string.359 = private constant [3 x i8] c"\E2\88\80"
@.string.360 = private constant [2 x i8] c", "
@.string.361 = private constant [8 x i8] c"theorem "
@.string.362 = private constant [3 x i8] c" : "
@.string.363 = private constant [9 x i8] c" := by\0A  "
@.string.364 = private constant [1 x i8] c"\0A"
@.string.365 = private constant [15 x i8] c"no case matched"
@.string.366 = private constant [1 x i8] c"\0A"
@.string.367 = private constant [1 x i8] c"\0A"
@.string.368 = private constant [1 x i8] c"\0A"
@.string.369 = private constant [13 x i8] c": no theorems"
@.string.370 = private constant [20 x i8] c"/tmp/kern-proof.lean"
@.string.371 = private constant [19 x i8] c"/tmp/kern-proof.out"
@.string.372 = private constant [23 x i8] c": cannot write the file"
@.string.373 = private constant [6 x i8] c"lean +"
@.string.374 = private constant [1 x i8] c" "
@.string.375 = private constant [3 x i8] c" > "
@.string.376 = private constant [5 x i8] c" 2>&1"
@.string.377 = private constant [7 x i8] c"proved "
@.string.378 = private constant [25 x i8] c": Lean rejected a proof:\0A"
@.string.379 = private constant [24 x i8] c"\0A--- generated Lean ---\0A"
@.string.380 = private constant [5 x i8] c"List["
@.string.381 = private constant [5 x i8] c"List["
@.string.382 = private constant [4 x i8] c"Map["
@.string.383 = private constant [4 x i8] c"Map["
@.string.384 = private constant [9 x i8] c"Optional["
@.string.385 = private constant [9 x i8] c"Optional["
@.string.386 = private constant [0 x i8] c""
@.string.387 = private constant [1 x i8] c"?"
@.string.388 = private constant [1 x i8] c"?"
@.string.389 = private constant [0 x i8] c""
@.string.390 = private constant [1 x i8] c"]"
@.string.391 = private constant [4 x i8] c"Real"
@.string.392 = private constant [5 x i8] c"Float"
@.string.393 = private constant [0 x i8] c""
@.string.394 = private constant [1 x i8] c"]"
@.string.395 = private constant [16 x i8] c"0123456789ABCDEF"
@.string.396 = private constant [2 x i8] c"0x"
@.string.397 = private constant [0 x i8] c""
@.string.398 = private constant [1 x i8] c"\5C"
@.string.399 = private constant [0 x i8] c""
@.string.400 = private constant [1 x i8] c":"
@.string.401 = private constant [2 x i8] c": "
@.string.402 = private constant [3 x i8] c"Int"
@.string.403 = private constant [5 x i8] c"Float"
@.string.404 = private constant [4 x i8] c"Bool"
@.string.405 = private constant [6 x i8] c"String"
@.string.406 = private constant [4 x i8] c"Unit"
@.string.407 = private constant [4 x i8] c"List"
@.string.408 = private constant [3 x i8] c"Map"
@.string.409 = private constant [8 x i8] c"Optional"
@.string.410 = private constant [24 x i8] c" needs one type argument"
@.string.411 = private constant [1 x i8] c"["
@.string.412 = private constant [1 x i8] c"]"
@.string.413 = private constant [13 x i8] c"unknown type "
@.string.414 = private constant [0 x i8] c""
@.string.415 = private constant [15 x i8] c"no case matched"
@.string.416 = private constant [9 x i8] c"expected "
@.string.417 = private constant [8 x i8] c", found "
@.string.418 = private constant [0 x i8] c""
@.string.419 = private constant [3 x i8] c"Int"
@.string.420 = private constant [5 x i8] c"Float"
@.string.421 = private constant [4 x i8] c"Bool"
@.string.422 = private constant [3 x i8] c"i64"
@.string.423 = private constant [2 x i8] c"{ "
@.string.424 = private constant [2 x i8] c", "
@.string.425 = private constant [2 x i8] c" }"
@.string.426 = private constant [7 x i8] c"{ i64 }"
@.string.427 = private constant [2 x i8] c"{ "
@.string.428 = private constant [2 x i8] c", "
@.string.429 = private constant [2 x i8] c" }"
@.string.430 = private constant [3 x i8] c"i64"
@.string.431 = private constant [2 x i8] c"{ "
@.string.432 = private constant [2 x i8] c", "
@.string.433 = private constant [2 x i8] c" }"
@.string.434 = private constant [15 x i8] c"no case matched"
@.string.435 = private constant [15 x i8] c"no case matched"
@.string.436 = private constant [1 x i8] c"."
@.string.437 = private constant [1 x i8] c"."
@.string.438 = private constant [17 x i8] c" is defined twice"
@.string.439 = private constant [0 x i8] c""
@.string.440 = private constant [0 x i8] c""
@.string.441 = private constant [15 x i8] c"no case matched"
@.string.442 = private constant [4 x i8] c"Unit"
@.string.443 = private constant [15 x i8] c"no case matched"
@.string.444 = private constant [11 x i8] c"@\22constant."
@.string.445 = private constant [1 x i8] c"\22"
@.string.446 = private constant [19 x i8] c" = internal global "
@.string.447 = private constant [16 x i8] c" zeroinitializer"
@.string.448 = private constant [8 x i8] c"  store "
@.string.449 = private constant [1 x i8] c" "
@.string.450 = private constant [6 x i8] c", ptr "
@.string.451 = private constant [15 x i8] c"no case matched"
@.string.452 = private constant [10 x i8] c"  ret void"
@.string.453 = private constant [49 x i8] c"define internal void @kern_initialise() {\0Aentry:\0A"
@.string.454 = private constant [1 x i8] c"\0A"
@.string.455 = private constant [1 x i8] c"\0A"
@.string.456 = private constant [1 x i8] c"\0A"
@.string.457 = private constant [3 x i8] c"\0A}\0A"
@.string.458 = private constant [15 x i8] c"no case matched"
@.string.459 = private constant [4 x i8] c"main"
@.string.460 = private constant [18 x i8] c": no main function"
@.string.461 = private constant [4 x i8] c"void"
@.string.462 = private constant [3 x i8] c"i64"
@.string.463 = private constant [8 x i8] c"declare "
@.string.464 = private constant [2 x i8] c" @"
@.string.465 = private constant [1 x i8] c"("
@.string.466 = private constant [1 x i8] c")"
@.string.467 = private constant [8 x i8] c"declare "
@.string.468 = private constant [2 x i8] c" @"
@.string.469 = private constant [1 x i8] c"("
@.string.470 = private constant [2 x i8] c", "
@.string.471 = private constant [1 x i8] c")"
@.string.472 = private constant [0 x i8] c""
@.string.473 = private constant [1 x i8] c"\0A"
@.string.474 = private constant [0 x i8] c""
@.string.475 = private constant [1 x i8] c"\0A"
@.string.476 = private constant [97 x i8] c"define i64 @kern_main(i64 %arguments) {\0Aentry:\0A  call void @kern_initialise()\0A  %code = call i64 "
@.string.477 = private constant [4 x i8] c"main"
@.string.478 = private constant [35 x i8] c"(i64 %arguments)\0A  ret i64 %code\0A}\0A"
@.string.479 = private constant [1 x i8] c"\0A"
@.string.480 = private constant [5 x i8] c"Float"
@.string.481 = private constant [4 x i8] c"Unit"
@.string.482 = private constant [4 x i8] c"void"
@.string.483 = private constant [52 x i8] c"value structs cannot be passed to external functions"
@.string.484 = private constant [3 x i8] c"i64"
@.string.485 = private constant [0 x i8] c""
@.string.486 = private constant [0 x i8] c""
@.string.487 = private constant [4 x i8] c"self"
@.string.488 = private constant [10 x i8] c"parameter "
@.string.489 = private constant [13 x i8] c" needs a type"
@.string.490 = private constant [15 x i8] c"no case matched"
@.string.491 = private constant [4 x i8] c"Unit"
@.string.492 = private constant [4 x i8] c"@\22k."
@.string.493 = private constant [1 x i8] c"\22"
@.string.494 = private constant [4 x i8] c"Unit"
@.string.495 = private constant [3 x i8] c"i64"
@.string.496 = private constant [6 x i8] c"ptr %p"
@.string.497 = private constant [2 x i8] c"%p"
@.string.498 = private constant [3 x i8] c" %p"
@.string.499 = private constant [8 x i8] c"  store "
@.string.500 = private constant [3 x i8] c" %p"
@.string.501 = private constant [6 x i8] c", ptr "
@.string.502 = private constant [4 x i8] c"Unit"
@.string.503 = private constant [11 x i8] c"  ret i64 0"
@.string.504 = private constant [31 x i8] c" ends without returning a value"
@.string.505 = private constant [28 x i8] c"  call void @kern_panic(i64 "
@.string.506 = private constant [1 x i8] c")"
@.string.507 = private constant [13 x i8] c"  unreachable"
@.string.508 = private constant [16 x i8] c"define internal "
@.string.509 = private constant [1 x i8] c" "
@.string.510 = private constant [1 x i8] c"("
@.string.511 = private constant [2 x i8] c", "
@.string.512 = private constant [11 x i8] c") {\0Aentry:\0A"
@.string.513 = private constant [1 x i8] c"\0A"
@.string.514 = private constant [1 x i8] c"\0A"
@.string.515 = private constant [1 x i8] c"\0A"
@.string.516 = private constant [3 x i8] c"\0A}\0A"
@.string.517 = private constant [5 x i8] c"Float"
@.string.518 = private constant [0 x i8] c""
@.string.519 = private constant [5 x i8] c"Float"
@.string.520 = private constant [4 x i8] c"Real"
@.string.521 = private constant [0 x i8] c""
@.string.522 = private constant [1 x i8] c"]"
@.string.523 = private constant [1 x i8] c"~"
@.string.524 = private constant [53 x i8] c"differentiation needs `from library.tape import Real`"
@.string.525 = private constant [4 x i8] c"Real"
@.string.526 = private constant [5 x i8] c"Float"
@.string.527 = private constant [13 x i8] c"real_constant"
@.string.528 = private constant [37 x i8] c"insertvalue { i64, i64 } poison, i64 "
@.string.529 = private constant [3 x i8] c", 0"
@.string.530 = private constant [25 x i8] c"insertvalue { i64, i64 } "
@.string.531 = private constant [11 x i8] c", i64 -1, 1"
@.string.532 = private constant [4 x i8] c"Real"
@.string.533 = private constant [7 x i8] c"promote"
@.string.534 = private constant [29 x i8] c"cannot track a value of type "
@.string.535 = private constant [4 x i8] c"Real"
@.string.536 = private constant [26 x i8] c"extractvalue { i64, i64 } "
@.string.537 = private constant [3 x i8] c", 0"
@.string.538 = private constant [5 x i8] c"Float"
@.string.539 = private constant [6 x i8] c"detach"
@.string.540 = private constant [30 x i8] c"cannot detach a value of type "
@.string.541 = private constant [5 x i8] c"Float"
@.string.542 = private constant [13 x i8] c"real_variable"
@.string.543 = private constant [9 x i8] c"variables"
@.string.544 = private constant [47 x i8] c"gradient of needs a value struct or Float, not "
@.string.545 = private constant [4 x i8] c"Real"
@.string.546 = private constant [12 x i8] c"real_adjoint"
@.string.547 = private constant [7 x i8] c"collect"
@.string.548 = private constant [6 x i8] c"poison"
@.string.549 = private constant [13 x i8] c"extractvalue "
@.string.550 = private constant [1 x i8] c" "
@.string.551 = private constant [2 x i8] c", "
@.string.552 = private constant [7 x i8] c"promote"
@.string.553 = private constant [6 x i8] c"detach"
@.string.554 = private constant [9 x i8] c"variables"
@.string.555 = private constant [12 x i8] c"insertvalue "
@.string.556 = private constant [1 x i8] c" "
@.string.557 = private constant [2 x i8] c", "
@.string.558 = private constant [1 x i8] c" "
@.string.559 = private constant [2 x i8] c", "
@.string.560 = private constant [15 x i8] c"no case matched"
@.string.561 = private constant [0 x i8] c""
@.string.562 = private constant [15 x i8] c"no case matched"
@.string.563 = private constant [2 x i8] c"%t"
@.string.564 = private constant [1 x i8] c"."
@.string.565 = private constant [5 x i8] c"%slot"
@.string.566 = private constant [2 x i8] c"  "
@.string.567 = private constant [10 x i8] c" = alloca "
@.string.568 = private constant [2 x i8] c"  "
@.string.569 = private constant [3 x i8] c" = "
@.string.570 = private constant [1 x i8] c":"
@.string.571 = private constant [12 x i8] c"  br label %"
@.string.572 = private constant [8 x i8] c"  br i1 "
@.string.573 = private constant [9 x i8] c", label %"
@.string.574 = private constant [9 x i8] c", label %"
@.string.575 = private constant [4 x i8] c"i64 "
@.string.576 = private constant [10 x i8] c"call i64 @"
@.string.577 = private constant [1 x i8] c"("
@.string.578 = private constant [2 x i8] c", "
@.string.579 = private constant [1 x i8] c")"
@.string.580 = private constant [13 x i8] c"  call void @"
@.string.581 = private constant [1 x i8] c"("
@.string.582 = private constant [2 x i8] c", "
@.string.583 = private constant [1 x i8] c")"
@.string.584 = private constant [1 x i8] c"0"
@.string.585 = private constant [9 x i8] c"@.string."
@.string.586 = private constant [21 x i8] c" = private constant ["
@.string.587 = private constant [9 x i8] c" x i8] c\22"
@.string.588 = private constant [1 x i8] c"\22"
@.string.589 = private constant [34 x i8] c"call i64 @kern_string_literal(ptr "
@.string.590 = private constant [6 x i8] c", i64 "
@.string.591 = private constant [1 x i8] c")"
@.string.592 = private constant [12 x i8] c"icmp ne i64 "
@.string.593 = private constant [3 x i8] c", 0"
@.string.594 = private constant [4 x i8] c"dead"
@.string.595 = private constant [5 x i8] c"load "
@.string.596 = private constant [6 x i8] c", ptr "
@.string.597 = private constant [8 x i8] c"  store "
@.string.598 = private constant [1 x i8] c" "
@.string.599 = private constant [6 x i8] c", ptr "
@.string.600 = private constant [13 x i8] c"inttoptr i64 "
@.string.601 = private constant [7 x i8] c" to ptr"
@.string.602 = private constant [14 x i8] c"getelementptr "
@.string.603 = private constant [6 x i8] c", ptr "
@.string.604 = private constant [13 x i8] c", i32 0, i32 "
@.string.605 = private constant [13 x i8] c"kern_allocate"
@.string.606 = private constant [3 x i8] c"Int"
@.string.607 = private constant [9 x i8] c"Optional["
@.string.608 = private constant [41 x i8] c"otherwise needs an Optional value, found "
@.string.609 = private constant [7 x i8] c"missing"
@.string.610 = private constant [7 x i8] c"present"
@.string.611 = private constant [66 x i8] c"the statement after otherwise must leave (return, break, continue)"
@.string.612 = private constant [15 x i8] c"no case matched"
@.string.613 = private constant [6 x i8] c"  ret "
@.string.614 = private constant [1 x i8] c" "
@.string.615 = private constant [4 x i8] c"Unit"
@.string.616 = private constant [15 x i8] c"return needs a "
@.string.617 = private constant [11 x i8] c"  ret i64 0"
@.string.618 = private constant [15 x i8] c"no case matched"
@.string.619 = private constant [5 x i8] c"while"
@.string.620 = private constant [4 x i8] c"body"
@.string.621 = private constant [4 x i8] c"done"
@.string.622 = private constant [4 x i8] c"Bool"
@.string.623 = private constant [20 x i8] c"break outside a loop"
@.string.624 = private constant [23 x i8] c"continue outside a loop"
@.string.625 = private constant [15 x i8] c"no case matched"
@.string.626 = private constant [15 x i8] c"no case matched"
@.string.627 = private constant [15 x i8] c"no case matched"
@.string.628 = private constant [15 x i8] c" is not mutable"
@.string.629 = private constant [15 x i8] c"no case matched"
@.string.630 = private constant [4 x i8] c"Unit"
@.string.631 = private constant [20 x i8] c" would have no value"
@.string.632 = private constant [1 x i8] c"="
@.string.633 = private constant [13 x i8] c"unknown name "
@.string.634 = private constant [30 x i8] c"this expression has no address"
@.string.635 = private constant [15 x i8] c"no case matched"
@.string.636 = private constant [0 x i8] c""
@.string.637 = private constant [0 x i8] c""
@.string.638 = private constant [15 x i8] c"no case matched"
@.string.639 = private constant [15 x i8] c"no case matched"
@.string.640 = private constant [0 x i8] c""
@.string.641 = private constant [13 x i8] c"unknown name "
@.string.642 = private constant [15 x i8] c" is not mutable"
@.string.643 = private constant [13 x i8] c"kern_list_get"
@.string.644 = private constant [13 x i8] c"kern_list_set"
@.string.645 = private constant [0 x i8] c""
@.string.646 = private constant [5 x i8] c"List["
@.string.647 = private constant [3 x i8] c"Int"
@.string.648 = private constant [5 x i8] c"List["
@.string.649 = private constant [4 x i8] c"Map["
@.string.650 = private constant [6 x i8] c"String"
@.string.651 = private constant [4 x i8] c"Map["
@.string.652 = private constant [12 x i8] c"kern_map_get"
@.string.653 = private constant [12 x i8] c"kern_map_set"
@.string.654 = private constant [13 x i8] c"cannot index "
@.string.655 = private constant [1 x i8] c"0"
@.string.656 = private constant [1 x i8] c"="
@.string.657 = private constant [32 x i8] c"cannot assign to this expression"
@.string.658 = private constant [15 x i8] c"no case matched"
@.string.659 = private constant [4 x i8] c"Bool"
@.string.660 = private constant [4 x i8] c"then"
@.string.661 = private constant [4 x i8] c"else"
@.string.662 = private constant [3 x i8] c"end"
@.string.663 = private constant [13 x i8] c"  unreachable"
@.string.664 = private constant [3 x i8] c"Int"
@.string.665 = private constant [0 x i8] c""
@.string.666 = private constant [3 x i8] c"Int"
@.string.667 = private constant [0 x i8] c""
@.string.668 = private constant [3 x i8] c"Int"
@.string.669 = private constant [3 x i8] c"Int"
@.string.670 = private constant [3 x i8] c"Int"
@.string.671 = private constant [5 x i8] c"List["
@.string.672 = private constant [17 x i8] c"cannot loop over "
@.string.673 = private constant [5 x i8] c"List["
@.string.674 = private constant [3 x i8] c"Int"
@.string.675 = private constant [1 x i8] c"0"
@.string.676 = private constant [16 x i8] c"kern_list_length"
@.string.677 = private constant [15 x i8] c"no case matched"
@.string.678 = private constant [3 x i8] c"for"
@.string.679 = private constant [4 x i8] c"body"
@.string.680 = private constant [4 x i8] c"step"
@.string.681 = private constant [4 x i8] c"done"
@.string.682 = private constant [3 x i8] c"Int"
@.string.683 = private constant [3 x i8] c"slt"
@.string.684 = private constant [3 x i8] c"sle"
@.string.685 = private constant [5 x i8] c"icmp "
@.string.686 = private constant [5 x i8] c" i64 "
@.string.687 = private constant [2 x i8] c", "
@.string.688 = private constant [3 x i8] c"Int"
@.string.689 = private constant [0 x i8] c""
@.string.690 = private constant [13 x i8] c"kern_list_get"
@.string.691 = private constant [3 x i8] c"Int"
@.string.692 = private constant [8 x i8] c"add i64 "
@.string.693 = private constant [3 x i8] c", 1"
@.string.694 = private constant [3 x i8] c"Int"
@.string.695 = private constant [9 x i8] c"Optional["
@.string.696 = private constant [5 x i8] c"value"
@.string.697 = private constant [9 x i8] c"Optional["
@.string.698 = private constant [7 x i8] c"missing"
@.string.699 = private constant [7 x i8] c"present"
@.string.700 = private constant [13 x i8] c" has no cases"
@.string.701 = private constant [13 x i8] c" has no case "
@.string.702 = private constant [7 x i8] c"matched"
@.string.703 = private constant [9 x i8] c"Optional["
@.string.704 = private constant [0 x i8] c""
@.string.705 = private constant [4 x i8] c"case"
@.string.706 = private constant [4 x i8] c"next"
@.string.707 = private constant [4 x i8] c"true"
@.string.708 = private constant [18 x i8] c" is not a case of "
@.string.709 = private constant [5 x i8] c"case "
@.string.710 = private constant [5 x i8] c" has "
@.string.711 = private constant [7 x i8] c" fields"
@.string.712 = private constant [38 x i8] c"cases with bindings cannot be combined"
@.string.713 = private constant [12 x i8] c"icmp eq i64 "
@.string.714 = private constant [2 x i8] c", "
@.string.715 = private constant [2 x i8] c"=="
@.string.716 = private constant [15 x i8] c"no case matched"
@.string.717 = private constant [6 x i8] c"or i1 "
@.string.718 = private constant [2 x i8] c", "
@.string.719 = private constant [21 x i8] c"match does not cover "
@.string.720 = private constant [2 x i8] c", "
@.string.721 = private constant [15 x i8] c"no case matched"
@.string.722 = private constant [28 x i8] c"  call void @kern_panic(i64 "
@.string.723 = private constant [1 x i8] c")"
@.string.724 = private constant [13 x i8] c"  unreachable"
@.string.725 = private constant [13 x i8] c"  unreachable"
@.string.726 = private constant [14 x i8] c" has no field "
@.string.727 = private constant [5 x i8] c"float"
@.string.728 = private constant [6 x i8] c"double"
@.string.729 = private constant [12 x i8] c"bitcast i64 "
@.string.730 = private constant [10 x i8] c" to double"
@.string.731 = private constant [15 x i8] c"bitcast double "
@.string.732 = private constant [7 x i8] c" to i64"
@.string.733 = private constant [10 x i8] c"trunc i64 "
@.string.734 = private constant [7 x i8] c" to i32"
@.string.735 = private constant [12 x i8] c"bitcast i32 "
@.string.736 = private constant [9 x i8] c" to float"
@.string.737 = private constant [14 x i8] c"bitcast float "
@.string.738 = private constant [7 x i8] c" to i32"
@.string.739 = private constant [9 x i8] c"zext i32 "
@.string.740 = private constant [7 x i8] c" to i64"
@.string.741 = private constant [15 x i8] c"fptrunc double "
@.string.742 = private constant [9 x i8] c" to float"
@.string.743 = private constant [12 x i8] c"fpext float "
@.string.744 = private constant [10 x i8] c" to double"
@.string.745 = private constant [15 x i8] c"bitcast double "
@.string.746 = private constant [7 x i8] c" to i64"
@.string.747 = private constant [4 x i8] c"Real"
@.string.748 = private constant [4 x i8] c"Real"
@.string.749 = private constant [4 x i8] c"Real"
@.string.750 = private constant [4 x i8] c"Real"
@.string.751 = private constant [8 x i8] c"real_add"
@.string.752 = private constant [1 x i8] c"-"
@.string.753 = private constant [13 x i8] c"real_subtract"
@.string.754 = private constant [1 x i8] c"*"
@.string.755 = private constant [13 x i8] c"real_multiply"
@.string.756 = private constant [1 x i8] c"/"
@.string.757 = private constant [11 x i8] c"real_divide"
@.string.758 = private constant [1 x i8] c"+"
@.string.759 = private constant [13 x i8] c"cannot apply "
@.string.760 = private constant [8 x i8] c" to Real"
@.string.761 = private constant [3 x i8] c"Int"
@.string.762 = private constant [3 x i8] c"add"
@.string.763 = private constant [1 x i8] c"-"
@.string.764 = private constant [3 x i8] c"sub"
@.string.765 = private constant [1 x i8] c"*"
@.string.766 = private constant [3 x i8] c"mul"
@.string.767 = private constant [1 x i8] c"/"
@.string.768 = private constant [4 x i8] c"sdiv"
@.string.769 = private constant [1 x i8] c"%"
@.string.770 = private constant [4 x i8] c"srem"
@.string.771 = private constant [5 x i8] c" i64 "
@.string.772 = private constant [2 x i8] c", "
@.string.773 = private constant [3 x i8] c"Int"
@.string.774 = private constant [5 x i8] c"Float"
@.string.775 = private constant [4 x i8] c"fadd"
@.string.776 = private constant [1 x i8] c"-"
@.string.777 = private constant [4 x i8] c"fsub"
@.string.778 = private constant [1 x i8] c"*"
@.string.779 = private constant [4 x i8] c"fmul"
@.string.780 = private constant [1 x i8] c"/"
@.string.781 = private constant [4 x i8] c"fdiv"
@.string.782 = private constant [1 x i8] c"%"
@.string.783 = private constant [4 x i8] c"frem"
@.string.784 = private constant [1 x i8] c" "
@.string.785 = private constant [1 x i8] c" "
@.string.786 = private constant [2 x i8] c", "
@.string.787 = private constant [5 x i8] c"Float"
@.string.788 = private constant [6 x i8] c"String"
@.string.789 = private constant [1 x i8] c"+"
@.string.790 = private constant [18 x i8] c"kern_string_concat"
@.string.791 = private constant [6 x i8] c"String"
@.string.792 = private constant [13 x i8] c"cannot apply "
@.string.793 = private constant [4 x i8] c" to "
@.string.794 = private constant [2 x i8] c"=="
@.string.795 = private constant [2 x i8] c"eq"
@.string.796 = private constant [2 x i8] c"!="
@.string.797 = private constant [2 x i8] c"ne"
@.string.798 = private constant [1 x i8] c"<"
@.string.799 = private constant [3 x i8] c"slt"
@.string.800 = private constant [2 x i8] c"<="
@.string.801 = private constant [3 x i8] c"sle"
@.string.802 = private constant [1 x i8] c">"
@.string.803 = private constant [3 x i8] c"sgt"
@.string.804 = private constant [3 x i8] c"sge"
@.string.805 = private constant [0 x i8] c""
@.string.806 = private constant [3 x i8] c"Int"
@.string.807 = private constant [4 x i8] c"Bool"
@.string.808 = private constant [5 x i8] c"icmp "
@.string.809 = private constant [5 x i8] c" i64 "
@.string.810 = private constant [2 x i8] c", "
@.string.811 = private constant [5 x i8] c"Float"
@.string.812 = private constant [3 x i8] c"oge"
@.string.813 = private constant [2 x i8] c"=="
@.string.814 = private constant [3 x i8] c"oeq"
@.string.815 = private constant [2 x i8] c"!="
@.string.816 = private constant [3 x i8] c"une"
@.string.817 = private constant [1 x i8] c"<"
@.string.818 = private constant [3 x i8] c"olt"
@.string.819 = private constant [2 x i8] c"<="
@.string.820 = private constant [3 x i8] c"ole"
@.string.821 = private constant [1 x i8] c">"
@.string.822 = private constant [3 x i8] c"ogt"
@.string.823 = private constant [5 x i8] c"fcmp "
@.string.824 = private constant [1 x i8] c" "
@.string.825 = private constant [1 x i8] c" "
@.string.826 = private constant [2 x i8] c", "
@.string.827 = private constant [6 x i8] c"String"
@.string.828 = private constant [19 x i8] c"kern_string_compare"
@.string.829 = private constant [5 x i8] c"icmp "
@.string.830 = private constant [5 x i8] c" i64 "
@.string.831 = private constant [3 x i8] c", 0"
@.string.832 = private constant [15 x i8] c"cannot compare "
@.string.833 = private constant [8 x i8] c"zext i1 "
@.string.834 = private constant [7 x i8] c" to i64"
@.string.835 = private constant [4 x i8] c"Bool"
@.string.836 = private constant [3 x i8] c"Int"
@.string.837 = private constant [5 x i8] c"Float"
@.string.838 = private constant [1 x i8] c"1"
@.string.839 = private constant [4 x i8] c"Bool"
@.string.840 = private constant [1 x i8] c"0"
@.string.841 = private constant [4 x i8] c"Bool"
@.string.842 = private constant [6 x i8] c"String"
@.string.843 = private constant [15 x i8] c"no case matched"
@.string.844 = private constant [13 x i8] c"unknown name "
@.string.845 = private constant [5 x i8] c"List["
@.string.846 = private constant [3 x i8] c"Int"
@.string.847 = private constant [13 x i8] c"kern_list_get"
@.string.848 = private constant [5 x i8] c"List["
@.string.849 = private constant [4 x i8] c"Map["
@.string.850 = private constant [6 x i8] c"String"
@.string.851 = private constant [12 x i8] c"kern_map_get"
@.string.852 = private constant [4 x i8] c"Map["
@.string.853 = private constant [13 x i8] c"cannot index "
@.string.854 = private constant [3 x i8] c"and"
@.string.855 = private constant [2 x i8] c"or"
@.string.856 = private constant [1 x i8] c"+"
@.string.857 = private constant [1 x i8] c"-"
@.string.858 = private constant [1 x i8] c"*"
@.string.859 = private constant [1 x i8] c"/"
@.string.860 = private constant [1 x i8] c"%"
@.string.861 = private constant [1 x i8] c"="
@.string.862 = private constant [43 x i8] c"'=' compares only inside theorems; use '=='"
@.string.863 = private constant [1 x i8] c"-"
@.string.864 = private constant [4 x i8] c"Real"
@.string.865 = private constant [11 x i8] c"real_negate"
@.string.866 = private constant [1 x i8] c"-"
@.string.867 = private constant [3 x i8] c"Int"
@.string.868 = private constant [11 x i8] c"sub i64 0, "
@.string.869 = private constant [3 x i8] c"Int"
@.string.870 = private constant [1 x i8] c"-"
@.string.871 = private constant [5 x i8] c"Float"
@.string.872 = private constant [5 x i8] c"fneg "
@.string.873 = private constant [1 x i8] c" "
@.string.874 = private constant [5 x i8] c"Float"
@.string.875 = private constant [3 x i8] c"not"
@.string.876 = private constant [4 x i8] c"Bool"
@.string.877 = private constant [8 x i8] c"xor i64 "
@.string.878 = private constant [3 x i8] c", 1"
@.string.879 = private constant [4 x i8] c"Bool"
@.string.880 = private constant [13 x i8] c"cannot apply "
@.string.881 = private constant [4 x i8] c" to "
@.string.882 = private constant [31 x i8] c"a range can only be looped over"
@.string.883 = private constant [48 x i8] c"a generic type must be called, as in List[Int]()"
@.string.884 = private constant [15 x i8] c"no case matched"
@.string.885 = private constant [1 x i8] c"0"
@.string.886 = private constant [4 x i8] c"Unit"
@.string.887 = private constant [13 x i8] c"unknown name "
@.string.888 = private constant [31 x i8] c" has no floats to differentiate"
@.string.889 = private constant [10 x i8] c"tape_reset"
@.string.890 = private constant [4 x i8] c"Real"
@.string.891 = private constant [5 x i8] c"Float"
@.string.892 = private constant [47 x i8] c"gradient of needs a function that returns Float"
@.string.893 = private constant [13 x i8] c"tape_backward"
@.string.894 = private constant [4 x i8] c"Real"
@.string.895 = private constant [4 x i8] c"Bool"
@.string.896 = private constant [4 x i8] c"Bool"
@.string.897 = private constant [4 x i8] c"Bool"
@.string.898 = private constant [5 x i8] c"right"
@.string.899 = private constant [5 x i8] c"logic"
@.string.900 = private constant [3 x i8] c"and"
@.string.901 = private constant [4 x i8] c"Bool"
@.string.902 = private constant [4 x i8] c"Bool"
@.string.903 = private constant [4 x i8] c"Bool"
@.string.904 = private constant [4 x i8] c"Bool"
@.string.905 = private constant [9 x i8] c"Optional["
@.string.906 = private constant [7 x i8] c"present"
@.string.907 = private constant [9 x i8] c"Optional["
@.string.908 = private constant [1 x i8] c"]"
@.string.909 = private constant [5 x i8] c"value"
@.string.910 = private constant [3 x i8] c"Int"
@.string.911 = private constant [18 x i8] c" has no parameter "
@.string.912 = private constant [15 x i8] c"no case matched"
@.string.913 = private constant [23 x i8] c"too many arguments for "
@.string.914 = private constant [16 x i8] c" given twice to "
@.string.915 = private constant [7 x i8] c" needs "
@.string.916 = private constant [1 x i8] c"&"
@.string.917 = private constant [15 x i8] c"no case matched"
@.string.918 = private constant [1 x i8] c"&"
@.string.919 = private constant [1 x i8] c"("
@.string.920 = private constant [1 x i8] c","
@.string.921 = private constant [1 x i8] c")"
@.string.922 = private constant [4 x i8] c"@\22k."
@.string.923 = private constant [1 x i8] c"\22"
@.string.924 = private constant [15 x i8] c"no case matched"
@.string.925 = private constant [0 x i8] c""
@.string.926 = private constant [8 x i8] c"Optional"
@.string.927 = private constant [7 x i8] c"missing"
@.string.928 = private constant [11 x i8] c"Optional[?]"
@.string.929 = private constant [7 x i8] c"missing"
@.string.930 = private constant [6 x i8] c"String"
@.string.931 = private constant [6 x i8] c"length"
@.string.932 = private constant [18 x i8] c"kern_string_length"
@.string.933 = private constant [3 x i8] c"Int"
@.string.934 = private constant [5 x i8] c"List["
@.string.935 = private constant [6 x i8] c"length"
@.string.936 = private constant [16 x i8] c"kern_list_length"
@.string.937 = private constant [3 x i8] c"Int"
@.string.938 = private constant [4 x i8] c"Map["
@.string.939 = private constant [5 x i8] c"count"
@.string.940 = private constant [14 x i8] c"kern_map_count"
@.string.941 = private constant [3 x i8] c"Int"
@.string.942 = private constant [9 x i8] c"Optional["
@.string.943 = private constant [10 x i8] c"is_present"
@.string.944 = private constant [4 x i8] c"Bool"
@.string.945 = private constant [13 x i8] c"extractvalue "
@.string.946 = private constant [1 x i8] c" "
@.string.947 = private constant [2 x i8] c", "
@.string.948 = private constant [26 x i8] c"[\E2\80\A6]() takes no arguments"
@.string.949 = private constant [4 x i8] c"List"
@.string.950 = private constant [13 x i8] c"kern_list_new"
@.string.951 = private constant [5 x i8] c"List["
@.string.952 = private constant [1 x i8] c"]"
@.string.953 = private constant [3 x i8] c"Map"
@.string.954 = private constant [12 x i8] c"kern_map_new"
@.string.955 = private constant [4 x i8] c"Map["
@.string.956 = private constant [1 x i8] c"]"
@.string.957 = private constant [16 x i8] c"unknown generic "
@.string.958 = private constant [8 x i8] c"Optional"
@.string.959 = private constant [11 x i8] c"Optional[?]"
@.string.960 = private constant [15 x i8] c"no case matched"
@.string.961 = private constant [27 x i8] c"cannot call this expression"
@.string.962 = private constant [1 x i8] c"0"
@.string.963 = private constant [4 x i8] c"Unit"
@.string.964 = private constant [1 x i8] c"&"
@.string.965 = private constant [4 x i8] c"ptr "
@.string.966 = private constant [1 x i8] c" "
@.string.967 = private constant [5 x i8] c"call "
@.string.968 = private constant [1 x i8] c" "
@.string.969 = private constant [1 x i8] c"("
@.string.970 = private constant [2 x i8] c", "
@.string.971 = private constant [1 x i8] c")"
@.string.972 = private constant [18 x i8] c" has no derivative"
@.string.973 = private constant [4 x i8] c"Real"
@.string.974 = private constant [5 x i8] c"real_"
@.string.975 = private constant [5 x i8] c"Float"
@.string.976 = private constant [1 x i8] c" "
@.string.977 = private constant [4 x i8] c"i64 "
@.string.978 = private constant [5 x i8] c"call "
@.string.979 = private constant [1 x i8] c" "
@.string.980 = private constant [1 x i8] c"@"
@.string.981 = private constant [1 x i8] c"("
@.string.982 = private constant [2 x i8] c", "
@.string.983 = private constant [1 x i8] c")"
@.string.984 = private constant [4 x i8] c"Unit"
@.string.985 = private constant [2 x i8] c"  "
@.string.986 = private constant [1 x i8] c"0"
@.string.987 = private constant [4 x i8] c"Unit"
@.string.988 = private constant [5 x i8] c"Float"
@.string.989 = private constant [5 x i8] c"Float"
@.string.990 = private constant [6 x i8] c"poison"
@.string.991 = private constant [12 x i8] c"insertvalue "
@.string.992 = private constant [1 x i8] c" "
@.string.993 = private constant [2 x i8] c", "
@.string.994 = private constant [1 x i8] c" "
@.string.995 = private constant [2 x i8] c", "
@.string.996 = private constant [17 x i8] c" takes 1 argument"
@.string.997 = private constant [1 x i8] c"?"
@.string.998 = private constant [7 x i8] c" takes "
@.string.999 = private constant [10 x i8] c" arguments"
@.string.1000 = private constant [3 x i8] c"Int"
@.string.1001 = private constant [6 x i8] c"sitofp"
@.string.1002 = private constant [6 x i8] c"uitofp"
@.string.1003 = private constant [10 x i8] c"trunc i64 "
@.string.1004 = private constant [7 x i8] c" to i32"
@.string.1005 = private constant [0 x i8] c""
@.string.1006 = private constant [4 x i8] c"fadd"
@.string.1007 = private constant [4 x i8] c"fsub"
@.string.1008 = private constant [4 x i8] c"fmul"
@.string.1009 = private constant [4 x i8] c"fdiv"
@.string.1010 = private constant [7 x i8] c" float "
@.string.1011 = private constant [2 x i8] c", "
@.string.1012 = private constant [6 x i8] c"sitofp"
@.string.1013 = private constant [6 x i8] c"uitofp"
@.string.1014 = private constant [5 x i8] c" i32 "
@.string.1015 = private constant [9 x i8] c" to float"
@.string.1016 = private constant [4 x i8] c"bool"
@.string.1017 = private constant [5 x i8] c"fcmp "
@.string.1018 = private constant [7 x i8] c" float "
@.string.1019 = private constant [2 x i8] c", "
@.string.1020 = private constant [8 x i8] c"zext i1 "
@.string.1021 = private constant [7 x i8] c" to i64"
@.string.1022 = private constant [4 x i8] c"Bool"
@.string.1023 = private constant [6 x i8] c"float "
@.string.1024 = private constant [5 x i8] c"float"
@.string.1025 = private constant [3 x i8] c"i32"
@.string.1026 = private constant [3 x i8] c"i32"
@.string.1027 = private constant [5 x i8] c"call "
@.string.1028 = private constant [1 x i8] c" "
@.string.1029 = private constant [1 x i8] c"("
@.string.1030 = private constant [2 x i8] c", "
@.string.1031 = private constant [1 x i8] c")"
@.string.1032 = private constant [3 x i8] c"i32"
@.string.1033 = private constant [9 x i8] c"zext i32 "
@.string.1034 = private constant [7 x i8] c" to i64"
@.string.1035 = private constant [3 x i8] c"Int"
@.string.1036 = private constant [3 x i8] c"Int"
@.string.1037 = private constant [3 x i8] c"Int"
@.string.1038 = private constant [18 x i8] c" takes 2 arguments"
@.string.1039 = private constant [7 x i8] c" takes "
@.string.1040 = private constant [10 x i8] c" arguments"
@.string.1041 = private constant [7 x i8] c"bit_and"
@.string.1042 = private constant [6 x i8] c"bit_or"
@.string.1043 = private constant [7 x i8] c"bit_xor"
@.string.1044 = private constant [10 x i8] c"shift_left"
@.string.1045 = private constant [11 x i8] c"shift_right"
@.string.1046 = private constant [3 x i8] c"and"
@.string.1047 = private constant [6 x i8] c"bit_or"
@.string.1048 = private constant [2 x i8] c"or"
@.string.1049 = private constant [7 x i8] c"bit_xor"
@.string.1050 = private constant [3 x i8] c"xor"
@.string.1051 = private constant [10 x i8] c"shift_left"
@.string.1052 = private constant [3 x i8] c"shl"
@.string.1053 = private constant [11 x i8] c"shift_right"
@.string.1054 = private constant [4 x i8] c"lshr"
@.string.1055 = private constant [5 x i8] c" i64 "
@.string.1056 = private constant [2 x i8] c", "
@.string.1057 = private constant [3 x i8] c"Int"
@.string.1058 = private constant [5 x i8] c"float"
@.string.1059 = private constant [3 x i8] c"Int"
@.string.1060 = private constant [11 x i8] c"sitofp i64 "
@.string.1061 = private constant [4 x i8] c" to "
@.string.1062 = private constant [5 x i8] c"Float"
@.string.1063 = private constant [3 x i8] c"int"
@.string.1064 = private constant [1 x i8] c"?"
@.string.1065 = private constant [5 x i8] c"Float"
@.string.1066 = private constant [7 x i8] c"fptosi "
@.string.1067 = private constant [1 x i8] c" "
@.string.1068 = private constant [7 x i8] c" to i64"
@.string.1069 = private constant [3 x i8] c"Int"
@.string.1070 = private constant [11 x i8] c"parse_float"
@.string.1071 = private constant [6 x i8] c"String"
@.string.1072 = private constant [16 x i8] c"kern_parse_float"
@.string.1073 = private constant [5 x i8] c"Float"
@.string.1074 = private constant [12 x i8] c"bitcast i64 "
@.string.1075 = private constant [10 x i8] c" to double"
@.string.1076 = private constant [15 x i8] c"fptrunc double "
@.string.1077 = private constant [9 x i8] c" to float"
@.string.1078 = private constant [5 x i8] c"Float"
@.string.1079 = private constant [9 x i8] c"from_bits"
@.string.1080 = private constant [3 x i8] c"Int"
@.string.1081 = private constant [5 x i8] c"Float"
@.string.1082 = private constant [11 x i8] c"square_root"
@.string.1083 = private constant [1 x i8] c"?"
@.string.1084 = private constant [4 x i8] c"Real"
@.string.1085 = private constant [9 x i8] c"real_sqrt"
@.string.1086 = private constant [5 x i8] c"Float"
@.string.1087 = private constant [3 x i8] c"f64"
@.string.1088 = private constant [3 x i8] c"f32"
@.string.1089 = private constant [5 x i8] c"call "
@.string.1090 = private constant [12 x i8] c" @llvm.sqrt."
@.string.1091 = private constant [1 x i8] c"("
@.string.1092 = private constant [1 x i8] c" "
@.string.1093 = private constant [1 x i8] c")"
@.string.1094 = private constant [5 x i8] c"Float"
@.string.1095 = private constant [12 x i8] c"float32_bits"
@.string.1096 = private constant [1 x i8] c"?"
@.string.1097 = private constant [5 x i8] c"Float"
@.string.1098 = private constant [3 x i8] c"Int"
@.string.1099 = private constant [15 x i8] c"fptrunc double "
@.string.1100 = private constant [9 x i8] c" to float"
@.string.1101 = private constant [3 x i8] c"Int"
@.string.1102 = private constant [18 x i8] c"float_from_float32"
@.string.1103 = private constant [3 x i8] c"Int"
@.string.1104 = private constant [5 x i8] c"Float"
@.string.1105 = private constant [12 x i8] c"fpext float "
@.string.1106 = private constant [10 x i8] c" to double"
@.string.1107 = private constant [5 x i8] c"Float"
@.string.1108 = private constant [6 x i8] c"detach"
@.string.1109 = private constant [23 x i8] c"detach takes 1 argument"
@.string.1110 = private constant [6 x i8] c"string"
@.string.1111 = private constant [23 x i8] c"string takes 1 argument"
@.string.1112 = private constant [3 x i8] c"Int"
@.string.1113 = private constant [20 x i8] c"kern_string_from_int"
@.string.1114 = private constant [6 x i8] c"String"
@.string.1115 = private constant [5 x i8] c"Float"
@.string.1116 = private constant [22 x i8] c"kern_string_from_float"
@.string.1117 = private constant [6 x i8] c"String"
@.string.1118 = private constant [4 x i8] c"Bool"
@.string.1119 = private constant [21 x i8] c"kern_string_from_bool"
@.string.1120 = private constant [6 x i8] c"String"
@.string.1121 = private constant [6 x i8] c"String"
@.string.1122 = private constant [26 x i8] c"cannot make a string from "
@.string.1123 = private constant [4 x i8] c"bits"
@.string.1124 = private constant [21 x i8] c"bits takes 1 argument"
@.string.1125 = private constant [5 x i8] c"Float"
@.string.1126 = private constant [3 x i8] c"Int"
@.string.1127 = private constant [9 x i8] c"read_file"
@.string.1128 = private constant [26 x i8] c"read_file takes 1 argument"
@.string.1129 = private constant [6 x i8] c"String"
@.string.1130 = private constant [14 x i8] c"kern_read_file"
@.string.1131 = private constant [12 x i8] c"icmp ne i64 "
@.string.1132 = private constant [3 x i8] c", 0"
@.string.1133 = private constant [8 x i8] c"zext i1 "
@.string.1134 = private constant [7 x i8] c" to i64"
@.string.1135 = private constant [3 x i8] c"Int"
@.string.1136 = private constant [3 x i8] c"Int"
@.string.1137 = private constant [12 x i8] c"{ i64, i64 }"
@.string.1138 = private constant [16 x i8] c"Optional[String]"
@.string.1139 = private constant [4 x i8] c"List"
@.string.1140 = private constant [13 x i8] c"kern_list_new"
@.string.1141 = private constant [1 x i8] c"?"
@.string.1142 = private constant [16 x i8] c"kern_list_append"
@.string.1143 = private constant [5 x i8] c"List["
@.string.1144 = private constant [1 x i8] c"]"
@.string.1145 = private constant [17 x i8] c"unknown function "
@.string.1146 = private constant [1 x i8] c"0"
@.string.1147 = private constant [4 x i8] c"Unit"
@.string.1148 = private constant [1 x i8] c"&"
@.string.1149 = private constant [15 x i8] c"no case matched"
@.string.1150 = private constant [56 x i8] c" changes its receiver, which must be a variable or field"
@.string.1151 = private constant [6 x i8] c"String"
@.string.1152 = private constant [4 x i8] c"byte"
@.string.1153 = private constant [3 x i8] c"Int"
@.string.1154 = private constant [16 x i8] c"kern_string_byte"
@.string.1155 = private constant [3 x i8] c"Int"
@.string.1156 = private constant [6 x i8] c"String"
@.string.1157 = private constant [5 x i8] c"slice"
@.string.1158 = private constant [3 x i8] c"Int"
@.string.1159 = private constant [3 x i8] c"Int"
@.string.1160 = private constant [17 x i8] c"kern_string_slice"
@.string.1161 = private constant [6 x i8] c"String"
@.string.1162 = private constant [5 x i8] c"List["
@.string.1163 = private constant [6 x i8] c"append"
@.string.1164 = private constant [5 x i8] c"List["
@.string.1165 = private constant [16 x i8] c"kern_list_append"
@.string.1166 = private constant [1 x i8] c"0"
@.string.1167 = private constant [4 x i8] c"Unit"
@.string.1168 = private constant [5 x i8] c"List["
@.string.1169 = private constant [3 x i8] c"pop"
@.string.1170 = private constant [13 x i8] c"kern_list_pop"
@.string.1171 = private constant [5 x i8] c"List["
@.string.1172 = private constant [4 x i8] c"Map["
@.string.1173 = private constant [8 x i8] c"contains"
@.string.1174 = private constant [6 x i8] c"String"
@.string.1175 = private constant [17 x i8] c"kern_map_contains"
@.string.1176 = private constant [4 x i8] c"Bool"
@.string.1177 = private constant [4 x i8] c"Map["
@.string.1178 = private constant [4 x i8] c"keys"
@.string.1179 = private constant [13 x i8] c"kern_map_keys"
@.string.1180 = private constant [12 x i8] c"List[String]"
@.string.1181 = private constant [15 x i8] c" has no method "
@.string.1182 = private constant [15 x i8] c" has no method "
@.string.1183 = private constant [0 x i8] c""
@.string.1184 = private constant [0 x i8] c""
@.string.1185 = private constant [1 x i8] c"."
@.string.1186 = private constant [1 x i8] c"."
@.string.1187 = private constant [7 x i8] c" takes "
@.string.1188 = private constant [10 x i8] c" arguments"
@.string.1189 = private constant [4 x i8] c"Unit"
@.string.1190 = private constant [0 x i8] c""
@.string.1191 = private constant [2 x i8] c" '"
@.string.1192 = private constant [1 x i8] c"'"
@.string.1193 = private constant [1 x i8] c":"
@.string.1194 = private constant [1 x i8] c":"
@.string.1195 = private constant [2 x i8] c": "
@.string.1196 = private constant [8 x i8] c" (found "
@.string.1197 = private constant [1 x i8] c")"
@.string.1198 = private constant [8 x i8] c"operator"
@.string.1199 = private constant [7 x i8] c"keyword"
@.string.1200 = private constant [10 x i8] c"expected '"
@.string.1201 = private constant [1 x i8] c"'"
@.string.1202 = private constant [10 x i8] c"expected '"
@.string.1203 = private constant [1 x i8] c"'"
@.string.1204 = private constant [10 x i8] c"identifier"
@.string.1205 = private constant [15 x i8] c"expected a name"
@.string.1206 = private constant [0 x i8] c""
@.string.1207 = private constant [7 x i8] c"newline"
@.string.1208 = private constant [6 x i8] c"dedent"
@.string.1209 = private constant [3 x i8] c"end"
@.string.1210 = private constant [28 x i8] c"expected the end of the line"
@.string.1211 = private constant [6 x i8] c"indent"
@.string.1212 = private constant [9 x i8] c"expected "
@.string.1213 = private constant [7 x i8] c"newline"
@.string.1214 = private constant [6 x i8] c"dedent"
@.string.1215 = private constant [3 x i8] c"end"
@.string.1216 = private constant [3 x i8] c"end"
@.string.1217 = private constant [1 x i8] c"."
@.string.1218 = private constant [4 x i8] c"from"
@.string.1219 = private constant [6 x i8] c"import"
@.string.1220 = private constant [1 x i8] c","
@.string.1221 = private constant [6 x i8] c"import"
@.string.1222 = private constant [6 x i8] c"struct"
@.string.1223 = private constant [4 x i8] c"enum"
@.string.1224 = private constant [8 x i8] c"external"
@.string.1225 = private constant [8 x i8] c"function"
@.string.1226 = private constant [7 x i8] c"theorem"
@.string.1227 = private constant [1 x i8] c":"
@.string.1228 = private constant [1 x i8] c"="
@.string.1229 = private constant [7 x i8] c"theorem"
@.string.1230 = private constant [1 x i8] c":"
@.string.1231 = private constant [21 x i8] c"an indented statement"
@.string.1232 = private constant [3 x i8] c"for"
@.string.1233 = private constant [3 x i8] c"all"
@.string.1234 = private constant [18 x i8] c"expected 'for all'"
@.string.1235 = private constant [1 x i8] c":"
@.string.1236 = private constant [1 x i8] c","
@.string.1237 = private constant [4 x i8] c"with"
@.string.1238 = private constant [1 x i8] c":"
@.string.1239 = private constant [17 x i8] c"an indented claim"
@.string.1240 = private constant [6 x i8] c"dedent"
@.string.1241 = private constant [41 x i8] c"expected the end of the theorem statement"
@.string.1242 = private constant [5 x i8] c"proof"
@.string.1243 = private constant [1 x i8] c":"
@.string.1244 = private constant [20 x i8] c"indented proof steps"
@.string.1245 = private constant [2 x i8] c"by"
@.string.1246 = private constant [42 x i8] c"expected 'proof by automation' or 'proof:'"
@.string.1247 = private constant [10 x i8] c"automation"
@.string.1248 = private constant [42 x i8] c"expected 'proof by automation' or 'proof:'"
@.string.1249 = private constant [1 x i8] c"="
@.string.1250 = private constant [1 x i8] c"="
@.string.1251 = private constant [1 x i8] c"."
@.string.1252 = private constant [1 x i8] c"["
@.string.1253 = private constant [1 x i8] c","
@.string.1254 = private constant [1 x i8] c"]"
@.string.1255 = private constant [7 x i8] c"mutable"
@.string.1256 = private constant [1 x i8] c":"
@.string.1257 = private constant [1 x i8] c"="
@.string.1258 = private constant [6 x i8] c"struct"
@.string.1259 = private constant [1 x i8] c":"
@.string.1260 = private constant [23 x i8] c"an indented struct body"
@.string.1261 = private constant [8 x i8] c"function"
@.string.1262 = private constant [4 x i8] c"pass"
@.string.1263 = private constant [4 x i8] c"enum"
@.string.1264 = private constant [1 x i8] c":"
@.string.1265 = private constant [21 x i8] c"an indented enum body"
@.string.1266 = private constant [4 x i8] c"case"
@.string.1267 = private constant [1 x i8] c"("
@.string.1268 = private constant [1 x i8] c")"
@.string.1269 = private constant [1 x i8] c","
@.string.1270 = private constant [1 x i8] c")"
@.string.1271 = private constant [1 x i8] c","
@.string.1272 = private constant [8 x i8] c"function"
@.string.1273 = private constant [1 x i8] c"("
@.string.1274 = private constant [1 x i8] c")"
@.string.1275 = private constant [7 x i8] c"mutable"
@.string.1276 = private constant [5 x i8] c"owned"
@.string.1277 = private constant [1 x i8] c":"
@.string.1278 = private constant [1 x i8] c"="
@.string.1279 = private constant [1 x i8] c","
@.string.1280 = private constant [1 x i8] c")"
@.string.1281 = private constant [2 x i8] c"->"
@.string.1282 = private constant [1 x i8] c":"
@.string.1283 = private constant [7 x i8] c"newline"
@.string.1284 = private constant [6 x i8] c"indent"
@.string.1285 = private constant [9 x i8] c"otherwise"
@.string.1286 = private constant [6 x i8] c"return"
@.string.1287 = private constant [7 x i8] c"newline"
@.string.1288 = private constant [5 x i8] c"break"
@.string.1289 = private constant [8 x i8] c"continue"
@.string.1290 = private constant [4 x i8] c"pass"
@.string.1291 = private constant [2 x i8] c"if"
@.string.1292 = private constant [5 x i8] c"while"
@.string.1293 = private constant [1 x i8] c":"
@.string.1294 = private constant [3 x i8] c"for"
@.string.1295 = private constant [2 x i8] c"in"
@.string.1296 = private constant [1 x i8] c":"
@.string.1297 = private constant [5 x i8] c"match"
@.string.1298 = private constant [7 x i8] c"mutable"
@.string.1299 = private constant [1 x i8] c":"
@.string.1300 = private constant [1 x i8] c"="
@.string.1301 = private constant [10 x i8] c"identifier"
@.string.1302 = private constant [8 x i8] c"operator"
@.string.1303 = private constant [1 x i8] c":"
@.string.1304 = private constant [1 x i8] c"="
@.string.1305 = private constant [8 x i8] c"operator"
@.string.1306 = private constant [1 x i8] c"="
@.string.1307 = private constant [2 x i8] c"+="
@.string.1308 = private constant [2 x i8] c"-="
@.string.1309 = private constant [2 x i8] c"*="
@.string.1310 = private constant [2 x i8] c"/="
@.string.1311 = private constant [1 x i8] c"="
@.string.1312 = private constant [15 x i8] c"no case matched"
@.string.1313 = private constant [1 x i8] c":"
@.string.1314 = private constant [14 x i8] c"indented cases"
@.string.1315 = private constant [4 x i8] c"case"
@.string.1316 = private constant [1 x i8] c","
@.string.1317 = private constant [1 x i8] c":"
@.string.1318 = private constant [2 x i8] c"if"
@.string.1319 = private constant [1 x i8] c":"
@.string.1320 = private constant [7 x i8] c"newline"
@.string.1321 = private constant [7 x i8] c"keyword"
@.string.1322 = private constant [4 x i8] c"else"
@.string.1323 = private constant [4 x i8] c"else"
@.string.1324 = private constant [2 x i8] c"if"
@.string.1325 = private constant [1 x i8] c":"
@.string.1326 = private constant [10 x i8] c"identifier"
@.string.1327 = private constant [1 x i8] c"_"
@.string.1328 = private constant [10 x i8] c"identifier"
@.string.1329 = private constant [1 x i8] c"("
@.string.1330 = private constant [1 x i8] c")"
@.string.1331 = private constant [1 x i8] c","
@.string.1332 = private constant [1 x i8] c")"
@.string.1333 = private constant [2 x i8] c"or"
@.string.1334 = private constant [2 x i8] c"or"
@.string.1335 = private constant [3 x i8] c"and"
@.string.1336 = private constant [3 x i8] c"and"
@.string.1337 = private constant [3 x i8] c"not"
@.string.1338 = private constant [3 x i8] c"not"
@.string.1339 = private constant [8 x i8] c"operator"
@.string.1340 = private constant [2 x i8] c"=="
@.string.1341 = private constant [2 x i8] c"!="
@.string.1342 = private constant [1 x i8] c"<"
@.string.1343 = private constant [2 x i8] c"<="
@.string.1344 = private constant [1 x i8] c">"
@.string.1345 = private constant [2 x i8] c">="
@.string.1346 = private constant [7 x i8] c"through"
@.string.1347 = private constant [5 x i8] c"until"
@.string.1348 = private constant [1 x i8] c"+"
@.string.1349 = private constant [1 x i8] c"-"
@.string.1350 = private constant [1 x i8] c"*"
@.string.1351 = private constant [1 x i8] c"/"
@.string.1352 = private constant [1 x i8] c"%"
@.string.1353 = private constant [1 x i8] c"-"
@.string.1354 = private constant [1 x i8] c"-"
@.string.1355 = private constant [1 x i8] c")"
@.string.1356 = private constant [10 x i8] c"identifier"
@.string.1357 = private constant [8 x i8] c"operator"
@.string.1358 = private constant [1 x i8] c":"
@.string.1359 = private constant [7 x i8] c"mutable"
@.string.1360 = private constant [1 x i8] c","
@.string.1361 = private constant [1 x i8] c")"
@.string.1362 = private constant [1 x i8] c"("
@.string.1363 = private constant [1 x i8] c"."
@.string.1364 = private constant [1 x i8] c"["
@.string.1365 = private constant [15 x i8] c"no case matched"
@.string.1366 = private constant [1 x i8] c","
@.string.1367 = private constant [1 x i8] c"]"
@.string.1368 = private constant [1 x i8] c"]"
@.string.1369 = private constant [7 x i8] c"integer"
@.string.1370 = private constant [5 x i8] c"float"
@.string.1371 = private constant [4 x i8] c"text"
@.string.1372 = private constant [10 x i8] c"identifier"
@.string.1373 = private constant [8 x i8] c"gradient"
@.string.1374 = private constant [10 x i8] c"identifier"
@.string.1375 = private constant [2 x i8] c"of"
@.string.1376 = private constant [4 x i8] c"with"
@.string.1377 = private constant [7 x i8] c"respect"
@.string.1378 = private constant [26 x i8] c"expected 'with respect to'"
@.string.1379 = private constant [2 x i8] c"to"
@.string.1380 = private constant [26 x i8] c"expected 'with respect to'"
@.string.1381 = private constant [10 x i8] c"identifier"
@.string.1382 = private constant [7 x i8] c"keyword"
@.string.1383 = private constant [4 x i8] c"true"
@.string.1384 = private constant [7 x i8] c"keyword"
@.string.1385 = private constant [5 x i8] c"false"
@.string.1386 = private constant [8 x i8] c"operator"
@.string.1387 = private constant [1 x i8] c"("
@.string.1388 = private constant [1 x i8] c")"
@.string.1389 = private constant [22 x i8] c"expected an expression"
@.string.1390 = private constant [1 x i8] c":"
@.string.1391 = private constant [1 x i8] c":"
@.string.1392 = private constant [2 x i8] c": "
@.string.1393 = private constant [0 x i8] c""
@.string.1394 = private constant [0 x i8] c""
@.string.1395 = private constant [8 x i8] c"operator"
@.string.1396 = private constant [1 x i8] c":"
@.string.1397 = private constant [36 x i8] c"tabs are not allowed for indentation"
@.string.1398 = private constant [7 x i8] c"newline"
@.string.1399 = private constant [0 x i8] c""
@.string.1400 = private constant [6 x i8] c"indent"
@.string.1401 = private constant [7 x i8] c"newline"
@.string.1402 = private constant [6 x i8] c"indent"
@.string.1403 = private constant [6 x i8] c"dedent"
@.string.1404 = private constant [7 x i8] c"newline"
@.string.1405 = private constant [0 x i8] c""
@.string.1406 = private constant [6 x i8] c"dedent"
@.string.1407 = private constant [46 x i8] c"indentation does not match any enclosing block"
@.string.1408 = private constant [19 x i8] c"unterminated string"
@.string.1409 = private constant [1 x i8] c"\5C"
@.string.1410 = private constant [1 x i8] c"\22"
@.string.1411 = private constant [14 x i8] c"unknown escape"
@.string.1412 = private constant [4 x i8] c"text"
@.string.1413 = private constant [0 x i8] c""
@.string.1414 = private constant [1 x i8] c"."
@.string.1415 = private constant [1 x i8] c"e"
@.string.1416 = private constant [0 x i8] c""
@.string.1417 = private constant [5 x i8] c"float"
@.string.1418 = private constant [0 x i8] c""
@.string.1419 = private constant [7 x i8] c"integer"
@.string.1420 = private constant [0 x i8] c""
@.string.1421 = private constant [10 x i8] c"identifier"
@.string.1422 = private constant [7 x i8] c"keyword"
@.string.1423 = private constant [1 x i8] c"("
@.string.1424 = private constant [1 x i8] c"["
@.string.1425 = private constant [1 x i8] c")"
@.string.1426 = private constant [1 x i8] c"]"
@.string.1427 = private constant [8 x i8] c"operator"
@.string.1428 = private constant [22 x i8] c"unexpected character '"
@.string.1429 = private constant [1 x i8] c"'"
@.string.1430 = private constant [7 x i8] c"newline"
@.string.1431 = private constant [6 x i8] c"dedent"
@.string.1432 = private constant [7 x i8] c"newline"
@.string.1433 = private constant [0 x i8] c""
@.string.1434 = private constant [6 x i8] c"dedent"
@.string.1435 = private constant [3 x i8] c"end"

define internal void @kern_initialise() {
entry:

  %t1 = call i64 @kern_string_literal(ptr @.string.0, i64 24)
  store i64 %t1, ptr @"constant.lean_toolchain"
  %t2 = call i64 @kern_list_new()
  %t3 = call i64 @kern_string_literal(ptr @.string.1, i64 13)
  %t4 = call i64 @kern_string_literal(ptr @.string.2, i64 3)
  %t5 = call i64 @kern_allocate(i64 24)
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64 }, ptr %t6, i32 0, i32 0
  store i64 %t3, ptr %t7
  %t8 = getelementptr { i64, i64, i64 }, ptr %t6, i32 0, i32 1
  store i64 %t4, ptr %t8
  %t9 = getelementptr { i64, i64, i64 }, ptr %t6, i32 0, i32 2
  store i64 1, ptr %t9
  call void @kern_list_append(i64 %t2, i64 %t5)
  %t10 = call i64 @kern_string_literal(ptr @.string.3, i64 10)
  %t11 = call i64 @kern_string_literal(ptr @.string.4, i64 3)
  %t12 = call i64 @kern_allocate(i64 24)
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr { i64, i64, i64 }, ptr %t13, i32 0, i32 0
  store i64 %t10, ptr %t14
  %t15 = getelementptr { i64, i64, i64 }, ptr %t13, i32 0, i32 1
  store i64 %t11, ptr %t15
  %t16 = getelementptr { i64, i64, i64 }, ptr %t13, i32 0, i32 2
  store i64 0, ptr %t16
  call void @kern_list_append(i64 %t2, i64 %t12)
  %t17 = call i64 @kern_string_literal(ptr @.string.5, i64 19)
  %t18 = call i64 @kern_string_literal(ptr @.string.6, i64 8)
  %t19 = call i64 @kern_allocate(i64 24)
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64 }, ptr %t20, i32 0, i32 0
  store i64 %t17, ptr %t21
  %t22 = getelementptr { i64, i64, i64 }, ptr %t20, i32 0, i32 1
  store i64 %t18, ptr %t22
  %t23 = getelementptr { i64, i64, i64 }, ptr %t20, i32 0, i32 2
  store i64 1, ptr %t23
  call void @kern_list_append(i64 %t2, i64 %t19)
  %t24 = call i64 @kern_string_literal(ptr @.string.7, i64 18)
  %t25 = call i64 @kern_string_literal(ptr @.string.8, i64 8)
  %t26 = call i64 @kern_allocate(i64 24)
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64, i64 }, ptr %t27, i32 0, i32 0
  store i64 %t24, ptr %t28
  %t29 = getelementptr { i64, i64, i64 }, ptr %t27, i32 0, i32 1
  store i64 %t25, ptr %t29
  %t30 = getelementptr { i64, i64, i64 }, ptr %t27, i32 0, i32 2
  store i64 1, ptr %t30
  call void @kern_list_append(i64 %t2, i64 %t26)
  %t31 = call i64 @kern_string_literal(ptr @.string.9, i64 19)
  %t32 = call i64 @kern_string_literal(ptr @.string.10, i64 8)
  %t33 = call i64 @kern_allocate(i64 24)
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr { i64, i64, i64 }, ptr %t34, i32 0, i32 0
  store i64 %t31, ptr %t35
  %t36 = getelementptr { i64, i64, i64 }, ptr %t34, i32 0, i32 1
  store i64 %t32, ptr %t36
  %t37 = getelementptr { i64, i64, i64 }, ptr %t34, i32 0, i32 2
  store i64 1, ptr %t37
  call void @kern_list_append(i64 %t2, i64 %t33)
  %t38 = call i64 @kern_string_literal(ptr @.string.11, i64 18)
  %t39 = call i64 @kern_string_literal(ptr @.string.12, i64 3)
  %t40 = call i64 @kern_allocate(i64 24)
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64, i64 }, ptr %t41, i32 0, i32 0
  store i64 %t38, ptr %t42
  %t43 = getelementptr { i64, i64, i64 }, ptr %t41, i32 0, i32 1
  store i64 %t39, ptr %t43
  %t44 = getelementptr { i64, i64, i64 }, ptr %t41, i32 0, i32 2
  store i64 1, ptr %t44
  call void @kern_list_append(i64 %t2, i64 %t40)
  %t45 = call i64 @kern_string_literal(ptr @.string.13, i64 16)
  %t46 = call i64 @kern_string_literal(ptr @.string.14, i64 8)
  %t47 = call i64 @kern_allocate(i64 24)
  %t48 = inttoptr i64 %t47 to ptr
  %t49 = getelementptr { i64, i64, i64 }, ptr %t48, i32 0, i32 0
  store i64 %t45, ptr %t49
  %t50 = getelementptr { i64, i64, i64 }, ptr %t48, i32 0, i32 1
  store i64 %t46, ptr %t50
  %t51 = getelementptr { i64, i64, i64 }, ptr %t48, i32 0, i32 2
  store i64 1, ptr %t51
  call void @kern_list_append(i64 %t2, i64 %t47)
  %t52 = call i64 @kern_string_literal(ptr @.string.15, i64 17)
  %t53 = call i64 @kern_string_literal(ptr @.string.16, i64 13)
  %t54 = call i64 @kern_allocate(i64 24)
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr { i64, i64, i64 }, ptr %t55, i32 0, i32 0
  store i64 %t52, ptr %t56
  %t57 = getelementptr { i64, i64, i64 }, ptr %t55, i32 0, i32 1
  store i64 %t53, ptr %t57
  %t58 = getelementptr { i64, i64, i64 }, ptr %t55, i32 0, i32 2
  store i64 1, ptr %t58
  call void @kern_list_append(i64 %t2, i64 %t54)
  %t59 = call i64 @kern_string_literal(ptr @.string.17, i64 20)
  %t60 = call i64 @kern_string_literal(ptr @.string.18, i64 3)
  %t61 = call i64 @kern_allocate(i64 24)
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr { i64, i64, i64 }, ptr %t62, i32 0, i32 0
  store i64 %t59, ptr %t63
  %t64 = getelementptr { i64, i64, i64 }, ptr %t62, i32 0, i32 1
  store i64 %t60, ptr %t64
  %t65 = getelementptr { i64, i64, i64 }, ptr %t62, i32 0, i32 2
  store i64 1, ptr %t65
  call void @kern_list_append(i64 %t2, i64 %t61)
  %t66 = call i64 @kern_string_literal(ptr @.string.19, i64 22)
  %t67 = call i64 @kern_string_literal(ptr @.string.20, i64 3)
  %t68 = call i64 @kern_allocate(i64 24)
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64, i64 }, ptr %t69, i32 0, i32 0
  store i64 %t66, ptr %t70
  %t71 = getelementptr { i64, i64, i64 }, ptr %t69, i32 0, i32 1
  store i64 %t67, ptr %t71
  %t72 = getelementptr { i64, i64, i64 }, ptr %t69, i32 0, i32 2
  store i64 1, ptr %t72
  call void @kern_list_append(i64 %t2, i64 %t68)
  %t73 = call i64 @kern_string_literal(ptr @.string.21, i64 21)
  %t74 = call i64 @kern_string_literal(ptr @.string.22, i64 3)
  %t75 = call i64 @kern_allocate(i64 24)
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr { i64, i64, i64 }, ptr %t76, i32 0, i32 0
  store i64 %t73, ptr %t77
  %t78 = getelementptr { i64, i64, i64 }, ptr %t76, i32 0, i32 1
  store i64 %t74, ptr %t78
  %t79 = getelementptr { i64, i64, i64 }, ptr %t76, i32 0, i32 2
  store i64 1, ptr %t79
  call void @kern_list_append(i64 %t2, i64 %t75)
  %t80 = call i64 @kern_string_literal(ptr @.string.23, i64 14)
  %t81 = call i64 @kern_string_literal(ptr @.string.24, i64 3)
  %t82 = call i64 @kern_allocate(i64 24)
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = getelementptr { i64, i64, i64 }, ptr %t83, i32 0, i32 0
  store i64 %t80, ptr %t84
  %t85 = getelementptr { i64, i64, i64 }, ptr %t83, i32 0, i32 1
  store i64 %t81, ptr %t85
  %t86 = getelementptr { i64, i64, i64 }, ptr %t83, i32 0, i32 2
  store i64 1, ptr %t86
  call void @kern_list_append(i64 %t2, i64 %t82)
  %t87 = call i64 @kern_string_literal(ptr @.string.25, i64 16)
  %t88 = call i64 @kern_string_literal(ptr @.string.26, i64 8)
  %t89 = call i64 @kern_allocate(i64 24)
  %t90 = inttoptr i64 %t89 to ptr
  %t91 = getelementptr { i64, i64, i64 }, ptr %t90, i32 0, i32 0
  store i64 %t87, ptr %t91
  %t92 = getelementptr { i64, i64, i64 }, ptr %t90, i32 0, i32 1
  store i64 %t88, ptr %t92
  %t93 = getelementptr { i64, i64, i64 }, ptr %t90, i32 0, i32 2
  store i64 1, ptr %t93
  call void @kern_list_append(i64 %t2, i64 %t89)
  %t94 = call i64 @kern_string_literal(ptr @.string.27, i64 16)
  %t95 = call i64 @kern_string_literal(ptr @.string.28, i64 3)
  %t96 = call i64 @kern_allocate(i64 24)
  %t97 = inttoptr i64 %t96 to ptr
  %t98 = getelementptr { i64, i64, i64 }, ptr %t97, i32 0, i32 0
  store i64 %t94, ptr %t98
  %t99 = getelementptr { i64, i64, i64 }, ptr %t97, i32 0, i32 1
  store i64 %t95, ptr %t99
  %t100 = getelementptr { i64, i64, i64 }, ptr %t97, i32 0, i32 2
  store i64 1, ptr %t100
  call void @kern_list_append(i64 %t2, i64 %t96)
  %t101 = call i64 @kern_string_literal(ptr @.string.29, i64 10)
  %t102 = call i64 @kern_string_literal(ptr @.string.30, i64 3)
  %t103 = call i64 @kern_allocate(i64 24)
  %t104 = inttoptr i64 %t103 to ptr
  %t105 = getelementptr { i64, i64, i64 }, ptr %t104, i32 0, i32 0
  store i64 %t101, ptr %t105
  %t106 = getelementptr { i64, i64, i64 }, ptr %t104, i32 0, i32 1
  store i64 %t102, ptr %t106
  %t107 = getelementptr { i64, i64, i64 }, ptr %t104, i32 0, i32 2
  store i64 0, ptr %t107
  call void @kern_list_append(i64 %t2, i64 %t103)
  %t108 = call i64 @kern_string_literal(ptr @.string.31, i64 16)
  %t109 = call i64 @kern_string_literal(ptr @.string.32, i64 3)
  %t110 = call i64 @kern_allocate(i64 24)
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr { i64, i64, i64 }, ptr %t111, i32 0, i32 0
  store i64 %t108, ptr %t112
  %t113 = getelementptr { i64, i64, i64 }, ptr %t111, i32 0, i32 1
  store i64 %t109, ptr %t113
  %t114 = getelementptr { i64, i64, i64 }, ptr %t111, i32 0, i32 2
  store i64 0, ptr %t114
  call void @kern_list_append(i64 %t2, i64 %t110)
  %t115 = call i64 @kern_string_literal(ptr @.string.33, i64 13)
  %t116 = call i64 @kern_string_literal(ptr @.string.34, i64 0)
  %t117 = call i64 @kern_allocate(i64 24)
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = getelementptr { i64, i64, i64 }, ptr %t118, i32 0, i32 0
  store i64 %t115, ptr %t119
  %t120 = getelementptr { i64, i64, i64 }, ptr %t118, i32 0, i32 1
  store i64 %t116, ptr %t120
  %t121 = getelementptr { i64, i64, i64 }, ptr %t118, i32 0, i32 2
  store i64 1, ptr %t121
  call void @kern_list_append(i64 %t2, i64 %t117)
  %t122 = call i64 @kern_string_literal(ptr @.string.35, i64 16)
  %t123 = call i64 @kern_string_literal(ptr @.string.36, i64 8)
  %t124 = call i64 @kern_allocate(i64 24)
  %t125 = inttoptr i64 %t124 to ptr
  %t126 = getelementptr { i64, i64, i64 }, ptr %t125, i32 0, i32 0
  store i64 %t122, ptr %t126
  %t127 = getelementptr { i64, i64, i64 }, ptr %t125, i32 0, i32 1
  store i64 %t123, ptr %t127
  %t128 = getelementptr { i64, i64, i64 }, ptr %t125, i32 0, i32 2
  store i64 0, ptr %t128
  call void @kern_list_append(i64 %t2, i64 %t124)
  %t129 = call i64 @kern_string_literal(ptr @.string.37, i64 16)
  %t130 = call i64 @kern_string_literal(ptr @.string.38, i64 3)
  %t131 = call i64 @kern_allocate(i64 24)
  %t132 = inttoptr i64 %t131 to ptr
  %t133 = getelementptr { i64, i64, i64 }, ptr %t132, i32 0, i32 0
  store i64 %t129, ptr %t133
  %t134 = getelementptr { i64, i64, i64 }, ptr %t132, i32 0, i32 1
  store i64 %t130, ptr %t134
  %t135 = getelementptr { i64, i64, i64 }, ptr %t132, i32 0, i32 2
  store i64 1, ptr %t135
  call void @kern_list_append(i64 %t2, i64 %t131)
  %t136 = call i64 @kern_string_literal(ptr @.string.39, i64 13)
  %t137 = call i64 @kern_string_literal(ptr @.string.40, i64 8)
  %t138 = call i64 @kern_allocate(i64 24)
  %t139 = inttoptr i64 %t138 to ptr
  %t140 = getelementptr { i64, i64, i64 }, ptr %t139, i32 0, i32 0
  store i64 %t136, ptr %t140
  %t141 = getelementptr { i64, i64, i64 }, ptr %t139, i32 0, i32 1
  store i64 %t137, ptr %t141
  %t142 = getelementptr { i64, i64, i64 }, ptr %t139, i32 0, i32 2
  store i64 1, ptr %t142
  call void @kern_list_append(i64 %t2, i64 %t138)
  %t143 = call i64 @kern_string_literal(ptr @.string.41, i64 13)
  %t144 = call i64 @kern_string_literal(ptr @.string.42, i64 13)
  %t145 = call i64 @kern_allocate(i64 24)
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr { i64, i64, i64 }, ptr %t146, i32 0, i32 0
  store i64 %t143, ptr %t147
  %t148 = getelementptr { i64, i64, i64 }, ptr %t146, i32 0, i32 1
  store i64 %t144, ptr %t148
  %t149 = getelementptr { i64, i64, i64 }, ptr %t146, i32 0, i32 2
  store i64 0, ptr %t149
  call void @kern_list_append(i64 %t2, i64 %t145)
  %t150 = call i64 @kern_string_literal(ptr @.string.43, i64 13)
  %t151 = call i64 @kern_string_literal(ptr @.string.44, i64 3)
  %t152 = call i64 @kern_allocate(i64 24)
  %t153 = inttoptr i64 %t152 to ptr
  %t154 = getelementptr { i64, i64, i64 }, ptr %t153, i32 0, i32 0
  store i64 %t150, ptr %t154
  %t155 = getelementptr { i64, i64, i64 }, ptr %t153, i32 0, i32 1
  store i64 %t151, ptr %t155
  %t156 = getelementptr { i64, i64, i64 }, ptr %t153, i32 0, i32 2
  store i64 1, ptr %t156
  call void @kern_list_append(i64 %t2, i64 %t152)
  %t157 = call i64 @kern_string_literal(ptr @.string.45, i64 12)
  %t158 = call i64 @kern_string_literal(ptr @.string.46, i64 0)
  %t159 = call i64 @kern_allocate(i64 24)
  %t160 = inttoptr i64 %t159 to ptr
  %t161 = getelementptr { i64, i64, i64 }, ptr %t160, i32 0, i32 0
  store i64 %t157, ptr %t161
  %t162 = getelementptr { i64, i64, i64 }, ptr %t160, i32 0, i32 1
  store i64 %t158, ptr %t162
  %t163 = getelementptr { i64, i64, i64 }, ptr %t160, i32 0, i32 2
  store i64 1, ptr %t163
  call void @kern_list_append(i64 %t2, i64 %t159)
  %t164 = call i64 @kern_string_literal(ptr @.string.47, i64 12)
  %t165 = call i64 @kern_string_literal(ptr @.string.48, i64 13)
  %t166 = call i64 @kern_allocate(i64 24)
  %t167 = inttoptr i64 %t166 to ptr
  %t168 = getelementptr { i64, i64, i64 }, ptr %t167, i32 0, i32 0
  store i64 %t164, ptr %t168
  %t169 = getelementptr { i64, i64, i64 }, ptr %t167, i32 0, i32 1
  store i64 %t165, ptr %t169
  %t170 = getelementptr { i64, i64, i64 }, ptr %t167, i32 0, i32 2
  store i64 0, ptr %t170
  call void @kern_list_append(i64 %t2, i64 %t166)
  %t171 = call i64 @kern_string_literal(ptr @.string.49, i64 17)
  %t172 = call i64 @kern_string_literal(ptr @.string.50, i64 8)
  %t173 = call i64 @kern_allocate(i64 24)
  %t174 = inttoptr i64 %t173 to ptr
  %t175 = getelementptr { i64, i64, i64 }, ptr %t174, i32 0, i32 0
  store i64 %t171, ptr %t175
  %t176 = getelementptr { i64, i64, i64 }, ptr %t174, i32 0, i32 1
  store i64 %t172, ptr %t176
  %t177 = getelementptr { i64, i64, i64 }, ptr %t174, i32 0, i32 2
  store i64 1, ptr %t177
  call void @kern_list_append(i64 %t2, i64 %t173)
  %t178 = call i64 @kern_string_literal(ptr @.string.51, i64 12)
  %t179 = call i64 @kern_string_literal(ptr @.string.52, i64 8)
  %t180 = call i64 @kern_allocate(i64 24)
  %t181 = inttoptr i64 %t180 to ptr
  %t182 = getelementptr { i64, i64, i64 }, ptr %t181, i32 0, i32 0
  store i64 %t178, ptr %t182
  %t183 = getelementptr { i64, i64, i64 }, ptr %t181, i32 0, i32 1
  store i64 %t179, ptr %t183
  %t184 = getelementptr { i64, i64, i64 }, ptr %t181, i32 0, i32 2
  store i64 1, ptr %t184
  call void @kern_list_append(i64 %t2, i64 %t180)
  %t185 = call i64 @kern_string_literal(ptr @.string.53, i64 13)
  %t186 = call i64 @kern_string_literal(ptr @.string.54, i64 3)
  %t187 = call i64 @kern_allocate(i64 24)
  %t188 = inttoptr i64 %t187 to ptr
  %t189 = getelementptr { i64, i64, i64 }, ptr %t188, i32 0, i32 0
  store i64 %t185, ptr %t189
  %t190 = getelementptr { i64, i64, i64 }, ptr %t188, i32 0, i32 1
  store i64 %t186, ptr %t190
  %t191 = getelementptr { i64, i64, i64 }, ptr %t188, i32 0, i32 2
  store i64 1, ptr %t191
  call void @kern_list_append(i64 %t2, i64 %t187)
  %t192 = call i64 @kern_string_literal(ptr @.string.55, i64 14)
  %t193 = call i64 @kern_string_literal(ptr @.string.56, i64 3)
  %t194 = call i64 @kern_allocate(i64 24)
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr { i64, i64, i64 }, ptr %t195, i32 0, i32 0
  store i64 %t192, ptr %t196
  %t197 = getelementptr { i64, i64, i64 }, ptr %t195, i32 0, i32 1
  store i64 %t193, ptr %t197
  %t198 = getelementptr { i64, i64, i64 }, ptr %t195, i32 0, i32 2
  store i64 1, ptr %t198
  call void @kern_list_append(i64 %t2, i64 %t194)
  %t199 = call i64 @kern_string_literal(ptr @.string.57, i64 14)
  %t200 = call i64 @kern_string_literal(ptr @.string.58, i64 3)
  %t201 = call i64 @kern_allocate(i64 24)
  %t202 = inttoptr i64 %t201 to ptr
  %t203 = getelementptr { i64, i64, i64 }, ptr %t202, i32 0, i32 0
  store i64 %t199, ptr %t203
  %t204 = getelementptr { i64, i64, i64 }, ptr %t202, i32 0, i32 1
  store i64 %t200, ptr %t204
  %t205 = getelementptr { i64, i64, i64 }, ptr %t202, i32 0, i32 2
  store i64 1, ptr %t205
  call void @kern_list_append(i64 %t2, i64 %t201)
  %t206 = call i64 @kern_string_literal(ptr @.string.59, i64 15)
  %t207 = call i64 @kern_string_literal(ptr @.string.60, i64 8)
  %t208 = call i64 @kern_allocate(i64 24)
  %t209 = inttoptr i64 %t208 to ptr
  %t210 = getelementptr { i64, i64, i64 }, ptr %t209, i32 0, i32 0
  store i64 %t206, ptr %t210
  %t211 = getelementptr { i64, i64, i64 }, ptr %t209, i32 0, i32 1
  store i64 %t207, ptr %t211
  %t212 = getelementptr { i64, i64, i64 }, ptr %t209, i32 0, i32 2
  store i64 1, ptr %t212
  call void @kern_list_append(i64 %t2, i64 %t208)
  %t213 = call i64 @kern_string_literal(ptr @.string.61, i64 8)
  %t214 = call i64 @kern_string_literal(ptr @.string.62, i64 3)
  %t215 = call i64 @kern_allocate(i64 24)
  %t216 = inttoptr i64 %t215 to ptr
  %t217 = getelementptr { i64, i64, i64 }, ptr %t216, i32 0, i32 0
  store i64 %t213, ptr %t217
  %t218 = getelementptr { i64, i64, i64 }, ptr %t216, i32 0, i32 1
  store i64 %t214, ptr %t218
  %t219 = getelementptr { i64, i64, i64 }, ptr %t216, i32 0, i32 2
  store i64 1, ptr %t219
  call void @kern_list_append(i64 %t2, i64 %t215)
  %t220 = call i64 @kern_string_literal(ptr @.string.63, i64 9)
  %t221 = call i64 @kern_string_literal(ptr @.string.64, i64 3)
  %t222 = call i64 @kern_allocate(i64 24)
  %t223 = inttoptr i64 %t222 to ptr
  %t224 = getelementptr { i64, i64, i64 }, ptr %t223, i32 0, i32 0
  store i64 %t220, ptr %t224
  %t225 = getelementptr { i64, i64, i64 }, ptr %t223, i32 0, i32 1
  store i64 %t221, ptr %t225
  %t226 = getelementptr { i64, i64, i64 }, ptr %t223, i32 0, i32 2
  store i64 0, ptr %t226
  call void @kern_list_append(i64 %t2, i64 %t222)
  %t227 = call i64 @kern_string_literal(ptr @.string.65, i64 19)
  %t228 = call i64 @kern_string_literal(ptr @.string.66, i64 3)
  %t229 = call i64 @kern_allocate(i64 24)
  %t230 = inttoptr i64 %t229 to ptr
  %t231 = getelementptr { i64, i64, i64 }, ptr %t230, i32 0, i32 0
  store i64 %t227, ptr %t231
  %t232 = getelementptr { i64, i64, i64 }, ptr %t230, i32 0, i32 1
  store i64 %t228, ptr %t232
  %t233 = getelementptr { i64, i64, i64 }, ptr %t230, i32 0, i32 2
  store i64 1, ptr %t233
  call void @kern_list_append(i64 %t2, i64 %t229)
  %t234 = call i64 @kern_string_literal(ptr @.string.67, i64 19)
  %t235 = call i64 @kern_string_literal(ptr @.string.68, i64 3)
  %t236 = call i64 @kern_allocate(i64 24)
  %t237 = inttoptr i64 %t236 to ptr
  %t238 = getelementptr { i64, i64, i64 }, ptr %t237, i32 0, i32 0
  store i64 %t234, ptr %t238
  %t239 = getelementptr { i64, i64, i64 }, ptr %t237, i32 0, i32 1
  store i64 %t235, ptr %t239
  %t240 = getelementptr { i64, i64, i64 }, ptr %t237, i32 0, i32 2
  store i64 1, ptr %t240
  call void @kern_list_append(i64 %t2, i64 %t236)
  store i64 %t2, ptr @"constant.runtime_functions"
  %t241 = call i64 @kern_list_new()
  %t242 = call i64 @kern_string_literal(ptr @.string.69, i64 5)
  %t243 = call i64 @kern_list_new()
  %t244 = call i64 @kern_string_literal(ptr @.string.70, i64 6)
  call void @kern_list_append(i64 %t243, i64 %t244)
  %t245 = call i64 @kern_string_literal(ptr @.string.71, i64 4)
  %t246 = call i64 @kern_string_literal(ptr @.string.72, i64 10)
  %t247 = call i64 @kern_allocate(i64 32)
  %t248 = inttoptr i64 %t247 to ptr
  %t249 = getelementptr { i64, i64, i64, i64 }, ptr %t248, i32 0, i32 0
  store i64 %t242, ptr %t249
  %t250 = getelementptr { i64, i64, i64, i64 }, ptr %t248, i32 0, i32 1
  store i64 %t243, ptr %t250
  %t251 = getelementptr { i64, i64, i64, i64 }, ptr %t248, i32 0, i32 2
  store i64 %t245, ptr %t251
  %t252 = getelementptr { i64, i64, i64, i64 }, ptr %t248, i32 0, i32 3
  store i64 %t246, ptr %t252
  call void @kern_list_append(i64 %t241, i64 %t247)
  %t253 = call i64 @kern_string_literal(ptr @.string.73, i64 11)
  %t254 = call i64 @kern_list_new()
  %t255 = call i64 @kern_string_literal(ptr @.string.74, i64 6)
  call void @kern_list_append(i64 %t254, i64 %t255)
  %t256 = call i64 @kern_string_literal(ptr @.string.75, i64 4)
  %t257 = call i64 @kern_string_literal(ptr @.string.76, i64 16)
  %t258 = call i64 @kern_allocate(i64 32)
  %t259 = inttoptr i64 %t258 to ptr
  %t260 = getelementptr { i64, i64, i64, i64 }, ptr %t259, i32 0, i32 0
  store i64 %t253, ptr %t260
  %t261 = getelementptr { i64, i64, i64, i64 }, ptr %t259, i32 0, i32 1
  store i64 %t254, ptr %t261
  %t262 = getelementptr { i64, i64, i64, i64 }, ptr %t259, i32 0, i32 2
  store i64 %t256, ptr %t262
  %t263 = getelementptr { i64, i64, i64, i64 }, ptr %t259, i32 0, i32 3
  store i64 %t257, ptr %t263
  call void @kern_list_append(i64 %t241, i64 %t258)
  %t264 = call i64 @kern_string_literal(ptr @.string.77, i64 9)
  %t265 = call i64 @kern_list_new()
  %t266 = call i64 @kern_string_literal(ptr @.string.78, i64 3)
  call void @kern_list_append(i64 %t265, i64 %t266)
  %t267 = call i64 @kern_string_literal(ptr @.string.79, i64 6)
  %t268 = call i64 @kern_string_literal(ptr @.string.80, i64 14)
  %t269 = call i64 @kern_allocate(i64 32)
  %t270 = inttoptr i64 %t269 to ptr
  %t271 = getelementptr { i64, i64, i64, i64 }, ptr %t270, i32 0, i32 0
  store i64 %t264, ptr %t271
  %t272 = getelementptr { i64, i64, i64, i64 }, ptr %t270, i32 0, i32 1
  store i64 %t265, ptr %t272
  %t273 = getelementptr { i64, i64, i64, i64 }, ptr %t270, i32 0, i32 2
  store i64 %t267, ptr %t273
  %t274 = getelementptr { i64, i64, i64, i64 }, ptr %t270, i32 0, i32 3
  store i64 %t268, ptr %t274
  call void @kern_list_append(i64 %t241, i64 %t269)
  %t275 = call i64 @kern_string_literal(ptr @.string.81, i64 10)
  %t276 = call i64 @kern_list_new()
  %t277 = call i64 @kern_string_literal(ptr @.string.82, i64 6)
  call void @kern_list_append(i64 %t276, i64 %t277)
  %t278 = call i64 @kern_string_literal(ptr @.string.83, i64 6)
  call void @kern_list_append(i64 %t276, i64 %t278)
  %t279 = call i64 @kern_string_literal(ptr @.string.84, i64 4)
  %t280 = call i64 @kern_string_literal(ptr @.string.85, i64 15)
  %t281 = call i64 @kern_allocate(i64 32)
  %t282 = inttoptr i64 %t281 to ptr
  %t283 = getelementptr { i64, i64, i64, i64 }, ptr %t282, i32 0, i32 0
  store i64 %t275, ptr %t283
  %t284 = getelementptr { i64, i64, i64, i64 }, ptr %t282, i32 0, i32 1
  store i64 %t276, ptr %t284
  %t285 = getelementptr { i64, i64, i64, i64 }, ptr %t282, i32 0, i32 2
  store i64 %t279, ptr %t285
  %t286 = getelementptr { i64, i64, i64, i64 }, ptr %t282, i32 0, i32 3
  store i64 %t280, ptr %t286
  call void @kern_list_append(i64 %t241, i64 %t281)
  %t287 = call i64 @kern_string_literal(ptr @.string.86, i64 3)
  %t288 = call i64 @kern_list_new()
  %t289 = call i64 @kern_string_literal(ptr @.string.87, i64 6)
  call void @kern_list_append(i64 %t288, i64 %t289)
  %t290 = call i64 @kern_string_literal(ptr @.string.88, i64 3)
  %t291 = call i64 @kern_string_literal(ptr @.string.89, i64 8)
  %t292 = call i64 @kern_allocate(i64 32)
  %t293 = inttoptr i64 %t292 to ptr
  %t294 = getelementptr { i64, i64, i64, i64 }, ptr %t293, i32 0, i32 0
  store i64 %t287, ptr %t294
  %t295 = getelementptr { i64, i64, i64, i64 }, ptr %t293, i32 0, i32 1
  store i64 %t288, ptr %t295
  %t296 = getelementptr { i64, i64, i64, i64 }, ptr %t293, i32 0, i32 2
  store i64 %t290, ptr %t296
  %t297 = getelementptr { i64, i64, i64, i64 }, ptr %t293, i32 0, i32 3
  store i64 %t291, ptr %t297
  call void @kern_list_append(i64 %t241, i64 %t292)
  %t298 = call i64 @kern_string_literal(ptr @.string.90, i64 4)
  %t299 = call i64 @kern_list_new()
  %t300 = call i64 @kern_string_literal(ptr @.string.91, i64 3)
  call void @kern_list_append(i64 %t299, i64 %t300)
  %t301 = call i64 @kern_string_literal(ptr @.string.92, i64 4)
  %t302 = call i64 @kern_string_literal(ptr @.string.93, i64 9)
  %t303 = call i64 @kern_allocate(i64 32)
  %t304 = inttoptr i64 %t303 to ptr
  %t305 = getelementptr { i64, i64, i64, i64 }, ptr %t304, i32 0, i32 0
  store i64 %t298, ptr %t305
  %t306 = getelementptr { i64, i64, i64, i64 }, ptr %t304, i32 0, i32 1
  store i64 %t299, ptr %t306
  %t307 = getelementptr { i64, i64, i64, i64 }, ptr %t304, i32 0, i32 2
  store i64 %t301, ptr %t307
  %t308 = getelementptr { i64, i64, i64, i64 }, ptr %t304, i32 0, i32 3
  store i64 %t302, ptr %t308
  call void @kern_list_append(i64 %t241, i64 %t303)
  %t309 = call i64 @kern_string_literal(ptr @.string.94, i64 5)
  %t310 = call i64 @kern_list_new()
  %t311 = call i64 @kern_string_literal(ptr @.string.95, i64 6)
  call void @kern_list_append(i64 %t310, i64 %t311)
  %t312 = call i64 @kern_string_literal(ptr @.string.96, i64 4)
  %t313 = call i64 @kern_string_literal(ptr @.string.97, i64 10)
  %t314 = call i64 @kern_allocate(i64 32)
  %t315 = inttoptr i64 %t314 to ptr
  %t316 = getelementptr { i64, i64, i64, i64 }, ptr %t315, i32 0, i32 0
  store i64 %t309, ptr %t316
  %t317 = getelementptr { i64, i64, i64, i64 }, ptr %t315, i32 0, i32 1
  store i64 %t310, ptr %t317
  %t318 = getelementptr { i64, i64, i64, i64 }, ptr %t315, i32 0, i32 2
  store i64 %t312, ptr %t318
  %t319 = getelementptr { i64, i64, i64, i64 }, ptr %t315, i32 0, i32 3
  store i64 %t313, ptr %t319
  call void @kern_list_append(i64 %t241, i64 %t314)
  %t320 = call i64 @kern_string_literal(ptr @.string.98, i64 4)
  %t321 = call i64 @kern_list_new()
  %t322 = call i64 @kern_string_literal(ptr @.string.99, i64 12)
  call void @kern_list_append(i64 %t321, i64 %t322)
  %t323 = call i64 @kern_string_literal(ptr @.string.100, i64 6)
  call void @kern_list_append(i64 %t321, i64 %t323)
  %t324 = call i64 @kern_string_literal(ptr @.string.101, i64 6)
  %t325 = call i64 @kern_string_literal(ptr @.string.102, i64 16)
  %t326 = call i64 @kern_allocate(i64 32)
  %t327 = inttoptr i64 %t326 to ptr
  %t328 = getelementptr { i64, i64, i64, i64 }, ptr %t327, i32 0, i32 0
  store i64 %t320, ptr %t328
  %t329 = getelementptr { i64, i64, i64, i64 }, ptr %t327, i32 0, i32 1
  store i64 %t321, ptr %t329
  %t330 = getelementptr { i64, i64, i64, i64 }, ptr %t327, i32 0, i32 2
  store i64 %t324, ptr %t330
  %t331 = getelementptr { i64, i64, i64, i64 }, ptr %t327, i32 0, i32 3
  store i64 %t325, ptr %t331
  call void @kern_list_append(i64 %t241, i64 %t326)
  store i64 %t241, ptr @"constant.builtins"
  %t332 = call i64 @kern_list_new()
  %t333 = call i64 @kern_string_literal(ptr @.string.103, i64 4)
  call void @kern_list_append(i64 %t332, i64 %t333)
  %t334 = call i64 @kern_string_literal(ptr @.string.104, i64 3)
  call void @kern_list_append(i64 %t332, i64 %t334)
  %t335 = call i64 @kern_string_literal(ptr @.string.105, i64 3)
  call void @kern_list_append(i64 %t332, i64 %t335)
  %t336 = call i64 @kern_string_literal(ptr @.string.106, i64 3)
  call void @kern_list_append(i64 %t332, i64 %t336)
  %t337 = call i64 @kern_string_literal(ptr @.string.107, i64 3)
  call void @kern_list_append(i64 %t332, i64 %t337)
  store i64 %t332, ptr @"constant.differentiable_externals"
  %t338 = call i64 @kern_list_new()
  %t339 = call i64 @kern_string_literal(ptr @.string.108, i64 7)
  %t340 = call i64 @kern_string_literal(ptr @.string.109, i64 4)
  %t341 = call i64 @kern_string_literal(ptr @.string.110, i64 3)
  %t342 = call i64 @kern_allocate(i64 32)
  %t343 = inttoptr i64 %t342 to ptr
  %t344 = getelementptr { i64, i64, i64, i64 }, ptr %t343, i32 0, i32 0
  store i64 %t339, ptr %t344
  %t345 = getelementptr { i64, i64, i64, i64 }, ptr %t343, i32 0, i32 1
  store i64 2, ptr %t345
  %t346 = getelementptr { i64, i64, i64, i64 }, ptr %t343, i32 0, i32 2
  store i64 %t340, ptr %t346
  %t347 = getelementptr { i64, i64, i64, i64 }, ptr %t343, i32 0, i32 3
  store i64 %t341, ptr %t347
  call void @kern_list_append(i64 %t338, i64 %t342)
  %t348 = call i64 @kern_string_literal(ptr @.string.111, i64 12)
  %t349 = call i64 @kern_string_literal(ptr @.string.112, i64 4)
  %t350 = call i64 @kern_string_literal(ptr @.string.113, i64 3)
  %t351 = call i64 @kern_allocate(i64 32)
  %t352 = inttoptr i64 %t351 to ptr
  %t353 = getelementptr { i64, i64, i64, i64 }, ptr %t352, i32 0, i32 0
  store i64 %t348, ptr %t353
  %t354 = getelementptr { i64, i64, i64, i64 }, ptr %t352, i32 0, i32 1
  store i64 2, ptr %t354
  %t355 = getelementptr { i64, i64, i64, i64 }, ptr %t352, i32 0, i32 2
  store i64 %t349, ptr %t355
  %t356 = getelementptr { i64, i64, i64, i64 }, ptr %t352, i32 0, i32 3
  store i64 %t350, ptr %t356
  call void @kern_list_append(i64 %t338, i64 %t351)
  %t357 = call i64 @kern_string_literal(ptr @.string.114, i64 12)
  %t358 = call i64 @kern_string_literal(ptr @.string.115, i64 4)
  %t359 = call i64 @kern_string_literal(ptr @.string.116, i64 3)
  %t360 = call i64 @kern_allocate(i64 32)
  %t361 = inttoptr i64 %t360 to ptr
  %t362 = getelementptr { i64, i64, i64, i64 }, ptr %t361, i32 0, i32 0
  store i64 %t357, ptr %t362
  %t363 = getelementptr { i64, i64, i64, i64 }, ptr %t361, i32 0, i32 1
  store i64 2, ptr %t363
  %t364 = getelementptr { i64, i64, i64, i64 }, ptr %t361, i32 0, i32 2
  store i64 %t358, ptr %t364
  %t365 = getelementptr { i64, i64, i64, i64 }, ptr %t361, i32 0, i32 3
  store i64 %t359, ptr %t365
  call void @kern_list_append(i64 %t338, i64 %t360)
  %t366 = call i64 @kern_string_literal(ptr @.string.117, i64 10)
  %t367 = call i64 @kern_string_literal(ptr @.string.118, i64 4)
  %t368 = call i64 @kern_string_literal(ptr @.string.119, i64 3)
  %t369 = call i64 @kern_allocate(i64 32)
  %t370 = inttoptr i64 %t369 to ptr
  %t371 = getelementptr { i64, i64, i64, i64 }, ptr %t370, i32 0, i32 0
  store i64 %t366, ptr %t371
  %t372 = getelementptr { i64, i64, i64, i64 }, ptr %t370, i32 0, i32 1
  store i64 2, ptr %t372
  %t373 = getelementptr { i64, i64, i64, i64 }, ptr %t370, i32 0, i32 2
  store i64 %t367, ptr %t373
  %t374 = getelementptr { i64, i64, i64, i64 }, ptr %t370, i32 0, i32 3
  store i64 %t368, ptr %t374
  call void @kern_list_append(i64 %t338, i64 %t369)
  %t375 = call i64 @kern_string_literal(ptr @.string.120, i64 8)
  %t376 = call i64 @kern_string_literal(ptr @.string.121, i64 14)
  %t377 = call i64 @kern_string_literal(ptr @.string.122, i64 3)
  %t378 = call i64 @kern_allocate(i64 32)
  %t379 = inttoptr i64 %t378 to ptr
  %t380 = getelementptr { i64, i64, i64, i64 }, ptr %t379, i32 0, i32 0
  store i64 %t375, ptr %t380
  %t381 = getelementptr { i64, i64, i64, i64 }, ptr %t379, i32 0, i32 1
  store i64 1, ptr %t381
  %t382 = getelementptr { i64, i64, i64, i64 }, ptr %t379, i32 0, i32 2
  store i64 %t376, ptr %t382
  %t383 = getelementptr { i64, i64, i64, i64 }, ptr %t379, i32 0, i32 3
  store i64 %t377, ptr %t383
  call void @kern_list_append(i64 %t338, i64 %t378)
  %t384 = call i64 @kern_string_literal(ptr @.string.123, i64 11)
  %t385 = call i64 @kern_string_literal(ptr @.string.124, i64 16)
  %t386 = call i64 @kern_string_literal(ptr @.string.125, i64 3)
  %t387 = call i64 @kern_allocate(i64 32)
  %t388 = inttoptr i64 %t387 to ptr
  %t389 = getelementptr { i64, i64, i64, i64 }, ptr %t388, i32 0, i32 0
  store i64 %t384, ptr %t389
  %t390 = getelementptr { i64, i64, i64, i64 }, ptr %t388, i32 0, i32 1
  store i64 2, ptr %t390
  %t391 = getelementptr { i64, i64, i64, i64 }, ptr %t388, i32 0, i32 2
  store i64 %t385, ptr %t391
  %t392 = getelementptr { i64, i64, i64, i64 }, ptr %t388, i32 0, i32 3
  store i64 %t386, ptr %t392
  call void @kern_list_append(i64 %t338, i64 %t387)
  %t393 = call i64 @kern_string_literal(ptr @.string.126, i64 11)
  %t394 = call i64 @kern_string_literal(ptr @.string.127, i64 16)
  %t395 = call i64 @kern_string_literal(ptr @.string.128, i64 3)
  %t396 = call i64 @kern_allocate(i64 32)
  %t397 = inttoptr i64 %t396 to ptr
  %t398 = getelementptr { i64, i64, i64, i64 }, ptr %t397, i32 0, i32 0
  store i64 %t393, ptr %t398
  %t399 = getelementptr { i64, i64, i64, i64 }, ptr %t397, i32 0, i32 1
  store i64 2, ptr %t399
  %t400 = getelementptr { i64, i64, i64, i64 }, ptr %t397, i32 0, i32 2
  store i64 %t394, ptr %t400
  %t401 = getelementptr { i64, i64, i64, i64 }, ptr %t397, i32 0, i32 3
  store i64 %t395, ptr %t401
  call void @kern_list_append(i64 %t338, i64 %t396)
  %t402 = call i64 @kern_string_literal(ptr @.string.129, i64 16)
  %t403 = call i64 @kern_string_literal(ptr @.string.130, i64 13)
  %t404 = call i64 @kern_string_literal(ptr @.string.131, i64 3)
  %t405 = call i64 @kern_allocate(i64 32)
  %t406 = inttoptr i64 %t405 to ptr
  %t407 = getelementptr { i64, i64, i64, i64 }, ptr %t406, i32 0, i32 0
  store i64 %t402, ptr %t407
  %t408 = getelementptr { i64, i64, i64, i64 }, ptr %t406, i32 0, i32 1
  store i64 3, ptr %t408
  %t409 = getelementptr { i64, i64, i64, i64 }, ptr %t406, i32 0, i32 2
  store i64 %t403, ptr %t409
  %t410 = getelementptr { i64, i64, i64, i64 }, ptr %t406, i32 0, i32 3
  store i64 %t404, ptr %t410
  call void @kern_list_append(i64 %t338, i64 %t405)
  %t411 = call i64 @kern_string_literal(ptr @.string.132, i64 9)
  %t412 = call i64 @kern_string_literal(ptr @.string.133, i64 3)
  %t413 = call i64 @kern_string_literal(ptr @.string.134, i64 4)
  %t414 = call i64 @kern_allocate(i64 32)
  %t415 = inttoptr i64 %t414 to ptr
  %t416 = getelementptr { i64, i64, i64, i64 }, ptr %t415, i32 0, i32 0
  store i64 %t411, ptr %t416
  %t417 = getelementptr { i64, i64, i64, i64 }, ptr %t415, i32 0, i32 1
  store i64 2, ptr %t417
  %t418 = getelementptr { i64, i64, i64, i64 }, ptr %t415, i32 0, i32 2
  store i64 %t412, ptr %t418
  %t419 = getelementptr { i64, i64, i64, i64 }, ptr %t415, i32 0, i32 3
  store i64 %t413, ptr %t419
  call void @kern_list_append(i64 %t338, i64 %t414)
  %t420 = call i64 @kern_string_literal(ptr @.string.135, i64 8)
  %t421 = call i64 @kern_string_literal(ptr @.string.136, i64 3)
  %t422 = call i64 @kern_string_literal(ptr @.string.137, i64 4)
  %t423 = call i64 @kern_allocate(i64 32)
  %t424 = inttoptr i64 %t423 to ptr
  %t425 = getelementptr { i64, i64, i64, i64 }, ptr %t424, i32 0, i32 0
  store i64 %t420, ptr %t425
  %t426 = getelementptr { i64, i64, i64, i64 }, ptr %t424, i32 0, i32 1
  store i64 2, ptr %t426
  %t427 = getelementptr { i64, i64, i64, i64 }, ptr %t424, i32 0, i32 2
  store i64 %t421, ptr %t427
  %t428 = getelementptr { i64, i64, i64, i64 }, ptr %t424, i32 0, i32 3
  store i64 %t422, ptr %t428
  call void @kern_list_append(i64 %t338, i64 %t423)
  %t429 = call i64 @kern_string_literal(ptr @.string.138, i64 14)
  %t430 = call i64 @kern_string_literal(ptr @.string.139, i64 3)
  %t431 = call i64 @kern_string_literal(ptr @.string.140, i64 4)
  %t432 = call i64 @kern_allocate(i64 32)
  %t433 = inttoptr i64 %t432 to ptr
  %t434 = getelementptr { i64, i64, i64, i64 }, ptr %t433, i32 0, i32 0
  store i64 %t429, ptr %t434
  %t435 = getelementptr { i64, i64, i64, i64 }, ptr %t433, i32 0, i32 1
  store i64 2, ptr %t435
  %t436 = getelementptr { i64, i64, i64, i64 }, ptr %t433, i32 0, i32 2
  store i64 %t430, ptr %t436
  %t437 = getelementptr { i64, i64, i64, i64 }, ptr %t433, i32 0, i32 3
  store i64 %t431, ptr %t437
  call void @kern_list_append(i64 %t338, i64 %t432)
  %t438 = call i64 @kern_string_literal(ptr @.string.141, i64 14)
  %t439 = call i64 @kern_string_literal(ptr @.string.142, i64 6)
  %t440 = call i64 @kern_string_literal(ptr @.string.143, i64 3)
  %t441 = call i64 @kern_allocate(i64 32)
  %t442 = inttoptr i64 %t441 to ptr
  %t443 = getelementptr { i64, i64, i64, i64 }, ptr %t442, i32 0, i32 0
  store i64 %t438, ptr %t443
  %t444 = getelementptr { i64, i64, i64, i64 }, ptr %t442, i32 0, i32 1
  store i64 1, ptr %t444
  %t445 = getelementptr { i64, i64, i64, i64 }, ptr %t442, i32 0, i32 2
  store i64 %t439, ptr %t445
  %t446 = getelementptr { i64, i64, i64, i64 }, ptr %t442, i32 0, i32 3
  store i64 %t440, ptr %t446
  call void @kern_list_append(i64 %t338, i64 %t441)
  %t447 = call i64 @kern_string_literal(ptr @.string.144, i64 15)
  %t448 = call i64 @kern_string_literal(ptr @.string.145, i64 6)
  %t449 = call i64 @kern_string_literal(ptr @.string.146, i64 3)
  %t450 = call i64 @kern_allocate(i64 32)
  %t451 = inttoptr i64 %t450 to ptr
  %t452 = getelementptr { i64, i64, i64, i64 }, ptr %t451, i32 0, i32 0
  store i64 %t447, ptr %t452
  %t453 = getelementptr { i64, i64, i64, i64 }, ptr %t451, i32 0, i32 1
  store i64 1, ptr %t453
  %t454 = getelementptr { i64, i64, i64, i64 }, ptr %t451, i32 0, i32 2
  store i64 %t448, ptr %t454
  %t455 = getelementptr { i64, i64, i64, i64 }, ptr %t451, i32 0, i32 3
  store i64 %t449, ptr %t455
  call void @kern_list_append(i64 %t338, i64 %t450)
  %t456 = call i64 @kern_string_literal(ptr @.string.147, i64 12)
  %t457 = call i64 @kern_string_literal(ptr @.string.148, i64 24)
  %t458 = call i64 @kern_string_literal(ptr @.string.149, i64 3)
  %t459 = call i64 @kern_allocate(i64 32)
  %t460 = inttoptr i64 %t459 to ptr
  %t461 = getelementptr { i64, i64, i64, i64 }, ptr %t460, i32 0, i32 0
  store i64 %t456, ptr %t461
  %t462 = getelementptr { i64, i64, i64, i64 }, ptr %t460, i32 0, i32 1
  store i64 1, ptr %t462
  %t463 = getelementptr { i64, i64, i64, i64 }, ptr %t460, i32 0, i32 2
  store i64 %t457, ptr %t463
  %t464 = getelementptr { i64, i64, i64, i64 }, ptr %t460, i32 0, i32 3
  store i64 %t458, ptr %t464
  call void @kern_list_append(i64 %t338, i64 %t459)
  %t465 = call i64 @kern_string_literal(ptr @.string.150, i64 13)
  %t466 = call i64 @kern_string_literal(ptr @.string.151, i64 24)
  %t467 = call i64 @kern_string_literal(ptr @.string.152, i64 3)
  %t468 = call i64 @kern_allocate(i64 32)
  %t469 = inttoptr i64 %t468 to ptr
  %t470 = getelementptr { i64, i64, i64, i64 }, ptr %t469, i32 0, i32 0
  store i64 %t465, ptr %t470
  %t471 = getelementptr { i64, i64, i64, i64 }, ptr %t469, i32 0, i32 1
  store i64 1, ptr %t471
  %t472 = getelementptr { i64, i64, i64, i64 }, ptr %t469, i32 0, i32 2
  store i64 %t466, ptr %t472
  %t473 = getelementptr { i64, i64, i64, i64 }, ptr %t469, i32 0, i32 3
  store i64 %t467, ptr %t473
  call void @kern_list_append(i64 %t338, i64 %t468)
  store i64 %t338, ptr @"constant.bits_operations"
  %t474 = call i64 @kern_string_literal(ptr @.string.153, i64 300)
  store i64 %t474, ptr @"constant.intrinsics"
  %t475 = call i64 @kern_list_new()
  %t476 = call i64 @kern_string_literal(ptr @.string.154, i64 3)
  call void @kern_list_append(i64 %t475, i64 %t476)
  %t477 = call i64 @kern_string_literal(ptr @.string.155, i64 2)
  call void @kern_list_append(i64 %t475, i64 %t477)
  %t478 = call i64 @kern_string_literal(ptr @.string.156, i64 5)
  call void @kern_list_append(i64 %t475, i64 %t478)
  %t479 = call i64 @kern_string_literal(ptr @.string.157, i64 4)
  call void @kern_list_append(i64 %t475, i64 %t479)
  %t480 = call i64 @kern_string_literal(ptr @.string.158, i64 8)
  call void @kern_list_append(i64 %t475, i64 %t480)
  %t481 = call i64 @kern_string_literal(ptr @.string.159, i64 2)
  call void @kern_list_append(i64 %t475, i64 %t481)
  %t482 = call i64 @kern_string_literal(ptr @.string.160, i64 4)
  call void @kern_list_append(i64 %t475, i64 %t482)
  %t483 = call i64 @kern_string_literal(ptr @.string.161, i64 4)
  call void @kern_list_append(i64 %t475, i64 %t483)
  %t484 = call i64 @kern_string_literal(ptr @.string.162, i64 8)
  call void @kern_list_append(i64 %t475, i64 %t484)
  %t485 = call i64 @kern_string_literal(ptr @.string.163, i64 5)
  call void @kern_list_append(i64 %t475, i64 %t485)
  %t486 = call i64 @kern_string_literal(ptr @.string.164, i64 3)
  call void @kern_list_append(i64 %t475, i64 %t486)
  %t487 = call i64 @kern_string_literal(ptr @.string.165, i64 4)
  call void @kern_list_append(i64 %t475, i64 %t487)
  %t488 = call i64 @kern_string_literal(ptr @.string.166, i64 8)
  call void @kern_list_append(i64 %t475, i64 %t488)
  %t489 = call i64 @kern_string_literal(ptr @.string.167, i64 2)
  call void @kern_list_append(i64 %t475, i64 %t489)
  %t490 = call i64 @kern_string_literal(ptr @.string.168, i64 6)
  call void @kern_list_append(i64 %t475, i64 %t490)
  %t491 = call i64 @kern_string_literal(ptr @.string.169, i64 2)
  call void @kern_list_append(i64 %t475, i64 %t491)
  %t492 = call i64 @kern_string_literal(ptr @.string.170, i64 5)
  call void @kern_list_append(i64 %t475, i64 %t492)
  %t493 = call i64 @kern_string_literal(ptr @.string.171, i64 7)
  call void @kern_list_append(i64 %t475, i64 %t493)
  %t494 = call i64 @kern_string_literal(ptr @.string.172, i64 3)
  call void @kern_list_append(i64 %t475, i64 %t494)
  %t495 = call i64 @kern_string_literal(ptr @.string.173, i64 2)
  call void @kern_list_append(i64 %t475, i64 %t495)
  %t496 = call i64 @kern_string_literal(ptr @.string.174, i64 9)
  call void @kern_list_append(i64 %t475, i64 %t496)
  %t497 = call i64 @kern_string_literal(ptr @.string.175, i64 5)
  call void @kern_list_append(i64 %t475, i64 %t497)
  %t498 = call i64 @kern_string_literal(ptr @.string.176, i64 4)
  call void @kern_list_append(i64 %t475, i64 %t498)
  %t499 = call i64 @kern_string_literal(ptr @.string.177, i64 5)
  call void @kern_list_append(i64 %t475, i64 %t499)
  %t500 = call i64 @kern_string_literal(ptr @.string.178, i64 6)
  call void @kern_list_append(i64 %t475, i64 %t500)
  %t501 = call i64 @kern_string_literal(ptr @.string.179, i64 6)
  call void @kern_list_append(i64 %t475, i64 %t501)
  %t502 = call i64 @kern_string_literal(ptr @.string.180, i64 7)
  call void @kern_list_append(i64 %t475, i64 %t502)
  %t503 = call i64 @kern_string_literal(ptr @.string.181, i64 7)
  call void @kern_list_append(i64 %t475, i64 %t503)
  %t504 = call i64 @kern_string_literal(ptr @.string.182, i64 4)
  call void @kern_list_append(i64 %t475, i64 %t504)
  %t505 = call i64 @kern_string_literal(ptr @.string.183, i64 5)
  call void @kern_list_append(i64 %t475, i64 %t505)
  %t506 = call i64 @kern_string_literal(ptr @.string.184, i64 5)
  call void @kern_list_append(i64 %t475, i64 %t506)
  %t507 = call i64 @kern_string_literal(ptr @.string.185, i64 4)
  call void @kern_list_append(i64 %t475, i64 %t507)
  store i64 %t475, ptr @"constant.keywords"
  %t508 = call i64 @kern_list_new()
  %t509 = call i64 @kern_string_literal(ptr @.string.186, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t509)
  %t510 = call i64 @kern_string_literal(ptr @.string.187, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t510)
  %t511 = call i64 @kern_string_literal(ptr @.string.188, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t511)
  %t512 = call i64 @kern_string_literal(ptr @.string.189, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t512)
  %t513 = call i64 @kern_string_literal(ptr @.string.190, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t513)
  %t514 = call i64 @kern_string_literal(ptr @.string.191, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t514)
  %t515 = call i64 @kern_string_literal(ptr @.string.192, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t515)
  %t516 = call i64 @kern_string_literal(ptr @.string.193, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t516)
  %t517 = call i64 @kern_string_literal(ptr @.string.194, i64 2)
  call void @kern_list_append(i64 %t508, i64 %t517)
  %t518 = call i64 @kern_string_literal(ptr @.string.195, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t518)
  %t519 = call i64 @kern_string_literal(ptr @.string.196, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t519)
  %t520 = call i64 @kern_string_literal(ptr @.string.197, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t520)
  %t521 = call i64 @kern_string_literal(ptr @.string.198, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t521)
  %t522 = call i64 @kern_string_literal(ptr @.string.199, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t522)
  %t523 = call i64 @kern_string_literal(ptr @.string.200, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t523)
  %t524 = call i64 @kern_string_literal(ptr @.string.201, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t524)
  %t525 = call i64 @kern_string_literal(ptr @.string.202, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t525)
  %t526 = call i64 @kern_string_literal(ptr @.string.203, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t526)
  %t527 = call i64 @kern_string_literal(ptr @.string.204, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t527)
  %t528 = call i64 @kern_string_literal(ptr @.string.205, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t528)
  %t529 = call i64 @kern_string_literal(ptr @.string.206, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t529)
  %t530 = call i64 @kern_string_literal(ptr @.string.207, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t530)
  %t531 = call i64 @kern_string_literal(ptr @.string.208, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t531)
  %t532 = call i64 @kern_string_literal(ptr @.string.209, i64 1)
  call void @kern_list_append(i64 %t508, i64 %t532)
  store i64 %t508, ptr @"constant.operators"
  ret void
}

define internal i64 @"k.fail_with_items"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  call void @kern_print_error(i64 %t2)
  call void @kern_exit(i64 1)
  %t3 = call i64 @kern_list_new()
  ret i64 %t3
}

define internal i64 @"k.parse_path"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot21 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_read_file(i64 %t2)
  %t4 = icmp ne i64 %t3, 0
  %t5 = zext i1 %t4 to i64
  %t6 = call i64 @kern_allocate(i64 16)
  %t7 = inttoptr i64 %t6 to ptr
  store i64 %t5, ptr %t7
  %t8 = getelementptr { i64, i64 }, ptr %t7, i32 0, i32 1
  store i64 %t3, ptr %t8
  %t9 = inttoptr i64 %t6 to ptr
  %t10 = load i64, ptr %t9
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %present.13, label %missing.12
missing.12:
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_literal(ptr @.string.210, i64 22)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = call i64 @"k.fail_with_items"(i64 %t16)
  ret i64 %t17
present.13:
  %t18 = inttoptr i64 %t6 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  store i64 %t20, ptr %slot21
  %t22 = load i64, ptr %slot21
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @"k.tokenize"(i64 %t22, i64 %t23)
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @"k.parse"(i64 %t24, i64 %t25)
  ret i64 %t26
}

define internal i64 @"k.load_program"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot4 = alloca i64
  %slot6 = alloca i64
  %slot9 = alloca i64
  %slot20 = alloca i64
  %slot30 = alloca i64
  %slot41 = alloca i64
  %slot52 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_list_new()
  store i64 %t3, ptr %slot4
  %t5 = call i64 @kern_map_new()
  store i64 %t5, ptr %slot6
  %t7 = call i64 @kern_list_new()
  %t8 = load i64, ptr %slot1
  call void @kern_list_append(i64 %t7, i64 %t8)
  store i64 %t7, ptr %slot9
  br label %while.10
while.10:
  %t13 = load i64, ptr %slot9
  %t14 = call i64 @kern_list_length(i64 %t13)
  %t15 = icmp sgt i64 %t14, 0
  %t16 = zext i1 %t15 to i64
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %body.11, label %done.12
body.11:
  %t18 = load i64, ptr %slot9
  %t19 = call i64 @kern_list_pop(i64 %t18)
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot6
  %t22 = load i64, ptr %slot20
  %t23 = call i64 @kern_map_contains(i64 %t21, i64 %t22)
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %then.25, label %else.26
then.25:
  br label %while.10
else.26:
  br label %end.27
end.27:
  %t28 = load i64, ptr %slot6
  %t29 = load i64, ptr %slot20
  call void @kern_map_set(i64 %t28, i64 %t29, i64 1)
  %t31 = load i64, ptr %slot20
  %t32 = call i64 @"k.parse_path"(i64 %t31)
  store i64 0, ptr %slot30
  %t33 = call i64 @kern_list_length(i64 %t32)
  br label %for.34
for.34:
  %t38 = load i64, ptr %slot30
  %t39 = icmp slt i64 %t38, %t33
  br i1 %t39, label %body.35, label %done.37
body.35:
  %t40 = call i64 @kern_list_get(i64 %t32, i64 %t38)
  store i64 %t40, ptr %slot41
  %t42 = load i64, ptr %slot41
  %t44 = inttoptr i64 %t42 to ptr
  %t45 = load i64, ptr %t44
  %t48 = icmp eq i64 %t45, 0
  br i1 %t48, label %case.46, label %next.47
case.46:
  %t49 = inttoptr i64 %t42 to ptr
  %t50 = getelementptr { i64, i64 }, ptr %t49, i32 0, i32 1
  %t51 = load i64, ptr %t50
  store i64 %t51, ptr %slot52
  %t53 = load i64, ptr %slot9
  %t54 = load i64, ptr %slot2
  %t55 = call i64 @kern_string_literal(ptr @.string.211, i64 1)
  %t56 = call i64 @kern_string_concat(i64 %t54, i64 %t55)
  %t57 = load i64, ptr %slot52
  %t58 = call i64 @kern_string_literal(ptr @.string.212, i64 1)
  %t59 = call i64 @kern_string_join(i64 %t57, i64 %t58)
  %t60 = call i64 @kern_string_concat(i64 %t56, i64 %t59)
  %t61 = call i64 @kern_string_literal(ptr @.string.213, i64 5)
  %t62 = call i64 @kern_string_concat(i64 %t60, i64 %t61)
  call void @kern_list_append(i64 %t53, i64 %t62)
  br label %matched.43
next.47:
  br i1 true, label %case.63, label %next.64
case.63:
  %t65 = load i64, ptr %slot4
  %t66 = load i64, ptr %slot41
  call void @kern_list_append(i64 %t65, i64 %t66)
  br label %matched.43
next.64:
  %t67 = call i64 @kern_string_literal(ptr @.string.214, i64 15)
  call void @kern_panic(i64 %t67)
  unreachable
matched.43:
  br label %step.36
step.36:
  %t68 = load i64, ptr %slot30
  %t69 = add i64 %t68, 1
  store i64 %t69, ptr %slot30
  br label %for.34
done.37:
  br label %while.10
done.12:
  %t70 = load i64, ptr %slot4
  ret i64 %t70
}

define internal i64 @"k.directory_of"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot5 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_length(i64 %t2)
  %t4 = sub i64 %t3, 1
  store i64 %t4, ptr %slot5
  br label %while.6
while.6:
  %t9 = load i64, ptr %slot5
  %t10 = icmp sge i64 %t9, 0
  %t11 = zext i1 %t10 to i64
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %body.7, label %done.8
body.7:
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot5
  %t15 = call i64 @kern_string_byte(i64 %t13, i64 %t14)
  %t16 = icmp eq i64 %t15, 47
  %t17 = zext i1 %t16 to i64
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %then.19, label %else.20
then.19:
  %t22 = load i64, ptr %slot1
  %t23 = load i64, ptr %slot5
  %t24 = call i64 @kern_string_slice(i64 %t22, i64 0, i64 %t23)
  ret i64 %t24
else.20:
  br label %end.21
end.21:
  %t25 = load i64, ptr %slot5
  %t26 = sub i64 %t25, 1
  store i64 %t26, ptr %slot5
  br label %while.6
done.8:
  %t27 = call i64 @kern_string_literal(ptr @.string.215, i64 1)
  ret i64 %t27
}

define internal i64 @"k.without_extension"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_length(i64 %t3)
  %t5 = icmp sgt i64 %t4, 5
  %t6 = zext i1 %t5 to i64
  store i64 %t6, ptr %slot2
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %right.8, label %logic.9
right.8:
  %t10 = load i64, ptr %slot1
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_length(i64 %t11)
  %t13 = sub i64 %t12, 5
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_length(i64 %t14)
  %t16 = call i64 @kern_string_slice(i64 %t10, i64 %t13, i64 %t15)
  %t17 = call i64 @kern_string_literal(ptr @.string.216, i64 5)
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp eq i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  store i64 %t20, ptr %slot2
  br label %logic.9
logic.9:
  %t21 = load i64, ptr %slot2
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %then.23, label %else.24
then.23:
  %t26 = load i64, ptr %slot1
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @kern_string_length(i64 %t27)
  %t29 = sub i64 %t28, 5
  %t30 = call i64 @kern_string_slice(i64 %t26, i64 0, i64 %t29)
  ret i64 %t30
else.24:
  br label %end.25
end.25:
  %t31 = load i64, ptr %slot1
  ret i64 %t31
}

define internal i64 @"k.build"(i64 %p0, i64 %p1, i64 %p2, i64 %p3, i64 %p4, i64 %p5) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot10 = alloca i64
  %slot15 = alloca i64
  %slot19 = alloca i64
  %slot44 = alloca i64
  %slot56 = alloca i64
  %slot96 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  store i64 %p5, ptr %slot6
  %t7 = load i64, ptr %slot1
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @"k.load_program"(i64 %t7, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot10
  %t12 = load i64, ptr %slot1
  %t13 = load i64, ptr %slot6
  %t14 = call i64 @"k.generate"(i64 %t11, i64 %t12, i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot3
  %t17 = call i64 @kern_string_literal(ptr @.string.217, i64 3)
  %t18 = call i64 @kern_string_concat(i64 %t16, i64 %t17)
  store i64 %t18, ptr %slot19
  %t20 = load i64, ptr %slot19
  %t21 = load i64, ptr %slot15
  %t22 = call i64 @kern_write_file(i64 %t20, i64 %t21)
  %t23 = xor i64 %t22, 1
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %then.25, label %else.26
then.25:
  %t28 = load i64, ptr %slot19
  %t29 = call i64 @kern_string_literal(ptr @.string.218, i64 23)
  %t30 = call i64 @kern_string_concat(i64 %t28, i64 %t29)
  call void @kern_print_error(i64 %t30)
  ret i64 1
else.26:
  br label %end.27
end.27:
  %t31 = call i64 @kern_string_literal(ptr @.string.219, i64 21)
  %t32 = load i64, ptr %slot3
  %t33 = call i64 @kern_string_concat(i64 %t31, i64 %t32)
  %t34 = call i64 @kern_string_literal(ptr @.string.220, i64 3)
  %t35 = call i64 @kern_string_concat(i64 %t33, i64 %t34)
  %t36 = load i64, ptr %slot19
  %t37 = call i64 @kern_string_concat(i64 %t35, i64 %t36)
  %t38 = call i64 @kern_string_literal(ptr @.string.221, i64 3)
  %t39 = call i64 @kern_string_concat(i64 %t37, i64 %t38)
  %t40 = load i64, ptr %slot4
  %t41 = call i64 @kern_string_concat(i64 %t39, i64 %t40)
  %t42 = call i64 @kern_string_literal(ptr @.string.222, i64 1)
  %t43 = call i64 @kern_string_concat(i64 %t41, i64 %t42)
  store i64 %t43, ptr %slot44
  %t45 = load i64, ptr %slot5
  %t46 = call i64 @kern_string_literal(ptr @.string.223, i64 7)
  %t47 = call i64 @kern_string_compare(i64 %t45, i64 %t46)
  %t48 = icmp eq i64 %t47, 0
  %t49 = zext i1 %t48 to i64
  %t50 = icmp ne i64 %t49, 0
  br i1 %t50, label %then.51, label %else.52
then.51:
  %t54 = load i64, ptr %slot4
  %t55 = call i64 @"k.directory_of"(i64 %t54)
  store i64 %t55, ptr %slot56
  %t57 = call i64 @kern_string_literal(ptr @.string.224, i64 120)
  %t58 = load i64, ptr %slot56
  %t59 = call i64 @kern_string_concat(i64 %t57, i64 %t58)
  %t60 = call i64 @kern_string_literal(ptr @.string.225, i64 17)
  %t61 = call i64 @kern_string_concat(i64 %t59, i64 %t60)
  %t62 = load i64, ptr %slot3
  %t63 = call i64 @kern_string_concat(i64 %t61, i64 %t62)
  %t64 = call i64 @kern_string_literal(ptr @.string.226, i64 7)
  %t65 = call i64 @kern_string_concat(i64 %t63, i64 %t64)
  %t66 = load i64, ptr %slot19
  %t67 = call i64 @kern_string_concat(i64 %t65, i64 %t66)
  %t68 = call i64 @kern_string_literal(ptr @.string.227, i64 3)
  %t69 = call i64 @kern_string_concat(i64 %t67, i64 %t68)
  %t70 = load i64, ptr %slot56
  %t71 = call i64 @kern_string_concat(i64 %t69, i64 %t70)
  %t72 = call i64 @kern_string_literal(ptr @.string.228, i64 44)
  %t73 = call i64 @kern_string_concat(i64 %t71, i64 %t72)
  %t74 = load i64, ptr %slot3
  %t75 = call i64 @kern_string_concat(i64 %t73, i64 %t74)
  %t76 = call i64 @kern_string_literal(ptr @.string.229, i64 7)
  %t77 = call i64 @kern_string_concat(i64 %t75, i64 %t76)
  %t78 = load i64, ptr %slot3
  %t79 = call i64 @kern_string_concat(i64 %t77, i64 %t78)
  %t80 = call i64 @kern_string_literal(ptr @.string.230, i64 5)
  %t81 = call i64 @kern_string_concat(i64 %t79, i64 %t80)
  store i64 %t81, ptr %slot44
  br label %end.53
else.52:
  %t82 = load i64, ptr %slot5
  %t83 = call i64 @kern_string_literal(ptr @.string.231, i64 4)
  %t84 = call i64 @kern_string_compare(i64 %t82, i64 %t83)
  %t85 = icmp ne i64 %t84, 0
  %t86 = zext i1 %t85 to i64
  %t87 = icmp ne i64 %t86, 0
  br i1 %t87, label %then.88, label %else.89
then.88:
  %t91 = call i64 @kern_string_literal(ptr @.string.232, i64 15)
  %t92 = load i64, ptr %slot5
  %t93 = call i64 @kern_string_concat(i64 %t91, i64 %t92)
  call void @kern_print_error(i64 %t93)
  ret i64 1
else.89:
  br label %end.90
end.90:
  br label %end.53
end.53:
  %t94 = load i64, ptr %slot44
  %t95 = call i64 @kern_run(i64 %t94)
  store i64 %t95, ptr %slot96
  %t97 = load i64, ptr %slot96
  %t98 = icmp ne i64 %t97, 0
  %t99 = zext i1 %t98 to i64
  %t100 = icmp ne i64 %t99, 0
  br i1 %t100, label %then.101, label %else.102
then.101:
  %t104 = call i64 @kern_string_literal(ptr @.string.233, i64 16)
  %t105 = load i64, ptr %slot19
  %t106 = call i64 @kern_string_concat(i64 %t104, i64 %t105)
  call void @kern_print_error(i64 %t106)
  ret i64 1
else.102:
  br label %end.103
end.103:
  ret i64 0
}

define internal i64 @"k.main"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot3 = alloca i64
  %slot15 = alloca i64
  %slot25 = alloca i64
  %slot34 = alloca i64
  %slot39 = alloca i64
  %slot55 = alloca i64
  %slot58 = alloca i64
  %slot61 = alloca i64
  %slot63 = alloca i64
  %slot65 = alloca i64
  %slot66 = alloca i64
  %slot67 = alloca i64
  %slot80 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_string_literal(ptr @.string.234, i64 145)
  store i64 %t2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_list_length(i64 %t4)
  %t6 = icmp slt i64 %t5, 2
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot3
  call void @kern_print_error(i64 %t12)
  ret i64 2
else.10:
  br label %end.11
end.11:
  %t13 = load i64, ptr %slot1
  %t14 = call i64 @kern_list_get(i64 %t13, i64 0)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot15
  %t17 = call i64 @kern_string_literal(ptr @.string.235, i64 5)
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp eq i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t26 = load i64, ptr %slot1
  %t27 = call i64 @kern_list_length(i64 %t26)
  store i64 1, ptr %slot25
  br label %for.28
for.28:
  %t32 = load i64, ptr %slot25
  %t33 = icmp slt i64 %t32, %t27
  br i1 %t33, label %body.29, label %done.31
body.29:
  store i64 %t32, ptr %slot34
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot34
  %t37 = call i64 @kern_list_get(i64 %t35, i64 %t36)
  %t38 = call i64 @"k.parse_path"(i64 %t37)
  store i64 %t38, ptr %slot39
  %t40 = load i64, ptr %slot1
  %t41 = load i64, ptr %slot34
  %t42 = call i64 @kern_list_get(i64 %t40, i64 %t41)
  %t43 = call i64 @kern_string_literal(ptr @.string.236, i64 2)
  %t44 = call i64 @kern_string_concat(i64 %t42, i64 %t43)
  %t45 = load i64, ptr %slot39
  %t46 = call i64 @kern_list_length(i64 %t45)
  %t47 = call i64 @kern_string_from_int(i64 %t46)
  %t48 = call i64 @kern_string_concat(i64 %t44, i64 %t47)
  %t49 = call i64 @kern_string_literal(ptr @.string.237, i64 6)
  %t50 = call i64 @kern_string_concat(i64 %t48, i64 %t49)
  call void @kern_print(i64 %t50)
  br label %step.30
step.30:
  %t51 = load i64, ptr %slot25
  %t52 = add i64 %t51, 1
  store i64 %t52, ptr %slot25
  br label %for.28
done.31:
  ret i64 0
else.23:
  br label %end.24
end.24:
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @kern_list_get(i64 %t53, i64 1)
  store i64 %t54, ptr %slot55
  %t56 = load i64, ptr %slot55
  %t57 = call i64 @"k.directory_of"(i64 %t56)
  store i64 %t57, ptr %slot58
  %t59 = load i64, ptr %slot55
  %t60 = call i64 @"k.without_extension"(i64 %t59)
  store i64 %t60, ptr %slot61
  %t62 = call i64 @kern_string_literal(ptr @.string.238, i64 17)
  store i64 %t62, ptr %slot63
  %t64 = call i64 @kern_string_literal(ptr @.string.239, i64 4)
  store i64 %t64, ptr %slot65
  store i64 0, ptr %slot66
  store i64 2, ptr %slot67
  br label %while.68
while.68:
  %t71 = load i64, ptr %slot67
  %t72 = load i64, ptr %slot1
  %t73 = call i64 @kern_list_length(i64 %t72)
  %t74 = icmp slt i64 %t71, %t73
  %t75 = zext i1 %t74 to i64
  %t76 = icmp ne i64 %t75, 0
  br i1 %t76, label %body.69, label %done.70
body.69:
  %t77 = load i64, ptr %slot1
  %t78 = load i64, ptr %slot67
  %t79 = call i64 @kern_list_get(i64 %t77, i64 %t78)
  store i64 %t79, ptr %slot80
  %t81 = load i64, ptr %slot80
  %t82 = call i64 @kern_string_literal(ptr @.string.240, i64 9)
  %t83 = call i64 @kern_string_compare(i64 %t81, i64 %t82)
  %t84 = icmp eq i64 %t83, 0
  %t85 = zext i1 %t84 to i64
  %t86 = icmp ne i64 %t85, 0
  br i1 %t86, label %then.87, label %else.88
then.87:
  store i64 1, ptr %slot66
  %t90 = load i64, ptr %slot67
  %t91 = add i64 %t90, 1
  store i64 %t91, ptr %slot67
  br label %end.89
else.88:
  %t92 = load i64, ptr %slot67
  %t93 = add i64 %t92, 1
  %t94 = load i64, ptr %slot1
  %t95 = call i64 @kern_list_length(i64 %t94)
  %t96 = icmp slt i64 %t93, %t95
  %t97 = zext i1 %t96 to i64
  %t98 = icmp ne i64 %t97, 0
  br i1 %t98, label %then.99, label %else.100
then.99:
  %t102 = load i64, ptr %slot80
  %t103 = call i64 @kern_string_literal(ptr @.string.241, i64 2)
  %t104 = call i64 @kern_string_compare(i64 %t102, i64 %t103)
  %t105 = icmp eq i64 %t104, 0
  %t106 = zext i1 %t105 to i64
  %t107 = icmp ne i64 %t106, 0
  br i1 %t107, label %then.108, label %else.109
then.108:
  %t111 = load i64, ptr %slot1
  %t112 = load i64, ptr %slot67
  %t113 = add i64 %t112, 1
  %t114 = call i64 @kern_list_get(i64 %t111, i64 %t113)
  store i64 %t114, ptr %slot61
  br label %end.110
else.109:
  %t115 = load i64, ptr %slot80
  %t116 = call i64 @kern_string_literal(ptr @.string.242, i64 6)
  %t117 = call i64 @kern_string_compare(i64 %t115, i64 %t116)
  %t118 = icmp eq i64 %t117, 0
  %t119 = zext i1 %t118 to i64
  %t120 = icmp ne i64 %t119, 0
  br i1 %t120, label %then.121, label %else.122
then.121:
  %t124 = load i64, ptr %slot1
  %t125 = load i64, ptr %slot67
  %t126 = add i64 %t125, 1
  %t127 = call i64 @kern_list_get(i64 %t124, i64 %t126)
  store i64 %t127, ptr %slot58
  br label %end.123
else.122:
  %t128 = load i64, ptr %slot80
  %t129 = call i64 @kern_string_literal(ptr @.string.243, i64 9)
  %t130 = call i64 @kern_string_compare(i64 %t128, i64 %t129)
  %t131 = icmp eq i64 %t130, 0
  %t132 = zext i1 %t131 to i64
  %t133 = icmp ne i64 %t132, 0
  br i1 %t133, label %then.134, label %else.135
then.134:
  %t137 = load i64, ptr %slot1
  %t138 = load i64, ptr %slot67
  %t139 = add i64 %t138, 1
  %t140 = call i64 @kern_list_get(i64 %t137, i64 %t139)
  store i64 %t140, ptr %slot63
  br label %end.136
else.135:
  %t141 = load i64, ptr %slot80
  %t142 = call i64 @kern_string_literal(ptr @.string.244, i64 8)
  %t143 = call i64 @kern_string_compare(i64 %t141, i64 %t142)
  %t144 = icmp eq i64 %t143, 0
  %t145 = zext i1 %t144 to i64
  %t146 = icmp ne i64 %t145, 0
  br i1 %t146, label %then.147, label %else.148
then.147:
  %t150 = load i64, ptr %slot1
  %t151 = load i64, ptr %slot67
  %t152 = add i64 %t151, 1
  %t153 = call i64 @kern_list_get(i64 %t150, i64 %t152)
  store i64 %t153, ptr %slot65
  br label %end.149
else.148:
  %t154 = call i64 @kern_string_literal(ptr @.string.245, i64 15)
  %t155 = load i64, ptr %slot80
  %t156 = call i64 @kern_string_concat(i64 %t154, i64 %t155)
  call void @kern_print_error(i64 %t156)
  ret i64 2
end.149:
  br label %end.136
end.136:
  br label %end.123
end.123:
  br label %end.110
end.110:
  %t157 = load i64, ptr %slot67
  %t158 = add i64 %t157, 2
  store i64 %t158, ptr %slot67
  br label %end.101
else.100:
  %t159 = call i64 @kern_string_literal(ptr @.string.246, i64 15)
  %t160 = load i64, ptr %slot80
  %t161 = call i64 @kern_string_concat(i64 %t159, i64 %t160)
  call void @kern_print_error(i64 %t161)
  ret i64 2
end.101:
  br label %end.89
end.89:
  br label %while.68
done.70:
  %t162 = load i64, ptr %slot15
  %t163 = call i64 @kern_string_literal(ptr @.string.247, i64 5)
  %t164 = call i64 @kern_string_compare(i64 %t162, i64 %t163)
  %t165 = icmp eq i64 %t164, 0
  %t166 = zext i1 %t165 to i64
  %t167 = icmp ne i64 %t166, 0
  br i1 %t167, label %then.168, label %else.169
then.168:
  %t171 = load i64, ptr %slot55
  %t172 = load i64, ptr %slot58
  %t173 = load i64, ptr %slot61
  %t174 = load i64, ptr %slot63
  %t175 = load i64, ptr %slot65
  %t176 = load i64, ptr %slot66
  %t177 = call i64 @"k.build"(i64 %t171, i64 %t172, i64 %t173, i64 %t174, i64 %t175, i64 %t176)
  ret i64 %t177
else.169:
  br label %end.170
end.170:
  %t178 = load i64, ptr %slot15
  %t179 = call i64 @kern_string_literal(ptr @.string.248, i64 5)
  %t180 = call i64 @kern_string_compare(i64 %t178, i64 %t179)
  %t181 = icmp eq i64 %t180, 0
  %t182 = zext i1 %t181 to i64
  %t183 = icmp ne i64 %t182, 0
  br i1 %t183, label %then.184, label %else.185
then.184:
  %t187 = load i64, ptr %slot55
  %t188 = load i64, ptr %slot55
  %t189 = load i64, ptr %slot58
  %t190 = call i64 @"k.load_program"(i64 %t188, i64 %t189)
  %t191 = call i64 @"k.prove"(i64 %t187, i64 %t190)
  ret i64 %t191
else.185:
  br label %end.186
end.186:
  %t192 = load i64, ptr %slot3
  call void @kern_print_error(i64 %t192)
  ret i64 2
}

define internal i64 @"k.list_contains"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot13 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t4 = load i64, ptr %slot1
  store i64 0, ptr %slot3
  %t5 = call i64 @kern_list_length(i64 %t4)
  br label %for.6
for.6:
  %t10 = load i64, ptr %slot3
  %t11 = icmp slt i64 %t10, %t5
  br i1 %t11, label %body.7, label %done.9
body.7:
  %t12 = call i64 @kern_list_get(i64 %t4, i64 %t10)
  store i64 %t12, ptr %slot13
  %t14 = load i64, ptr %slot13
  %t15 = load i64, ptr %slot2
  %t16 = call i64 @kern_string_compare(i64 %t14, i64 %t15)
  %t17 = icmp eq i64 %t16, 0
  %t18 = zext i1 %t17 to i64
  %t19 = icmp ne i64 %t18, 0
  br i1 %t19, label %then.20, label %else.21
then.20:
  ret i64 1
else.21:
  br label %end.22
end.22:
  br label %step.8
step.8:
  %t23 = load i64, ptr %slot3
  %t24 = add i64 %t23, 1
  store i64 %t24, ptr %slot3
  br label %for.6
done.9:
  ret i64 0
}

define internal i64 @"k.add_unique"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.list_contains"(i64 %t3, i64 %t4)
  %t6 = xor i64 %t5, 1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = load i64, ptr %slot1
  %t12 = load i64, ptr %slot2
  call void @kern_list_append(i64 %t11, i64 %t12)
  br label %end.10
else.9:
  br label %end.10
end.10:
  ret i64 0
}

define internal i64 @"k.followed_by"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot16 = alloca i64
  %slot21 = alloca i64
  %slot31 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = call i64 @kern_list_new()
  store i64 %t4, ptr %slot5
  %t7 = load i64, ptr %slot1
  store i64 0, ptr %slot6
  %t8 = call i64 @kern_list_length(i64 %t7)
  br label %for.9
for.9:
  %t13 = load i64, ptr %slot6
  %t14 = icmp slt i64 %t13, %t8
  br i1 %t14, label %body.10, label %done.12
body.10:
  %t15 = call i64 @kern_list_get(i64 %t7, i64 %t13)
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot5
  %t18 = load i64, ptr %slot16
  call void @kern_list_append(i64 %t17, i64 %t18)
  br label %step.11
step.11:
  %t19 = load i64, ptr %slot6
  %t20 = add i64 %t19, 1
  store i64 %t20, ptr %slot6
  br label %for.9
done.12:
  %t22 = load i64, ptr %slot3
  %t23 = load i64, ptr %slot2
  %t24 = call i64 @kern_list_length(i64 %t23)
  store i64 %t22, ptr %slot21
  br label %for.25
for.25:
  %t29 = load i64, ptr %slot21
  %t30 = icmp slt i64 %t29, %t24
  br i1 %t30, label %body.26, label %done.28
body.26:
  store i64 %t29, ptr %slot31
  %t32 = load i64, ptr %slot5
  %t33 = load i64, ptr %slot2
  %t34 = load i64, ptr %slot31
  %t35 = call i64 @kern_list_get(i64 %t33, i64 %t34)
  call void @kern_list_append(i64 %t32, i64 %t35)
  br label %step.27
step.27:
  %t36 = load i64, ptr %slot21
  %t37 = add i64 %t36, 1
  store i64 %t37, ptr %slot21
  br label %for.25
done.28:
  %t38 = load i64, ptr %slot5
  ret i64 %t38
}

define internal i64 @"k.Prover.fail"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_string_literal(ptr @.string.249, i64 2)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = load i64, ptr %slot2
  %t10 = call i64 @kern_string_concat(i64 %t8, i64 %t9)
  call void @kern_print_error(i64 %t10)
  call void @kern_exit(i64 1)
  ret i64 0
}

define internal i64 @"k.Prover.lean_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot13 = alloca i64
  %slot14 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t3 to ptr
  %t6 = load i64, ptr %t5
  %t9 = icmp eq i64 %t6, 1
  br i1 %t9, label %case.7, label %next.8
case.7:
  %t10 = inttoptr i64 %t3 to ptr
  %t11 = getelementptr { i64, i64 }, ptr %t10, i32 0, i32 1
  %t12 = load i64, ptr %t11
  store i64 %t12, ptr %slot13
  %t15 = load i64, ptr %slot13
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64 }, ptr %t16, i32 0, i32 0
  %t18 = load i64, ptr %t17
  %t19 = call i64 @kern_string_literal(ptr @.string.250, i64 3)
  %t20 = call i64 @kern_string_compare(i64 %t18, i64 %t19)
  %t21 = icmp eq i64 %t20, 0
  %t22 = zext i1 %t21 to i64
  store i64 %t22, ptr %slot14
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %logic.25, label %right.24
right.24:
  %t26 = load i64, ptr %slot13
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 0
  %t29 = load i64, ptr %t28
  %t30 = call i64 @kern_string_literal(ptr @.string.251, i64 4)
  %t31 = call i64 @kern_string_compare(i64 %t29, i64 %t30)
  %t32 = icmp eq i64 %t31, 0
  %t33 = zext i1 %t32 to i64
  store i64 %t33, ptr %slot14
  br label %logic.25
logic.25:
  %t34 = load i64, ptr %slot14
  %t35 = icmp ne i64 %t34, 0
  br i1 %t35, label %then.36, label %else.37
then.36:
  %t39 = load i64, ptr %slot13
  %t40 = inttoptr i64 %t39 to ptr
  %t41 = getelementptr { i64, i64 }, ptr %t40, i32 0, i32 0
  %t42 = load i64, ptr %t41
  ret i64 %t42
else.37:
  br label %end.38
end.38:
  %t43 = load i64, ptr %slot1
  %t44 = call i64 @kern_string_literal(ptr @.string.252, i64 33)
  %t45 = load i64, ptr %slot13
  %t46 = inttoptr i64 %t45 to ptr
  %t47 = getelementptr { i64, i64 }, ptr %t46, i32 0, i32 0
  %t48 = load i64, ptr %t47
  %t49 = call i64 @kern_string_concat(i64 %t44, i64 %t48)
  %t50 = call i64 @"k.Prover.fail"(i64 %t43, i64 %t49)
  br label %matched.4
next.8:
  %t53 = icmp eq i64 %t6, 0
  br i1 %t53, label %case.51, label %next.52
case.51:
  %t54 = load i64, ptr %slot1
  %t55 = call i64 @kern_string_literal(ptr @.string.253, i64 12)
  %t56 = call i64 @"k.Prover.fail"(i64 %t54, i64 %t55)
  br label %matched.4
next.52:
  %t57 = call i64 @kern_string_literal(ptr @.string.254, i64 15)
  call void @kern_panic(i64 %t57)
  unreachable
matched.4:
  %t58 = call i64 @kern_string_literal(ptr @.string.255, i64 0)
  ret i64 %t58
}

define internal i64 @"k.Prover.expression"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot17 = alloca i64
  %slot39 = alloca i64
  %slot48 = alloca i64
  %slot56 = alloca i64
  %slot60 = alloca i64
  %slot65 = alloca i64
  %slot91 = alloca i64
  %slot95 = alloca i64
  %slot99 = alloca i64
  %slot104 = alloca i64
  %slot109 = alloca i64
  %slot110 = alloca i64
  %slot111 = alloca i64
  %slot188 = alloca i64
  %slot220 = alloca i64
  %slot221 = alloca i64
  %slot222 = alloca i64
  %slot337 = alloca i64
  %slot341 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64 }, ptr %t5, i32 0, i32 0
  %t7 = load i64, ptr %t6
  %t9 = inttoptr i64 %t7 to ptr
  %t10 = load i64, ptr %t9
  %t13 = icmp eq i64 %t10, 0
  br i1 %t13, label %case.11, label %next.12
case.11:
  %t14 = inttoptr i64 %t7 to ptr
  %t15 = getelementptr { i64, i64 }, ptr %t14, i32 0, i32 1
  %t16 = load i64, ptr %t15
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot17
  %t19 = icmp slt i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = call i64 @kern_string_literal(ptr @.string.256, i64 1)
  %t26 = load i64, ptr %slot17
  %t27 = call i64 @kern_string_from_int(i64 %t26)
  %t28 = call i64 @kern_string_concat(i64 %t25, i64 %t27)
  %t29 = call i64 @kern_string_literal(ptr @.string.257, i64 1)
  %t30 = call i64 @kern_string_concat(i64 %t28, i64 %t29)
  ret i64 %t30
else.23:
  br label %end.24
end.24:
  %t31 = load i64, ptr %slot17
  %t32 = call i64 @kern_string_from_int(i64 %t31)
  ret i64 %t32
next.12:
  %t35 = icmp eq i64 %t10, 3
  br i1 %t35, label %case.33, label %next.34
case.33:
  %t36 = inttoptr i64 %t7 to ptr
  %t37 = getelementptr { i64, i64 }, ptr %t36, i32 0, i32 1
  %t38 = load i64, ptr %t37
  store i64 %t38, ptr %slot39
  %t40 = load i64, ptr %slot39
  %t41 = call i64 @kern_string_from_bool(i64 %t40)
  ret i64 %t41
next.34:
  %t44 = icmp eq i64 %t10, 4
  br i1 %t44, label %case.42, label %next.43
case.42:
  %t45 = inttoptr i64 %t7 to ptr
  %t46 = getelementptr { i64, i64 }, ptr %t45, i32 0, i32 1
  %t47 = load i64, ptr %t46
  store i64 %t47, ptr %slot48
  %t49 = load i64, ptr %slot48
  ret i64 %t49
next.43:
  %t52 = icmp eq i64 %t10, 9
  br i1 %t52, label %case.50, label %next.51
case.50:
  %t53 = inttoptr i64 %t7 to ptr
  %t54 = getelementptr { i64, i64, i64 }, ptr %t53, i32 0, i32 1
  %t55 = load i64, ptr %t54
  store i64 %t55, ptr %slot56
  %t57 = inttoptr i64 %t7 to ptr
  %t58 = getelementptr { i64, i64, i64 }, ptr %t57, i32 0, i32 2
  %t59 = load i64, ptr %t58
  store i64 %t59, ptr %slot60
  %t61 = load i64, ptr %slot1
  %t62 = load i64, ptr %slot60
  %t63 = load i64, ptr %slot3
  %t64 = call i64 @"k.Prover.expression"(i64 %t61, i64 %t62, i64 %t63)
  store i64 %t64, ptr %slot65
  %t66 = load i64, ptr %slot56
  %t67 = call i64 @kern_string_literal(ptr @.string.258, i64 1)
  %t68 = call i64 @kern_string_compare(i64 %t66, i64 %t67)
  %t69 = icmp eq i64 %t68, 0
  %t70 = zext i1 %t69 to i64
  %t71 = icmp ne i64 %t70, 0
  br i1 %t71, label %then.72, label %else.73
then.72:
  %t75 = call i64 @kern_string_literal(ptr @.string.259, i64 2)
  %t76 = load i64, ptr %slot65
  %t77 = call i64 @kern_string_concat(i64 %t75, i64 %t76)
  %t78 = call i64 @kern_string_literal(ptr @.string.260, i64 1)
  %t79 = call i64 @kern_string_concat(i64 %t77, i64 %t78)
  ret i64 %t79
else.73:
  br label %end.74
end.74:
  %t80 = call i64 @kern_string_literal(ptr @.string.261, i64 2)
  %t81 = load i64, ptr %slot65
  %t82 = call i64 @kern_string_concat(i64 %t80, i64 %t81)
  %t83 = call i64 @kern_string_literal(ptr @.string.262, i64 1)
  %t84 = call i64 @kern_string_concat(i64 %t82, i64 %t83)
  ret i64 %t84
next.51:
  %t87 = icmp eq i64 %t10, 8
  br i1 %t87, label %case.85, label %next.86
case.85:
  %t88 = inttoptr i64 %t7 to ptr
  %t89 = getelementptr { i64, i64, i64, i64 }, ptr %t88, i32 0, i32 1
  %t90 = load i64, ptr %t89
  store i64 %t90, ptr %slot91
  %t92 = inttoptr i64 %t7 to ptr
  %t93 = getelementptr { i64, i64, i64, i64 }, ptr %t92, i32 0, i32 2
  %t94 = load i64, ptr %t93
  store i64 %t94, ptr %slot95
  %t96 = inttoptr i64 %t7 to ptr
  %t97 = getelementptr { i64, i64, i64, i64 }, ptr %t96, i32 0, i32 3
  %t98 = load i64, ptr %t97
  store i64 %t98, ptr %slot99
  %t100 = load i64, ptr %slot1
  %t101 = load i64, ptr %slot95
  %t102 = load i64, ptr %slot3
  %t103 = call i64 @"k.Prover.expression"(i64 %t100, i64 %t101, i64 %t102)
  store i64 %t103, ptr %slot104
  %t105 = load i64, ptr %slot1
  %t106 = load i64, ptr %slot99
  %t107 = load i64, ptr %slot3
  %t108 = call i64 @"k.Prover.expression"(i64 %t105, i64 %t106, i64 %t107)
  store i64 %t108, ptr %slot109
  %t112 = load i64, ptr %slot91
  %t113 = call i64 @kern_string_literal(ptr @.string.263, i64 1)
  %t114 = call i64 @kern_string_compare(i64 %t112, i64 %t113)
  %t115 = icmp eq i64 %t114, 0
  %t116 = zext i1 %t115 to i64
  store i64 %t116, ptr %slot111
  %t117 = icmp ne i64 %t116, 0
  br i1 %t117, label %logic.119, label %right.118
right.118:
  %t120 = load i64, ptr %slot91
  %t121 = call i64 @kern_string_literal(ptr @.string.264, i64 1)
  %t122 = call i64 @kern_string_compare(i64 %t120, i64 %t121)
  %t123 = icmp eq i64 %t122, 0
  %t124 = zext i1 %t123 to i64
  store i64 %t124, ptr %slot111
  br label %logic.119
logic.119:
  %t125 = load i64, ptr %slot111
  store i64 %t125, ptr %slot110
  %t126 = icmp ne i64 %t125, 0
  br i1 %t126, label %logic.128, label %right.127
right.127:
  %t129 = load i64, ptr %slot91
  %t130 = call i64 @kern_string_literal(ptr @.string.265, i64 1)
  %t131 = call i64 @kern_string_compare(i64 %t129, i64 %t130)
  %t132 = icmp eq i64 %t131, 0
  %t133 = zext i1 %t132 to i64
  store i64 %t133, ptr %slot110
  br label %logic.128
logic.128:
  %t134 = load i64, ptr %slot110
  %t135 = icmp ne i64 %t134, 0
  br i1 %t135, label %then.136, label %else.137
then.136:
  %t139 = call i64 @kern_string_literal(ptr @.string.266, i64 1)
  %t140 = load i64, ptr %slot104
  %t141 = call i64 @kern_string_concat(i64 %t139, i64 %t140)
  %t142 = call i64 @kern_string_literal(ptr @.string.267, i64 1)
  %t143 = call i64 @kern_string_concat(i64 %t141, i64 %t142)
  %t144 = load i64, ptr %slot91
  %t145 = call i64 @kern_string_concat(i64 %t143, i64 %t144)
  %t146 = call i64 @kern_string_literal(ptr @.string.268, i64 1)
  %t147 = call i64 @kern_string_concat(i64 %t145, i64 %t146)
  %t148 = load i64, ptr %slot109
  %t149 = call i64 @kern_string_concat(i64 %t147, i64 %t148)
  %t150 = call i64 @kern_string_literal(ptr @.string.269, i64 1)
  %t151 = call i64 @kern_string_concat(i64 %t149, i64 %t150)
  ret i64 %t151
else.137:
  br label %end.138
end.138:
  %t152 = load i64, ptr %slot91
  %t153 = call i64 @kern_string_literal(ptr @.string.270, i64 1)
  %t154 = call i64 @kern_string_compare(i64 %t152, i64 %t153)
  %t155 = icmp eq i64 %t154, 0
  %t156 = zext i1 %t155 to i64
  %t157 = icmp ne i64 %t156, 0
  br i1 %t157, label %then.158, label %else.159
then.158:
  %t161 = call i64 @kern_string_literal(ptr @.string.271, i64 10)
  %t162 = load i64, ptr %slot104
  %t163 = call i64 @kern_string_concat(i64 %t161, i64 %t162)
  %t164 = call i64 @kern_string_literal(ptr @.string.272, i64 1)
  %t165 = call i64 @kern_string_concat(i64 %t163, i64 %t164)
  %t166 = load i64, ptr %slot109
  %t167 = call i64 @kern_string_concat(i64 %t165, i64 %t166)
  %t168 = call i64 @kern_string_literal(ptr @.string.273, i64 1)
  %t169 = call i64 @kern_string_concat(i64 %t167, i64 %t168)
  ret i64 %t169
else.159:
  br label %end.160
end.160:
  %t170 = load i64, ptr %slot91
  %t171 = call i64 @kern_string_literal(ptr @.string.274, i64 1)
  %t172 = call i64 @kern_string_compare(i64 %t170, i64 %t171)
  %t173 = icmp eq i64 %t172, 0
  %t174 = zext i1 %t173 to i64
  %t175 = icmp ne i64 %t174, 0
  br i1 %t175, label %then.176, label %else.177
then.176:
  %t179 = call i64 @kern_string_literal(ptr @.string.275, i64 10)
  %t180 = load i64, ptr %slot104
  %t181 = call i64 @kern_string_concat(i64 %t179, i64 %t180)
  %t182 = call i64 @kern_string_literal(ptr @.string.276, i64 1)
  %t183 = call i64 @kern_string_concat(i64 %t181, i64 %t182)
  %t184 = load i64, ptr %slot109
  %t185 = call i64 @kern_string_concat(i64 %t183, i64 %t184)
  %t186 = call i64 @kern_string_literal(ptr @.string.277, i64 1)
  %t187 = call i64 @kern_string_concat(i64 %t185, i64 %t186)
  ret i64 %t187
else.177:
  br label %end.178
end.178:
  %t189 = load i64, ptr %slot91
  %t190 = call i64 @kern_string_literal(ptr @.string.278, i64 2)
  %t191 = call i64 @kern_string_compare(i64 %t189, i64 %t190)
  %t192 = icmp eq i64 %t191, 0
  %t193 = zext i1 %t192 to i64
  store i64 %t193, ptr %slot188
  %t194 = icmp ne i64 %t193, 0
  br i1 %t194, label %logic.196, label %right.195
right.195:
  %t197 = load i64, ptr %slot91
  %t198 = call i64 @kern_string_literal(ptr @.string.279, i64 2)
  %t199 = call i64 @kern_string_compare(i64 %t197, i64 %t198)
  %t200 = icmp eq i64 %t199, 0
  %t201 = zext i1 %t200 to i64
  store i64 %t201, ptr %slot188
  br label %logic.196
logic.196:
  %t202 = load i64, ptr %slot188
  %t203 = icmp ne i64 %t202, 0
  br i1 %t203, label %then.204, label %else.205
then.204:
  %t207 = call i64 @kern_string_literal(ptr @.string.280, i64 1)
  %t208 = load i64, ptr %slot104
  %t209 = call i64 @kern_string_concat(i64 %t207, i64 %t208)
  %t210 = call i64 @kern_string_literal(ptr @.string.281, i64 1)
  %t211 = call i64 @kern_string_concat(i64 %t209, i64 %t210)
  %t212 = load i64, ptr %slot91
  %t213 = call i64 @kern_string_concat(i64 %t211, i64 %t212)
  %t214 = call i64 @kern_string_literal(ptr @.string.282, i64 1)
  %t215 = call i64 @kern_string_concat(i64 %t213, i64 %t214)
  %t216 = load i64, ptr %slot109
  %t217 = call i64 @kern_string_concat(i64 %t215, i64 %t216)
  %t218 = call i64 @kern_string_literal(ptr @.string.283, i64 1)
  %t219 = call i64 @kern_string_concat(i64 %t217, i64 %t218)
  ret i64 %t219
else.205:
  br label %end.206
end.206:
  %t223 = load i64, ptr %slot91
  %t224 = call i64 @kern_string_literal(ptr @.string.284, i64 1)
  %t225 = call i64 @kern_string_compare(i64 %t223, i64 %t224)
  %t226 = icmp eq i64 %t225, 0
  %t227 = zext i1 %t226 to i64
  store i64 %t227, ptr %slot222
  %t228 = icmp ne i64 %t227, 0
  br i1 %t228, label %logic.230, label %right.229
right.229:
  %t231 = load i64, ptr %slot91
  %t232 = call i64 @kern_string_literal(ptr @.string.285, i64 2)
  %t233 = call i64 @kern_string_compare(i64 %t231, i64 %t232)
  %t234 = icmp eq i64 %t233, 0
  %t235 = zext i1 %t234 to i64
  store i64 %t235, ptr %slot222
  br label %logic.230
logic.230:
  %t236 = load i64, ptr %slot222
  store i64 %t236, ptr %slot221
  %t237 = icmp ne i64 %t236, 0
  br i1 %t237, label %logic.239, label %right.238
right.238:
  %t240 = load i64, ptr %slot91
  %t241 = call i64 @kern_string_literal(ptr @.string.286, i64 1)
  %t242 = call i64 @kern_string_compare(i64 %t240, i64 %t241)
  %t243 = icmp eq i64 %t242, 0
  %t244 = zext i1 %t243 to i64
  store i64 %t244, ptr %slot221
  br label %logic.239
logic.239:
  %t245 = load i64, ptr %slot221
  store i64 %t245, ptr %slot220
  %t246 = icmp ne i64 %t245, 0
  br i1 %t246, label %logic.248, label %right.247
right.247:
  %t249 = load i64, ptr %slot91
  %t250 = call i64 @kern_string_literal(ptr @.string.287, i64 2)
  %t251 = call i64 @kern_string_compare(i64 %t249, i64 %t250)
  %t252 = icmp eq i64 %t251, 0
  %t253 = zext i1 %t252 to i64
  store i64 %t253, ptr %slot220
  br label %logic.248
logic.248:
  %t254 = load i64, ptr %slot220
  %t255 = icmp ne i64 %t254, 0
  br i1 %t255, label %then.256, label %else.257
then.256:
  %t259 = call i64 @kern_string_literal(ptr @.string.288, i64 9)
  %t260 = load i64, ptr %slot104
  %t261 = call i64 @kern_string_concat(i64 %t259, i64 %t260)
  %t262 = call i64 @kern_string_literal(ptr @.string.289, i64 1)
  %t263 = call i64 @kern_string_concat(i64 %t261, i64 %t262)
  %t264 = load i64, ptr %slot91
  %t265 = call i64 @kern_string_concat(i64 %t263, i64 %t264)
  %t266 = call i64 @kern_string_literal(ptr @.string.290, i64 1)
  %t267 = call i64 @kern_string_concat(i64 %t265, i64 %t266)
  %t268 = load i64, ptr %slot109
  %t269 = call i64 @kern_string_concat(i64 %t267, i64 %t268)
  %t270 = call i64 @kern_string_literal(ptr @.string.291, i64 2)
  %t271 = call i64 @kern_string_concat(i64 %t269, i64 %t270)
  ret i64 %t271
else.257:
  br label %end.258
end.258:
  %t272 = load i64, ptr %slot91
  %t273 = call i64 @kern_string_literal(ptr @.string.292, i64 3)
  %t274 = call i64 @kern_string_compare(i64 %t272, i64 %t273)
  %t275 = icmp eq i64 %t274, 0
  %t276 = zext i1 %t275 to i64
  %t277 = icmp ne i64 %t276, 0
  br i1 %t277, label %then.278, label %else.279
then.278:
  %t281 = call i64 @kern_string_literal(ptr @.string.293, i64 1)
  %t282 = load i64, ptr %slot104
  %t283 = call i64 @kern_string_concat(i64 %t281, i64 %t282)
  %t284 = call i64 @kern_string_literal(ptr @.string.294, i64 4)
  %t285 = call i64 @kern_string_concat(i64 %t283, i64 %t284)
  %t286 = load i64, ptr %slot109
  %t287 = call i64 @kern_string_concat(i64 %t285, i64 %t286)
  %t288 = call i64 @kern_string_literal(ptr @.string.295, i64 1)
  %t289 = call i64 @kern_string_concat(i64 %t287, i64 %t288)
  ret i64 %t289
else.279:
  br label %end.280
end.280:
  %t290 = load i64, ptr %slot91
  %t291 = call i64 @kern_string_literal(ptr @.string.296, i64 2)
  %t292 = call i64 @kern_string_compare(i64 %t290, i64 %t291)
  %t293 = icmp eq i64 %t292, 0
  %t294 = zext i1 %t293 to i64
  %t295 = icmp ne i64 %t294, 0
  br i1 %t295, label %then.296, label %else.297
then.296:
  %t299 = call i64 @kern_string_literal(ptr @.string.297, i64 1)
  %t300 = load i64, ptr %slot104
  %t301 = call i64 @kern_string_concat(i64 %t299, i64 %t300)
  %t302 = call i64 @kern_string_literal(ptr @.string.298, i64 4)
  %t303 = call i64 @kern_string_concat(i64 %t301, i64 %t302)
  %t304 = load i64, ptr %slot109
  %t305 = call i64 @kern_string_concat(i64 %t303, i64 %t304)
  %t306 = call i64 @kern_string_literal(ptr @.string.299, i64 1)
  %t307 = call i64 @kern_string_concat(i64 %t305, i64 %t306)
  ret i64 %t307
else.297:
  br label %end.298
end.298:
  %t308 = load i64, ptr %slot91
  %t309 = call i64 @kern_string_literal(ptr @.string.300, i64 1)
  %t310 = call i64 @kern_string_compare(i64 %t308, i64 %t309)
  %t311 = icmp eq i64 %t310, 0
  %t312 = zext i1 %t311 to i64
  %t313 = icmp ne i64 %t312, 0
  br i1 %t313, label %then.314, label %else.315
then.314:
  %t317 = call i64 @kern_string_literal(ptr @.string.301, i64 1)
  %t318 = load i64, ptr %slot104
  %t319 = call i64 @kern_string_concat(i64 %t317, i64 %t318)
  %t320 = call i64 @kern_string_literal(ptr @.string.302, i64 3)
  %t321 = call i64 @kern_string_concat(i64 %t319, i64 %t320)
  %t322 = load i64, ptr %slot109
  %t323 = call i64 @kern_string_concat(i64 %t321, i64 %t322)
  %t324 = call i64 @kern_string_literal(ptr @.string.303, i64 1)
  %t325 = call i64 @kern_string_concat(i64 %t323, i64 %t324)
  ret i64 %t325
else.315:
  br label %end.316
end.316:
  %t326 = load i64, ptr %slot1
  %t327 = load i64, ptr %slot91
  %t328 = call i64 @kern_string_literal(ptr @.string.304, i64 27)
  %t329 = call i64 @kern_string_concat(i64 %t327, i64 %t328)
  %t330 = call i64 @"k.Prover.fail"(i64 %t326, i64 %t329)
  br label %matched.8
next.86:
  %t333 = icmp eq i64 %t10, 7
  br i1 %t333, label %case.331, label %next.332
case.331:
  %t334 = inttoptr i64 %t7 to ptr
  %t335 = getelementptr { i64, i64, i64 }, ptr %t334, i32 0, i32 1
  %t336 = load i64, ptr %t335
  store i64 %t336, ptr %slot337
  %t338 = inttoptr i64 %t7 to ptr
  %t339 = getelementptr { i64, i64, i64 }, ptr %t338, i32 0, i32 2
  %t340 = load i64, ptr %t339
  store i64 %t340, ptr %slot341
  %t342 = load i64, ptr %slot1
  %t343 = load i64, ptr %slot337
  %t344 = load i64, ptr %slot341
  %t345 = load i64, ptr %slot3
  %t346 = call i64 @"k.Prover.call"(i64 %t342, i64 %t343, i64 %t344, i64 %t345)
  ret i64 %t346
next.332:
  br i1 true, label %case.347, label %next.348
case.347:
  %t349 = load i64, ptr %slot1
  %t350 = call i64 @kern_string_literal(ptr @.string.305, i64 42)
  %t351 = call i64 @"k.Prover.fail"(i64 %t349, i64 %t350)
  br label %matched.8
next.348:
  %t352 = call i64 @kern_string_literal(ptr @.string.306, i64 15)
  call void @kern_panic(i64 %t352)
  unreachable
matched.8:
  %t353 = call i64 @kern_string_literal(ptr @.string.307, i64 0)
  ret i64 %t353
}

define internal i64 @"k.Prover.call"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot6 = alloca i64
  %slot20 = alloca i64
  %slot50 = alloca i64
  %slot55 = alloca i64
  %slot56 = alloca i64
  %slot69 = alloca i64
  %slot74 = alloca i64
  %slot83 = alloca i64
  %slot87 = alloca i64
  %slot89 = alloca i64
  %slot103 = alloca i64
  %slot105 = alloca i64
  %slot117 = alloca i64
  %slot169 = alloca i64
  %slot170 = alloca i64
  %slot179 = alloca i64
  %slot224 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = call i64 @kern_string_literal(ptr @.string.308, i64 0)
  store i64 %t5, ptr %slot6
  %t7 = load i64, ptr %slot2
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64 }, ptr %t8, i32 0, i32 0
  %t10 = load i64, ptr %t9
  %t12 = inttoptr i64 %t10 to ptr
  %t13 = load i64, ptr %t12
  %t16 = icmp eq i64 %t13, 4
  br i1 %t16, label %case.14, label %next.15
case.14:
  %t17 = inttoptr i64 %t10 to ptr
  %t18 = getelementptr { i64, i64 }, ptr %t17, i32 0, i32 1
  %t19 = load i64, ptr %t18
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot20
  store i64 %t21, ptr %slot6
  br label %matched.11
next.15:
  br i1 true, label %case.22, label %next.23
case.22:
  %t24 = load i64, ptr %slot1
  %t25 = call i64 @kern_string_literal(ptr @.string.309, i64 49)
  %t26 = call i64 @"k.Prover.fail"(i64 %t24, i64 %t25)
  br label %matched.11
next.23:
  %t27 = call i64 @kern_string_literal(ptr @.string.310, i64 15)
  call void @kern_panic(i64 %t27)
  unreachable
matched.11:
  %t28 = load i64, ptr %slot1
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr { i64, i64 }, ptr %t29, i32 0, i32 1
  %t31 = load i64, ptr %t30
  %t32 = load i64, ptr %slot6
  %t33 = call i64 @kern_map_contains(i64 %t31, i64 %t32)
  %t34 = xor i64 %t33, 1
  %t35 = icmp ne i64 %t34, 0
  br i1 %t35, label %then.36, label %else.37
then.36:
  %t39 = load i64, ptr %slot1
  %t40 = call i64 @kern_string_literal(ptr @.string.311, i64 17)
  %t41 = load i64, ptr %slot6
  %t42 = call i64 @kern_string_concat(i64 %t40, i64 %t41)
  %t43 = call i64 @"k.Prover.fail"(i64 %t39, i64 %t42)
  br label %end.38
else.37:
  br label %end.38
end.38:
  %t44 = load i64, ptr %slot1
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr { i64, i64 }, ptr %t45, i32 0, i32 1
  %t47 = load i64, ptr %t46
  %t48 = load i64, ptr %slot6
  %t49 = call i64 @kern_map_get(i64 %t47, i64 %t48)
  store i64 %t49, ptr %slot50
  %t51 = load i64, ptr %slot4
  %t52 = load i64, ptr %slot6
  %t53 = call i64 @"k.add_unique"(i64 %t51, i64 %t52)
  %t54 = call i64 @kern_list_new()
  store i64 %t54, ptr %slot55
  %t57 = load i64, ptr %slot50
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t58, i32 0, i32 1
  %t60 = load i64, ptr %t59
  store i64 0, ptr %slot56
  %t61 = call i64 @kern_list_length(i64 %t60)
  br label %for.62
for.62:
  %t66 = load i64, ptr %slot56
  %t67 = icmp slt i64 %t66, %t61
  br i1 %t67, label %body.63, label %done.65
body.63:
  %t68 = call i64 @kern_list_get(i64 %t60, i64 %t66)
  store i64 %t68, ptr %slot69
  %t70 = load i64, ptr %slot55
  %t71 = call i64 @kern_string_literal(ptr @.string.312, i64 0)
  call void @kern_list_append(i64 %t70, i64 %t71)
  br label %step.64
step.64:
  %t72 = load i64, ptr %slot56
  %t73 = add i64 %t72, 1
  store i64 %t73, ptr %slot56
  br label %for.62
done.65:
  %t75 = load i64, ptr %slot3
  %t76 = call i64 @kern_list_length(i64 %t75)
  store i64 0, ptr %slot74
  br label %for.77
for.77:
  %t81 = load i64, ptr %slot74
  %t82 = icmp slt i64 %t81, %t76
  br i1 %t82, label %body.78, label %done.80
body.78:
  store i64 %t81, ptr %slot83
  %t84 = load i64, ptr %slot3
  %t85 = load i64, ptr %slot83
  %t86 = call i64 @kern_list_get(i64 %t84, i64 %t85)
  store i64 %t86, ptr %slot87
  %t88 = load i64, ptr %slot83
  store i64 %t88, ptr %slot89
  %t90 = load i64, ptr %slot87
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr { i64, i64 }, ptr %t91, i32 0, i32 0
  %t93 = load i64, ptr %t92
  %t95 = inttoptr i64 %t93 to ptr
  %t96 = load i64, ptr %t95
  %t99 = icmp eq i64 %t96, 1
  br i1 %t99, label %case.97, label %next.98
case.97:
  %t100 = inttoptr i64 %t93 to ptr
  %t101 = getelementptr { i64, i64 }, ptr %t100, i32 0, i32 1
  %t102 = load i64, ptr %t101
  store i64 %t102, ptr %slot103
  %t104 = sub i64 0, 1
  store i64 %t104, ptr %slot89
  %t106 = load i64, ptr %slot50
  %t107 = inttoptr i64 %t106 to ptr
  %t108 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t107, i32 0, i32 1
  %t109 = load i64, ptr %t108
  %t110 = call i64 @kern_list_length(i64 %t109)
  store i64 0, ptr %slot105
  br label %for.111
for.111:
  %t115 = load i64, ptr %slot105
  %t116 = icmp slt i64 %t115, %t110
  br i1 %t116, label %body.112, label %done.114
body.112:
  store i64 %t115, ptr %slot117
  %t118 = load i64, ptr %slot50
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t119, i32 0, i32 1
  %t121 = load i64, ptr %t120
  %t122 = load i64, ptr %slot117
  %t123 = call i64 @kern_list_get(i64 %t121, i64 %t122)
  %t124 = inttoptr i64 %t123 to ptr
  %t125 = getelementptr { i64, i64, i64, i64 }, ptr %t124, i32 0, i32 0
  %t126 = load i64, ptr %t125
  %t127 = load i64, ptr %slot103
  %t128 = call i64 @kern_string_compare(i64 %t126, i64 %t127)
  %t129 = icmp eq i64 %t128, 0
  %t130 = zext i1 %t129 to i64
  %t131 = icmp ne i64 %t130, 0
  br i1 %t131, label %then.132, label %else.133
then.132:
  %t135 = load i64, ptr %slot117
  store i64 %t135, ptr %slot89
  br label %end.134
else.133:
  br label %end.134
end.134:
  br label %step.113
step.113:
  %t136 = load i64, ptr %slot105
  %t137 = add i64 %t136, 1
  store i64 %t137, ptr %slot105
  br label %for.111
done.114:
  %t138 = load i64, ptr %slot89
  %t139 = icmp slt i64 %t138, 0
  %t140 = zext i1 %t139 to i64
  %t141 = icmp ne i64 %t140, 0
  br i1 %t141, label %then.142, label %else.143
then.142:
  %t145 = load i64, ptr %slot1
  %t146 = load i64, ptr %slot6
  %t147 = call i64 @kern_string_literal(ptr @.string.313, i64 18)
  %t148 = call i64 @kern_string_concat(i64 %t146, i64 %t147)
  %t149 = load i64, ptr %slot103
  %t150 = call i64 @kern_string_concat(i64 %t148, i64 %t149)
  %t151 = call i64 @"k.Prover.fail"(i64 %t145, i64 %t150)
  br label %end.144
else.143:
  br label %end.144
end.144:
  br label %matched.94
next.98:
  %t154 = icmp eq i64 %t96, 0
  br i1 %t154, label %case.152, label %next.153
case.152:
  br label %matched.94
next.153:
  %t155 = call i64 @kern_string_literal(ptr @.string.314, i64 15)
  call void @kern_panic(i64 %t155)
  unreachable
matched.94:
  %t156 = load i64, ptr %slot1
  %t157 = load i64, ptr %slot87
  %t158 = inttoptr i64 %t157 to ptr
  %t159 = getelementptr { i64, i64 }, ptr %t158, i32 0, i32 1
  %t160 = load i64, ptr %t159
  %t161 = load i64, ptr %slot4
  %t162 = call i64 @"k.Prover.expression"(i64 %t156, i64 %t160, i64 %t161)
  %t163 = load i64, ptr %slot55
  %t164 = load i64, ptr %slot89
  call void @kern_list_set(i64 %t163, i64 %t164, i64 %t162)
  br label %step.79
step.79:
  %t165 = load i64, ptr %slot74
  %t166 = add i64 %t165, 1
  store i64 %t166, ptr %slot74
  br label %for.77
done.80:
  %t167 = call i64 @kern_list_new()
  %t168 = load i64, ptr %slot6
  call void @kern_list_append(i64 %t167, i64 %t168)
  store i64 %t167, ptr %slot169
  %t171 = load i64, ptr %slot55
  %t172 = call i64 @kern_list_length(i64 %t171)
  store i64 0, ptr %slot170
  br label %for.173
for.173:
  %t177 = load i64, ptr %slot170
  %t178 = icmp slt i64 %t177, %t172
  br i1 %t178, label %body.174, label %done.176
body.174:
  store i64 %t177, ptr %slot179
  %t180 = load i64, ptr %slot55
  %t181 = load i64, ptr %slot179
  %t182 = call i64 @kern_list_get(i64 %t180, i64 %t181)
  %t183 = call i64 @kern_string_literal(ptr @.string.315, i64 0)
  %t184 = call i64 @kern_string_compare(i64 %t182, i64 %t183)
  %t185 = icmp ne i64 %t184, 0
  %t186 = zext i1 %t185 to i64
  %t187 = icmp ne i64 %t186, 0
  br i1 %t187, label %then.188, label %else.189
then.188:
  %t191 = load i64, ptr %slot169
  %t192 = load i64, ptr %slot55
  %t193 = load i64, ptr %slot179
  %t194 = call i64 @kern_list_get(i64 %t192, i64 %t193)
  call void @kern_list_append(i64 %t191, i64 %t194)
  br label %end.190
else.189:
  %t195 = load i64, ptr %slot50
  %t196 = inttoptr i64 %t195 to ptr
  %t197 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t196, i32 0, i32 1
  %t198 = load i64, ptr %t197
  %t199 = load i64, ptr %slot179
  %t200 = call i64 @kern_list_get(i64 %t198, i64 %t199)
  %t201 = inttoptr i64 %t200 to ptr
  %t202 = getelementptr { i64, i64, i64, i64 }, ptr %t201, i32 0, i32 3
  %t203 = load i64, ptr %t202
  %t204 = inttoptr i64 %t203 to ptr
  %t205 = load i64, ptr %t204
  %t206 = icmp ne i64 %t205, 0
  br i1 %t206, label %present.208, label %missing.207
missing.207:
  %t209 = load i64, ptr %slot1
  %t210 = load i64, ptr %slot6
  %t211 = load i64, ptr %slot50
  %t212 = inttoptr i64 %t211 to ptr
  %t213 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t212, i32 0, i32 1
  %t214 = load i64, ptr %t213
  %t215 = load i64, ptr %slot179
  %t216 = call i64 @kern_list_get(i64 %t214, i64 %t215)
  %t217 = inttoptr i64 %t216 to ptr
  %t218 = getelementptr { i64, i64, i64, i64 }, ptr %t217, i32 0, i32 0
  %t219 = load i64, ptr %t218
  %t220 = call i64 @"k.Prover.missing_parameter"(i64 %t209, i64 %t210, i64 %t219)
  ret i64 %t220
present.208:
  %t221 = inttoptr i64 %t203 to ptr
  %t222 = getelementptr { i64, i64 }, ptr %t221, i32 0, i32 1
  %t223 = load i64, ptr %t222
  store i64 %t223, ptr %slot224
  %t225 = load i64, ptr %slot169
  %t226 = load i64, ptr %slot1
  %t227 = load i64, ptr %slot224
  %t228 = load i64, ptr %slot4
  %t229 = call i64 @"k.Prover.expression"(i64 %t226, i64 %t227, i64 %t228)
  call void @kern_list_append(i64 %t225, i64 %t229)
  br label %end.190
end.190:
  br label %step.175
step.175:
  %t230 = load i64, ptr %slot170
  %t231 = add i64 %t230, 1
  store i64 %t231, ptr %slot170
  br label %for.173
done.176:
  %t232 = call i64 @kern_string_literal(ptr @.string.316, i64 1)
  %t233 = load i64, ptr %slot169
  %t234 = call i64 @kern_string_literal(ptr @.string.317, i64 1)
  %t235 = call i64 @kern_string_join(i64 %t233, i64 %t234)
  %t236 = call i64 @kern_string_concat(i64 %t232, i64 %t235)
  %t237 = call i64 @kern_string_literal(ptr @.string.318, i64 1)
  %t238 = call i64 @kern_string_concat(i64 %t236, i64 %t237)
  ret i64 %t238
}

define internal i64 @"k.Prover.missing_parameter"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_literal(ptr @.string.319, i64 7)
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot3
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Prover.fail"(i64 %t4, i64 %t9)
  %t11 = call i64 @kern_string_literal(ptr @.string.320, i64 0)
  ret i64 %t11
}

define internal i64 @"k.Prover.body"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot17 = alloca i64
  %slot31 = alloca i64
  %slot47 = alloca i64
  %slot58 = alloca i64
  %slot62 = alloca i64
  %slot66 = alloca i64
  %slot70 = alloca i64
  %slot74 = alloca i64
  %slot75 = alloca i64
  %slot98 = alloca i64
  %slot123 = alloca i64
  %slot127 = alloca i64
  %slot131 = alloca i64
  %slot136 = alloca i64
  %slot143 = alloca i64
  %slot150 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_list_length(i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.321, i64 55)
  %t14 = call i64 @"k.Prover.fail"(i64 %t12, i64 %t13)
  br label %end.11
else.10:
  br label %end.11
end.11:
  %t15 = load i64, ptr %slot2
  %t16 = call i64 @kern_list_get(i64 %t15, i64 0)
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot17
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64 }, ptr %t19, i32 0, i32 0
  %t21 = load i64, ptr %t20
  %t23 = inttoptr i64 %t21 to ptr
  %t24 = load i64, ptr %t23
  %t27 = icmp eq i64 %t24, 3
  br i1 %t27, label %case.25, label %next.26
case.25:
  %t28 = inttoptr i64 %t21 to ptr
  %t29 = getelementptr { i64, i64 }, ptr %t28, i32 0, i32 1
  %t30 = load i64, ptr %t29
  store i64 %t30, ptr %slot31
  %t32 = load i64, ptr %slot31
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = load i64, ptr %t33
  %t35 = icmp ne i64 %t34, 0
  br i1 %t35, label %present.37, label %missing.36
missing.36:
  %t38 = load i64, ptr %slot1
  %t39 = load i64, ptr %slot17
  %t40 = inttoptr i64 %t39 to ptr
  %t41 = getelementptr { i64, i64 }, ptr %t40, i32 0, i32 1
  %t42 = load i64, ptr %t41
  %t43 = call i64 @"k.Prover.unsupported"(i64 %t38, i64 %t42)
  ret i64 %t43
present.37:
  %t44 = inttoptr i64 %t32 to ptr
  %t45 = getelementptr { i64, i64 }, ptr %t44, i32 0, i32 1
  %t46 = load i64, ptr %t45
  store i64 %t46, ptr %slot47
  %t48 = load i64, ptr %slot1
  %t49 = load i64, ptr %slot47
  %t50 = load i64, ptr %slot3
  %t51 = call i64 @"k.Prover.expression"(i64 %t48, i64 %t49, i64 %t50)
  ret i64 %t51
next.26:
  %t54 = icmp eq i64 %t24, 0
  br i1 %t54, label %case.52, label %next.53
case.52:
  %t55 = inttoptr i64 %t21 to ptr
  %t56 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t55, i32 0, i32 1
  %t57 = load i64, ptr %t56
  store i64 %t57, ptr %slot58
  %t59 = inttoptr i64 %t21 to ptr
  %t60 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t59, i32 0, i32 2
  %t61 = load i64, ptr %t60
  store i64 %t61, ptr %slot62
  %t63 = inttoptr i64 %t21 to ptr
  %t64 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t63, i32 0, i32 3
  %t65 = load i64, ptr %t64
  store i64 %t65, ptr %slot66
  %t67 = inttoptr i64 %t21 to ptr
  %t68 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t67, i32 0, i32 4
  %t69 = load i64, ptr %t68
  store i64 %t69, ptr %slot70
  %t71 = inttoptr i64 %t21 to ptr
  %t72 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t71, i32 0, i32 5
  %t73 = load i64, ptr %t72
  store i64 %t73, ptr %slot74
  %t76 = load i64, ptr %slot62
  store i64 %t76, ptr %slot75
  %t77 = icmp ne i64 %t76, 0
  br i1 %t77, label %logic.79, label %right.78
right.78:
  %t80 = load i64, ptr %slot74
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = load i64, ptr %t81
  store i64 %t82, ptr %slot75
  br label %logic.79
logic.79:
  %t83 = load i64, ptr %slot75
  %t84 = icmp ne i64 %t83, 0
  br i1 %t84, label %then.85, label %else.86
then.85:
  %t88 = load i64, ptr %slot1
  %t89 = load i64, ptr %slot17
  %t90 = inttoptr i64 %t89 to ptr
  %t91 = getelementptr { i64, i64 }, ptr %t90, i32 0, i32 1
  %t92 = load i64, ptr %t91
  %t93 = call i64 @"k.Prover.unsupported"(i64 %t88, i64 %t92)
  ret i64 %t93
else.86:
  br label %end.87
end.87:
  %t94 = load i64, ptr %slot1
  %t95 = load i64, ptr %slot70
  %t96 = load i64, ptr %slot3
  %t97 = call i64 @"k.Prover.expression"(i64 %t94, i64 %t95, i64 %t96)
  store i64 %t97, ptr %slot98
  %t99 = call i64 @kern_string_literal(ptr @.string.322, i64 5)
  %t100 = load i64, ptr %slot58
  %t101 = call i64 @kern_string_concat(i64 %t99, i64 %t100)
  %t102 = call i64 @kern_string_literal(ptr @.string.323, i64 4)
  %t103 = call i64 @kern_string_concat(i64 %t101, i64 %t102)
  %t104 = load i64, ptr %slot98
  %t105 = call i64 @kern_string_concat(i64 %t103, i64 %t104)
  %t106 = call i64 @kern_string_literal(ptr @.string.324, i64 2)
  %t107 = call i64 @kern_string_concat(i64 %t105, i64 %t106)
  %t108 = load i64, ptr %slot1
  %t109 = call i64 @kern_list_new()
  %t110 = load i64, ptr %slot2
  %t111 = call i64 @"k.followed_by"(i64 %t109, i64 %t110, i64 1)
  %t112 = load i64, ptr %slot3
  %t113 = call i64 @"k.Prover.body"(i64 %t108, i64 %t111, i64 %t112)
  %t114 = call i64 @kern_string_concat(i64 %t107, i64 %t113)
  %t115 = call i64 @kern_string_literal(ptr @.string.325, i64 1)
  %t116 = call i64 @kern_string_concat(i64 %t114, i64 %t115)
  ret i64 %t116
next.53:
  %t119 = icmp eq i64 %t24, 4
  br i1 %t119, label %case.117, label %next.118
case.117:
  %t120 = inttoptr i64 %t21 to ptr
  %t121 = getelementptr { i64, i64, i64, i64 }, ptr %t120, i32 0, i32 1
  %t122 = load i64, ptr %t121
  store i64 %t122, ptr %slot123
  %t124 = inttoptr i64 %t21 to ptr
  %t125 = getelementptr { i64, i64, i64, i64 }, ptr %t124, i32 0, i32 2
  %t126 = load i64, ptr %t125
  store i64 %t126, ptr %slot127
  %t128 = inttoptr i64 %t21 to ptr
  %t129 = getelementptr { i64, i64, i64, i64 }, ptr %t128, i32 0, i32 3
  %t130 = load i64, ptr %t129
  store i64 %t130, ptr %slot131
  %t132 = load i64, ptr %slot1
  %t133 = load i64, ptr %slot123
  %t134 = load i64, ptr %slot3
  %t135 = call i64 @"k.Prover.expression"(i64 %t132, i64 %t133, i64 %t134)
  store i64 %t135, ptr %slot136
  %t137 = load i64, ptr %slot1
  %t138 = load i64, ptr %slot127
  %t139 = load i64, ptr %slot2
  %t140 = call i64 @"k.followed_by"(i64 %t138, i64 %t139, i64 1)
  %t141 = load i64, ptr %slot3
  %t142 = call i64 @"k.Prover.body"(i64 %t137, i64 %t140, i64 %t141)
  store i64 %t142, ptr %slot143
  %t144 = load i64, ptr %slot1
  %t145 = load i64, ptr %slot131
  %t146 = load i64, ptr %slot2
  %t147 = call i64 @"k.followed_by"(i64 %t145, i64 %t146, i64 1)
  %t148 = load i64, ptr %slot3
  %t149 = call i64 @"k.Prover.body"(i64 %t144, i64 %t147, i64 %t148)
  store i64 %t149, ptr %slot150
  %t151 = call i64 @kern_string_literal(ptr @.string.326, i64 4)
  %t152 = load i64, ptr %slot136
  %t153 = call i64 @kern_string_concat(i64 %t151, i64 %t152)
  %t154 = call i64 @kern_string_literal(ptr @.string.327, i64 6)
  %t155 = call i64 @kern_string_concat(i64 %t153, i64 %t154)
  %t156 = load i64, ptr %slot143
  %t157 = call i64 @kern_string_concat(i64 %t155, i64 %t156)
  %t158 = call i64 @kern_string_literal(ptr @.string.328, i64 6)
  %t159 = call i64 @kern_string_concat(i64 %t157, i64 %t158)
  %t160 = load i64, ptr %slot150
  %t161 = call i64 @kern_string_concat(i64 %t159, i64 %t160)
  %t162 = call i64 @kern_string_literal(ptr @.string.329, i64 1)
  %t163 = call i64 @kern_string_concat(i64 %t161, i64 %t162)
  ret i64 %t163
next.118:
  %t166 = icmp eq i64 %t24, 10
  br i1 %t166, label %case.164, label %next.165
case.164:
  %t167 = load i64, ptr %slot1
  %t168 = call i64 @kern_list_new()
  %t169 = load i64, ptr %slot2
  %t170 = call i64 @"k.followed_by"(i64 %t168, i64 %t169, i64 1)
  %t171 = load i64, ptr %slot3
  %t172 = call i64 @"k.Prover.body"(i64 %t167, i64 %t170, i64 %t171)
  ret i64 %t172
next.165:
  br i1 true, label %case.173, label %next.174
case.173:
  %t175 = load i64, ptr %slot1
  %t176 = load i64, ptr %slot17
  %t177 = inttoptr i64 %t176 to ptr
  %t178 = getelementptr { i64, i64 }, ptr %t177, i32 0, i32 1
  %t179 = load i64, ptr %t178
  %t180 = call i64 @"k.Prover.unsupported"(i64 %t175, i64 %t179)
  ret i64 %t180
next.174:
  %t181 = call i64 @kern_string_literal(ptr @.string.330, i64 15)
  call void @kern_panic(i64 %t181)
  unreachable
matched.22:
  unreachable
}

define internal i64 @"k.Prover.unsupported"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.331, i64 5)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_from_int(i64 %t5)
  %t7 = call i64 @kern_string_concat(i64 %t4, i64 %t6)
  %t8 = call i64 @kern_string_literal(ptr @.string.332, i64 54)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Prover.fail"(i64 %t3, i64 %t9)
  %t11 = call i64 @kern_string_literal(ptr @.string.333, i64 0)
  ret i64 %t11
}

define internal i64 @"k.Prover.definition"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot10 = alloca i64
  %slot11 = alloca i64
  %slot24 = alloca i64
  %slot52 = alloca i64
  %slot60 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = call i64 @kern_string_literal(ptr @.string.334, i64 4)
  %t5 = load i64, ptr %slot2
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t6, i32 0, i32 0
  %t8 = load i64, ptr %t7
  %t9 = call i64 @kern_string_concat(i64 %t4, i64 %t8)
  store i64 %t9, ptr %slot10
  %t12 = load i64, ptr %slot2
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t13, i32 0, i32 1
  %t15 = load i64, ptr %t14
  store i64 0, ptr %slot11
  %t16 = call i64 @kern_list_length(i64 %t15)
  br label %for.17
for.17:
  %t21 = load i64, ptr %slot11
  %t22 = icmp slt i64 %t21, %t16
  br i1 %t22, label %body.18, label %done.20
body.18:
  %t23 = call i64 @kern_list_get(i64 %t15, i64 %t21)
  store i64 %t23, ptr %slot24
  %t25 = load i64, ptr %slot10
  %t26 = call i64 @kern_string_literal(ptr @.string.335, i64 2)
  %t27 = call i64 @kern_string_concat(i64 %t25, i64 %t26)
  %t28 = load i64, ptr %slot24
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr { i64, i64, i64, i64 }, ptr %t29, i32 0, i32 0
  %t31 = load i64, ptr %t30
  %t32 = call i64 @kern_string_concat(i64 %t27, i64 %t31)
  %t33 = call i64 @kern_string_literal(ptr @.string.336, i64 3)
  %t34 = call i64 @kern_string_concat(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot24
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr { i64, i64, i64, i64 }, ptr %t37, i32 0, i32 1
  %t39 = load i64, ptr %t38
  %t40 = call i64 @"k.Prover.lean_type"(i64 %t35, i64 %t39)
  %t41 = call i64 @kern_string_concat(i64 %t34, i64 %t40)
  %t42 = call i64 @kern_string_literal(ptr @.string.337, i64 1)
  %t43 = call i64 @kern_string_concat(i64 %t41, i64 %t42)
  store i64 %t43, ptr %slot10
  br label %step.19
step.19:
  %t44 = load i64, ptr %slot11
  %t45 = add i64 %t44, 1
  store i64 %t45, ptr %slot11
  br label %for.17
done.20:
  %t46 = load i64, ptr %slot1
  %t47 = load i64, ptr %slot2
  %t48 = inttoptr i64 %t47 to ptr
  %t49 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t48, i32 0, i32 2
  %t50 = load i64, ptr %t49
  %t51 = call i64 @"k.Prover.lean_type"(i64 %t46, i64 %t50)
  store i64 %t51, ptr %slot52
  %t53 = load i64, ptr %slot1
  %t54 = load i64, ptr %slot2
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t55, i32 0, i32 3
  %t57 = load i64, ptr %t56
  %t58 = load i64, ptr %slot3
  %t59 = call i64 @"k.Prover.body"(i64 %t53, i64 %t57, i64 %t58)
  store i64 %t59, ptr %slot60
  %t61 = load i64, ptr %slot3
  %t62 = load i64, ptr %slot2
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t63, i32 0, i32 0
  %t65 = load i64, ptr %t64
  %t66 = call i64 @"k.list_contains"(i64 %t61, i64 %t65)
  %t67 = icmp ne i64 %t66, 0
  br i1 %t67, label %then.68, label %else.69
then.68:
  %t71 = load i64, ptr %slot1
  %t72 = load i64, ptr %slot2
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t73, i32 0, i32 0
  %t75 = load i64, ptr %t74
  %t76 = call i64 @kern_string_literal(ptr @.string.338, i64 61)
  %t77 = call i64 @kern_string_concat(i64 %t75, i64 %t76)
  %t78 = call i64 @"k.Prover.fail"(i64 %t71, i64 %t77)
  br label %end.70
else.69:
  br label %end.70
end.70:
  %t79 = load i64, ptr %slot10
  %t80 = call i64 @kern_string_literal(ptr @.string.339, i64 3)
  %t81 = call i64 @kern_string_concat(i64 %t79, i64 %t80)
  %t82 = load i64, ptr %slot52
  %t83 = call i64 @kern_string_concat(i64 %t81, i64 %t82)
  %t84 = call i64 @kern_string_literal(ptr @.string.340, i64 6)
  %t85 = call i64 @kern_string_concat(i64 %t83, i64 %t84)
  %t86 = load i64, ptr %slot60
  %t87 = call i64 @kern_string_concat(i64 %t85, i64 %t86)
  %t88 = call i64 @kern_string_literal(ptr @.string.341, i64 1)
  %t89 = call i64 @kern_string_concat(i64 %t87, i64 %t88)
  ret i64 %t89
}

define internal i64 @"k.Prover.proposition"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot8 = alloca i64
  %slot22 = alloca i64
  %slot26 = alloca i64
  %slot30 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = load i64, ptr %slot3
  %t7 = call i64 @"k.Prover.expression"(i64 %t4, i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot2
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64 }, ptr %t10, i32 0, i32 0
  %t12 = load i64, ptr %t11
  %t14 = inttoptr i64 %t12 to ptr
  %t15 = load i64, ptr %t14
  %t18 = icmp eq i64 %t15, 8
  br i1 %t18, label %case.16, label %next.17
case.16:
  %t19 = inttoptr i64 %t12 to ptr
  %t20 = getelementptr { i64, i64, i64, i64 }, ptr %t19, i32 0, i32 1
  %t21 = load i64, ptr %t20
  store i64 %t21, ptr %slot22
  %t23 = inttoptr i64 %t12 to ptr
  %t24 = getelementptr { i64, i64, i64, i64 }, ptr %t23, i32 0, i32 2
  %t25 = load i64, ptr %t24
  store i64 %t25, ptr %slot26
  %t27 = inttoptr i64 %t12 to ptr
  %t28 = getelementptr { i64, i64, i64, i64 }, ptr %t27, i32 0, i32 3
  %t29 = load i64, ptr %t28
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot22
  %t32 = call i64 @kern_string_literal(ptr @.string.342, i64 1)
  %t33 = call i64 @kern_string_compare(i64 %t31, i64 %t32)
  %t34 = icmp eq i64 %t33, 0
  %t35 = zext i1 %t34 to i64
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %then.37, label %else.38
then.37:
  %t40 = load i64, ptr %slot8
  ret i64 %t40
else.38:
  br label %end.39
end.39:
  br label %matched.13
next.17:
  br i1 true, label %case.41, label %next.42
case.41:
  br label %matched.13
next.42:
  %t43 = call i64 @kern_string_literal(ptr @.string.343, i64 15)
  call void @kern_panic(i64 %t43)
  unreachable
matched.13:
  %t44 = call i64 @kern_string_literal(ptr @.string.344, i64 1)
  %t45 = load i64, ptr %slot8
  %t46 = call i64 @kern_string_concat(i64 %t44, i64 %t45)
  %t47 = call i64 @kern_string_literal(ptr @.string.345, i64 8)
  %t48 = call i64 @kern_string_concat(i64 %t46, i64 %t47)
  ret i64 %t48
}

define internal i64 @"k.translate_theorems"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot15 = alloca i64
  %slot26 = alloca i64
  %slot44 = alloca i64
  %slot46 = alloca i64
  %slot48 = alloca i64
  %slot50 = alloca i64
  %slot52 = alloca i64
  %slot53 = alloca i64
  %slot63 = alloca i64
  %slot74 = alloca i64
  %slot76 = alloca i64
  %slot78 = alloca i64
  %slot79 = alloca i64
  %slot91 = alloca i64
  %slot103 = alloca i64
  %slot129 = alloca i64
  %slot143 = alloca i64
  %slot157 = alloca i64
  %slot158 = alloca i64
  %slot171 = alloca i64
  %slot173 = alloca i64
  %slot180 = alloca i64
  %slot181 = alloca i64
  %slot191 = alloca i64
  %slot214 = alloca i64
  %slot250 = alloca i64
  %slot256 = alloca i64
  %slot258 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_map_new()
  store i64 %t3, ptr %slot4
  %t6 = load i64, ptr %slot1
  store i64 0, ptr %slot5
  %t7 = call i64 @kern_list_length(i64 %t6)
  br label %for.8
for.8:
  %t12 = load i64, ptr %slot5
  %t13 = icmp slt i64 %t12, %t7
  br i1 %t13, label %body.9, label %done.11
body.9:
  %t14 = call i64 @kern_list_get(i64 %t6, i64 %t12)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot15
  %t18 = inttoptr i64 %t16 to ptr
  %t19 = load i64, ptr %t18
  %t22 = icmp eq i64 %t19, 3
  br i1 %t22, label %case.20, label %next.21
case.20:
  %t23 = inttoptr i64 %t16 to ptr
  %t24 = getelementptr { i64, i64 }, ptr %t23, i32 0, i32 1
  %t25 = load i64, ptr %t24
  store i64 %t25, ptr %slot26
  %t27 = load i64, ptr %slot26
  %t28 = load i64, ptr %slot4
  %t29 = load i64, ptr %slot26
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t30, i32 0, i32 0
  %t32 = load i64, ptr %t31
  call void @kern_map_set(i64 %t28, i64 %t32, i64 %t27)
  br label %matched.17
next.21:
  br i1 true, label %case.33, label %next.34
case.33:
  br label %matched.17
next.34:
  %t35 = call i64 @kern_string_literal(ptr @.string.346, i64 15)
  call void @kern_panic(i64 %t35)
  unreachable
matched.17:
  br label %step.10
step.10:
  %t36 = load i64, ptr %slot5
  %t37 = add i64 %t36, 1
  store i64 %t37, ptr %slot5
  br label %for.8
done.11:
  %t38 = load i64, ptr %slot2
  %t39 = load i64, ptr %slot4
  %t40 = call i64 @kern_allocate(i64 16)
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64 }, ptr %t41, i32 0, i32 0
  store i64 %t38, ptr %t42
  %t43 = getelementptr { i64, i64 }, ptr %t41, i32 0, i32 1
  store i64 %t39, ptr %t43
  store i64 %t40, ptr %slot44
  %t45 = call i64 @kern_list_new()
  store i64 %t45, ptr %slot46
  %t47 = call i64 @kern_map_new()
  store i64 %t47, ptr %slot48
  %t49 = call i64 @kern_list_new()
  store i64 %t49, ptr %slot50
  %t51 = call i64 @kern_list_new()
  store i64 %t51, ptr %slot52
  %t54 = load i64, ptr %slot1
  store i64 0, ptr %slot53
  %t55 = call i64 @kern_list_length(i64 %t54)
  br label %for.56
for.56:
  %t60 = load i64, ptr %slot53
  %t61 = icmp slt i64 %t60, %t55
  br i1 %t61, label %body.57, label %done.59
body.57:
  %t62 = call i64 @kern_list_get(i64 %t54, i64 %t60)
  store i64 %t62, ptr %slot63
  %t64 = load i64, ptr %slot63
  %t66 = inttoptr i64 %t64 to ptr
  %t67 = load i64, ptr %t66
  %t70 = icmp eq i64 %t67, 6
  br i1 %t70, label %case.68, label %next.69
case.68:
  %t71 = inttoptr i64 %t64 to ptr
  %t72 = getelementptr { i64, i64 }, ptr %t71, i32 0, i32 1
  %t73 = load i64, ptr %t72
  store i64 %t73, ptr %slot74
  %t75 = call i64 @kern_list_new()
  store i64 %t75, ptr %slot76
  %t77 = call i64 @kern_string_literal(ptr @.string.347, i64 0)
  store i64 %t77, ptr %slot78
  %t80 = load i64, ptr %slot74
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t81, i32 0, i32 1
  %t83 = load i64, ptr %t82
  %t84 = call i64 @kern_list_length(i64 %t83)
  store i64 0, ptr %slot79
  br label %for.85
for.85:
  %t89 = load i64, ptr %slot79
  %t90 = icmp slt i64 %t89, %t84
  br i1 %t90, label %body.86, label %done.88
body.86:
  store i64 %t89, ptr %slot91
  %t92 = load i64, ptr %slot44
  %t93 = load i64, ptr %slot74
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t94, i32 0, i32 2
  %t96 = load i64, ptr %t95
  %t97 = load i64, ptr %slot91
  %t98 = call i64 @kern_list_get(i64 %t96, i64 %t97)
  %t99 = call i64 @kern_allocate(i64 16)
  %t100 = inttoptr i64 %t99 to ptr
  store i64 1, ptr %t100
  %t101 = getelementptr { i64, i64 }, ptr %t100, i32 0, i32 1
  store i64 %t98, ptr %t101
  %t102 = call i64 @"k.Prover.lean_type"(i64 %t92, i64 %t99)
  store i64 %t102, ptr %slot103
  %t104 = load i64, ptr %slot78
  %t105 = call i64 @kern_string_literal(ptr @.string.348, i64 2)
  %t106 = call i64 @kern_string_concat(i64 %t104, i64 %t105)
  %t107 = load i64, ptr %slot74
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t108, i32 0, i32 1
  %t110 = load i64, ptr %t109
  %t111 = load i64, ptr %slot91
  %t112 = call i64 @kern_list_get(i64 %t110, i64 %t111)
  %t113 = call i64 @kern_string_concat(i64 %t106, i64 %t112)
  %t114 = call i64 @kern_string_literal(ptr @.string.349, i64 3)
  %t115 = call i64 @kern_string_concat(i64 %t113, i64 %t114)
  %t116 = load i64, ptr %slot103
  %t117 = call i64 @kern_string_concat(i64 %t115, i64 %t116)
  %t118 = call i64 @kern_string_literal(ptr @.string.350, i64 1)
  %t119 = call i64 @kern_string_concat(i64 %t117, i64 %t118)
  store i64 %t119, ptr %slot78
  br label %step.87
step.87:
  %t120 = load i64, ptr %slot79
  %t121 = add i64 %t120, 1
  store i64 %t121, ptr %slot79
  br label %for.85
done.88:
  %t122 = load i64, ptr %slot44
  %t123 = load i64, ptr %slot74
  %t124 = inttoptr i64 %t123 to ptr
  %t125 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 4
  %t126 = load i64, ptr %t125
  %t127 = load i64, ptr %slot76
  %t128 = call i64 @"k.Prover.proposition"(i64 %t122, i64 %t126, i64 %t127)
  store i64 %t128, ptr %slot129
  %t130 = load i64, ptr %slot74
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t131, i32 0, i32 3
  %t133 = load i64, ptr %t132
  %t135 = inttoptr i64 %t133 to ptr
  %t136 = load i64, ptr %t135
  %t139 = icmp eq i64 %t136, 1
  br i1 %t139, label %case.137, label %next.138
case.137:
  %t140 = inttoptr i64 %t133 to ptr
  %t141 = getelementptr { i64, i64 }, ptr %t140, i32 0, i32 1
  %t142 = load i64, ptr %t141
  store i64 %t142, ptr %slot143
  %t144 = load i64, ptr %slot44
  %t145 = load i64, ptr %slot143
  %t146 = load i64, ptr %slot76
  %t147 = call i64 @"k.Prover.proposition"(i64 %t144, i64 %t145, i64 %t146)
  %t148 = call i64 @kern_string_literal(ptr @.string.351, i64 5)
  %t149 = call i64 @kern_string_concat(i64 %t147, i64 %t148)
  %t150 = load i64, ptr %slot129
  %t151 = call i64 @kern_string_concat(i64 %t149, i64 %t150)
  store i64 %t151, ptr %slot129
  br label %matched.134
next.138:
  %t154 = icmp eq i64 %t136, 0
  br i1 %t154, label %case.152, label %next.153
case.152:
  br label %matched.134
next.153:
  %t155 = call i64 @kern_string_literal(ptr @.string.352, i64 15)
  call void @kern_panic(i64 %t155)
  unreachable
matched.134:
  %t156 = call i64 @kern_list_new()
  store i64 %t156, ptr %slot157
  store i64 0, ptr %slot158
  br label %while.159
while.159:
  %t162 = load i64, ptr %slot158
  %t163 = load i64, ptr %slot76
  %t164 = call i64 @kern_list_length(i64 %t163)
  %t165 = icmp slt i64 %t162, %t164
  %t166 = zext i1 %t165 to i64
  %t167 = icmp ne i64 %t166, 0
  br i1 %t167, label %body.160, label %done.161
body.160:
  %t168 = load i64, ptr %slot76
  %t169 = load i64, ptr %slot158
  %t170 = call i64 @kern_list_get(i64 %t168, i64 %t169)
  store i64 %t170, ptr %slot171
  %t172 = call i64 @kern_list_new()
  store i64 %t172, ptr %slot173
  %t174 = load i64, ptr %slot44
  %t175 = load i64, ptr %slot4
  %t176 = load i64, ptr %slot171
  %t177 = call i64 @kern_map_get(i64 %t175, i64 %t176)
  %t178 = load i64, ptr %slot173
  %t179 = call i64 @"k.Prover.definition"(i64 %t174, i64 %t177, i64 %t178)
  store i64 %t179, ptr %slot180
  %t182 = load i64, ptr %slot173
  store i64 0, ptr %slot181
  %t183 = call i64 @kern_list_length(i64 %t182)
  br label %for.184
for.184:
  %t188 = load i64, ptr %slot181
  %t189 = icmp slt i64 %t188, %t183
  br i1 %t189, label %body.185, label %done.187
body.185:
  %t190 = call i64 @kern_list_get(i64 %t182, i64 %t188)
  store i64 %t190, ptr %slot191
  %t192 = load i64, ptr %slot76
  %t193 = load i64, ptr %slot191
  %t194 = call i64 @"k.add_unique"(i64 %t192, i64 %t193)
  br label %step.186
step.186:
  %t195 = load i64, ptr %slot181
  %t196 = add i64 %t195, 1
  store i64 %t196, ptr %slot181
  br label %for.184
done.187:
  %t197 = load i64, ptr %slot48
  %t198 = load i64, ptr %slot171
  %t199 = call i64 @kern_map_contains(i64 %t197, i64 %t198)
  %t200 = xor i64 %t199, 1
  %t201 = icmp ne i64 %t200, 0
  br i1 %t201, label %then.202, label %else.203
then.202:
  %t205 = load i64, ptr %slot157
  %t206 = load i64, ptr %slot180
  call void @kern_list_append(i64 %t205, i64 %t206)
  %t207 = load i64, ptr %slot48
  %t208 = load i64, ptr %slot171
  call void @kern_map_set(i64 %t207, i64 %t208, i64 1)
  br label %end.204
else.203:
  br label %end.204
end.204:
  %t209 = load i64, ptr %slot158
  %t210 = add i64 %t209, 1
  store i64 %t210, ptr %slot158
  br label %while.159
done.161:
  %t211 = load i64, ptr %slot157
  %t212 = call i64 @kern_list_length(i64 %t211)
  %t213 = sub i64 %t212, 1
  store i64 %t213, ptr %slot214
  br label %while.215
while.215:
  %t218 = load i64, ptr %slot214
  %t219 = icmp sge i64 %t218, 0
  %t220 = zext i1 %t219 to i64
  %t221 = icmp ne i64 %t220, 0
  br i1 %t221, label %body.216, label %done.217
body.216:
  %t222 = load i64, ptr %slot46
  %t223 = load i64, ptr %slot157
  %t224 = load i64, ptr %slot214
  %t225 = call i64 @kern_list_get(i64 %t223, i64 %t224)
  call void @kern_list_append(i64 %t222, i64 %t225)
  %t226 = load i64, ptr %slot214
  %t227 = sub i64 %t226, 1
  store i64 %t227, ptr %slot214
  br label %while.215
done.217:
  %t228 = load i64, ptr %slot74
  %t229 = inttoptr i64 %t228 to ptr
  %t230 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t229, i32 0, i32 5
  %t231 = load i64, ptr %t230
  %t232 = xor i64 %t231, 1
  %t233 = icmp ne i64 %t232, 0
  br i1 %t233, label %then.234, label %else.235
then.234:
  %t237 = load i64, ptr %slot44
  %t238 = call i64 @kern_string_literal(ptr @.string.353, i64 8)
  %t239 = load i64, ptr %slot74
  %t240 = inttoptr i64 %t239 to ptr
  %t241 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t240, i32 0, i32 0
  %t242 = load i64, ptr %t241
  %t243 = call i64 @kern_string_concat(i64 %t238, i64 %t242)
  %t244 = call i64 @kern_string_literal(ptr @.string.354, i64 39)
  %t245 = call i64 @kern_string_concat(i64 %t243, i64 %t244)
  %t246 = call i64 @"k.Prover.fail"(i64 %t237, i64 %t245)
  br label %end.236
else.235:
  br label %end.236
end.236:
  %t247 = load i64, ptr %slot76
  %t248 = call i64 @kern_string_literal(ptr @.string.355, i64 2)
  %t249 = call i64 @kern_string_join(i64 %t247, i64 %t248)
  store i64 %t249, ptr %slot250
  %t251 = call i64 @kern_string_literal(ptr @.string.356, i64 20)
  %t252 = load i64, ptr %slot250
  %t253 = call i64 @kern_string_concat(i64 %t251, i64 %t252)
  %t254 = call i64 @kern_string_literal(ptr @.string.357, i64 153)
  %t255 = call i64 @kern_string_concat(i64 %t253, i64 %t254)
  store i64 %t255, ptr %slot256
  %t257 = load i64, ptr %slot129
  store i64 %t257, ptr %slot258
  %t259 = load i64, ptr %slot78
  %t260 = call i64 @kern_string_literal(ptr @.string.358, i64 0)
  %t261 = call i64 @kern_string_compare(i64 %t259, i64 %t260)
  %t262 = icmp ne i64 %t261, 0
  %t263 = zext i1 %t262 to i64
  %t264 = icmp ne i64 %t263, 0
  br i1 %t264, label %then.265, label %else.266
then.265:
  %t268 = call i64 @kern_string_literal(ptr @.string.359, i64 3)
  %t269 = load i64, ptr %slot78
  %t270 = call i64 @kern_string_concat(i64 %t268, i64 %t269)
  %t271 = call i64 @kern_string_literal(ptr @.string.360, i64 2)
  %t272 = call i64 @kern_string_concat(i64 %t270, i64 %t271)
  %t273 = load i64, ptr %slot129
  %t274 = call i64 @kern_string_concat(i64 %t272, i64 %t273)
  store i64 %t274, ptr %slot258
  br label %end.267
else.266:
  br label %end.267
end.267:
  %t275 = load i64, ptr %slot50
  %t276 = call i64 @kern_string_literal(ptr @.string.361, i64 8)
  %t277 = load i64, ptr %slot74
  %t278 = inttoptr i64 %t277 to ptr
  %t279 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t278, i32 0, i32 0
  %t280 = load i64, ptr %t279
  %t281 = call i64 @kern_string_concat(i64 %t276, i64 %t280)
  %t282 = call i64 @kern_string_literal(ptr @.string.362, i64 3)
  %t283 = call i64 @kern_string_concat(i64 %t281, i64 %t282)
  %t284 = load i64, ptr %slot258
  %t285 = call i64 @kern_string_concat(i64 %t283, i64 %t284)
  %t286 = call i64 @kern_string_literal(ptr @.string.363, i64 9)
  %t287 = call i64 @kern_string_concat(i64 %t285, i64 %t286)
  %t288 = load i64, ptr %slot256
  %t289 = call i64 @kern_string_concat(i64 %t287, i64 %t288)
  %t290 = call i64 @kern_string_literal(ptr @.string.364, i64 1)
  %t291 = call i64 @kern_string_concat(i64 %t289, i64 %t290)
  call void @kern_list_append(i64 %t275, i64 %t291)
  %t292 = load i64, ptr %slot52
  %t293 = load i64, ptr %slot74
  %t294 = inttoptr i64 %t293 to ptr
  %t295 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t294, i32 0, i32 0
  %t296 = load i64, ptr %t295
  call void @kern_list_append(i64 %t292, i64 %t296)
  br label %matched.65
next.69:
  br i1 true, label %case.297, label %next.298
case.297:
  br label %matched.65
next.298:
  %t299 = call i64 @kern_string_literal(ptr @.string.365, i64 15)
  call void @kern_panic(i64 %t299)
  unreachable
matched.65:
  br label %step.58
step.58:
  %t300 = load i64, ptr %slot53
  %t301 = add i64 %t300, 1
  store i64 %t301, ptr %slot53
  br label %for.56
done.59:
  %t302 = load i64, ptr %slot46
  %t303 = call i64 @kern_string_literal(ptr @.string.366, i64 1)
  %t304 = call i64 @kern_string_join(i64 %t302, i64 %t303)
  %t305 = call i64 @kern_string_literal(ptr @.string.367, i64 1)
  %t306 = call i64 @kern_string_concat(i64 %t304, i64 %t305)
  %t307 = load i64, ptr %slot50
  %t308 = call i64 @kern_string_literal(ptr @.string.368, i64 1)
  %t309 = call i64 @kern_string_join(i64 %t307, i64 %t308)
  %t310 = call i64 @kern_string_concat(i64 %t306, i64 %t309)
  %t311 = load i64, ptr %slot52
  %t312 = call i64 @kern_allocate(i64 16)
  %t313 = inttoptr i64 %t312 to ptr
  %t314 = getelementptr { i64, i64 }, ptr %t313, i32 0, i32 0
  store i64 %t310, ptr %t314
  %t315 = getelementptr { i64, i64 }, ptr %t313, i32 0, i32 1
  store i64 %t311, ptr %t315
  ret i64 %t312
}

define internal i64 @"k.prove"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot6 = alloca i64
  %slot22 = alloca i64
  %slot24 = alloca i64
  %slot53 = alloca i64
  %slot61 = alloca i64
  %slot74 = alloca i64
  %slot95 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @"k.translate_theorems"(i64 %t3, i64 %t4)
  store i64 %t5, ptr %slot6
  %t7 = load i64, ptr %slot6
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64 }, ptr %t8, i32 0, i32 1
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_list_length(i64 %t10)
  %t12 = icmp eq i64 %t11, 0
  %t13 = zext i1 %t12 to i64
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %then.15, label %else.16
then.15:
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @kern_string_literal(ptr @.string.369, i64 13)
  %t20 = call i64 @kern_string_concat(i64 %t18, i64 %t19)
  call void @kern_print(i64 %t20)
  ret i64 0
else.16:
  br label %end.17
end.17:
  %t21 = call i64 @kern_string_literal(ptr @.string.370, i64 20)
  store i64 %t21, ptr %slot22
  %t23 = call i64 @kern_string_literal(ptr @.string.371, i64 19)
  store i64 %t23, ptr %slot24
  %t25 = load i64, ptr %slot22
  %t26 = load i64, ptr %slot6
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 0
  %t29 = load i64, ptr %t28
  %t30 = call i64 @kern_write_file(i64 %t25, i64 %t29)
  %t31 = xor i64 %t30, 1
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %then.33, label %else.34
then.33:
  %t36 = load i64, ptr %slot22
  %t37 = call i64 @kern_string_literal(ptr @.string.372, i64 23)
  %t38 = call i64 @kern_string_concat(i64 %t36, i64 %t37)
  call void @kern_print_error(i64 %t38)
  ret i64 1
else.34:
  br label %end.35
end.35:
  %t39 = call i64 @kern_string_literal(ptr @.string.373, i64 6)
  %t40 = load i64, ptr @"constant.lean_toolchain"
  %t41 = call i64 @kern_string_concat(i64 %t39, i64 %t40)
  %t42 = call i64 @kern_string_literal(ptr @.string.374, i64 1)
  %t43 = call i64 @kern_string_concat(i64 %t41, i64 %t42)
  %t44 = load i64, ptr %slot22
  %t45 = call i64 @kern_string_concat(i64 %t43, i64 %t44)
  %t46 = call i64 @kern_string_literal(ptr @.string.375, i64 3)
  %t47 = call i64 @kern_string_concat(i64 %t45, i64 %t46)
  %t48 = load i64, ptr %slot24
  %t49 = call i64 @kern_string_concat(i64 %t47, i64 %t48)
  %t50 = call i64 @kern_string_literal(ptr @.string.376, i64 5)
  %t51 = call i64 @kern_string_concat(i64 %t49, i64 %t50)
  %t52 = call i64 @kern_run(i64 %t51)
  store i64 %t52, ptr %slot53
  %t54 = load i64, ptr %slot53
  %t55 = icmp eq i64 %t54, 0
  %t56 = zext i1 %t55 to i64
  %t57 = icmp ne i64 %t56, 0
  br i1 %t57, label %then.58, label %else.59
then.58:
  %t62 = load i64, ptr %slot6
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = getelementptr { i64, i64 }, ptr %t63, i32 0, i32 1
  %t65 = load i64, ptr %t64
  store i64 0, ptr %slot61
  %t66 = call i64 @kern_list_length(i64 %t65)
  br label %for.67
for.67:
  %t71 = load i64, ptr %slot61
  %t72 = icmp slt i64 %t71, %t66
  br i1 %t72, label %body.68, label %done.70
body.68:
  %t73 = call i64 @kern_list_get(i64 %t65, i64 %t71)
  store i64 %t73, ptr %slot74
  %t75 = call i64 @kern_string_literal(ptr @.string.377, i64 7)
  %t76 = load i64, ptr %slot74
  %t77 = call i64 @kern_string_concat(i64 %t75, i64 %t76)
  call void @kern_print(i64 %t77)
  br label %step.69
step.69:
  %t78 = load i64, ptr %slot61
  %t79 = add i64 %t78, 1
  store i64 %t79, ptr %slot61
  br label %for.67
done.70:
  ret i64 0
else.59:
  br label %end.60
end.60:
  %t80 = load i64, ptr %slot24
  %t81 = call i64 @kern_read_file(i64 %t80)
  %t82 = icmp ne i64 %t81, 0
  %t83 = zext i1 %t82 to i64
  %t84 = call i64 @kern_allocate(i64 16)
  %t85 = inttoptr i64 %t84 to ptr
  store i64 %t83, ptr %t85
  %t86 = getelementptr { i64, i64 }, ptr %t85, i32 0, i32 1
  store i64 %t81, ptr %t86
  %t87 = inttoptr i64 %t84 to ptr
  %t88 = load i64, ptr %t87
  %t89 = icmp ne i64 %t88, 0
  br i1 %t89, label %present.91, label %missing.90
missing.90:
  ret i64 1
present.91:
  %t92 = inttoptr i64 %t84 to ptr
  %t93 = getelementptr { i64, i64 }, ptr %t92, i32 0, i32 1
  %t94 = load i64, ptr %t93
  store i64 %t94, ptr %slot95
  %t96 = load i64, ptr %slot1
  %t97 = call i64 @kern_string_literal(ptr @.string.378, i64 25)
  %t98 = call i64 @kern_string_concat(i64 %t96, i64 %t97)
  %t99 = load i64, ptr %slot95
  %t100 = call i64 @kern_string_concat(i64 %t98, i64 %t99)
  %t101 = call i64 @kern_string_literal(ptr @.string.379, i64 24)
  %t102 = call i64 @kern_string_concat(i64 %t100, i64 %t101)
  %t103 = load i64, ptr %slot6
  %t104 = inttoptr i64 %t103 to ptr
  %t105 = getelementptr { i64, i64 }, ptr %t104, i32 0, i32 0
  %t106 = load i64, ptr %t105
  %t107 = call i64 @kern_string_concat(i64 %t102, i64 %t106)
  call void @kern_print_error(i64 %t107)
  ret i64 1
}

define internal i64 @"k.starts_with"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_string_length(i64 %t4)
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_string_length(i64 %t6)
  %t8 = icmp sge i64 %t5, %t7
  %t9 = zext i1 %t8 to i64
  store i64 %t9, ptr %slot3
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %right.11, label %logic.12
right.11:
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @kern_string_length(i64 %t14)
  %t16 = call i64 @kern_string_slice(i64 %t13, i64 0, i64 %t15)
  %t17 = load i64, ptr %slot2
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp eq i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  store i64 %t20, ptr %slot3
  br label %logic.12
logic.12:
  %t21 = load i64, ptr %slot3
  ret i64 %t21
}

define internal i64 @"k.inner_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_string_length(i64 %t4)
  %t6 = load i64, ptr %slot1
  %t7 = call i64 @kern_string_length(i64 %t6)
  %t8 = sub i64 %t7, 1
  %t9 = call i64 @kern_string_slice(i64 %t3, i64 %t5, i64 %t8)
  ret i64 %t9
}

define internal i64 @"k.wrapped"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.380, i64 5)
  %t4 = call i64 @"k.starts_with"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = call i64 @kern_string_literal(ptr @.string.381, i64 5)
  ret i64 %t9
else.7:
  br label %end.8
end.8:
  %t10 = load i64, ptr %slot1
  %t11 = call i64 @kern_string_literal(ptr @.string.382, i64 4)
  %t12 = call i64 @"k.starts_with"(i64 %t10, i64 %t11)
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %then.14, label %else.15
then.14:
  %t17 = call i64 @kern_string_literal(ptr @.string.383, i64 4)
  ret i64 %t17
else.15:
  br label %end.16
end.16:
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @kern_string_literal(ptr @.string.384, i64 9)
  %t20 = call i64 @"k.starts_with"(i64 %t18, i64 %t19)
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = call i64 @kern_string_literal(ptr @.string.385, i64 9)
  ret i64 %t25
else.23:
  br label %end.24
end.24:
  %t26 = call i64 @kern_string_literal(ptr @.string.386, i64 0)
  ret i64 %t26
}

define internal i64 @"k.unify_types"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot31 = alloca i64
  %slot32 = alloca i64
  %slot66 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.387, i64 1)
  %t5 = call i64 @kern_string_compare(i64 %t3, i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot2
  %t13 = call i64 @kern_allocate(i64 16)
  %t14 = inttoptr i64 %t13 to ptr
  store i64 1, ptr %t14
  %t15 = getelementptr { i64, i64 }, ptr %t14, i32 0, i32 1
  store i64 %t12, ptr %t15
  ret i64 %t13
else.10:
  br label %end.11
end.11:
  %t16 = load i64, ptr %slot2
  %t17 = call i64 @kern_string_literal(ptr @.string.388, i64 1)
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp eq i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @kern_allocate(i64 16)
  %t27 = inttoptr i64 %t26 to ptr
  store i64 1, ptr %t27
  %t28 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 1
  store i64 %t25, ptr %t28
  ret i64 %t26
else.23:
  br label %end.24
end.24:
  %t29 = load i64, ptr %slot1
  %t30 = call i64 @"k.wrapped"(i64 %t29)
  store i64 %t30, ptr %slot31
  %t33 = load i64, ptr %slot31
  %t34 = call i64 @kern_string_literal(ptr @.string.389, i64 0)
  %t35 = call i64 @kern_string_compare(i64 %t33, i64 %t34)
  %t36 = icmp ne i64 %t35, 0
  %t37 = zext i1 %t36 to i64
  store i64 %t37, ptr %slot32
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %right.39, label %logic.40
right.39:
  %t41 = load i64, ptr %slot2
  %t42 = load i64, ptr %slot31
  %t43 = call i64 @"k.starts_with"(i64 %t41, i64 %t42)
  store i64 %t43, ptr %slot32
  br label %logic.40
logic.40:
  %t44 = load i64, ptr %slot32
  %t45 = icmp ne i64 %t44, 0
  br i1 %t45, label %then.46, label %else.47
then.46:
  %t49 = load i64, ptr %slot1
  %t50 = load i64, ptr %slot31
  %t51 = call i64 @"k.inner_type"(i64 %t49, i64 %t50)
  %t52 = load i64, ptr %slot2
  %t53 = load i64, ptr %slot31
  %t54 = call i64 @"k.inner_type"(i64 %t52, i64 %t53)
  %t55 = call i64 @"k.unify_types"(i64 %t51, i64 %t54)
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = load i64, ptr %t56
  %t58 = icmp ne i64 %t57, 0
  br i1 %t58, label %present.60, label %missing.59
missing.59:
  %t61 = call i64 @kern_allocate(i64 8)
  %t62 = inttoptr i64 %t61 to ptr
  store i64 0, ptr %t62
  ret i64 %t61
present.60:
  %t63 = inttoptr i64 %t55 to ptr
  %t64 = getelementptr { i64, i64 }, ptr %t63, i32 0, i32 1
  %t65 = load i64, ptr %t64
  store i64 %t65, ptr %slot66
  %t67 = load i64, ptr %slot31
  %t68 = load i64, ptr %slot66
  %t69 = call i64 @kern_string_concat(i64 %t67, i64 %t68)
  %t70 = call i64 @kern_string_literal(ptr @.string.390, i64 1)
  %t71 = call i64 @kern_string_concat(i64 %t69, i64 %t70)
  %t72 = call i64 @kern_allocate(i64 16)
  %t73 = inttoptr i64 %t72 to ptr
  store i64 1, ptr %t73
  %t74 = getelementptr { i64, i64 }, ptr %t73, i32 0, i32 1
  store i64 %t71, ptr %t74
  ret i64 %t72
else.47:
  br label %end.48
end.48:
  %t75 = load i64, ptr %slot1
  %t76 = load i64, ptr %slot2
  %t77 = call i64 @kern_string_compare(i64 %t75, i64 %t76)
  %t78 = icmp eq i64 %t77, 0
  %t79 = zext i1 %t78 to i64
  %t80 = icmp ne i64 %t79, 0
  br i1 %t80, label %then.81, label %else.82
then.81:
  %t84 = load i64, ptr %slot1
  %t85 = call i64 @kern_allocate(i64 16)
  %t86 = inttoptr i64 %t85 to ptr
  store i64 1, ptr %t86
  %t87 = getelementptr { i64, i64 }, ptr %t86, i32 0, i32 1
  store i64 %t84, ptr %t87
  ret i64 %t85
else.82:
  br label %end.83
end.83:
  %t88 = call i64 @kern_allocate(i64 8)
  %t89 = inttoptr i64 %t88 to ptr
  store i64 0, ptr %t89
  ret i64 %t88
}

define internal i64 @"k.untracked_type"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot14 = alloca i64
  %slot32 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.391, i64 4)
  %t4 = call i64 @kern_string_compare(i64 %t2, i64 %t3)
  %t5 = icmp eq i64 %t4, 0
  %t6 = zext i1 %t5 to i64
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = call i64 @kern_string_literal(ptr @.string.392, i64 5)
  ret i64 %t11
else.9:
  br label %end.10
end.10:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.wrapped"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot14
  %t16 = call i64 @kern_string_literal(ptr @.string.393, i64 0)
  %t17 = call i64 @kern_string_compare(i64 %t15, i64 %t16)
  %t18 = icmp ne i64 %t17, 0
  %t19 = zext i1 %t18 to i64
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %then.21, label %else.22
then.21:
  %t24 = load i64, ptr %slot14
  %t25 = load i64, ptr %slot1
  %t26 = load i64, ptr %slot14
  %t27 = call i64 @"k.inner_type"(i64 %t25, i64 %t26)
  %t28 = call i64 @"k.untracked_type"(i64 %t27)
  %t29 = call i64 @kern_string_concat(i64 %t24, i64 %t28)
  %t30 = call i64 @kern_string_literal(ptr @.string.394, i64 1)
  %t31 = call i64 @kern_string_concat(i64 %t29, i64 %t30)
  ret i64 %t31
else.22:
  br label %end.23
end.23:
  %t33 = load i64, ptr %slot1
  %t34 = call i64 @kern_string_length(i64 %t33)
  %t35 = icmp sgt i64 %t34, 1
  %t36 = zext i1 %t35 to i64
  store i64 %t36, ptr %slot32
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %right.38, label %logic.39
right.38:
  %t40 = load i64, ptr %slot1
  %t41 = load i64, ptr %slot1
  %t42 = call i64 @kern_string_length(i64 %t41)
  %t43 = sub i64 %t42, 1
  %t44 = call i64 @kern_string_byte(i64 %t40, i64 %t43)
  %t45 = icmp eq i64 %t44, 126
  %t46 = zext i1 %t45 to i64
  store i64 %t46, ptr %slot32
  br label %logic.39
logic.39:
  %t47 = load i64, ptr %slot32
  %t48 = icmp ne i64 %t47, 0
  br i1 %t48, label %then.49, label %else.50
then.49:
  %t52 = load i64, ptr %slot1
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @kern_string_length(i64 %t53)
  %t55 = sub i64 %t54, 1
  %t56 = call i64 @kern_string_slice(i64 %t52, i64 0, i64 %t55)
  ret i64 %t56
else.50:
  br label %end.51
end.51:
  %t57 = load i64, ptr %slot1
  ret i64 %t57
}

define internal i64 @"k.runtime_returns"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot12 = alloca i64
  store i64 %p0, ptr %slot1
  %t3 = load i64, ptr @"constant.runtime_functions"
  store i64 0, ptr %slot2
  %t4 = call i64 @kern_list_length(i64 %t3)
  br label %for.5
for.5:
  %t9 = load i64, ptr %slot2
  %t10 = icmp slt i64 %t9, %t4
  br i1 %t10, label %body.6, label %done.8
body.6:
  %t11 = call i64 @kern_list_get(i64 %t3, i64 %t9)
  store i64 %t11, ptr %slot12
  %t13 = load i64, ptr %slot12
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64 }, ptr %t14, i32 0, i32 0
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot1
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp eq i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot12
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr { i64, i64, i64 }, ptr %t26, i32 0, i32 2
  %t28 = load i64, ptr %t27
  ret i64 %t28
else.23:
  br label %end.24
end.24:
  br label %step.7
step.7:
  %t29 = load i64, ptr %slot2
  %t30 = add i64 %t29, 1
  store i64 %t30, ptr %slot2
  br label %for.5
done.8:
  ret i64 1
}

define internal i64 @"k.hex_digit"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_string_literal(ptr @.string.395, i64 16)
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot1
  %t5 = add i64 %t4, 1
  %t6 = call i64 @kern_string_slice(i64 %t2, i64 %t3, i64 %t5)
  ret i64 %t6
}

define internal i64 @"k.hex_bits"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_list_new()
  %t3 = call i64 @kern_string_literal(ptr @.string.396, i64 2)
  call void @kern_list_append(i64 %t2, i64 %t3)
  store i64 %t2, ptr %slot4
  store i64 15, ptr %slot5
  br label %while.6
while.6:
  %t9 = load i64, ptr %slot5
  %t10 = icmp sge i64 %t9, 0
  %t11 = zext i1 %t10 to i64
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %body.7, label %done.8
body.7:
  %t13 = load i64, ptr %slot4
  %t14 = load i64, ptr %slot1
  %t15 = load i64, ptr %slot5
  %t16 = mul i64 4, %t15
  %t17 = lshr i64 %t14, %t16
  %t18 = and i64 %t17, 15
  %t19 = call i64 @"k.hex_digit"(i64 %t18)
  call void @kern_list_append(i64 %t13, i64 %t19)
  %t20 = load i64, ptr %slot5
  %t21 = sub i64 %t20, 1
  store i64 %t21, ptr %slot5
  br label %while.6
done.8:
  %t22 = load i64, ptr %slot4
  %t23 = call i64 @kern_string_literal(ptr @.string.397, i64 0)
  %t24 = call i64 @kern_string_join(i64 %t22, i64 %t23)
  ret i64 %t24
}

define internal i64 @"k.escape_llvm"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot13 = alloca i64
  %slot17 = alloca i64
  %slot18 = alloca i64
  %slot19 = alloca i64
  %slot20 = alloca i64
  %slot21 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_list_new()
  store i64 %t2, ptr %slot3
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_length(i64 %t5)
  store i64 0, ptr %slot4
  br label %for.7
for.7:
  %t11 = load i64, ptr %slot4
  %t12 = icmp slt i64 %t11, %t6
  br i1 %t12, label %body.8, label %done.10
body.8:
  store i64 %t11, ptr %slot13
  %t14 = load i64, ptr %slot1
  %t15 = load i64, ptr %slot13
  %t16 = call i64 @kern_string_byte(i64 %t14, i64 %t15)
  store i64 %t16, ptr %slot17
  %t22 = load i64, ptr %slot17
  %t23 = icmp sge i64 %t22, 33
  %t24 = zext i1 %t23 to i64
  store i64 %t24, ptr %slot21
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %right.26, label %logic.27
right.26:
  %t28 = load i64, ptr %slot17
  %t29 = icmp sle i64 %t28, 126
  %t30 = zext i1 %t29 to i64
  store i64 %t30, ptr %slot21
  br label %logic.27
logic.27:
  %t31 = load i64, ptr %slot21
  store i64 %t31, ptr %slot20
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %right.33, label %logic.34
right.33:
  %t35 = load i64, ptr %slot17
  %t36 = icmp ne i64 %t35, 34
  %t37 = zext i1 %t36 to i64
  store i64 %t37, ptr %slot20
  br label %logic.34
logic.34:
  %t38 = load i64, ptr %slot20
  store i64 %t38, ptr %slot19
  %t39 = icmp ne i64 %t38, 0
  br i1 %t39, label %right.40, label %logic.41
right.40:
  %t42 = load i64, ptr %slot17
  %t43 = icmp ne i64 %t42, 92
  %t44 = zext i1 %t43 to i64
  store i64 %t44, ptr %slot19
  br label %logic.41
logic.41:
  %t45 = load i64, ptr %slot19
  store i64 %t45, ptr %slot18
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %logic.48, label %right.47
right.47:
  %t49 = load i64, ptr %slot17
  %t50 = icmp eq i64 %t49, 32
  %t51 = zext i1 %t50 to i64
  store i64 %t51, ptr %slot18
  br label %logic.48
logic.48:
  %t52 = load i64, ptr %slot18
  %t53 = icmp ne i64 %t52, 0
  br i1 %t53, label %then.54, label %else.55
then.54:
  %t57 = load i64, ptr %slot3
  %t58 = load i64, ptr %slot17
  %t59 = call i64 @kern_character(i64 %t58)
  call void @kern_list_append(i64 %t57, i64 %t59)
  br label %end.56
else.55:
  %t60 = load i64, ptr %slot3
  %t61 = call i64 @kern_string_literal(ptr @.string.398, i64 1)
  %t62 = load i64, ptr %slot17
  %t63 = sdiv i64 %t62, 16
  %t64 = call i64 @"k.hex_digit"(i64 %t63)
  %t65 = call i64 @kern_string_concat(i64 %t61, i64 %t64)
  %t66 = load i64, ptr %slot17
  %t67 = srem i64 %t66, 16
  %t68 = call i64 @"k.hex_digit"(i64 %t67)
  %t69 = call i64 @kern_string_concat(i64 %t65, i64 %t68)
  call void @kern_list_append(i64 %t60, i64 %t69)
  br label %end.56
end.56:
  br label %step.9
step.9:
  %t70 = load i64, ptr %slot4
  %t71 = add i64 %t70, 1
  store i64 %t71, ptr %slot4
  br label %for.7
done.10:
  %t72 = load i64, ptr %slot3
  %t73 = call i64 @kern_string_literal(ptr @.string.399, i64 0)
  %t74 = call i64 @kern_string_join(i64 %t72, i64 %t73)
  ret i64 %t74
}

define internal i64 @"k.Generator.fail"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_string_literal(ptr @.string.400, i64 1)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 21
  %t12 = load i64, ptr %t11
  %t13 = call i64 @kern_string_from_int(i64 %t12)
  %t14 = call i64 @kern_string_concat(i64 %t8, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.401, i64 2)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = load i64, ptr %slot2
  %t18 = call i64 @kern_string_concat(i64 %t16, i64 %t17)
  call void @kern_print_error(i64 %t18)
  call void @kern_exit(i64 1)
  ret i64 0
}

define internal i64 @"k.Generator.out"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 13
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot2
  call void @kern_list_append(i64 %t6, i64 %t7)
  ret i64 0
}

define internal i64 @"k.Generator.resolve"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot7 = alloca i64
  %slot8 = alloca i64
  %slot9 = alloca i64
  %slot10 = alloca i64
  %slot11 = alloca i64
  %slot58 = alloca i64
  %slot59 = alloca i64
  %slot116 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  store i64 %t6, ptr %slot7
  %t12 = load i64, ptr %slot7
  %t13 = call i64 @kern_string_literal(ptr @.string.402, i64 3)
  %t14 = call i64 @kern_string_compare(i64 %t12, i64 %t13)
  %t15 = icmp eq i64 %t14, 0
  %t16 = zext i1 %t15 to i64
  store i64 %t16, ptr %slot11
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %logic.19, label %right.18
right.18:
  %t20 = load i64, ptr %slot7
  %t21 = call i64 @kern_string_literal(ptr @.string.403, i64 5)
  %t22 = call i64 @kern_string_compare(i64 %t20, i64 %t21)
  %t23 = icmp eq i64 %t22, 0
  %t24 = zext i1 %t23 to i64
  store i64 %t24, ptr %slot11
  br label %logic.19
logic.19:
  %t25 = load i64, ptr %slot11
  store i64 %t25, ptr %slot10
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %logic.28, label %right.27
right.27:
  %t29 = load i64, ptr %slot7
  %t30 = call i64 @kern_string_literal(ptr @.string.404, i64 4)
  %t31 = call i64 @kern_string_compare(i64 %t29, i64 %t30)
  %t32 = icmp eq i64 %t31, 0
  %t33 = zext i1 %t32 to i64
  store i64 %t33, ptr %slot10
  br label %logic.28
logic.28:
  %t34 = load i64, ptr %slot10
  store i64 %t34, ptr %slot9
  %t35 = icmp ne i64 %t34, 0
  br i1 %t35, label %logic.37, label %right.36
right.36:
  %t38 = load i64, ptr %slot7
  %t39 = call i64 @kern_string_literal(ptr @.string.405, i64 6)
  %t40 = call i64 @kern_string_compare(i64 %t38, i64 %t39)
  %t41 = icmp eq i64 %t40, 0
  %t42 = zext i1 %t41 to i64
  store i64 %t42, ptr %slot9
  br label %logic.37
logic.37:
  %t43 = load i64, ptr %slot9
  store i64 %t43, ptr %slot8
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %logic.46, label %right.45
right.45:
  %t47 = load i64, ptr %slot7
  %t48 = call i64 @kern_string_literal(ptr @.string.406, i64 4)
  %t49 = call i64 @kern_string_compare(i64 %t47, i64 %t48)
  %t50 = icmp eq i64 %t49, 0
  %t51 = zext i1 %t50 to i64
  store i64 %t51, ptr %slot8
  br label %logic.46
logic.46:
  %t52 = load i64, ptr %slot8
  %t53 = icmp ne i64 %t52, 0
  br i1 %t53, label %then.54, label %else.55
then.54:
  %t57 = load i64, ptr %slot7
  ret i64 %t57
else.55:
  br label %end.56
end.56:
  %t60 = load i64, ptr %slot7
  %t61 = call i64 @kern_string_literal(ptr @.string.407, i64 4)
  %t62 = call i64 @kern_string_compare(i64 %t60, i64 %t61)
  %t63 = icmp eq i64 %t62, 0
  %t64 = zext i1 %t63 to i64
  store i64 %t64, ptr %slot59
  %t65 = icmp ne i64 %t64, 0
  br i1 %t65, label %logic.67, label %right.66
right.66:
  %t68 = load i64, ptr %slot7
  %t69 = call i64 @kern_string_literal(ptr @.string.408, i64 3)
  %t70 = call i64 @kern_string_compare(i64 %t68, i64 %t69)
  %t71 = icmp eq i64 %t70, 0
  %t72 = zext i1 %t71 to i64
  store i64 %t72, ptr %slot59
  br label %logic.67
logic.67:
  %t73 = load i64, ptr %slot59
  store i64 %t73, ptr %slot58
  %t74 = icmp ne i64 %t73, 0
  br i1 %t74, label %logic.76, label %right.75
right.75:
  %t77 = load i64, ptr %slot7
  %t78 = call i64 @kern_string_literal(ptr @.string.409, i64 8)
  %t79 = call i64 @kern_string_compare(i64 %t77, i64 %t78)
  %t80 = icmp eq i64 %t79, 0
  %t81 = zext i1 %t80 to i64
  store i64 %t81, ptr %slot58
  br label %logic.76
logic.76:
  %t82 = load i64, ptr %slot58
  %t83 = icmp ne i64 %t82, 0
  br i1 %t83, label %then.84, label %else.85
then.84:
  %t87 = load i64, ptr %slot2
  %t88 = inttoptr i64 %t87 to ptr
  %t89 = getelementptr { i64, i64 }, ptr %t88, i32 0, i32 1
  %t90 = load i64, ptr %t89
  %t91 = call i64 @kern_list_length(i64 %t90)
  %t92 = icmp ne i64 %t91, 1
  %t93 = zext i1 %t92 to i64
  %t94 = icmp ne i64 %t93, 0
  br i1 %t94, label %then.95, label %else.96
then.95:
  %t98 = load i64, ptr %slot1
  %t99 = load i64, ptr %slot7
  %t100 = call i64 @kern_string_literal(ptr @.string.410, i64 24)
  %t101 = call i64 @kern_string_concat(i64 %t99, i64 %t100)
  %t102 = call i64 @"k.Generator.fail"(i64 %t98, i64 %t101)
  br label %end.97
else.96:
  br label %end.97
end.97:
  %t103 = load i64, ptr %slot7
  %t104 = call i64 @kern_string_literal(ptr @.string.411, i64 1)
  %t105 = call i64 @kern_string_concat(i64 %t103, i64 %t104)
  %t106 = load i64, ptr %slot1
  %t107 = load i64, ptr %slot2
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = getelementptr { i64, i64 }, ptr %t108, i32 0, i32 1
  %t110 = load i64, ptr %t109
  %t111 = call i64 @kern_list_get(i64 %t110, i64 0)
  %t112 = call i64 @"k.Generator.resolve"(i64 %t106, i64 %t111)
  %t113 = call i64 @kern_string_concat(i64 %t105, i64 %t112)
  %t114 = call i64 @kern_string_literal(ptr @.string.412, i64 1)
  %t115 = call i64 @kern_string_concat(i64 %t113, i64 %t114)
  ret i64 %t115
else.85:
  br label %end.86
end.86:
  %t117 = load i64, ptr %slot1
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t118, i32 0, i32 1
  %t120 = load i64, ptr %t119
  %t121 = load i64, ptr %slot7
  %t122 = call i64 @kern_map_contains(i64 %t120, i64 %t121)
  store i64 %t122, ptr %slot116
  %t123 = icmp ne i64 %t122, 0
  br i1 %t123, label %logic.125, label %right.124
right.124:
  %t126 = load i64, ptr %slot1
  %t127 = inttoptr i64 %t126 to ptr
  %t128 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t127, i32 0, i32 2
  %t129 = load i64, ptr %t128
  %t130 = load i64, ptr %slot7
  %t131 = call i64 @kern_map_contains(i64 %t129, i64 %t130)
  store i64 %t131, ptr %slot116
  br label %logic.125
logic.125:
  %t132 = load i64, ptr %slot116
  %t133 = icmp ne i64 %t132, 0
  br i1 %t133, label %then.134, label %else.135
then.134:
  %t137 = load i64, ptr %slot7
  ret i64 %t137
else.135:
  br label %end.136
end.136:
  %t138 = load i64, ptr %slot1
  %t139 = call i64 @kern_string_literal(ptr @.string.413, i64 13)
  %t140 = load i64, ptr %slot7
  %t141 = call i64 @kern_string_concat(i64 %t139, i64 %t140)
  %t142 = call i64 @"k.Generator.fail"(i64 %t138, i64 %t141)
  %t143 = call i64 @kern_string_literal(ptr @.string.414, i64 0)
  ret i64 %t143
}

define internal i64 @"k.Generator.resolve_optional"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot14 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t6 = inttoptr i64 %t4 to ptr
  %t7 = load i64, ptr %t6
  %t10 = icmp eq i64 %t7, 1
  br i1 %t10, label %case.8, label %next.9
case.8:
  %t11 = inttoptr i64 %t4 to ptr
  %t12 = getelementptr { i64, i64 }, ptr %t11, i32 0, i32 1
  %t13 = load i64, ptr %t12
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = load i64, ptr %slot14
  %t17 = call i64 @"k.Generator.resolve"(i64 %t15, i64 %t16)
  ret i64 %t17
next.9:
  %t20 = icmp eq i64 %t7, 0
  br i1 %t20, label %case.18, label %next.19
case.18:
  %t21 = load i64, ptr %slot3
  ret i64 %t21
next.19:
  %t22 = call i64 @kern_string_literal(ptr @.string.415, i64 15)
  call void @kern_panic(i64 %t22)
  unreachable
matched.5:
  unreachable
}

define internal i64 @"k.Generator.check"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot19 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @"k.unify_types"(i64 %t4, i64 %t5)
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = load i64, ptr %t7
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %present.11, label %missing.10
missing.10:
  %t12 = load i64, ptr %slot1
  %t13 = load i64, ptr %slot2
  %t14 = load i64, ptr %slot3
  %t15 = call i64 @"k.Generator.mismatch"(i64 %t12, i64 %t13, i64 %t14)
  ret i64 %t15
present.11:
  %t16 = inttoptr i64 %t6 to ptr
  %t17 = getelementptr { i64, i64 }, ptr %t16, i32 0, i32 1
  %t18 = load i64, ptr %t17
  store i64 %t18, ptr %slot19
  %t20 = load i64, ptr %slot19
  ret i64 %t20
}

define internal i64 @"k.Generator.mismatch"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_string_literal(ptr @.string.416, i64 9)
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = call i64 @kern_string_literal(ptr @.string.417, i64 8)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = load i64, ptr %slot3
  %t11 = call i64 @kern_string_concat(i64 %t9, i64 %t10)
  %t12 = call i64 @"k.Generator.fail"(i64 %t4, i64 %t11)
  %t13 = call i64 @kern_string_literal(ptr @.string.418, i64 0)
  ret i64 %t13
}

define internal i64 @"k.Generator.is_value"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 6
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @kern_map_contains(i64 %t6, i64 %t7)
  ret i64 %t8
}

define internal i64 @"k.Generator.plain_data"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot44 = alloca i64
  %slot54 = alloca i64
  %slot68 = alloca i64
  %slot69 = alloca i64
  %slot87 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_string_literal(ptr @.string.419, i64 3)
  %t8 = call i64 @kern_string_compare(i64 %t6, i64 %t7)
  %t9 = icmp eq i64 %t8, 0
  %t10 = zext i1 %t9 to i64
  store i64 %t10, ptr %slot5
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %logic.13, label %right.12
right.12:
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @kern_string_literal(ptr @.string.420, i64 5)
  %t16 = call i64 @kern_string_compare(i64 %t14, i64 %t15)
  %t17 = icmp eq i64 %t16, 0
  %t18 = zext i1 %t17 to i64
  store i64 %t18, ptr %slot5
  br label %logic.13
logic.13:
  %t19 = load i64, ptr %slot5
  store i64 %t19, ptr %slot4
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %logic.22, label %right.21
right.21:
  %t23 = load i64, ptr %slot2
  %t24 = call i64 @kern_string_literal(ptr @.string.421, i64 4)
  %t25 = call i64 @kern_string_compare(i64 %t23, i64 %t24)
  %t26 = icmp eq i64 %t25, 0
  %t27 = zext i1 %t26 to i64
  store i64 %t27, ptr %slot4
  br label %logic.22
logic.22:
  %t28 = load i64, ptr %slot4
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %then.30, label %else.31
then.30:
  ret i64 1
else.31:
  br label %end.32
end.32:
  %t33 = load i64, ptr %slot1
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t34, i32 0, i32 1
  %t36 = load i64, ptr %t35
  %t37 = load i64, ptr %slot2
  %t38 = call i64 @kern_map_contains(i64 %t36, i64 %t37)
  %t39 = xor i64 %t38, 1
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %then.41, label %else.42
then.41:
  ret i64 0
else.42:
  br label %end.43
end.43:
  %t45 = load i64, ptr %slot3
  store i64 0, ptr %slot44
  %t46 = call i64 @kern_list_length(i64 %t45)
  br label %for.47
for.47:
  %t51 = load i64, ptr %slot44
  %t52 = icmp slt i64 %t51, %t46
  br i1 %t52, label %body.48, label %done.50
body.48:
  %t53 = call i64 @kern_list_get(i64 %t45, i64 %t51)
  store i64 %t53, ptr %slot54
  %t55 = load i64, ptr %slot54
  %t56 = load i64, ptr %slot2
  %t57 = call i64 @kern_string_compare(i64 %t55, i64 %t56)
  %t58 = icmp eq i64 %t57, 0
  %t59 = zext i1 %t58 to i64
  %t60 = icmp ne i64 %t59, 0
  br i1 %t60, label %then.61, label %else.62
then.61:
  ret i64 0
else.62:
  br label %end.63
end.63:
  br label %step.49
step.49:
  %t64 = load i64, ptr %slot44
  %t65 = add i64 %t64, 1
  store i64 %t65, ptr %slot44
  br label %for.47
done.50:
  %t66 = load i64, ptr %slot3
  %t67 = load i64, ptr %slot2
  call void @kern_list_append(i64 %t66, i64 %t67)
  store i64 1, ptr %slot68
  %t70 = load i64, ptr %slot1
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t71, i32 0, i32 1
  %t73 = load i64, ptr %t72
  %t74 = load i64, ptr %slot2
  %t75 = call i64 @kern_map_get(i64 %t73, i64 %t74)
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr { i64, i64 }, ptr %t76, i32 0, i32 0
  %t78 = load i64, ptr %t77
  store i64 0, ptr %slot69
  %t79 = call i64 @kern_list_length(i64 %t78)
  br label %for.80
for.80:
  %t84 = load i64, ptr %slot69
  %t85 = icmp slt i64 %t84, %t79
  br i1 %t85, label %body.81, label %done.83
body.81:
  %t86 = call i64 @kern_list_get(i64 %t78, i64 %t84)
  store i64 %t86, ptr %slot87
  %t88 = load i64, ptr %slot1
  %t89 = load i64, ptr %slot87
  %t90 = inttoptr i64 %t89 to ptr
  %t91 = getelementptr { i64, i64, i64, i64 }, ptr %t90, i32 0, i32 1
  %t92 = load i64, ptr %t91
  %t93 = load i64, ptr %slot3
  %t94 = call i64 @"k.Generator.plain_data"(i64 %t88, i64 %t92, i64 %t93)
  %t95 = xor i64 %t94, 1
  %t96 = icmp ne i64 %t95, 0
  br i1 %t96, label %then.97, label %else.98
then.97:
  store i64 0, ptr %slot68
  br label %end.99
else.98:
  br label %end.99
end.99:
  br label %step.82
step.82:
  %t100 = load i64, ptr %slot69
  %t101 = add i64 %t100, 1
  store i64 %t101, ptr %slot69
  br label %for.80
done.83:
  %t102 = load i64, ptr %slot3
  %t103 = call i64 @kern_list_pop(i64 %t102)
  %t104 = load i64, ptr %slot68
  ret i64 %t104
}

define internal i64 @"k.Generator.llvm_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot13 = alloca i64
  %slot14 = alloca i64
  %slot32 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.Generator.is_value"(i64 %t3, i64 %t4)
  %t6 = xor i64 %t5, 1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = call i64 @kern_string_literal(ptr @.string.422, i64 3)
  ret i64 %t11
else.9:
  br label %end.10
end.10:
  %t12 = call i64 @kern_list_new()
  store i64 %t12, ptr %slot13
  %t15 = load i64, ptr %slot1
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 1
  %t18 = load i64, ptr %t17
  %t19 = load i64, ptr %slot2
  %t20 = call i64 @kern_map_get(i64 %t18, i64 %t19)
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr { i64, i64 }, ptr %t21, i32 0, i32 0
  %t23 = load i64, ptr %t22
  store i64 0, ptr %slot14
  %t24 = call i64 @kern_list_length(i64 %t23)
  br label %for.25
for.25:
  %t29 = load i64, ptr %slot14
  %t30 = icmp slt i64 %t29, %t24
  br i1 %t30, label %body.26, label %done.28
body.26:
  %t31 = call i64 @kern_list_get(i64 %t23, i64 %t29)
  store i64 %t31, ptr %slot32
  %t33 = load i64, ptr %slot13
  %t34 = load i64, ptr %slot1
  %t35 = load i64, ptr %slot32
  %t36 = inttoptr i64 %t35 to ptr
  %t37 = getelementptr { i64, i64, i64, i64 }, ptr %t36, i32 0, i32 1
  %t38 = load i64, ptr %t37
  %t39 = call i64 @"k.Generator.llvm_type"(i64 %t34, i64 %t38)
  call void @kern_list_append(i64 %t33, i64 %t39)
  br label %step.27
step.27:
  %t40 = load i64, ptr %slot14
  %t41 = add i64 %t40, 1
  store i64 %t41, ptr %slot14
  br label %for.25
done.28:
  %t42 = call i64 @kern_string_literal(ptr @.string.423, i64 2)
  %t43 = load i64, ptr %slot13
  %t44 = call i64 @kern_string_literal(ptr @.string.424, i64 2)
  %t45 = call i64 @kern_string_join(i64 %t43, i64 %t44)
  %t46 = call i64 @kern_string_concat(i64 %t42, i64 %t45)
  %t47 = call i64 @kern_string_literal(ptr @.string.425, i64 2)
  %t48 = call i64 @kern_string_concat(i64 %t46, i64 %t47)
  ret i64 %t48
}

define internal i64 @"k.Generator.leaves"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot11 = alloca i64
  %slot12 = alloca i64
  %slot30 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.Generator.is_value"(i64 %t3, i64 %t4)
  %t6 = xor i64 %t5, 1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  ret i64 1
else.9:
  br label %end.10
end.10:
  store i64 0, ptr %slot11
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t14, i32 0, i32 1
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot2
  %t18 = call i64 @kern_map_get(i64 %t16, i64 %t17)
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64 }, ptr %t19, i32 0, i32 0
  %t21 = load i64, ptr %t20
  store i64 0, ptr %slot12
  %t22 = call i64 @kern_list_length(i64 %t21)
  br label %for.23
for.23:
  %t27 = load i64, ptr %slot12
  %t28 = icmp slt i64 %t27, %t22
  br i1 %t28, label %body.24, label %done.26
body.24:
  %t29 = call i64 @kern_list_get(i64 %t21, i64 %t27)
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot1
  %t32 = load i64, ptr %slot30
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64, i64, i64 }, ptr %t33, i32 0, i32 1
  %t35 = load i64, ptr %t34
  %t36 = call i64 @"k.Generator.leaves"(i64 %t31, i64 %t35)
  %t37 = load i64, ptr %slot11
  %t38 = add i64 %t37, %t36
  store i64 %t38, ptr %slot11
  br label %step.25
step.25:
  %t39 = load i64, ptr %slot12
  %t40 = add i64 %t39, 1
  store i64 %t40, ptr %slot12
  br label %for.23
done.26:
  %t41 = load i64, ptr %slot11
  ret i64 %t41
}

define internal i64 @"k.Generator.heap_layout"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot23 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_list_new()
  store i64 %t3, ptr %slot4
  %t6 = load i64, ptr %slot1
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t7, i32 0, i32 1
  %t9 = load i64, ptr %t8
  %t10 = load i64, ptr %slot2
  %t11 = call i64 @kern_map_get(i64 %t9, i64 %t10)
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64 }, ptr %t12, i32 0, i32 0
  %t14 = load i64, ptr %t13
  store i64 0, ptr %slot5
  %t15 = call i64 @kern_list_length(i64 %t14)
  br label %for.16
for.16:
  %t20 = load i64, ptr %slot5
  %t21 = icmp slt i64 %t20, %t15
  br i1 %t21, label %body.17, label %done.19
body.17:
  %t22 = call i64 @kern_list_get(i64 %t14, i64 %t20)
  store i64 %t22, ptr %slot23
  %t24 = load i64, ptr %slot4
  %t25 = load i64, ptr %slot1
  %t26 = load i64, ptr %slot23
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64, i64, i64 }, ptr %t27, i32 0, i32 1
  %t29 = load i64, ptr %t28
  %t30 = call i64 @"k.Generator.llvm_type"(i64 %t25, i64 %t29)
  call void @kern_list_append(i64 %t24, i64 %t30)
  br label %step.18
step.18:
  %t31 = load i64, ptr %slot5
  %t32 = add i64 %t31, 1
  store i64 %t32, ptr %slot5
  br label %for.16
done.19:
  %t33 = load i64, ptr %slot4
  %t34 = call i64 @kern_list_length(i64 %t33)
  %t35 = icmp eq i64 %t34, 0
  %t36 = zext i1 %t35 to i64
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %then.38, label %else.39
then.38:
  %t41 = call i64 @kern_string_literal(ptr @.string.426, i64 7)
  ret i64 %t41
else.39:
  br label %end.40
end.40:
  %t42 = call i64 @kern_string_literal(ptr @.string.427, i64 2)
  %t43 = load i64, ptr %slot4
  %t44 = call i64 @kern_string_literal(ptr @.string.428, i64 2)
  %t45 = call i64 @kern_string_join(i64 %t43, i64 %t44)
  %t46 = call i64 @kern_string_concat(i64 %t42, i64 %t45)
  %t47 = call i64 @kern_string_literal(ptr @.string.429, i64 2)
  %t48 = call i64 @kern_string_concat(i64 %t46, i64 %t47)
  ret i64 %t48
}

define internal i64 @"k.Generator.case_layout"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot16 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_list_new()
  %t4 = call i64 @kern_string_literal(ptr @.string.430, i64 3)
  call void @kern_list_append(i64 %t3, i64 %t4)
  store i64 %t3, ptr %slot5
  %t7 = load i64, ptr %slot2
  store i64 0, ptr %slot6
  %t8 = call i64 @kern_list_length(i64 %t7)
  br label %for.9
for.9:
  %t13 = load i64, ptr %slot6
  %t14 = icmp slt i64 %t13, %t8
  br i1 %t14, label %body.10, label %done.12
body.10:
  %t15 = call i64 @kern_list_get(i64 %t7, i64 %t13)
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot5
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot16
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64, i64 }, ptr %t20, i32 0, i32 1
  %t22 = load i64, ptr %t21
  %t23 = call i64 @"k.Generator.llvm_type"(i64 %t18, i64 %t22)
  call void @kern_list_append(i64 %t17, i64 %t23)
  br label %step.11
step.11:
  %t24 = load i64, ptr %slot6
  %t25 = add i64 %t24, 1
  store i64 %t25, ptr %slot6
  br label %for.9
done.12:
  %t26 = call i64 @kern_string_literal(ptr @.string.431, i64 2)
  %t27 = load i64, ptr %slot5
  %t28 = call i64 @kern_string_literal(ptr @.string.432, i64 2)
  %t29 = call i64 @kern_string_join(i64 %t27, i64 %t28)
  %t30 = call i64 @kern_string_concat(i64 %t26, i64 %t29)
  %t31 = call i64 @kern_string_literal(ptr @.string.433, i64 2)
  %t32 = call i64 @kern_string_concat(i64 %t30, i64 %t31)
  ret i64 %t32
}

define internal i64 @"k.Generator.case_size"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot14 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 1, ptr %slot3
  %t5 = load i64, ptr %slot2
  store i64 0, ptr %slot4
  %t6 = call i64 @kern_list_length(i64 %t5)
  br label %for.7
for.7:
  %t11 = load i64, ptr %slot4
  %t12 = icmp slt i64 %t11, %t6
  br i1 %t12, label %body.8, label %done.10
body.8:
  %t13 = call i64 @kern_list_get(i64 %t5, i64 %t11)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = load i64, ptr %slot14
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr { i64, i64, i64, i64 }, ptr %t17, i32 0, i32 1
  %t19 = load i64, ptr %t18
  %t20 = call i64 @"k.Generator.leaves"(i64 %t15, i64 %t19)
  %t21 = load i64, ptr %slot3
  %t22 = add i64 %t21, %t20
  store i64 %t22, ptr %slot3
  br label %step.9
step.9:
  %t23 = load i64, ptr %slot4
  %t24 = add i64 %t23, 1
  store i64 %t24, ptr %slot4
  br label %for.7
done.10:
  %t25 = load i64, ptr %slot3
  ret i64 %t25
}

define internal i64 @"k.Generator.generate"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot13 = alloca i64
  %slot24 = alloca i64
  %slot28 = alloca i64
  %slot32 = alloca i64
  %slot36 = alloca i64
  %slot54 = alloca i64
  %slot58 = alloca i64
  %slot62 = alloca i64
  %slot74 = alloca i64
  %slot84 = alloca i64
  %slot95 = alloca i64
  %slot99 = alloca i64
  %slot103 = alloca i64
  %slot107 = alloca i64
  %slot119 = alloca i64
  %slot120 = alloca i64
  %slot130 = alloca i64
  %slot163 = alloca i64
  %slot167 = alloca i64
  %slot171 = alloca i64
  %slot183 = alloca i64
  %slot184 = alloca i64
  %slot194 = alloca i64
  %slot196 = alloca i64
  %slot197 = alloca i64
  %slot210 = alloca i64
  %slot249 = alloca i64
  %slot263 = alloca i64
  %slot264 = alloca i64
  %slot296 = alloca i64
  %slot306 = alloca i64
  %slot317 = alloca i64
  %slot321 = alloca i64
  %slot325 = alloca i64
  %slot329 = alloca i64
  %slot341 = alloca i64
  %slot342 = alloca i64
  %slot352 = alloca i64
  %slot394 = alloca i64
  %slot455 = alloca i64
  %slot488 = alloca i64
  %slot498 = alloca i64
  %slot509 = alloca i64
  %slot513 = alloca i64
  %slot517 = alloca i64
  %slot521 = alloca i64
  %slot530 = alloca i64
  %slot535 = alloca i64
  %slot546 = alloca i64
  %slot565 = alloca i64
  %slot569 = alloca i64
  %slot639 = alloca i64
  %slot649 = alloca i64
  %slot660 = alloca i64
  %slot679 = alloca i64
  %slot683 = alloca i64
  %slot687 = alloca i64
  %slot691 = alloca i64
  %slot692 = alloca i64
  %slot702 = alloca i64
  %slot727 = alloca i64
  %slot746 = alloca i64
  %slot778 = alloca i64
  %slot779 = alloca i64
  %slot789 = alloca i64
  %slot791 = alloca i64
  %slot823 = alloca i64
  %slot836 = alloca i64
  %slot843 = alloca i64
  %slot853 = alloca i64
  %slot854 = alloca i64
  %slot867 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t4 = load i64, ptr %slot2
  store i64 0, ptr %slot3
  %t5 = call i64 @kern_list_length(i64 %t4)
  br label %for.6
for.6:
  %t10 = load i64, ptr %slot3
  %t11 = icmp slt i64 %t10, %t5
  br i1 %t11, label %body.7, label %done.9
body.7:
  %t12 = call i64 @kern_list_get(i64 %t4, i64 %t10)
  store i64 %t12, ptr %slot13
  %t14 = load i64, ptr %slot13
  %t16 = inttoptr i64 %t14 to ptr
  %t17 = load i64, ptr %t16
  %t20 = icmp eq i64 %t17, 1
  br i1 %t20, label %case.18, label %next.19
case.18:
  %t21 = inttoptr i64 %t14 to ptr
  %t22 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  store i64 %t23, ptr %slot24
  %t25 = inttoptr i64 %t14 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 2
  %t27 = load i64, ptr %t26
  store i64 %t27, ptr %slot28
  %t29 = inttoptr i64 %t14 to ptr
  %t30 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t29, i32 0, i32 3
  %t31 = load i64, ptr %t30
  store i64 %t31, ptr %slot32
  %t33 = inttoptr i64 %t14 to ptr
  %t34 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t33, i32 0, i32 4
  %t35 = load i64, ptr %t34
  store i64 %t35, ptr %slot36
  %t37 = call i64 @kern_list_new()
  %t38 = call i64 @kern_map_new()
  %t39 = call i64 @kern_allocate(i64 16)
  %t40 = inttoptr i64 %t39 to ptr
  %t41 = getelementptr { i64, i64 }, ptr %t40, i32 0, i32 0
  store i64 %t37, ptr %t41
  %t42 = getelementptr { i64, i64 }, ptr %t40, i32 0, i32 1
  store i64 %t38, ptr %t42
  %t43 = load i64, ptr %slot1
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t44, i32 0, i32 1
  %t46 = load i64, ptr %t45
  %t47 = load i64, ptr %slot24
  call void @kern_map_set(i64 %t46, i64 %t47, i64 %t39)
  br label %matched.15
next.19:
  %t50 = icmp eq i64 %t17, 2
  br i1 %t50, label %case.48, label %next.49
case.48:
  %t51 = inttoptr i64 %t14 to ptr
  %t52 = getelementptr { i64, i64, i64, i64 }, ptr %t51, i32 0, i32 1
  %t53 = load i64, ptr %t52
  store i64 %t53, ptr %slot54
  %t55 = inttoptr i64 %t14 to ptr
  %t56 = getelementptr { i64, i64, i64, i64 }, ptr %t55, i32 0, i32 2
  %t57 = load i64, ptr %t56
  store i64 %t57, ptr %slot58
  %t59 = inttoptr i64 %t14 to ptr
  %t60 = getelementptr { i64, i64, i64, i64 }, ptr %t59, i32 0, i32 3
  %t61 = load i64, ptr %t60
  store i64 %t61, ptr %slot62
  %t63 = call i64 @kern_list_new()
  %t64 = load i64, ptr %slot1
  %t65 = inttoptr i64 %t64 to ptr
  %t66 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t65, i32 0, i32 2
  %t67 = load i64, ptr %t66
  %t68 = load i64, ptr %slot54
  call void @kern_map_set(i64 %t67, i64 %t68, i64 %t63)
  br label %matched.15
next.49:
  br i1 true, label %case.69, label %next.70
case.69:
  br label %matched.15
next.70:
  %t71 = call i64 @kern_string_literal(ptr @.string.434, i64 15)
  call void @kern_panic(i64 %t71)
  unreachable
matched.15:
  br label %step.8
step.8:
  %t72 = load i64, ptr %slot3
  %t73 = add i64 %t72, 1
  store i64 %t73, ptr %slot3
  br label %for.6
done.9:
  %t75 = load i64, ptr %slot2
  store i64 0, ptr %slot74
  %t76 = call i64 @kern_list_length(i64 %t75)
  br label %for.77
for.77:
  %t81 = load i64, ptr %slot74
  %t82 = icmp slt i64 %t81, %t76
  br i1 %t82, label %body.78, label %done.80
body.78:
  %t83 = call i64 @kern_list_get(i64 %t75, i64 %t81)
  store i64 %t83, ptr %slot84
  %t85 = load i64, ptr %slot84
  %t87 = inttoptr i64 %t85 to ptr
  %t88 = load i64, ptr %t87
  %t91 = icmp eq i64 %t88, 1
  br i1 %t91, label %case.89, label %next.90
case.89:
  %t92 = inttoptr i64 %t85 to ptr
  %t93 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t92, i32 0, i32 1
  %t94 = load i64, ptr %t93
  store i64 %t94, ptr %slot95
  %t96 = inttoptr i64 %t85 to ptr
  %t97 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t96, i32 0, i32 2
  %t98 = load i64, ptr %t97
  store i64 %t98, ptr %slot99
  %t100 = inttoptr i64 %t85 to ptr
  %t101 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t100, i32 0, i32 3
  %t102 = load i64, ptr %t101
  store i64 %t102, ptr %slot103
  %t104 = inttoptr i64 %t85 to ptr
  %t105 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t104, i32 0, i32 4
  %t106 = load i64, ptr %t105
  store i64 %t106, ptr %slot107
  %t108 = load i64, ptr %slot107
  %t109 = load i64, ptr %slot1
  %t110 = inttoptr i64 %t109 to ptr
  %t111 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t110, i32 0, i32 21
  %t112 = load i64, ptr %t111
  store i64 %t108, ptr %t111
  %t113 = load i64, ptr %slot1
  %t114 = inttoptr i64 %t113 to ptr
  %t115 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t114, i32 0, i32 1
  %t116 = load i64, ptr %t115
  %t117 = load i64, ptr %slot95
  %t118 = call i64 @kern_map_get(i64 %t116, i64 %t117)
  store i64 %t118, ptr %slot119
  %t121 = load i64, ptr %slot99
  store i64 0, ptr %slot120
  %t122 = call i64 @kern_list_length(i64 %t121)
  br label %for.123
for.123:
  %t127 = load i64, ptr %slot120
  %t128 = icmp slt i64 %t127, %t122
  br i1 %t128, label %body.124, label %done.126
body.124:
  %t129 = call i64 @kern_list_get(i64 %t121, i64 %t127)
  store i64 %t129, ptr %slot130
  %t131 = load i64, ptr %slot119
  %t132 = inttoptr i64 %t131 to ptr
  %t133 = getelementptr { i64, i64 }, ptr %t132, i32 0, i32 0
  %t134 = load i64, ptr %t133
  %t135 = load i64, ptr %slot130
  %t136 = inttoptr i64 %t135 to ptr
  %t137 = getelementptr { i64, i64, i64 }, ptr %t136, i32 0, i32 0
  %t138 = load i64, ptr %t137
  %t139 = load i64, ptr %slot1
  %t140 = load i64, ptr %slot130
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = getelementptr { i64, i64, i64 }, ptr %t141, i32 0, i32 1
  %t143 = load i64, ptr %t142
  %t144 = call i64 @"k.Generator.resolve"(i64 %t139, i64 %t143)
  %t145 = load i64, ptr %slot130
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr { i64, i64, i64 }, ptr %t146, i32 0, i32 2
  %t148 = load i64, ptr %t147
  %t149 = call i64 @kern_allocate(i64 32)
  %t150 = inttoptr i64 %t149 to ptr
  %t151 = getelementptr { i64, i64, i64, i64 }, ptr %t150, i32 0, i32 0
  store i64 %t138, ptr %t151
  %t152 = getelementptr { i64, i64, i64, i64 }, ptr %t150, i32 0, i32 1
  store i64 %t144, ptr %t152
  %t153 = getelementptr { i64, i64, i64, i64 }, ptr %t150, i32 0, i32 2
  store i64 %t148, ptr %t153
  %t154 = getelementptr { i64, i64, i64, i64 }, ptr %t150, i32 0, i32 3
  store i64 0, ptr %t154
  call void @kern_list_append(i64 %t134, i64 %t149)
  br label %step.125
step.125:
  %t155 = load i64, ptr %slot120
  %t156 = add i64 %t155, 1
  store i64 %t156, ptr %slot120
  br label %for.123
done.126:
  br label %matched.86
next.90:
  %t159 = icmp eq i64 %t88, 2
  br i1 %t159, label %case.157, label %next.158
case.157:
  %t160 = inttoptr i64 %t85 to ptr
  %t161 = getelementptr { i64, i64, i64, i64 }, ptr %t160, i32 0, i32 1
  %t162 = load i64, ptr %t161
  store i64 %t162, ptr %slot163
  %t164 = inttoptr i64 %t85 to ptr
  %t165 = getelementptr { i64, i64, i64, i64 }, ptr %t164, i32 0, i32 2
  %t166 = load i64, ptr %t165
  store i64 %t166, ptr %slot167
  %t168 = inttoptr i64 %t85 to ptr
  %t169 = getelementptr { i64, i64, i64, i64 }, ptr %t168, i32 0, i32 3
  %t170 = load i64, ptr %t169
  store i64 %t170, ptr %slot171
  %t172 = load i64, ptr %slot171
  %t173 = load i64, ptr %slot1
  %t174 = inttoptr i64 %t173 to ptr
  %t175 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t174, i32 0, i32 21
  %t176 = load i64, ptr %t175
  store i64 %t172, ptr %t175
  %t177 = load i64, ptr %slot1
  %t178 = inttoptr i64 %t177 to ptr
  %t179 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t178, i32 0, i32 2
  %t180 = load i64, ptr %t179
  %t181 = load i64, ptr %slot163
  %t182 = call i64 @kern_map_get(i64 %t180, i64 %t181)
  store i64 %t182, ptr %slot183
  %t185 = load i64, ptr %slot167
  store i64 0, ptr %slot184
  %t186 = call i64 @kern_list_length(i64 %t185)
  br label %for.187
for.187:
  %t191 = load i64, ptr %slot184
  %t192 = icmp slt i64 %t191, %t186
  br i1 %t192, label %body.188, label %done.190
body.188:
  %t193 = call i64 @kern_list_get(i64 %t185, i64 %t191)
  store i64 %t193, ptr %slot194
  %t195 = call i64 @kern_list_new()
  store i64 %t195, ptr %slot196
  %t198 = load i64, ptr %slot194
  %t199 = inttoptr i64 %t198 to ptr
  %t200 = getelementptr { i64, i64 }, ptr %t199, i32 0, i32 1
  %t201 = load i64, ptr %t200
  store i64 0, ptr %slot197
  %t202 = call i64 @kern_list_length(i64 %t201)
  br label %for.203
for.203:
  %t207 = load i64, ptr %slot197
  %t208 = icmp slt i64 %t207, %t202
  br i1 %t208, label %body.204, label %done.206
body.204:
  %t209 = call i64 @kern_list_get(i64 %t201, i64 %t207)
  store i64 %t209, ptr %slot210
  %t211 = load i64, ptr %slot196
  %t212 = load i64, ptr %slot210
  %t213 = inttoptr i64 %t212 to ptr
  %t214 = getelementptr { i64, i64, i64 }, ptr %t213, i32 0, i32 0
  %t215 = load i64, ptr %t214
  %t216 = load i64, ptr %slot1
  %t217 = load i64, ptr %slot210
  %t218 = inttoptr i64 %t217 to ptr
  %t219 = getelementptr { i64, i64, i64 }, ptr %t218, i32 0, i32 1
  %t220 = load i64, ptr %t219
  %t221 = call i64 @"k.Generator.resolve"(i64 %t216, i64 %t220)
  %t222 = call i64 @kern_allocate(i64 8)
  %t223 = inttoptr i64 %t222 to ptr
  store i64 0, ptr %t223
  %t224 = call i64 @kern_allocate(i64 32)
  %t225 = inttoptr i64 %t224 to ptr
  %t226 = getelementptr { i64, i64, i64, i64 }, ptr %t225, i32 0, i32 0
  store i64 %t215, ptr %t226
  %t227 = getelementptr { i64, i64, i64, i64 }, ptr %t225, i32 0, i32 1
  store i64 %t221, ptr %t227
  %t228 = getelementptr { i64, i64, i64, i64 }, ptr %t225, i32 0, i32 2
  store i64 %t222, ptr %t228
  %t229 = getelementptr { i64, i64, i64, i64 }, ptr %t225, i32 0, i32 3
  store i64 0, ptr %t229
  call void @kern_list_append(i64 %t211, i64 %t224)
  br label %step.205
step.205:
  %t230 = load i64, ptr %slot197
  %t231 = add i64 %t230, 1
  store i64 %t231, ptr %slot197
  br label %for.203
done.206:
  %t232 = load i64, ptr %slot183
  %t233 = load i64, ptr %slot194
  %t234 = inttoptr i64 %t233 to ptr
  %t235 = getelementptr { i64, i64 }, ptr %t234, i32 0, i32 0
  %t236 = load i64, ptr %t235
  %t237 = load i64, ptr %slot196
  %t238 = call i64 @kern_allocate(i64 16)
  %t239 = inttoptr i64 %t238 to ptr
  %t240 = getelementptr { i64, i64 }, ptr %t239, i32 0, i32 0
  store i64 %t236, ptr %t240
  %t241 = getelementptr { i64, i64 }, ptr %t239, i32 0, i32 1
  store i64 %t237, ptr %t241
  call void @kern_list_append(i64 %t232, i64 %t238)
  br label %step.189
step.189:
  %t242 = load i64, ptr %slot184
  %t243 = add i64 %t242, 1
  store i64 %t243, ptr %slot184
  br label %for.187
done.190:
  br label %matched.86
next.158:
  br i1 true, label %case.244, label %next.245
case.244:
  br label %matched.86
next.245:
  %t246 = call i64 @kern_string_literal(ptr @.string.435, i64 15)
  call void @kern_panic(i64 %t246)
  unreachable
matched.86:
  br label %step.79
step.79:
  %t247 = load i64, ptr %slot74
  %t248 = add i64 %t247, 1
  store i64 %t248, ptr %slot74
  br label %for.77
done.80:
  %t250 = load i64, ptr %slot1
  %t251 = inttoptr i64 %t250 to ptr
  %t252 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t251, i32 0, i32 1
  %t253 = load i64, ptr %t252
  %t254 = call i64 @kern_map_keys(i64 %t253)
  store i64 0, ptr %slot249
  %t255 = call i64 @kern_list_length(i64 %t254)
  br label %for.256
for.256:
  %t260 = load i64, ptr %slot249
  %t261 = icmp slt i64 %t260, %t255
  br i1 %t261, label %body.257, label %done.259
body.257:
  %t262 = call i64 @kern_list_get(i64 %t254, i64 %t260)
  store i64 %t262, ptr %slot263
  %t265 = load i64, ptr %slot1
  %t266 = inttoptr i64 %t265 to ptr
  %t267 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t266, i32 0, i32 1
  %t268 = load i64, ptr %t267
  %t269 = load i64, ptr %slot263
  %t270 = call i64 @kern_map_get(i64 %t268, i64 %t269)
  %t271 = inttoptr i64 %t270 to ptr
  %t272 = getelementptr { i64, i64 }, ptr %t271, i32 0, i32 0
  %t273 = load i64, ptr %t272
  %t274 = call i64 @kern_list_length(i64 %t273)
  %t275 = icmp sgt i64 %t274, 0
  %t276 = zext i1 %t275 to i64
  store i64 %t276, ptr %slot264
  %t277 = icmp ne i64 %t276, 0
  br i1 %t277, label %right.278, label %logic.279
right.278:
  %t280 = load i64, ptr %slot1
  %t281 = load i64, ptr %slot263
  %t282 = call i64 @kern_list_new()
  %t283 = call i64 @"k.Generator.plain_data"(i64 %t280, i64 %t281, i64 %t282)
  store i64 %t283, ptr %slot264
  br label %logic.279
logic.279:
  %t284 = load i64, ptr %slot264
  %t285 = icmp ne i64 %t284, 0
  br i1 %t285, label %then.286, label %else.287
then.286:
  %t289 = load i64, ptr %slot1
  %t290 = inttoptr i64 %t289 to ptr
  %t291 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t290, i32 0, i32 6
  %t292 = load i64, ptr %t291
  %t293 = load i64, ptr %slot263
  call void @kern_map_set(i64 %t292, i64 %t293, i64 1)
  br label %end.288
else.287:
  br label %end.288
end.288:
  br label %step.258
step.258:
  %t294 = load i64, ptr %slot249
  %t295 = add i64 %t294, 1
  store i64 %t295, ptr %slot249
  br label %for.256
done.259:
  %t297 = load i64, ptr %slot2
  store i64 0, ptr %slot296
  %t298 = call i64 @kern_list_length(i64 %t297)
  br label %for.299
for.299:
  %t303 = load i64, ptr %slot296
  %t304 = icmp slt i64 %t303, %t298
  br i1 %t304, label %body.300, label %done.302
body.300:
  %t305 = call i64 @kern_list_get(i64 %t297, i64 %t303)
  store i64 %t305, ptr %slot306
  %t307 = load i64, ptr %slot306
  %t309 = inttoptr i64 %t307 to ptr
  %t310 = load i64, ptr %t309
  %t313 = icmp eq i64 %t310, 1
  br i1 %t313, label %case.311, label %next.312
case.311:
  %t314 = inttoptr i64 %t307 to ptr
  %t315 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t314, i32 0, i32 1
  %t316 = load i64, ptr %t315
  store i64 %t316, ptr %slot317
  %t318 = inttoptr i64 %t307 to ptr
  %t319 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t318, i32 0, i32 2
  %t320 = load i64, ptr %t319
  store i64 %t320, ptr %slot321
  %t322 = inttoptr i64 %t307 to ptr
  %t323 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t322, i32 0, i32 3
  %t324 = load i64, ptr %t323
  store i64 %t324, ptr %slot325
  %t326 = inttoptr i64 %t307 to ptr
  %t327 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t326, i32 0, i32 4
  %t328 = load i64, ptr %t327
  store i64 %t328, ptr %slot329
  %t330 = load i64, ptr %slot329
  %t331 = load i64, ptr %slot1
  %t332 = inttoptr i64 %t331 to ptr
  %t333 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t332, i32 0, i32 21
  %t334 = load i64, ptr %t333
  store i64 %t330, ptr %t333
  %t335 = load i64, ptr %slot1
  %t336 = inttoptr i64 %t335 to ptr
  %t337 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t336, i32 0, i32 1
  %t338 = load i64, ptr %t337
  %t339 = load i64, ptr %slot317
  %t340 = call i64 @kern_map_get(i64 %t338, i64 %t339)
  store i64 %t340, ptr %slot341
  %t343 = load i64, ptr %slot325
  store i64 0, ptr %slot342
  %t344 = call i64 @kern_list_length(i64 %t343)
  br label %for.345
for.345:
  %t349 = load i64, ptr %slot342
  %t350 = icmp slt i64 %t349, %t344
  br i1 %t350, label %body.346, label %done.348
body.346:
  %t351 = call i64 @kern_list_get(i64 %t343, i64 %t349)
  store i64 %t351, ptr %slot352
  %t353 = load i64, ptr %slot1
  %t354 = load i64, ptr %slot352
  %t355 = load i64, ptr %slot317
  %t356 = call i64 @kern_string_literal(ptr @.string.436, i64 1)
  %t357 = call i64 @kern_string_concat(i64 %t355, i64 %t356)
  %t358 = load i64, ptr %slot352
  %t359 = inttoptr i64 %t358 to ptr
  %t360 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t359, i32 0, i32 0
  %t361 = load i64, ptr %t360
  %t362 = call i64 @kern_string_concat(i64 %t357, i64 %t361)
  %t363 = load i64, ptr %slot317
  %t364 = call i64 @"k.Generator.signature"(i64 %t353, i64 %t354, i64 %t362, i64 %t363, i64 0)
  %t365 = load i64, ptr %slot341
  %t366 = inttoptr i64 %t365 to ptr
  %t367 = getelementptr { i64, i64 }, ptr %t366, i32 0, i32 1
  %t368 = load i64, ptr %t367
  %t369 = load i64, ptr %slot352
  %t370 = inttoptr i64 %t369 to ptr
  %t371 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t370, i32 0, i32 0
  %t372 = load i64, ptr %t371
  call void @kern_map_set(i64 %t368, i64 %t372, i64 %t364)
  %t373 = load i64, ptr %slot352
  %t374 = load i64, ptr %slot1
  %t375 = inttoptr i64 %t374 to ptr
  %t376 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t375, i32 0, i32 8
  %t377 = load i64, ptr %t376
  %t378 = load i64, ptr %slot317
  %t379 = call i64 @kern_string_literal(ptr @.string.437, i64 1)
  %t380 = call i64 @kern_string_concat(i64 %t378, i64 %t379)
  %t381 = load i64, ptr %slot352
  %t382 = inttoptr i64 %t381 to ptr
  %t383 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t382, i32 0, i32 0
  %t384 = load i64, ptr %t383
  %t385 = call i64 @kern_string_concat(i64 %t380, i64 %t384)
  call void @kern_map_set(i64 %t377, i64 %t385, i64 %t373)
  br label %step.347
step.347:
  %t386 = load i64, ptr %slot342
  %t387 = add i64 %t386, 1
  store i64 %t387, ptr %slot342
  br label %for.345
done.348:
  br label %matched.308
next.312:
  %t390 = icmp eq i64 %t310, 3
  br i1 %t390, label %case.388, label %next.389
case.388:
  %t391 = inttoptr i64 %t307 to ptr
  %t392 = getelementptr { i64, i64 }, ptr %t391, i32 0, i32 1
  %t393 = load i64, ptr %t392
  store i64 %t393, ptr %slot394
  %t395 = load i64, ptr %slot1
  %t396 = inttoptr i64 %t395 to ptr
  %t397 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t396, i32 0, i32 3
  %t398 = load i64, ptr %t397
  %t399 = load i64, ptr %slot394
  %t400 = inttoptr i64 %t399 to ptr
  %t401 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t400, i32 0, i32 0
  %t402 = load i64, ptr %t401
  %t403 = call i64 @kern_map_contains(i64 %t398, i64 %t402)
  %t404 = icmp ne i64 %t403, 0
  br i1 %t404, label %then.405, label %else.406
then.405:
  %t408 = load i64, ptr %slot1
  %t409 = load i64, ptr %slot394
  %t410 = inttoptr i64 %t409 to ptr
  %t411 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t410, i32 0, i32 0
  %t412 = load i64, ptr %t411
  %t413 = call i64 @kern_string_literal(ptr @.string.438, i64 17)
  %t414 = call i64 @kern_string_concat(i64 %t412, i64 %t413)
  %t415 = call i64 @"k.Generator.fail"(i64 %t408, i64 %t414)
  br label %end.407
else.406:
  br label %end.407
end.407:
  %t416 = load i64, ptr %slot1
  %t417 = load i64, ptr %slot394
  %t418 = load i64, ptr %slot394
  %t419 = inttoptr i64 %t418 to ptr
  %t420 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t419, i32 0, i32 0
  %t421 = load i64, ptr %t420
  %t422 = call i64 @kern_string_literal(ptr @.string.439, i64 0)
  %t423 = call i64 @"k.Generator.signature"(i64 %t416, i64 %t417, i64 %t421, i64 %t422, i64 0)
  %t424 = load i64, ptr %slot1
  %t425 = inttoptr i64 %t424 to ptr
  %t426 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t425, i32 0, i32 3
  %t427 = load i64, ptr %t426
  %t428 = load i64, ptr %slot394
  %t429 = inttoptr i64 %t428 to ptr
  %t430 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t429, i32 0, i32 0
  %t431 = load i64, ptr %t430
  call void @kern_map_set(i64 %t427, i64 %t431, i64 %t423)
  %t432 = load i64, ptr %slot394
  %t433 = load i64, ptr %slot1
  %t434 = inttoptr i64 %t433 to ptr
  %t435 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t434, i32 0, i32 7
  %t436 = load i64, ptr %t435
  %t437 = load i64, ptr %slot394
  %t438 = inttoptr i64 %t437 to ptr
  %t439 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t438, i32 0, i32 0
  %t440 = load i64, ptr %t439
  call void @kern_map_set(i64 %t436, i64 %t440, i64 %t432)
  %t441 = load i64, ptr %slot1
  %t442 = inttoptr i64 %t441 to ptr
  %t443 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t442, i32 0, i32 4
  %t444 = load i64, ptr %t443
  %t445 = load i64, ptr %slot394
  %t446 = inttoptr i64 %t445 to ptr
  %t447 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t446, i32 0, i32 0
  %t448 = load i64, ptr %t447
  call void @kern_list_append(i64 %t444, i64 %t448)
  br label %matched.308
next.389:
  %t451 = icmp eq i64 %t310, 4
  br i1 %t451, label %case.449, label %next.450
case.449:
  %t452 = inttoptr i64 %t307 to ptr
  %t453 = getelementptr { i64, i64 }, ptr %t452, i32 0, i32 1
  %t454 = load i64, ptr %t453
  store i64 %t454, ptr %slot455
  %t456 = load i64, ptr %slot1
  %t457 = load i64, ptr %slot455
  %t458 = load i64, ptr %slot455
  %t459 = inttoptr i64 %t458 to ptr
  %t460 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t459, i32 0, i32 0
  %t461 = load i64, ptr %t460
  %t462 = call i64 @kern_string_literal(ptr @.string.440, i64 0)
  %t463 = call i64 @"k.Generator.signature"(i64 %t456, i64 %t457, i64 %t461, i64 %t462, i64 1)
  %t464 = load i64, ptr %slot1
  %t465 = inttoptr i64 %t464 to ptr
  %t466 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t465, i32 0, i32 3
  %t467 = load i64, ptr %t466
  %t468 = load i64, ptr %slot455
  %t469 = inttoptr i64 %t468 to ptr
  %t470 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t469, i32 0, i32 0
  %t471 = load i64, ptr %t470
  call void @kern_map_set(i64 %t467, i64 %t471, i64 %t463)
  %t472 = load i64, ptr %slot1
  %t473 = inttoptr i64 %t472 to ptr
  %t474 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t473, i32 0, i32 4
  %t475 = load i64, ptr %t474
  %t476 = load i64, ptr %slot455
  %t477 = inttoptr i64 %t476 to ptr
  %t478 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t477, i32 0, i32 0
  %t479 = load i64, ptr %t478
  call void @kern_list_append(i64 %t475, i64 %t479)
  br label %matched.308
next.450:
  br i1 true, label %case.480, label %next.481
case.480:
  br label %matched.308
next.481:
  %t482 = call i64 @kern_string_literal(ptr @.string.441, i64 15)
  call void @kern_panic(i64 %t482)
  unreachable
matched.308:
  br label %step.301
step.301:
  %t483 = load i64, ptr %slot296
  %t484 = add i64 %t483, 1
  store i64 %t484, ptr %slot296
  br label %for.299
done.302:
  %t485 = load i64, ptr %slot1
  %t486 = call i64 @kern_string_literal(ptr @.string.442, i64 4)
  %t487 = call i64 @"k.Generator.begin_function"(i64 %t485, i64 %t486)
  %t489 = load i64, ptr %slot2
  store i64 0, ptr %slot488
  %t490 = call i64 @kern_list_length(i64 %t489)
  br label %for.491
for.491:
  %t495 = load i64, ptr %slot488
  %t496 = icmp slt i64 %t495, %t490
  br i1 %t496, label %body.492, label %done.494
body.492:
  %t497 = call i64 @kern_list_get(i64 %t489, i64 %t495)
  store i64 %t497, ptr %slot498
  %t499 = load i64, ptr %slot498
  %t501 = inttoptr i64 %t499 to ptr
  %t502 = load i64, ptr %t501
  %t505 = icmp eq i64 %t502, 5
  br i1 %t505, label %case.503, label %next.504
case.503:
  %t506 = inttoptr i64 %t499 to ptr
  %t507 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t506, i32 0, i32 1
  %t508 = load i64, ptr %t507
  store i64 %t508, ptr %slot509
  %t510 = inttoptr i64 %t499 to ptr
  %t511 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t510, i32 0, i32 2
  %t512 = load i64, ptr %t511
  store i64 %t512, ptr %slot513
  %t514 = inttoptr i64 %t499 to ptr
  %t515 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t514, i32 0, i32 3
  %t516 = load i64, ptr %t515
  store i64 %t516, ptr %slot517
  %t518 = inttoptr i64 %t499 to ptr
  %t519 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t518, i32 0, i32 4
  %t520 = load i64, ptr %t519
  store i64 %t520, ptr %slot521
  %t522 = load i64, ptr %slot521
  %t523 = load i64, ptr %slot1
  %t524 = inttoptr i64 %t523 to ptr
  %t525 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t524, i32 0, i32 21
  %t526 = load i64, ptr %t525
  store i64 %t522, ptr %t525
  %t527 = load i64, ptr %slot1
  %t528 = load i64, ptr %slot517
  %t529 = call i64 @"k.Generator.expression"(i64 %t527, i64 %t528)
  store i64 %t529, ptr %slot530
  %t531 = load i64, ptr %slot530
  %t532 = inttoptr i64 %t531 to ptr
  %t533 = getelementptr { i64, i64 }, ptr %t532, i32 0, i32 1
  %t534 = load i64, ptr %t533
  store i64 %t534, ptr %slot535
  %t536 = load i64, ptr %slot513
  %t538 = inttoptr i64 %t536 to ptr
  %t539 = load i64, ptr %t538
  %t542 = icmp eq i64 %t539, 1
  br i1 %t542, label %case.540, label %next.541
case.540:
  %t543 = inttoptr i64 %t536 to ptr
  %t544 = getelementptr { i64, i64 }, ptr %t543, i32 0, i32 1
  %t545 = load i64, ptr %t544
  store i64 %t545, ptr %slot546
  %t547 = load i64, ptr %slot1
  %t548 = load i64, ptr %slot1
  %t549 = load i64, ptr %slot546
  %t550 = call i64 @"k.Generator.resolve"(i64 %t548, i64 %t549)
  %t551 = load i64, ptr %slot530
  %t552 = inttoptr i64 %t551 to ptr
  %t553 = getelementptr { i64, i64 }, ptr %t552, i32 0, i32 1
  %t554 = load i64, ptr %t553
  %t555 = call i64 @"k.Generator.check"(i64 %t547, i64 %t550, i64 %t554)
  store i64 %t555, ptr %slot535
  br label %matched.537
next.541:
  %t558 = icmp eq i64 %t539, 0
  br i1 %t558, label %case.556, label %next.557
case.556:
  br label %matched.537
next.557:
  %t559 = call i64 @kern_string_literal(ptr @.string.443, i64 15)
  call void @kern_panic(i64 %t559)
  unreachable
matched.537:
  %t560 = call i64 @kern_string_literal(ptr @.string.444, i64 11)
  %t561 = load i64, ptr %slot509
  %t562 = call i64 @kern_string_concat(i64 %t560, i64 %t561)
  %t563 = call i64 @kern_string_literal(ptr @.string.445, i64 1)
  %t564 = call i64 @kern_string_concat(i64 %t562, i64 %t563)
  store i64 %t564, ptr %slot565
  %t566 = load i64, ptr %slot1
  %t567 = load i64, ptr %slot535
  %t568 = call i64 @"k.Generator.llvm_type"(i64 %t566, i64 %t567)
  store i64 %t568, ptr %slot569
  %t570 = load i64, ptr %slot1
  %t571 = inttoptr i64 %t570 to ptr
  %t572 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t571, i32 0, i32 11
  %t573 = load i64, ptr %t572
  %t574 = load i64, ptr %slot565
  %t575 = call i64 @kern_string_literal(ptr @.string.446, i64 19)
  %t576 = call i64 @kern_string_concat(i64 %t574, i64 %t575)
  %t577 = load i64, ptr %slot569
  %t578 = call i64 @kern_string_concat(i64 %t576, i64 %t577)
  %t579 = call i64 @kern_string_literal(ptr @.string.447, i64 16)
  %t580 = call i64 @kern_string_concat(i64 %t578, i64 %t579)
  call void @kern_list_append(i64 %t573, i64 %t580)
  %t581 = load i64, ptr %slot1
  %t582 = call i64 @kern_string_literal(ptr @.string.448, i64 8)
  %t583 = load i64, ptr %slot569
  %t584 = call i64 @kern_string_concat(i64 %t582, i64 %t583)
  %t585 = call i64 @kern_string_literal(ptr @.string.449, i64 1)
  %t586 = call i64 @kern_string_concat(i64 %t584, i64 %t585)
  %t587 = load i64, ptr %slot530
  %t588 = inttoptr i64 %t587 to ptr
  %t589 = getelementptr { i64, i64 }, ptr %t588, i32 0, i32 0
  %t590 = load i64, ptr %t589
  %t591 = call i64 @kern_string_concat(i64 %t586, i64 %t590)
  %t592 = call i64 @kern_string_literal(ptr @.string.450, i64 6)
  %t593 = call i64 @kern_string_concat(i64 %t591, i64 %t592)
  %t594 = load i64, ptr %slot565
  %t595 = call i64 @kern_string_concat(i64 %t593, i64 %t594)
  %t596 = call i64 @"k.Generator.out"(i64 %t581, i64 %t595)
  %t597 = load i64, ptr %slot535
  %t598 = load i64, ptr %slot565
  %t599 = call i64 @kern_allocate(i64 16)
  %t600 = inttoptr i64 %t599 to ptr
  %t601 = getelementptr { i64, i64 }, ptr %t600, i32 0, i32 0
  store i64 %t597, ptr %t601
  %t602 = getelementptr { i64, i64 }, ptr %t600, i32 0, i32 1
  store i64 %t598, ptr %t602
  %t603 = load i64, ptr %slot1
  %t604 = inttoptr i64 %t603 to ptr
  %t605 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t604, i32 0, i32 5
  %t606 = load i64, ptr %t605
  %t607 = load i64, ptr %slot509
  call void @kern_map_set(i64 %t606, i64 %t607, i64 %t599)
  br label %matched.500
next.504:
  br i1 true, label %case.608, label %next.609
case.608:
  br label %matched.500
next.609:
  %t610 = call i64 @kern_string_literal(ptr @.string.451, i64 15)
  call void @kern_panic(i64 %t610)
  unreachable
matched.500:
  br label %step.493
step.493:
  %t611 = load i64, ptr %slot488
  %t612 = add i64 %t611, 1
  store i64 %t612, ptr %slot488
  br label %for.491
done.494:
  %t613 = load i64, ptr %slot1
  %t614 = call i64 @kern_string_literal(ptr @.string.452, i64 10)
  %t615 = call i64 @"k.Generator.out"(i64 %t613, i64 %t614)
  %t616 = load i64, ptr %slot1
  %t617 = inttoptr i64 %t616 to ptr
  %t618 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t617, i32 0, i32 12
  %t619 = load i64, ptr %t618
  %t620 = call i64 @kern_string_literal(ptr @.string.453, i64 49)
  %t621 = load i64, ptr %slot1
  %t622 = inttoptr i64 %t621 to ptr
  %t623 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t622, i32 0, i32 14
  %t624 = load i64, ptr %t623
  %t625 = call i64 @kern_string_literal(ptr @.string.454, i64 1)
  %t626 = call i64 @kern_string_join(i64 %t624, i64 %t625)
  %t627 = call i64 @kern_string_concat(i64 %t620, i64 %t626)
  %t628 = call i64 @kern_string_literal(ptr @.string.455, i64 1)
  %t629 = call i64 @kern_string_concat(i64 %t627, i64 %t628)
  %t630 = load i64, ptr %slot1
  %t631 = inttoptr i64 %t630 to ptr
  %t632 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t631, i32 0, i32 13
  %t633 = load i64, ptr %t632
  %t634 = call i64 @kern_string_literal(ptr @.string.456, i64 1)
  %t635 = call i64 @kern_string_join(i64 %t633, i64 %t634)
  %t636 = call i64 @kern_string_concat(i64 %t629, i64 %t635)
  %t637 = call i64 @kern_string_literal(ptr @.string.457, i64 3)
  %t638 = call i64 @kern_string_concat(i64 %t636, i64 %t637)
  call void @kern_list_append(i64 %t619, i64 %t638)
  %t640 = load i64, ptr %slot2
  store i64 0, ptr %slot639
  %t641 = call i64 @kern_list_length(i64 %t640)
  br label %for.642
for.642:
  %t646 = load i64, ptr %slot639
  %t647 = icmp slt i64 %t646, %t641
  br i1 %t647, label %body.643, label %done.645
body.643:
  %t648 = call i64 @kern_list_get(i64 %t640, i64 %t646)
  store i64 %t648, ptr %slot649
  %t650 = load i64, ptr %slot649
  %t652 = inttoptr i64 %t650 to ptr
  %t653 = load i64, ptr %t652
  %t656 = icmp eq i64 %t653, 3
  br i1 %t656, label %case.654, label %next.655
case.654:
  %t657 = inttoptr i64 %t650 to ptr
  %t658 = getelementptr { i64, i64 }, ptr %t657, i32 0, i32 1
  %t659 = load i64, ptr %t658
  store i64 %t659, ptr %slot660
  %t661 = load i64, ptr %slot1
  %t662 = load i64, ptr %slot660
  %t663 = load i64, ptr %slot1
  %t664 = inttoptr i64 %t663 to ptr
  %t665 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t664, i32 0, i32 3
  %t666 = load i64, ptr %t665
  %t667 = load i64, ptr %slot660
  %t668 = inttoptr i64 %t667 to ptr
  %t669 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t668, i32 0, i32 0
  %t670 = load i64, ptr %t669
  %t671 = call i64 @kern_map_get(i64 %t666, i64 %t670)
  %t672 = call i64 @"k.Generator.emit_function"(i64 %t661, i64 %t662, i64 %t671)
  br label %matched.651
next.655:
  %t675 = icmp eq i64 %t653, 1
  br i1 %t675, label %case.673, label %next.674
case.673:
  %t676 = inttoptr i64 %t650 to ptr
  %t677 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t676, i32 0, i32 1
  %t678 = load i64, ptr %t677
  store i64 %t678, ptr %slot679
  %t680 = inttoptr i64 %t650 to ptr
  %t681 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t680, i32 0, i32 2
  %t682 = load i64, ptr %t681
  store i64 %t682, ptr %slot683
  %t684 = inttoptr i64 %t650 to ptr
  %t685 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t684, i32 0, i32 3
  %t686 = load i64, ptr %t685
  store i64 %t686, ptr %slot687
  %t688 = inttoptr i64 %t650 to ptr
  %t689 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t688, i32 0, i32 4
  %t690 = load i64, ptr %t689
  store i64 %t690, ptr %slot691
  %t693 = load i64, ptr %slot687
  store i64 0, ptr %slot692
  %t694 = call i64 @kern_list_length(i64 %t693)
  br label %for.695
for.695:
  %t699 = load i64, ptr %slot692
  %t700 = icmp slt i64 %t699, %t694
  br i1 %t700, label %body.696, label %done.698
body.696:
  %t701 = call i64 @kern_list_get(i64 %t693, i64 %t699)
  store i64 %t701, ptr %slot702
  %t703 = load i64, ptr %slot1
  %t704 = load i64, ptr %slot702
  %t705 = load i64, ptr %slot1
  %t706 = inttoptr i64 %t705 to ptr
  %t707 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t706, i32 0, i32 1
  %t708 = load i64, ptr %t707
  %t709 = load i64, ptr %slot679
  %t710 = call i64 @kern_map_get(i64 %t708, i64 %t709)
  %t711 = inttoptr i64 %t710 to ptr
  %t712 = getelementptr { i64, i64 }, ptr %t711, i32 0, i32 1
  %t713 = load i64, ptr %t712
  %t714 = load i64, ptr %slot702
  %t715 = inttoptr i64 %t714 to ptr
  %t716 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t715, i32 0, i32 0
  %t717 = load i64, ptr %t716
  %t718 = call i64 @kern_map_get(i64 %t713, i64 %t717)
  %t719 = call i64 @"k.Generator.emit_function"(i64 %t703, i64 %t704, i64 %t718)
  br label %step.697
step.697:
  %t720 = load i64, ptr %slot692
  %t721 = add i64 %t720, 1
  store i64 %t721, ptr %slot692
  br label %for.695
done.698:
  br label %matched.651
next.674:
  br i1 true, label %case.722, label %next.723
case.722:
  br label %matched.651
next.723:
  %t724 = call i64 @kern_string_literal(ptr @.string.458, i64 15)
  call void @kern_panic(i64 %t724)
  unreachable
matched.651:
  br label %step.644
step.644:
  %t725 = load i64, ptr %slot639
  %t726 = add i64 %t725, 1
  store i64 %t726, ptr %slot639
  br label %for.642
done.645:
  store i64 0, ptr %slot727
  br label %while.728
while.728:
  %t731 = load i64, ptr %slot727
  %t732 = load i64, ptr %slot1
  %t733 = inttoptr i64 %t732 to ptr
  %t734 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t733, i32 0, i32 10
  %t735 = load i64, ptr %t734
  %t736 = call i64 @kern_list_length(i64 %t735)
  %t737 = icmp slt i64 %t731, %t736
  %t738 = zext i1 %t737 to i64
  %t739 = icmp ne i64 %t738, 0
  br i1 %t739, label %body.729, label %done.730
body.729:
  %t740 = load i64, ptr %slot1
  %t741 = inttoptr i64 %t740 to ptr
  %t742 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t741, i32 0, i32 10
  %t743 = load i64, ptr %t742
  %t744 = load i64, ptr %slot727
  %t745 = call i64 @kern_list_get(i64 %t743, i64 %t744)
  store i64 %t745, ptr %slot746
  %t747 = load i64, ptr %slot1
  %t748 = load i64, ptr %slot746
  %t749 = inttoptr i64 %t748 to ptr
  %t750 = getelementptr { i64, i64 }, ptr %t749, i32 0, i32 0
  %t751 = load i64, ptr %t750
  %t752 = load i64, ptr %slot746
  %t753 = inttoptr i64 %t752 to ptr
  %t754 = getelementptr { i64, i64 }, ptr %t753, i32 0, i32 1
  %t755 = load i64, ptr %t754
  %t756 = call i64 @"k.Generator.emit_function"(i64 %t747, i64 %t751, i64 %t755)
  %t757 = load i64, ptr %slot727
  %t758 = add i64 %t757, 1
  store i64 %t758, ptr %slot727
  br label %while.728
done.730:
  %t759 = load i64, ptr %slot1
  %t760 = inttoptr i64 %t759 to ptr
  %t761 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t760, i32 0, i32 3
  %t762 = load i64, ptr %t761
  %t763 = call i64 @kern_string_literal(ptr @.string.459, i64 4)
  %t764 = call i64 @kern_map_contains(i64 %t762, i64 %t763)
  %t765 = xor i64 %t764, 1
  %t766 = icmp ne i64 %t765, 0
  br i1 %t766, label %then.767, label %else.768
then.767:
  %t770 = load i64, ptr %slot1
  %t771 = inttoptr i64 %t770 to ptr
  %t772 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t771, i32 0, i32 0
  %t773 = load i64, ptr %t772
  %t774 = call i64 @kern_string_literal(ptr @.string.460, i64 18)
  %t775 = call i64 @kern_string_concat(i64 %t773, i64 %t774)
  call void @kern_print_error(i64 %t775)
  call void @kern_exit(i64 1)
  br label %end.769
else.768:
  br label %end.769
end.769:
  %t776 = call i64 @kern_list_new()
  %t777 = load i64, ptr @"constant.intrinsics"
  call void @kern_list_append(i64 %t776, i64 %t777)
  store i64 %t776, ptr %slot778
  %t780 = load i64, ptr @"constant.runtime_functions"
  store i64 0, ptr %slot779
  %t781 = call i64 @kern_list_length(i64 %t780)
  br label %for.782
for.782:
  %t786 = load i64, ptr %slot779
  %t787 = icmp slt i64 %t786, %t781
  br i1 %t787, label %body.783, label %done.785
body.783:
  %t788 = call i64 @kern_list_get(i64 %t780, i64 %t786)
  store i64 %t788, ptr %slot789
  %t790 = call i64 @kern_string_literal(ptr @.string.461, i64 4)
  store i64 %t790, ptr %slot791
  %t792 = load i64, ptr %slot789
  %t793 = inttoptr i64 %t792 to ptr
  %t794 = getelementptr { i64, i64, i64 }, ptr %t793, i32 0, i32 2
  %t795 = load i64, ptr %t794
  %t796 = icmp ne i64 %t795, 0
  br i1 %t796, label %then.797, label %else.798
then.797:
  %t800 = call i64 @kern_string_literal(ptr @.string.462, i64 3)
  store i64 %t800, ptr %slot791
  br label %end.799
else.798:
  br label %end.799
end.799:
  %t801 = load i64, ptr %slot778
  %t802 = call i64 @kern_string_literal(ptr @.string.463, i64 8)
  %t803 = load i64, ptr %slot791
  %t804 = call i64 @kern_string_concat(i64 %t802, i64 %t803)
  %t805 = call i64 @kern_string_literal(ptr @.string.464, i64 2)
  %t806 = call i64 @kern_string_concat(i64 %t804, i64 %t805)
  %t807 = load i64, ptr %slot789
  %t808 = inttoptr i64 %t807 to ptr
  %t809 = getelementptr { i64, i64, i64 }, ptr %t808, i32 0, i32 0
  %t810 = load i64, ptr %t809
  %t811 = call i64 @kern_string_concat(i64 %t806, i64 %t810)
  %t812 = call i64 @kern_string_literal(ptr @.string.465, i64 1)
  %t813 = call i64 @kern_string_concat(i64 %t811, i64 %t812)
  %t814 = load i64, ptr %slot789
  %t815 = inttoptr i64 %t814 to ptr
  %t816 = getelementptr { i64, i64, i64 }, ptr %t815, i32 0, i32 1
  %t817 = load i64, ptr %t816
  %t818 = call i64 @kern_string_concat(i64 %t813, i64 %t817)
  %t819 = call i64 @kern_string_literal(ptr @.string.466, i64 1)
  %t820 = call i64 @kern_string_concat(i64 %t818, i64 %t819)
  call void @kern_list_append(i64 %t801, i64 %t820)
  br label %step.784
step.784:
  %t821 = load i64, ptr %slot779
  %t822 = add i64 %t821, 1
  store i64 %t822, ptr %slot779
  br label %for.782
done.785:
  %t824 = load i64, ptr %slot1
  %t825 = inttoptr i64 %t824 to ptr
  %t826 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t825, i32 0, i32 4
  %t827 = load i64, ptr %t826
  store i64 0, ptr %slot823
  %t828 = call i64 @kern_list_length(i64 %t827)
  br label %for.829
for.829:
  %t833 = load i64, ptr %slot823
  %t834 = icmp slt i64 %t833, %t828
  br i1 %t834, label %body.830, label %done.832
body.830:
  %t835 = call i64 @kern_list_get(i64 %t827, i64 %t833)
  store i64 %t835, ptr %slot836
  %t837 = load i64, ptr %slot1
  %t838 = inttoptr i64 %t837 to ptr
  %t839 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t838, i32 0, i32 3
  %t840 = load i64, ptr %t839
  %t841 = load i64, ptr %slot836
  %t842 = call i64 @kern_map_get(i64 %t840, i64 %t841)
  store i64 %t842, ptr %slot843
  %t844 = load i64, ptr %slot843
  %t845 = inttoptr i64 %t844 to ptr
  %t846 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t845, i32 0, i32 3
  %t847 = load i64, ptr %t846
  %t848 = icmp ne i64 %t847, 0
  br i1 %t848, label %then.849, label %else.850
then.849:
  %t852 = call i64 @kern_list_new()
  store i64 %t852, ptr %slot853
  %t855 = load i64, ptr %slot843
  %t856 = inttoptr i64 %t855 to ptr
  %t857 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t856, i32 0, i32 1
  %t858 = load i64, ptr %t857
  store i64 0, ptr %slot854
  %t859 = call i64 @kern_list_length(i64 %t858)
  br label %for.860
for.860:
  %t864 = load i64, ptr %slot854
  %t865 = icmp slt i64 %t864, %t859
  br i1 %t865, label %body.861, label %done.863
body.861:
  %t866 = call i64 @kern_list_get(i64 %t858, i64 %t864)
  store i64 %t866, ptr %slot867
  %t868 = load i64, ptr %slot853
  %t869 = load i64, ptr %slot1
  %t870 = load i64, ptr %slot867
  %t871 = inttoptr i64 %t870 to ptr
  %t872 = getelementptr { i64, i64, i64, i64 }, ptr %t871, i32 0, i32 1
  %t873 = load i64, ptr %t872
  %t874 = call i64 @"k.Generator.external_type"(i64 %t869, i64 %t873)
  call void @kern_list_append(i64 %t868, i64 %t874)
  br label %step.862
step.862:
  %t875 = load i64, ptr %slot854
  %t876 = add i64 %t875, 1
  store i64 %t876, ptr %slot854
  br label %for.860
done.863:
  %t877 = load i64, ptr %slot778
  %t878 = call i64 @kern_string_literal(ptr @.string.467, i64 8)
  %t879 = load i64, ptr %slot1
  %t880 = load i64, ptr %slot843
  %t881 = inttoptr i64 %t880 to ptr
  %t882 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t881, i32 0, i32 2
  %t883 = load i64, ptr %t882
  %t884 = call i64 @"k.Generator.external_type"(i64 %t879, i64 %t883)
  %t885 = call i64 @kern_string_concat(i64 %t878, i64 %t884)
  %t886 = call i64 @kern_string_literal(ptr @.string.468, i64 2)
  %t887 = call i64 @kern_string_concat(i64 %t885, i64 %t886)
  %t888 = load i64, ptr %slot843
  %t889 = inttoptr i64 %t888 to ptr
  %t890 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t889, i32 0, i32 0
  %t891 = load i64, ptr %t890
  %t892 = call i64 @kern_string_concat(i64 %t887, i64 %t891)
  %t893 = call i64 @kern_string_literal(ptr @.string.469, i64 1)
  %t894 = call i64 @kern_string_concat(i64 %t892, i64 %t893)
  %t895 = load i64, ptr %slot853
  %t896 = call i64 @kern_string_literal(ptr @.string.470, i64 2)
  %t897 = call i64 @kern_string_join(i64 %t895, i64 %t896)
  %t898 = call i64 @kern_string_concat(i64 %t894, i64 %t897)
  %t899 = call i64 @kern_string_literal(ptr @.string.471, i64 1)
  %t900 = call i64 @kern_string_concat(i64 %t898, i64 %t899)
  call void @kern_list_append(i64 %t877, i64 %t900)
  br label %end.851
else.850:
  br label %end.851
end.851:
  br label %step.831
step.831:
  %t901 = load i64, ptr %slot823
  %t902 = add i64 %t901, 1
  store i64 %t902, ptr %slot823
  br label %for.829
done.832:
  %t903 = load i64, ptr %slot778
  %t904 = call i64 @kern_string_literal(ptr @.string.472, i64 0)
  call void @kern_list_append(i64 %t903, i64 %t904)
  %t905 = load i64, ptr %slot778
  %t906 = load i64, ptr %slot1
  %t907 = inttoptr i64 %t906 to ptr
  %t908 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t907, i32 0, i32 11
  %t909 = load i64, ptr %t908
  %t910 = call i64 @kern_string_literal(ptr @.string.473, i64 1)
  %t911 = call i64 @kern_string_join(i64 %t909, i64 %t910)
  call void @kern_list_append(i64 %t905, i64 %t911)
  %t912 = load i64, ptr %slot778
  %t913 = call i64 @kern_string_literal(ptr @.string.474, i64 0)
  call void @kern_list_append(i64 %t912, i64 %t913)
  %t914 = load i64, ptr %slot778
  %t915 = load i64, ptr %slot1
  %t916 = inttoptr i64 %t915 to ptr
  %t917 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t916, i32 0, i32 12
  %t918 = load i64, ptr %t917
  %t919 = call i64 @kern_string_literal(ptr @.string.475, i64 1)
  %t920 = call i64 @kern_string_join(i64 %t918, i64 %t919)
  call void @kern_list_append(i64 %t914, i64 %t920)
  %t921 = load i64, ptr %slot778
  %t922 = call i64 @kern_string_literal(ptr @.string.476, i64 97)
  %t923 = load i64, ptr %slot1
  %t924 = inttoptr i64 %t923 to ptr
  %t925 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t924, i32 0, i32 3
  %t926 = load i64, ptr %t925
  %t927 = call i64 @kern_string_literal(ptr @.string.477, i64 4)
  %t928 = call i64 @kern_map_get(i64 %t926, i64 %t927)
  %t929 = inttoptr i64 %t928 to ptr
  %t930 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t929, i32 0, i32 0
  %t931 = load i64, ptr %t930
  %t932 = call i64 @kern_string_concat(i64 %t922, i64 %t931)
  %t933 = call i64 @kern_string_literal(ptr @.string.478, i64 35)
  %t934 = call i64 @kern_string_concat(i64 %t932, i64 %t933)
  call void @kern_list_append(i64 %t921, i64 %t934)
  %t935 = load i64, ptr %slot778
  %t936 = call i64 @kern_string_literal(ptr @.string.479, i64 1)
  %t937 = call i64 @kern_string_join(i64 %t935, i64 %t936)
  ret i64 %t937
}

define internal i64 @"k.Generator.external_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @kern_string_literal(ptr @.string.480, i64 5)
  %t5 = call i64 @kern_string_compare(i64 %t3, i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Generator.float_type"(i64 %t12)
  ret i64 %t13
else.10:
  br label %end.11
end.11:
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @kern_string_literal(ptr @.string.481, i64 4)
  %t16 = call i64 @kern_string_compare(i64 %t14, i64 %t15)
  %t17 = icmp eq i64 %t16, 0
  %t18 = zext i1 %t17 to i64
  %t19 = icmp ne i64 %t18, 0
  br i1 %t19, label %then.20, label %else.21
then.20:
  %t23 = call i64 @kern_string_literal(ptr @.string.482, i64 4)
  ret i64 %t23
else.21:
  br label %end.22
end.22:
  %t24 = load i64, ptr %slot1
  %t25 = load i64, ptr %slot2
  %t26 = call i64 @"k.Generator.is_value"(i64 %t24, i64 %t25)
  %t27 = icmp ne i64 %t26, 0
  br i1 %t27, label %then.28, label %else.29
then.28:
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @kern_string_literal(ptr @.string.483, i64 52)
  %t33 = call i64 @"k.Generator.fail"(i64 %t31, i64 %t32)
  br label %end.30
else.29:
  br label %end.30
end.30:
  %t34 = call i64 @kern_string_literal(ptr @.string.484, i64 3)
  ret i64 %t34
}

define internal i64 @"k.Generator.signature"(i64 %p0, i64 %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot7 = alloca i64
  %slot8 = alloca i64
  %slot21 = alloca i64
  %slot23 = alloca i64
  %slot37 = alloca i64
  %slot44 = alloca i64
  %slot78 = alloca i64
  %slot90 = alloca i64
  %slot117 = alloca i64
  %slot123 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  %t6 = call i64 @kern_list_new()
  store i64 %t6, ptr %slot7
  %t9 = load i64, ptr %slot2
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 1
  %t12 = load i64, ptr %t11
  store i64 0, ptr %slot8
  %t13 = call i64 @kern_list_length(i64 %t12)
  br label %for.14
for.14:
  %t18 = load i64, ptr %slot8
  %t19 = icmp slt i64 %t18, %t13
  br i1 %t19, label %body.15, label %done.17
body.15:
  %t20 = call i64 @kern_list_get(i64 %t12, i64 %t18)
  store i64 %t20, ptr %slot21
  %t22 = call i64 @kern_string_literal(ptr @.string.485, i64 0)
  store i64 %t22, ptr %slot23
  %t24 = load i64, ptr %slot21
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64 }, ptr %t25, i32 0, i32 1
  %t27 = load i64, ptr %t26
  %t29 = inttoptr i64 %t27 to ptr
  %t30 = load i64, ptr %t29
  %t33 = icmp eq i64 %t30, 1
  br i1 %t33, label %case.31, label %next.32
case.31:
  %t34 = inttoptr i64 %t27 to ptr
  %t35 = getelementptr { i64, i64 }, ptr %t34, i32 0, i32 1
  %t36 = load i64, ptr %t35
  store i64 %t36, ptr %slot37
  %t38 = load i64, ptr %slot1
  %t39 = load i64, ptr %slot37
  %t40 = call i64 @"k.Generator.resolve"(i64 %t38, i64 %t39)
  store i64 %t40, ptr %slot23
  br label %matched.28
next.32:
  %t43 = icmp eq i64 %t30, 0
  br i1 %t43, label %case.41, label %next.42
case.41:
  %t45 = load i64, ptr %slot4
  %t46 = call i64 @kern_string_literal(ptr @.string.486, i64 0)
  %t47 = call i64 @kern_string_compare(i64 %t45, i64 %t46)
  %t48 = icmp ne i64 %t47, 0
  %t49 = zext i1 %t48 to i64
  store i64 %t49, ptr %slot44
  %t50 = icmp ne i64 %t49, 0
  br i1 %t50, label %right.51, label %logic.52
right.51:
  %t53 = load i64, ptr %slot21
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = getelementptr { i64, i64, i64, i64 }, ptr %t54, i32 0, i32 0
  %t56 = load i64, ptr %t55
  %t57 = call i64 @kern_string_literal(ptr @.string.487, i64 4)
  %t58 = call i64 @kern_string_compare(i64 %t56, i64 %t57)
  %t59 = icmp eq i64 %t58, 0
  %t60 = zext i1 %t59 to i64
  store i64 %t60, ptr %slot44
  br label %logic.52
logic.52:
  %t61 = load i64, ptr %slot44
  %t62 = icmp ne i64 %t61, 0
  br i1 %t62, label %then.63, label %else.64
then.63:
  %t66 = load i64, ptr %slot4
  store i64 %t66, ptr %slot23
  br label %end.65
else.64:
  %t67 = load i64, ptr %slot1
  %t68 = call i64 @kern_string_literal(ptr @.string.488, i64 10)
  %t69 = load i64, ptr %slot21
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr { i64, i64, i64, i64 }, ptr %t70, i32 0, i32 0
  %t72 = load i64, ptr %t71
  %t73 = call i64 @kern_string_concat(i64 %t68, i64 %t72)
  %t74 = call i64 @kern_string_literal(ptr @.string.489, i64 13)
  %t75 = call i64 @kern_string_concat(i64 %t73, i64 %t74)
  %t76 = call i64 @"k.Generator.fail"(i64 %t67, i64 %t75)
  br label %end.65
end.65:
  br label %matched.28
next.42:
  %t77 = call i64 @kern_string_literal(ptr @.string.490, i64 15)
  call void @kern_panic(i64 %t77)
  unreachable
matched.28:
  %t79 = load i64, ptr %slot21
  %t80 = inttoptr i64 %t79 to ptr
  %t81 = getelementptr { i64, i64, i64, i64 }, ptr %t80, i32 0, i32 2
  %t82 = load i64, ptr %t81
  store i64 %t82, ptr %slot78
  %t83 = icmp ne i64 %t82, 0
  br i1 %t83, label %right.84, label %logic.85
right.84:
  %t86 = load i64, ptr %slot1
  %t87 = load i64, ptr %slot23
  %t88 = call i64 @"k.Generator.is_value"(i64 %t86, i64 %t87)
  store i64 %t88, ptr %slot78
  br label %logic.85
logic.85:
  %t89 = load i64, ptr %slot78
  store i64 %t89, ptr %slot90
  %t91 = load i64, ptr %slot7
  %t92 = load i64, ptr %slot21
  %t93 = inttoptr i64 %t92 to ptr
  %t94 = getelementptr { i64, i64, i64, i64 }, ptr %t93, i32 0, i32 0
  %t95 = load i64, ptr %t94
  %t96 = load i64, ptr %slot23
  %t97 = load i64, ptr %slot21
  %t98 = inttoptr i64 %t97 to ptr
  %t99 = getelementptr { i64, i64, i64, i64 }, ptr %t98, i32 0, i32 3
  %t100 = load i64, ptr %t99
  %t101 = load i64, ptr %slot90
  %t102 = call i64 @kern_allocate(i64 32)
  %t103 = inttoptr i64 %t102 to ptr
  %t104 = getelementptr { i64, i64, i64, i64 }, ptr %t103, i32 0, i32 0
  store i64 %t95, ptr %t104
  %t105 = getelementptr { i64, i64, i64, i64 }, ptr %t103, i32 0, i32 1
  store i64 %t96, ptr %t105
  %t106 = getelementptr { i64, i64, i64, i64 }, ptr %t103, i32 0, i32 2
  store i64 %t100, ptr %t106
  %t107 = getelementptr { i64, i64, i64, i64 }, ptr %t103, i32 0, i32 3
  store i64 %t101, ptr %t107
  call void @kern_list_append(i64 %t91, i64 %t102)
  br label %step.16
step.16:
  %t108 = load i64, ptr %slot8
  %t109 = add i64 %t108, 1
  store i64 %t109, ptr %slot8
  br label %for.14
done.17:
  %t110 = load i64, ptr %slot1
  %t111 = load i64, ptr %slot2
  %t112 = inttoptr i64 %t111 to ptr
  %t113 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t112, i32 0, i32 2
  %t114 = load i64, ptr %t113
  %t115 = call i64 @kern_string_literal(ptr @.string.491, i64 4)
  %t116 = call i64 @"k.Generator.resolve_optional"(i64 %t110, i64 %t114, i64 %t115)
  store i64 %t116, ptr %slot117
  %t118 = call i64 @kern_string_literal(ptr @.string.492, i64 4)
  %t119 = load i64, ptr %slot3
  %t120 = call i64 @kern_string_concat(i64 %t118, i64 %t119)
  %t121 = call i64 @kern_string_literal(ptr @.string.493, i64 1)
  %t122 = call i64 @kern_string_concat(i64 %t120, i64 %t121)
  store i64 %t122, ptr %slot123
  %t124 = load i64, ptr %slot5
  %t125 = icmp ne i64 %t124, 0
  br i1 %t125, label %then.126, label %else.127
then.126:
  %t129 = load i64, ptr %slot3
  store i64 %t129, ptr %slot123
  br label %end.128
else.127:
  br label %end.128
end.128:
  %t130 = load i64, ptr %slot123
  %t131 = load i64, ptr %slot7
  %t132 = load i64, ptr %slot117
  %t133 = load i64, ptr %slot5
  %t134 = call i64 @kern_allocate(i64 40)
  %t135 = inttoptr i64 %t134 to ptr
  %t136 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t135, i32 0, i32 0
  store i64 %t130, ptr %t136
  %t137 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t135, i32 0, i32 1
  store i64 %t131, ptr %t137
  %t138 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t135, i32 0, i32 2
  store i64 %t132, ptr %t138
  %t139 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t135, i32 0, i32 3
  store i64 %t133, ptr %t139
  %t140 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t135, i32 0, i32 4
  store i64 0, ptr %t140
  ret i64 %t134
}

define internal i64 @"k.Generator.begin_function"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_list_new()
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 13
  %t7 = load i64, ptr %t6
  store i64 %t3, ptr %t6
  %t8 = call i64 @kern_list_new()
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 14
  %t12 = load i64, ptr %t11
  store i64 %t8, ptr %t11
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t14, i32 0, i32 18
  %t16 = load i64, ptr %t15
  store i64 0, ptr %t15
  %t17 = call i64 @kern_list_new()
  %t18 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t17, i64 %t18)
  %t19 = load i64, ptr %slot1
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t20, i32 0, i32 15
  %t22 = load i64, ptr %t21
  store i64 %t17, ptr %t21
  %t23 = call i64 @kern_list_new()
  %t24 = load i64, ptr %slot1
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 16
  %t27 = load i64, ptr %t26
  store i64 %t23, ptr %t26
  %t28 = load i64, ptr %slot2
  %t29 = load i64, ptr %slot1
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t30, i32 0, i32 19
  %t32 = load i64, ptr %t31
  store i64 %t28, ptr %t31
  %t33 = load i64, ptr %slot1
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t34, i32 0, i32 20
  %t36 = load i64, ptr %t35
  store i64 0, ptr %t35
  ret i64 0
}

define internal i64 @"k.Generator.result_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @kern_string_literal(ptr @.string.494, i64 4)
  %t5 = call i64 @kern_string_compare(i64 %t3, i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = call i64 @kern_string_literal(ptr @.string.495, i64 3)
  ret i64 %t12
else.10:
  br label %end.11
end.11:
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @"k.Generator.llvm_type"(i64 %t13, i64 %t14)
  ret i64 %t15
}

define internal i64 @"k.Generator.emit_function"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot17 = alloca i64
  %slot30 = alloca i64
  %slot35 = alloca i64
  %slot89 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = call i64 @kern_map_new()
  %t5 = load i64, ptr %slot1
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t6, i32 0, i32 23
  %t8 = load i64, ptr %t7
  store i64 %t4, ptr %t7
  %t9 = load i64, ptr %slot3
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 4
  %t12 = load i64, ptr %t11
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %then.14, label %else.15
then.14:
  store i64 0, ptr %slot17
  br label %while.18
while.18:
  %t21 = load i64, ptr %slot17
  %t22 = icmp slt i64 %t21, 8
  %t23 = zext i1 %t22 to i64
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %body.19, label %done.20
body.19:
  %t25 = load i64, ptr %slot1
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t26, i32 0, i32 11
  %t28 = load i64, ptr %t27
  %t29 = call i64 @kern_list_length(i64 %t28)
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot1
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t32, i32 0, i32 17
  %t34 = load i64, ptr %t33
  store i64 %t34, ptr %slot35
  %t36 = load i64, ptr %slot1
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t37, i32 0, i32 24
  %t39 = load i64, ptr %t38
  store i64 1, ptr %t38
  %t40 = load i64, ptr %slot1
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t41, i32 0, i32 25
  %t43 = load i64, ptr %t42
  store i64 0, ptr %t42
  %t44 = load i64, ptr %slot1
  %t45 = load i64, ptr %slot2
  %t46 = load i64, ptr %slot3
  %t47 = call i64 @"k.Generator.function_body"(i64 %t44, i64 %t45, i64 %t46)
  br label %while.48
while.48:
  %t51 = load i64, ptr %slot1
  %t52 = inttoptr i64 %t51 to ptr
  %t53 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t52, i32 0, i32 11
  %t54 = load i64, ptr %t53
  %t55 = call i64 @kern_list_length(i64 %t54)
  %t56 = load i64, ptr %slot30
  %t57 = icmp sgt i64 %t55, %t56
  %t58 = zext i1 %t57 to i64
  %t59 = icmp ne i64 %t58, 0
  br i1 %t59, label %body.49, label %done.50
body.49:
  %t60 = load i64, ptr %slot1
  %t61 = inttoptr i64 %t60 to ptr
  %t62 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t61, i32 0, i32 11
  %t63 = load i64, ptr %t62
  %t64 = call i64 @kern_list_pop(i64 %t63)
  br label %while.48
done.50:
  %t65 = load i64, ptr %slot35
  %t66 = load i64, ptr %slot1
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t67, i32 0, i32 17
  %t69 = load i64, ptr %t68
  store i64 %t65, ptr %t68
  %t70 = load i64, ptr %slot1
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t71, i32 0, i32 24
  %t73 = load i64, ptr %t72
  store i64 0, ptr %t72
  %t74 = load i64, ptr %slot1
  %t75 = inttoptr i64 %t74 to ptr
  %t76 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t75, i32 0, i32 25
  %t77 = load i64, ptr %t76
  %t78 = xor i64 %t77, 1
  %t79 = icmp ne i64 %t78, 0
  br i1 %t79, label %then.80, label %else.81
then.80:
  br label %done.20
else.81:
  br label %end.82
end.82:
  %t83 = load i64, ptr %slot17
  %t84 = add i64 %t83, 1
  store i64 %t84, ptr %slot17
  br label %while.18
done.20:
  br label %end.16
else.15:
  br label %end.16
end.16:
  %t85 = load i64, ptr %slot1
  %t86 = load i64, ptr %slot2
  %t87 = load i64, ptr %slot3
  %t88 = call i64 @"k.Generator.function_body"(i64 %t85, i64 %t86, i64 %t87)
  store i64 %t88, ptr %slot89
  %t90 = load i64, ptr %slot1
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t91, i32 0, i32 12
  %t93 = load i64, ptr %t92
  %t94 = load i64, ptr %slot89
  call void @kern_list_append(i64 %t93, i64 %t94)
  ret i64 0
}

define internal i64 @"k.Generator.function_body"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot19 = alloca i64
  %slot20 = alloca i64
  %slot32 = alloca i64
  %slot39 = alloca i64
  %slot81 = alloca i64
  %slot95 = alloca i64
  %slot169 = alloca i64
  %slot195 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 4
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot1
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t9, i32 0, i32 21
  %t11 = load i64, ptr %t10
  store i64 %t7, ptr %t10
  %t12 = load i64, ptr %slot1
  %t13 = load i64, ptr %slot3
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t14, i32 0, i32 2
  %t16 = load i64, ptr %t15
  %t17 = call i64 @"k.Generator.begin_function"(i64 %t12, i64 %t16)
  %t18 = call i64 @kern_list_new()
  store i64 %t18, ptr %slot19
  %t21 = load i64, ptr %slot3
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t22, i32 0, i32 1
  %t24 = load i64, ptr %t23
  %t25 = call i64 @kern_list_length(i64 %t24)
  store i64 0, ptr %slot20
  br label %for.26
for.26:
  %t30 = load i64, ptr %slot20
  %t31 = icmp slt i64 %t30, %t25
  br i1 %t31, label %body.27, label %done.29
body.27:
  store i64 %t30, ptr %slot32
  %t33 = load i64, ptr %slot3
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t34, i32 0, i32 1
  %t36 = load i64, ptr %t35
  %t37 = load i64, ptr %slot32
  %t38 = call i64 @kern_list_get(i64 %t36, i64 %t37)
  store i64 %t38, ptr %slot39
  %t40 = load i64, ptr %slot39
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64, i64, i64 }, ptr %t41, i32 0, i32 3
  %t43 = load i64, ptr %t42
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %then.45, label %else.46
then.45:
  %t48 = load i64, ptr %slot19
  %t49 = call i64 @kern_string_literal(ptr @.string.496, i64 6)
  %t50 = load i64, ptr %slot32
  %t51 = call i64 @kern_string_from_int(i64 %t50)
  %t52 = call i64 @kern_string_concat(i64 %t49, i64 %t51)
  call void @kern_list_append(i64 %t48, i64 %t52)
  %t53 = load i64, ptr %slot39
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = getelementptr { i64, i64, i64, i64 }, ptr %t54, i32 0, i32 1
  %t56 = load i64, ptr %t55
  %t57 = call i64 @kern_string_literal(ptr @.string.497, i64 2)
  %t58 = load i64, ptr %slot32
  %t59 = call i64 @kern_string_from_int(i64 %t58)
  %t60 = call i64 @kern_string_concat(i64 %t57, i64 %t59)
  %t61 = call i64 @kern_allocate(i64 24)
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr { i64, i64, i64 }, ptr %t62, i32 0, i32 0
  store i64 %t56, ptr %t63
  %t64 = getelementptr { i64, i64, i64 }, ptr %t62, i32 0, i32 1
  store i64 %t60, ptr %t64
  %t65 = getelementptr { i64, i64, i64 }, ptr %t62, i32 0, i32 2
  store i64 1, ptr %t65
  %t66 = load i64, ptr %slot1
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t67, i32 0, i32 15
  %t69 = load i64, ptr %t68
  %t70 = call i64 @kern_list_get(i64 %t69, i64 0)
  %t71 = load i64, ptr %slot39
  %t72 = inttoptr i64 %t71 to ptr
  %t73 = getelementptr { i64, i64, i64, i64 }, ptr %t72, i32 0, i32 0
  %t74 = load i64, ptr %t73
  call void @kern_map_set(i64 %t70, i64 %t74, i64 %t61)
  br label %end.47
else.46:
  %t75 = load i64, ptr %slot1
  %t76 = load i64, ptr %slot39
  %t77 = inttoptr i64 %t76 to ptr
  %t78 = getelementptr { i64, i64, i64, i64 }, ptr %t77, i32 0, i32 1
  %t79 = load i64, ptr %t78
  %t80 = call i64 @"k.Generator.llvm_type"(i64 %t75, i64 %t79)
  store i64 %t80, ptr %slot81
  %t82 = load i64, ptr %slot19
  %t83 = load i64, ptr %slot81
  %t84 = call i64 @kern_string_literal(ptr @.string.498, i64 3)
  %t85 = call i64 @kern_string_concat(i64 %t83, i64 %t84)
  %t86 = load i64, ptr %slot32
  %t87 = call i64 @kern_string_from_int(i64 %t86)
  %t88 = call i64 @kern_string_concat(i64 %t85, i64 %t87)
  call void @kern_list_append(i64 %t82, i64 %t88)
  %t89 = load i64, ptr %slot1
  %t90 = load i64, ptr %slot39
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr { i64, i64, i64, i64 }, ptr %t91, i32 0, i32 1
  %t93 = load i64, ptr %t92
  %t94 = call i64 @"k.Generator.slot"(i64 %t89, i64 %t93)
  store i64 %t94, ptr %slot95
  %t96 = load i64, ptr %slot1
  %t97 = call i64 @kern_string_literal(ptr @.string.499, i64 8)
  %t98 = load i64, ptr %slot81
  %t99 = call i64 @kern_string_concat(i64 %t97, i64 %t98)
  %t100 = call i64 @kern_string_literal(ptr @.string.500, i64 3)
  %t101 = call i64 @kern_string_concat(i64 %t99, i64 %t100)
  %t102 = load i64, ptr %slot32
  %t103 = call i64 @kern_string_from_int(i64 %t102)
  %t104 = call i64 @kern_string_concat(i64 %t101, i64 %t103)
  %t105 = call i64 @kern_string_literal(ptr @.string.501, i64 6)
  %t106 = call i64 @kern_string_concat(i64 %t104, i64 %t105)
  %t107 = load i64, ptr %slot95
  %t108 = call i64 @kern_string_concat(i64 %t106, i64 %t107)
  %t109 = call i64 @"k.Generator.out"(i64 %t96, i64 %t108)
  %t110 = load i64, ptr %slot39
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr { i64, i64, i64, i64 }, ptr %t111, i32 0, i32 1
  %t113 = load i64, ptr %t112
  %t114 = load i64, ptr %slot95
  %t115 = call i64 @kern_allocate(i64 24)
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = getelementptr { i64, i64, i64 }, ptr %t116, i32 0, i32 0
  store i64 %t113, ptr %t117
  %t118 = getelementptr { i64, i64, i64 }, ptr %t116, i32 0, i32 1
  store i64 %t114, ptr %t118
  %t119 = getelementptr { i64, i64, i64 }, ptr %t116, i32 0, i32 2
  store i64 0, ptr %t119
  %t120 = load i64, ptr %slot1
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t121, i32 0, i32 15
  %t123 = load i64, ptr %t122
  %t124 = call i64 @kern_list_get(i64 %t123, i64 0)
  %t125 = load i64, ptr %slot39
  %t126 = inttoptr i64 %t125 to ptr
  %t127 = getelementptr { i64, i64, i64, i64 }, ptr %t126, i32 0, i32 0
  %t128 = load i64, ptr %t127
  call void @kern_map_set(i64 %t124, i64 %t128, i64 %t115)
  br label %end.47
end.47:
  br label %step.28
step.28:
  %t129 = load i64, ptr %slot20
  %t130 = add i64 %t129, 1
  store i64 %t130, ptr %slot20
  br label %for.26
done.29:
  %t131 = load i64, ptr %slot1
  %t132 = load i64, ptr %slot2
  %t133 = inttoptr i64 %t132 to ptr
  %t134 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t133, i32 0, i32 3
  %t135 = load i64, ptr %t134
  %t136 = call i64 @"k.Generator.block"(i64 %t131, i64 %t135)
  %t137 = load i64, ptr %slot1
  %t138 = inttoptr i64 %t137 to ptr
  %t139 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t138, i32 0, i32 20
  %t140 = load i64, ptr %t139
  %t141 = xor i64 %t140, 1
  %t142 = icmp ne i64 %t141, 0
  br i1 %t142, label %then.143, label %else.144
then.143:
  %t146 = load i64, ptr %slot3
  %t147 = inttoptr i64 %t146 to ptr
  %t148 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t147, i32 0, i32 2
  %t149 = load i64, ptr %t148
  %t150 = call i64 @kern_string_literal(ptr @.string.502, i64 4)
  %t151 = call i64 @kern_string_compare(i64 %t149, i64 %t150)
  %t152 = icmp eq i64 %t151, 0
  %t153 = zext i1 %t152 to i64
  %t154 = icmp ne i64 %t153, 0
  br i1 %t154, label %then.155, label %else.156
then.155:
  %t158 = load i64, ptr %slot1
  %t159 = call i64 @kern_string_literal(ptr @.string.503, i64 11)
  %t160 = call i64 @"k.Generator.out"(i64 %t158, i64 %t159)
  br label %end.157
else.156:
  %t161 = load i64, ptr %slot1
  %t162 = load i64, ptr %slot2
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t163, i32 0, i32 0
  %t165 = load i64, ptr %t164
  %t166 = call i64 @kern_string_literal(ptr @.string.504, i64 31)
  %t167 = call i64 @kern_string_concat(i64 %t165, i64 %t166)
  %t168 = call i64 @"k.Generator.string_literal"(i64 %t161, i64 %t167)
  store i64 %t168, ptr %slot169
  %t170 = load i64, ptr %slot1
  %t171 = call i64 @kern_string_literal(ptr @.string.505, i64 28)
  %t172 = load i64, ptr %slot169
  %t173 = call i64 @kern_string_concat(i64 %t171, i64 %t172)
  %t174 = call i64 @kern_string_literal(ptr @.string.506, i64 1)
  %t175 = call i64 @kern_string_concat(i64 %t173, i64 %t174)
  %t176 = call i64 @"k.Generator.out"(i64 %t170, i64 %t175)
  %t177 = load i64, ptr %slot1
  %t178 = call i64 @kern_string_literal(ptr @.string.507, i64 13)
  %t179 = call i64 @"k.Generator.out"(i64 %t177, i64 %t178)
  br label %end.157
end.157:
  br label %end.145
else.144:
  br label %end.145
end.145:
  %t180 = call i64 @kern_string_literal(ptr @.string.508, i64 16)
  %t181 = load i64, ptr %slot1
  %t182 = load i64, ptr %slot3
  %t183 = inttoptr i64 %t182 to ptr
  %t184 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t183, i32 0, i32 2
  %t185 = load i64, ptr %t184
  %t186 = call i64 @"k.Generator.result_type"(i64 %t181, i64 %t185)
  %t187 = call i64 @kern_string_concat(i64 %t180, i64 %t186)
  %t188 = call i64 @kern_string_literal(ptr @.string.509, i64 1)
  %t189 = call i64 @kern_string_concat(i64 %t187, i64 %t188)
  %t190 = load i64, ptr %slot3
  %t191 = inttoptr i64 %t190 to ptr
  %t192 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t191, i32 0, i32 0
  %t193 = load i64, ptr %t192
  %t194 = call i64 @kern_string_concat(i64 %t189, i64 %t193)
  store i64 %t194, ptr %slot195
  %t196 = load i64, ptr %slot195
  %t197 = call i64 @kern_string_literal(ptr @.string.510, i64 1)
  %t198 = call i64 @kern_string_concat(i64 %t196, i64 %t197)
  %t199 = load i64, ptr %slot19
  %t200 = call i64 @kern_string_literal(ptr @.string.511, i64 2)
  %t201 = call i64 @kern_string_join(i64 %t199, i64 %t200)
  %t202 = call i64 @kern_string_concat(i64 %t198, i64 %t201)
  %t203 = call i64 @kern_string_literal(ptr @.string.512, i64 11)
  %t204 = call i64 @kern_string_concat(i64 %t202, i64 %t203)
  %t205 = load i64, ptr %slot1
  %t206 = inttoptr i64 %t205 to ptr
  %t207 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t206, i32 0, i32 14
  %t208 = load i64, ptr %t207
  %t209 = call i64 @kern_string_literal(ptr @.string.513, i64 1)
  %t210 = call i64 @kern_string_join(i64 %t208, i64 %t209)
  %t211 = call i64 @kern_string_concat(i64 %t204, i64 %t210)
  %t212 = call i64 @kern_string_literal(ptr @.string.514, i64 1)
  %t213 = call i64 @kern_string_concat(i64 %t211, i64 %t212)
  %t214 = load i64, ptr %slot1
  %t215 = inttoptr i64 %t214 to ptr
  %t216 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t215, i32 0, i32 13
  %t217 = load i64, ptr %t216
  %t218 = call i64 @kern_string_literal(ptr @.string.515, i64 1)
  %t219 = call i64 @kern_string_join(i64 %t217, i64 %t218)
  %t220 = call i64 @kern_string_concat(i64 %t213, i64 %t219)
  %t221 = call i64 @kern_string_literal(ptr @.string.516, i64 3)
  %t222 = call i64 @kern_string_concat(i64 %t220, i64 %t221)
  ret i64 %t222
}

define internal i64 @"k.Generator.contains_float"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot15 = alloca i64
  %slot42 = alloca i64
  %slot52 = alloca i64
  %slot66 = alloca i64
  %slot67 = alloca i64
  %slot85 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_string_literal(ptr @.string.517, i64 5)
  %t6 = call i64 @kern_string_compare(i64 %t4, i64 %t5)
  %t7 = icmp eq i64 %t6, 0
  %t8 = zext i1 %t7 to i64
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  ret i64 1
else.11:
  br label %end.12
end.12:
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @"k.wrapped"(i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot15
  %t17 = call i64 @kern_string_literal(ptr @.string.518, i64 0)
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp ne i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot1
  %t26 = load i64, ptr %slot2
  %t27 = load i64, ptr %slot15
  %t28 = call i64 @"k.inner_type"(i64 %t26, i64 %t27)
  %t29 = load i64, ptr %slot3
  %t30 = call i64 @"k.Generator.contains_float"(i64 %t25, i64 %t28, i64 %t29)
  ret i64 %t30
else.23:
  br label %end.24
end.24:
  %t31 = load i64, ptr %slot1
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t32, i32 0, i32 1
  %t34 = load i64, ptr %t33
  %t35 = load i64, ptr %slot2
  %t36 = call i64 @kern_map_contains(i64 %t34, i64 %t35)
  %t37 = xor i64 %t36, 1
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  ret i64 0
else.40:
  br label %end.41
end.41:
  %t43 = load i64, ptr %slot3
  store i64 0, ptr %slot42
  %t44 = call i64 @kern_list_length(i64 %t43)
  br label %for.45
for.45:
  %t49 = load i64, ptr %slot42
  %t50 = icmp slt i64 %t49, %t44
  br i1 %t50, label %body.46, label %done.48
body.46:
  %t51 = call i64 @kern_list_get(i64 %t43, i64 %t49)
  store i64 %t51, ptr %slot52
  %t53 = load i64, ptr %slot52
  %t54 = load i64, ptr %slot2
  %t55 = call i64 @kern_string_compare(i64 %t53, i64 %t54)
  %t56 = icmp eq i64 %t55, 0
  %t57 = zext i1 %t56 to i64
  %t58 = icmp ne i64 %t57, 0
  br i1 %t58, label %then.59, label %else.60
then.59:
  ret i64 0
else.60:
  br label %end.61
end.61:
  br label %step.47
step.47:
  %t62 = load i64, ptr %slot42
  %t63 = add i64 %t62, 1
  store i64 %t63, ptr %slot42
  br label %for.45
done.48:
  %t64 = load i64, ptr %slot3
  %t65 = load i64, ptr %slot2
  call void @kern_list_append(i64 %t64, i64 %t65)
  store i64 0, ptr %slot66
  %t68 = load i64, ptr %slot1
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t69, i32 0, i32 1
  %t71 = load i64, ptr %t70
  %t72 = load i64, ptr %slot2
  %t73 = call i64 @kern_map_get(i64 %t71, i64 %t72)
  %t74 = inttoptr i64 %t73 to ptr
  %t75 = getelementptr { i64, i64 }, ptr %t74, i32 0, i32 0
  %t76 = load i64, ptr %t75
  store i64 0, ptr %slot67
  %t77 = call i64 @kern_list_length(i64 %t76)
  br label %for.78
for.78:
  %t82 = load i64, ptr %slot67
  %t83 = icmp slt i64 %t82, %t77
  br i1 %t83, label %body.79, label %done.81
body.79:
  %t84 = call i64 @kern_list_get(i64 %t76, i64 %t82)
  store i64 %t84, ptr %slot85
  %t86 = load i64, ptr %slot1
  %t87 = load i64, ptr %slot85
  %t88 = inttoptr i64 %t87 to ptr
  %t89 = getelementptr { i64, i64, i64, i64 }, ptr %t88, i32 0, i32 1
  %t90 = load i64, ptr %t89
  %t91 = load i64, ptr %slot3
  %t92 = call i64 @"k.Generator.contains_float"(i64 %t86, i64 %t90, i64 %t91)
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %then.94, label %else.95
then.94:
  store i64 1, ptr %slot66
  br label %end.96
else.95:
  br label %end.96
end.96:
  br label %step.80
step.80:
  %t97 = load i64, ptr %slot67
  %t98 = add i64 %t97, 1
  store i64 %t98, ptr %slot67
  br label %for.78
done.81:
  %t99 = load i64, ptr %slot3
  %t100 = call i64 @kern_list_pop(i64 %t99)
  %t101 = load i64, ptr %slot66
  ret i64 %t101
}

define internal i64 @"k.Generator.is_tracked"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @"k.untracked_type"(i64 %t3)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_compare(i64 %t4, i64 %t5)
  %t7 = icmp ne i64 %t6, 0
  %t8 = zext i1 %t7 to i64
  ret i64 %t8
}

define internal i64 @"k.Generator.tracked_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot15 = alloca i64
  %slot34 = alloca i64
  %slot35 = alloca i64
  %slot65 = alloca i64
  %slot83 = alloca i64
  %slot102 = alloca i64
  %slot120 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @kern_string_literal(ptr @.string.519, i64 5)
  %t5 = call i64 @kern_string_compare(i64 %t3, i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = call i64 @kern_string_literal(ptr @.string.520, i64 4)
  ret i64 %t12
else.10:
  br label %end.11
end.11:
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @"k.wrapped"(i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot15
  %t17 = call i64 @kern_string_literal(ptr @.string.521, i64 0)
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp ne i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot15
  %t26 = load i64, ptr %slot1
  %t27 = load i64, ptr %slot2
  %t28 = load i64, ptr %slot15
  %t29 = call i64 @"k.inner_type"(i64 %t27, i64 %t28)
  %t30 = call i64 @"k.Generator.tracked_type"(i64 %t26, i64 %t29)
  %t31 = call i64 @kern_string_concat(i64 %t25, i64 %t30)
  %t32 = call i64 @kern_string_literal(ptr @.string.522, i64 1)
  %t33 = call i64 @kern_string_concat(i64 %t31, i64 %t32)
  ret i64 %t33
else.23:
  br label %end.24
end.24:
  %t36 = load i64, ptr %slot1
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t37, i32 0, i32 1
  %t39 = load i64, ptr %t38
  %t40 = load i64, ptr %slot2
  %t41 = call i64 @kern_map_contains(i64 %t39, i64 %t40)
  store i64 %t41, ptr %slot35
  %t42 = icmp ne i64 %t41, 0
  br i1 %t42, label %right.43, label %logic.44
right.43:
  %t45 = load i64, ptr %slot1
  %t46 = load i64, ptr %slot2
  %t47 = call i64 @"k.Generator.is_tracked"(i64 %t45, i64 %t46)
  %t48 = xor i64 %t47, 1
  store i64 %t48, ptr %slot35
  br label %logic.44
logic.44:
  %t49 = load i64, ptr %slot35
  store i64 %t49, ptr %slot34
  %t50 = icmp ne i64 %t49, 0
  br i1 %t50, label %right.51, label %logic.52
right.51:
  %t53 = load i64, ptr %slot1
  %t54 = load i64, ptr %slot2
  %t55 = call i64 @kern_list_new()
  %t56 = call i64 @"k.Generator.contains_float"(i64 %t53, i64 %t54, i64 %t55)
  store i64 %t56, ptr %slot34
  br label %logic.52
logic.52:
  %t57 = load i64, ptr %slot34
  %t58 = icmp ne i64 %t57, 0
  br i1 %t58, label %then.59, label %else.60
then.59:
  %t62 = load i64, ptr %slot2
  %t63 = call i64 @kern_string_literal(ptr @.string.523, i64 1)
  %t64 = call i64 @kern_string_concat(i64 %t62, i64 %t63)
  store i64 %t64, ptr %slot65
  %t66 = load i64, ptr %slot1
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t67, i32 0, i32 1
  %t69 = load i64, ptr %t68
  %t70 = load i64, ptr %slot65
  %t71 = call i64 @kern_map_contains(i64 %t69, i64 %t70)
  %t72 = xor i64 %t71, 1
  %t73 = icmp ne i64 %t72, 0
  br i1 %t73, label %then.74, label %else.75
then.74:
  %t77 = call i64 @kern_list_new()
  %t78 = call i64 @kern_map_new()
  %t79 = call i64 @kern_allocate(i64 16)
  %t80 = inttoptr i64 %t79 to ptr
  %t81 = getelementptr { i64, i64 }, ptr %t80, i32 0, i32 0
  store i64 %t77, ptr %t81
  %t82 = getelementptr { i64, i64 }, ptr %t80, i32 0, i32 1
  store i64 %t78, ptr %t82
  store i64 %t79, ptr %slot83
  %t84 = load i64, ptr %slot83
  %t85 = load i64, ptr %slot1
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t86, i32 0, i32 1
  %t88 = load i64, ptr %t87
  %t89 = load i64, ptr %slot65
  call void @kern_map_set(i64 %t88, i64 %t89, i64 %t84)
  %t90 = load i64, ptr %slot1
  %t91 = load i64, ptr %slot2
  %t92 = call i64 @"k.Generator.is_value"(i64 %t90, i64 %t91)
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %then.94, label %else.95
then.94:
  %t97 = load i64, ptr %slot1
  %t98 = inttoptr i64 %t97 to ptr
  %t99 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t98, i32 0, i32 6
  %t100 = load i64, ptr %t99
  %t101 = load i64, ptr %slot65
  call void @kern_map_set(i64 %t100, i64 %t101, i64 1)
  br label %end.96
else.95:
  br label %end.96
end.96:
  %t103 = load i64, ptr %slot1
  %t104 = inttoptr i64 %t103 to ptr
  %t105 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t104, i32 0, i32 1
  %t106 = load i64, ptr %t105
  %t107 = load i64, ptr %slot2
  %t108 = call i64 @kern_map_get(i64 %t106, i64 %t107)
  %t109 = inttoptr i64 %t108 to ptr
  %t110 = getelementptr { i64, i64 }, ptr %t109, i32 0, i32 0
  %t111 = load i64, ptr %t110
  store i64 0, ptr %slot102
  %t112 = call i64 @kern_list_length(i64 %t111)
  br label %for.113
for.113:
  %t117 = load i64, ptr %slot102
  %t118 = icmp slt i64 %t117, %t112
  br i1 %t118, label %body.114, label %done.116
body.114:
  %t119 = call i64 @kern_list_get(i64 %t111, i64 %t117)
  store i64 %t119, ptr %slot120
  %t121 = load i64, ptr %slot83
  %t122 = inttoptr i64 %t121 to ptr
  %t123 = getelementptr { i64, i64 }, ptr %t122, i32 0, i32 0
  %t124 = load i64, ptr %t123
  %t125 = load i64, ptr %slot120
  %t126 = inttoptr i64 %t125 to ptr
  %t127 = getelementptr { i64, i64, i64, i64 }, ptr %t126, i32 0, i32 0
  %t128 = load i64, ptr %t127
  %t129 = load i64, ptr %slot1
  %t130 = load i64, ptr %slot120
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = getelementptr { i64, i64, i64, i64 }, ptr %t131, i32 0, i32 1
  %t133 = load i64, ptr %t132
  %t134 = call i64 @"k.Generator.tracked_type"(i64 %t129, i64 %t133)
  %t135 = load i64, ptr %slot120
  %t136 = inttoptr i64 %t135 to ptr
  %t137 = getelementptr { i64, i64, i64, i64 }, ptr %t136, i32 0, i32 2
  %t138 = load i64, ptr %t137
  %t139 = call i64 @kern_allocate(i64 32)
  %t140 = inttoptr i64 %t139 to ptr
  %t141 = getelementptr { i64, i64, i64, i64 }, ptr %t140, i32 0, i32 0
  store i64 %t128, ptr %t141
  %t142 = getelementptr { i64, i64, i64, i64 }, ptr %t140, i32 0, i32 1
  store i64 %t134, ptr %t142
  %t143 = getelementptr { i64, i64, i64, i64 }, ptr %t140, i32 0, i32 2
  store i64 %t138, ptr %t143
  %t144 = getelementptr { i64, i64, i64, i64 }, ptr %t140, i32 0, i32 3
  store i64 0, ptr %t144
  call void @kern_list_append(i64 %t124, i64 %t139)
  br label %step.115
step.115:
  %t145 = load i64, ptr %slot102
  %t146 = add i64 %t145, 1
  store i64 %t146, ptr %slot102
  br label %for.113
done.116:
  br label %end.76
else.75:
  br label %end.76
end.76:
  %t147 = load i64, ptr %slot65
  ret i64 %t147
else.60:
  br label %end.61
end.61:
  %t148 = load i64, ptr %slot2
  ret i64 %t148
}

define internal i64 @"k.Generator.needs_library"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 3
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @kern_map_contains(i64 %t6, i64 %t7)
  %t9 = xor i64 %t8, 1
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_literal(ptr @.string.524, i64 53)
  %t16 = call i64 @"k.Generator.fail"(i64 %t14, i64 %t15)
  br label %end.13
else.12:
  br label %end.13
end.13:
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t18, i32 0, i32 3
  %t20 = load i64, ptr %t19
  %t21 = load i64, ptr %slot2
  %t22 = call i64 @kern_map_get(i64 %t20, i64 %t21)
  ret i64 %t22
}

define internal i64 @"k.Generator.call_library"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @"k.Generator.needs_library"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot3
  %t9 = call i64 @"k.Generator.call_signature"(i64 %t4, i64 %t7, i64 %t8)
  ret i64 %t9
}

define internal i64 @"k.Generator.promote"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot17 = alloca i64
  %slot52 = alloca i64
  %slot65 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64 }, ptr %t5, i32 0, i32 1
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot3
  %t9 = call i64 @kern_string_compare(i64 %t7, i64 %t8)
  %t10 = icmp eq i64 %t9, 0
  %t11 = zext i1 %t10 to i64
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %then.13, label %else.14
then.13:
  %t16 = load i64, ptr %slot2
  ret i64 %t16
else.14:
  br label %end.15
end.15:
  %t18 = load i64, ptr %slot3
  %t19 = call i64 @kern_string_literal(ptr @.string.525, i64 4)
  %t20 = call i64 @kern_string_compare(i64 %t18, i64 %t19)
  %t21 = icmp eq i64 %t20, 0
  %t22 = zext i1 %t21 to i64
  store i64 %t22, ptr %slot17
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %right.24, label %logic.25
right.24:
  %t26 = load i64, ptr %slot2
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 1
  %t29 = load i64, ptr %t28
  %t30 = call i64 @kern_string_literal(ptr @.string.526, i64 5)
  %t31 = call i64 @kern_string_compare(i64 %t29, i64 %t30)
  %t32 = icmp eq i64 %t31, 0
  %t33 = zext i1 %t32 to i64
  store i64 %t33, ptr %slot17
  br label %logic.25
logic.25:
  %t34 = load i64, ptr %slot17
  %t35 = icmp ne i64 %t34, 0
  br i1 %t35, label %then.36, label %else.37
then.36:
  %t39 = load i64, ptr %slot1
  %t40 = call i64 @kern_string_literal(ptr @.string.527, i64 13)
  %t41 = call i64 @"k.Generator.needs_library"(i64 %t39, i64 %t40)
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @kern_string_literal(ptr @.string.528, i64 37)
  %t44 = load i64, ptr %slot2
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr { i64, i64 }, ptr %t45, i32 0, i32 0
  %t47 = load i64, ptr %t46
  %t48 = call i64 @kern_string_concat(i64 %t43, i64 %t47)
  %t49 = call i64 @kern_string_literal(ptr @.string.529, i64 3)
  %t50 = call i64 @kern_string_concat(i64 %t48, i64 %t49)
  %t51 = call i64 @"k.Generator.emit"(i64 %t42, i64 %t50)
  store i64 %t51, ptr %slot52
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @kern_string_literal(ptr @.string.530, i64 25)
  %t55 = load i64, ptr %slot52
  %t56 = call i64 @kern_string_concat(i64 %t54, i64 %t55)
  %t57 = call i64 @kern_string_literal(ptr @.string.531, i64 11)
  %t58 = call i64 @kern_string_concat(i64 %t56, i64 %t57)
  %t59 = call i64 @"k.Generator.emit"(i64 %t53, i64 %t58)
  %t60 = call i64 @kern_string_literal(ptr @.string.532, i64 4)
  %t61 = call i64 @kern_allocate(i64 16)
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr { i64, i64 }, ptr %t62, i32 0, i32 0
  store i64 %t59, ptr %t63
  %t64 = getelementptr { i64, i64 }, ptr %t62, i32 0, i32 1
  store i64 %t60, ptr %t64
  ret i64 %t61
else.37:
  br label %end.38
end.38:
  %t66 = load i64, ptr %slot1
  %t67 = load i64, ptr %slot2
  %t68 = inttoptr i64 %t67 to ptr
  %t69 = getelementptr { i64, i64 }, ptr %t68, i32 0, i32 1
  %t70 = load i64, ptr %t69
  %t71 = call i64 @"k.Generator.is_value"(i64 %t66, i64 %t70)
  store i64 %t71, ptr %slot65
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %right.73, label %logic.74
right.73:
  %t75 = load i64, ptr %slot1
  %t76 = load i64, ptr %slot3
  %t77 = call i64 @"k.Generator.is_value"(i64 %t75, i64 %t76)
  store i64 %t77, ptr %slot65
  br label %logic.74
logic.74:
  %t78 = load i64, ptr %slot65
  %t79 = icmp ne i64 %t78, 0
  br i1 %t79, label %then.80, label %else.81
then.80:
  %t83 = load i64, ptr %slot1
  %t84 = load i64, ptr %slot2
  %t85 = load i64, ptr %slot3
  %t86 = call i64 @kern_string_literal(ptr @.string.533, i64 7)
  %t87 = call i64 @"k.Generator.convert_fields"(i64 %t83, i64 %t84, i64 %t85, i64 %t86)
  ret i64 %t87
else.81:
  br label %end.82
end.82:
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @kern_string_literal(ptr @.string.534, i64 29)
  %t90 = load i64, ptr %slot2
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr { i64, i64 }, ptr %t91, i32 0, i32 1
  %t93 = load i64, ptr %t92
  %t94 = call i64 @kern_string_concat(i64 %t89, i64 %t93)
  %t95 = call i64 @"k.Generator.fail"(i64 %t88, i64 %t94)
  %t96 = load i64, ptr %slot2
  ret i64 %t96
}

define internal i64 @"k.Generator.detach_value"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 1
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_string_literal(ptr @.string.535, i64 4)
  %t8 = call i64 @kern_string_compare(i64 %t6, i64 %t7)
  %t9 = icmp eq i64 %t8, 0
  %t10 = zext i1 %t9 to i64
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %then.12, label %else.13
then.12:
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.536, i64 26)
  %t17 = load i64, ptr %slot2
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 0
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_string_concat(i64 %t16, i64 %t20)
  %t22 = call i64 @kern_string_literal(ptr @.string.537, i64 3)
  %t23 = call i64 @kern_string_concat(i64 %t21, i64 %t22)
  %t24 = call i64 @"k.Generator.emit"(i64 %t15, i64 %t23)
  %t25 = call i64 @kern_string_literal(ptr @.string.538, i64 5)
  %t26 = call i64 @kern_allocate(i64 16)
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 0
  store i64 %t24, ptr %t28
  %t29 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 1
  store i64 %t25, ptr %t29
  ret i64 %t26
else.13:
  br label %end.14
end.14:
  %t30 = load i64, ptr %slot1
  %t31 = load i64, ptr %slot2
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr { i64, i64 }, ptr %t32, i32 0, i32 1
  %t34 = load i64, ptr %t33
  %t35 = call i64 @"k.Generator.is_tracked"(i64 %t30, i64 %t34)
  %t36 = xor i64 %t35, 1
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %then.38, label %else.39
then.38:
  %t41 = load i64, ptr %slot2
  ret i64 %t41
else.39:
  br label %end.40
end.40:
  %t42 = load i64, ptr %slot1
  %t43 = load i64, ptr %slot2
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr { i64, i64 }, ptr %t44, i32 0, i32 1
  %t46 = load i64, ptr %t45
  %t47 = call i64 @"k.Generator.is_value"(i64 %t42, i64 %t46)
  %t48 = icmp ne i64 %t47, 0
  br i1 %t48, label %then.49, label %else.50
then.49:
  %t52 = load i64, ptr %slot1
  %t53 = load i64, ptr %slot2
  %t54 = load i64, ptr %slot2
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr { i64, i64 }, ptr %t55, i32 0, i32 1
  %t57 = load i64, ptr %t56
  %t58 = call i64 @"k.untracked_type"(i64 %t57)
  %t59 = call i64 @kern_string_literal(ptr @.string.539, i64 6)
  %t60 = call i64 @"k.Generator.convert_fields"(i64 %t52, i64 %t53, i64 %t58, i64 %t59)
  ret i64 %t60
else.50:
  br label %end.51
end.51:
  %t61 = load i64, ptr %slot1
  %t62 = call i64 @kern_string_literal(ptr @.string.540, i64 30)
  %t63 = load i64, ptr %slot2
  %t64 = inttoptr i64 %t63 to ptr
  %t65 = getelementptr { i64, i64 }, ptr %t64, i32 0, i32 1
  %t66 = load i64, ptr %t65
  %t67 = call i64 @kern_string_concat(i64 %t62, i64 %t66)
  %t68 = call i64 @"k.Generator.fail"(i64 %t61, i64 %t67)
  %t69 = load i64, ptr %slot2
  ret i64 %t69
}

define internal i64 @"k.Generator.variables"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 1
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_string_literal(ptr @.string.541, i64 5)
  %t8 = call i64 @kern_string_compare(i64 %t6, i64 %t7)
  %t9 = icmp eq i64 %t8, 0
  %t10 = zext i1 %t9 to i64
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %then.12, label %else.13
then.12:
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.542, i64 13)
  %t17 = call i64 @kern_list_new()
  %t18 = load i64, ptr %slot2
  call void @kern_list_append(i64 %t17, i64 %t18)
  %t19 = call i64 @"k.Generator.call_library"(i64 %t15, i64 %t16, i64 %t17)
  ret i64 %t19
else.13:
  br label %end.14
end.14:
  %t20 = load i64, ptr %slot1
  %t21 = load i64, ptr %slot2
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr { i64, i64 }, ptr %t22, i32 0, i32 1
  %t24 = load i64, ptr %t23
  %t25 = call i64 @kern_list_new()
  %t26 = call i64 @"k.Generator.contains_float"(i64 %t20, i64 %t24, i64 %t25)
  %t27 = xor i64 %t26, 1
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %then.29, label %else.30
then.29:
  %t32 = load i64, ptr %slot2
  ret i64 %t32
else.30:
  br label %end.31
end.31:
  %t33 = load i64, ptr %slot1
  %t34 = load i64, ptr %slot2
  %t35 = inttoptr i64 %t34 to ptr
  %t36 = getelementptr { i64, i64 }, ptr %t35, i32 0, i32 1
  %t37 = load i64, ptr %t36
  %t38 = call i64 @"k.Generator.is_value"(i64 %t33, i64 %t37)
  %t39 = icmp ne i64 %t38, 0
  br i1 %t39, label %then.40, label %else.41
then.40:
  %t43 = load i64, ptr %slot1
  %t44 = load i64, ptr %slot2
  %t45 = load i64, ptr %slot1
  %t46 = load i64, ptr %slot2
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr { i64, i64 }, ptr %t47, i32 0, i32 1
  %t49 = load i64, ptr %t48
  %t50 = call i64 @"k.Generator.tracked_type"(i64 %t45, i64 %t49)
  %t51 = call i64 @kern_string_literal(ptr @.string.543, i64 9)
  %t52 = call i64 @"k.Generator.convert_fields"(i64 %t43, i64 %t44, i64 %t50, i64 %t51)
  ret i64 %t52
else.41:
  br label %end.42
end.42:
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @kern_string_literal(ptr @.string.544, i64 47)
  %t55 = load i64, ptr %slot2
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = getelementptr { i64, i64 }, ptr %t56, i32 0, i32 1
  %t58 = load i64, ptr %t57
  %t59 = call i64 @kern_string_concat(i64 %t54, i64 %t58)
  %t60 = call i64 @"k.Generator.fail"(i64 %t53, i64 %t59)
  %t61 = load i64, ptr %slot2
  ret i64 %t61
}

define internal i64 @"k.Generator.collect"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 1
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_string_literal(ptr @.string.545, i64 4)
  %t8 = call i64 @kern_string_compare(i64 %t6, i64 %t7)
  %t9 = icmp eq i64 %t8, 0
  %t10 = zext i1 %t9 to i64
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %then.12, label %else.13
then.12:
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.546, i64 12)
  %t17 = call i64 @kern_list_new()
  %t18 = load i64, ptr %slot2
  call void @kern_list_append(i64 %t17, i64 %t18)
  %t19 = call i64 @"k.Generator.call_library"(i64 %t15, i64 %t16, i64 %t17)
  ret i64 %t19
else.13:
  br label %end.14
end.14:
  %t20 = load i64, ptr %slot1
  %t21 = load i64, ptr %slot2
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr { i64, i64 }, ptr %t22, i32 0, i32 1
  %t24 = load i64, ptr %t23
  %t25 = call i64 @"k.Generator.is_tracked"(i64 %t20, i64 %t24)
  %t26 = xor i64 %t25, 1
  %t27 = icmp ne i64 %t26, 0
  br i1 %t27, label %then.28, label %else.29
then.28:
  %t31 = load i64, ptr %slot2
  ret i64 %t31
else.29:
  br label %end.30
end.30:
  %t32 = load i64, ptr %slot1
  %t33 = load i64, ptr %slot2
  %t34 = load i64, ptr %slot2
  %t35 = inttoptr i64 %t34 to ptr
  %t36 = getelementptr { i64, i64 }, ptr %t35, i32 0, i32 1
  %t37 = load i64, ptr %t36
  %t38 = call i64 @"k.untracked_type"(i64 %t37)
  %t39 = call i64 @kern_string_literal(ptr @.string.547, i64 7)
  %t40 = call i64 @"k.Generator.convert_fields"(i64 %t32, i64 %t33, i64 %t38, i64 %t39)
  ret i64 %t40
}

define internal i64 @"k.Generator.convert_fields"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot11 = alloca i64
  %slot15 = alloca i64
  %slot28 = alloca i64
  %slot38 = alloca i64
  %slot40 = alloca i64
  %slot41 = alloca i64
  %slot50 = alloca i64
  %slot78 = alloca i64
  %slot80 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr { i64, i64 }, ptr %t7, i32 0, i32 1
  %t9 = load i64, ptr %t8
  %t10 = call i64 @"k.Generator.llvm_type"(i64 %t5, i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = load i64, ptr %slot3
  %t14 = call i64 @"k.Generator.llvm_type"(i64 %t12, i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot1
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t17, i32 0, i32 1
  %t19 = load i64, ptr %t18
  %t20 = load i64, ptr %slot2
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr { i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  %t24 = call i64 @kern_map_get(i64 %t19, i64 %t23)
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64 }, ptr %t25, i32 0, i32 0
  %t27 = load i64, ptr %t26
  store i64 %t27, ptr %slot28
  %t29 = load i64, ptr %slot1
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t30, i32 0, i32 1
  %t32 = load i64, ptr %t31
  %t33 = load i64, ptr %slot3
  %t34 = call i64 @kern_map_get(i64 %t32, i64 %t33)
  %t35 = inttoptr i64 %t34 to ptr
  %t36 = getelementptr { i64, i64 }, ptr %t35, i32 0, i32 0
  %t37 = load i64, ptr %t36
  store i64 %t37, ptr %slot38
  %t39 = call i64 @kern_string_literal(ptr @.string.548, i64 6)
  store i64 %t39, ptr %slot40
  %t42 = load i64, ptr %slot28
  %t43 = call i64 @kern_list_length(i64 %t42)
  store i64 0, ptr %slot41
  br label %for.44
for.44:
  %t48 = load i64, ptr %slot41
  %t49 = icmp slt i64 %t48, %t43
  br i1 %t49, label %body.45, label %done.47
body.45:
  store i64 %t48, ptr %slot50
  %t51 = load i64, ptr %slot1
  %t52 = call i64 @kern_string_literal(ptr @.string.549, i64 13)
  %t53 = load i64, ptr %slot11
  %t54 = call i64 @kern_string_concat(i64 %t52, i64 %t53)
  %t55 = call i64 @kern_string_literal(ptr @.string.550, i64 1)
  %t56 = call i64 @kern_string_concat(i64 %t54, i64 %t55)
  %t57 = load i64, ptr %slot2
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr { i64, i64 }, ptr %t58, i32 0, i32 0
  %t60 = load i64, ptr %t59
  %t61 = call i64 @kern_string_concat(i64 %t56, i64 %t60)
  %t62 = call i64 @kern_string_literal(ptr @.string.551, i64 2)
  %t63 = call i64 @kern_string_concat(i64 %t61, i64 %t62)
  %t64 = load i64, ptr %slot50
  %t65 = call i64 @kern_string_from_int(i64 %t64)
  %t66 = call i64 @kern_string_concat(i64 %t63, i64 %t65)
  %t67 = call i64 @"k.Generator.emit"(i64 %t51, i64 %t66)
  %t68 = load i64, ptr %slot28
  %t69 = load i64, ptr %slot50
  %t70 = call i64 @kern_list_get(i64 %t68, i64 %t69)
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = getelementptr { i64, i64, i64, i64 }, ptr %t71, i32 0, i32 1
  %t73 = load i64, ptr %t72
  %t74 = call i64 @kern_allocate(i64 16)
  %t75 = inttoptr i64 %t74 to ptr
  %t76 = getelementptr { i64, i64 }, ptr %t75, i32 0, i32 0
  store i64 %t67, ptr %t76
  %t77 = getelementptr { i64, i64 }, ptr %t75, i32 0, i32 1
  store i64 %t73, ptr %t77
  store i64 %t74, ptr %slot78
  %t79 = load i64, ptr %slot78
  store i64 %t79, ptr %slot80
  %t81 = load i64, ptr %slot4
  %t82 = call i64 @kern_string_literal(ptr @.string.552, i64 7)
  %t83 = call i64 @kern_string_compare(i64 %t81, i64 %t82)
  %t84 = icmp eq i64 %t83, 0
  %t85 = zext i1 %t84 to i64
  %t86 = icmp ne i64 %t85, 0
  br i1 %t86, label %then.87, label %else.88
then.87:
  %t90 = load i64, ptr %slot1
  %t91 = load i64, ptr %slot78
  %t92 = load i64, ptr %slot38
  %t93 = load i64, ptr %slot50
  %t94 = call i64 @kern_list_get(i64 %t92, i64 %t93)
  %t95 = inttoptr i64 %t94 to ptr
  %t96 = getelementptr { i64, i64, i64, i64 }, ptr %t95, i32 0, i32 1
  %t97 = load i64, ptr %t96
  %t98 = call i64 @"k.Generator.promote"(i64 %t90, i64 %t91, i64 %t97)
  store i64 %t98, ptr %slot80
  br label %end.89
else.88:
  %t99 = load i64, ptr %slot4
  %t100 = call i64 @kern_string_literal(ptr @.string.553, i64 6)
  %t101 = call i64 @kern_string_compare(i64 %t99, i64 %t100)
  %t102 = icmp eq i64 %t101, 0
  %t103 = zext i1 %t102 to i64
  %t104 = icmp ne i64 %t103, 0
  br i1 %t104, label %then.105, label %else.106
then.105:
  %t108 = load i64, ptr %slot1
  %t109 = load i64, ptr %slot78
  %t110 = call i64 @"k.Generator.detach_value"(i64 %t108, i64 %t109)
  store i64 %t110, ptr %slot80
  br label %end.107
else.106:
  %t111 = load i64, ptr %slot4
  %t112 = call i64 @kern_string_literal(ptr @.string.554, i64 9)
  %t113 = call i64 @kern_string_compare(i64 %t111, i64 %t112)
  %t114 = icmp eq i64 %t113, 0
  %t115 = zext i1 %t114 to i64
  %t116 = icmp ne i64 %t115, 0
  br i1 %t116, label %then.117, label %else.118
then.117:
  %t120 = load i64, ptr %slot1
  %t121 = load i64, ptr %slot78
  %t122 = call i64 @"k.Generator.variables"(i64 %t120, i64 %t121)
  store i64 %t122, ptr %slot80
  br label %end.119
else.118:
  %t123 = load i64, ptr %slot1
  %t124 = load i64, ptr %slot78
  %t125 = call i64 @"k.Generator.collect"(i64 %t123, i64 %t124)
  store i64 %t125, ptr %slot80
  br label %end.119
end.119:
  br label %end.107
end.107:
  br label %end.89
end.89:
  %t126 = load i64, ptr %slot1
  %t127 = call i64 @kern_string_literal(ptr @.string.555, i64 12)
  %t128 = load i64, ptr %slot15
  %t129 = call i64 @kern_string_concat(i64 %t127, i64 %t128)
  %t130 = call i64 @kern_string_literal(ptr @.string.556, i64 1)
  %t131 = call i64 @kern_string_concat(i64 %t129, i64 %t130)
  %t132 = load i64, ptr %slot40
  %t133 = call i64 @kern_string_concat(i64 %t131, i64 %t132)
  %t134 = call i64 @kern_string_literal(ptr @.string.557, i64 2)
  %t135 = call i64 @kern_string_concat(i64 %t133, i64 %t134)
  %t136 = load i64, ptr %slot1
  %t137 = load i64, ptr %slot80
  %t138 = inttoptr i64 %t137 to ptr
  %t139 = getelementptr { i64, i64 }, ptr %t138, i32 0, i32 1
  %t140 = load i64, ptr %t139
  %t141 = call i64 @"k.Generator.llvm_type"(i64 %t136, i64 %t140)
  %t142 = call i64 @kern_string_concat(i64 %t135, i64 %t141)
  %t143 = call i64 @kern_string_literal(ptr @.string.558, i64 1)
  %t144 = call i64 @kern_string_concat(i64 %t142, i64 %t143)
  %t145 = load i64, ptr %slot80
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr { i64, i64 }, ptr %t146, i32 0, i32 0
  %t148 = load i64, ptr %t147
  %t149 = call i64 @kern_string_concat(i64 %t144, i64 %t148)
  %t150 = call i64 @kern_string_literal(ptr @.string.559, i64 2)
  %t151 = call i64 @kern_string_concat(i64 %t149, i64 %t150)
  %t152 = load i64, ptr %slot50
  %t153 = call i64 @kern_string_from_int(i64 %t152)
  %t154 = call i64 @kern_string_concat(i64 %t151, i64 %t153)
  %t155 = call i64 @"k.Generator.emit"(i64 %t126, i64 %t154)
  store i64 %t155, ptr %slot40
  br label %step.46
step.46:
  %t156 = load i64, ptr %slot41
  %t157 = add i64 %t156, 1
  store i64 %t157, ptr %slot41
  br label %for.44
done.47:
  %t158 = load i64, ptr %slot40
  %t159 = load i64, ptr %slot3
  %t160 = call i64 @kern_allocate(i64 16)
  %t161 = inttoptr i64 %t160 to ptr
  %t162 = getelementptr { i64, i64 }, ptr %t161, i32 0, i32 0
  store i64 %t158, ptr %t162
  %t163 = getelementptr { i64, i64 }, ptr %t161, i32 0, i32 1
  store i64 %t159, ptr %t163
  ret i64 %t160
}

define internal i64 @"k.Generator.accepts"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot13 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @"k.unify_types"(i64 %t4, i64 %t5)
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = load i64, ptr %t7
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  ret i64 1
else.11:
  br label %end.12
end.12:
  %t14 = load i64, ptr %slot1
  %t15 = load i64, ptr %slot2
  %t16 = call i64 @"k.Generator.is_tracked"(i64 %t14, i64 %t15)
  store i64 %t16, ptr %slot13
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %right.18, label %logic.19
right.18:
  %t20 = load i64, ptr %slot2
  %t21 = call i64 @"k.untracked_type"(i64 %t20)
  %t22 = load i64, ptr %slot3
  %t23 = call i64 @"k.unify_types"(i64 %t21, i64 %t22)
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = load i64, ptr %t24
  store i64 %t25, ptr %slot13
  br label %logic.19
logic.19:
  %t26 = load i64, ptr %slot13
  ret i64 %t26
}

define internal i64 @"k.Generator.coerce"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot10 = alloca i64
  %slot21 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot3
  %t5 = load i64, ptr %slot2
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64 }, ptr %t6, i32 0, i32 1
  %t8 = load i64, ptr %t7
  %t9 = call i64 @"k.unify_types"(i64 %t4, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot10
  %t13 = inttoptr i64 %t11 to ptr
  %t14 = load i64, ptr %t13
  %t17 = icmp eq i64 %t14, 1
  br i1 %t17, label %case.15, label %next.16
case.15:
  %t18 = inttoptr i64 %t11 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  store i64 %t20, ptr %slot21
  %t22 = load i64, ptr %slot2
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64 }, ptr %t23, i32 0, i32 0
  %t25 = load i64, ptr %t24
  %t26 = load i64, ptr %slot21
  %t27 = call i64 @kern_allocate(i64 16)
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr { i64, i64 }, ptr %t28, i32 0, i32 0
  store i64 %t25, ptr %t29
  %t30 = getelementptr { i64, i64 }, ptr %t28, i32 0, i32 1
  store i64 %t26, ptr %t30
  ret i64 %t27
next.16:
  %t33 = icmp eq i64 %t14, 0
  br i1 %t33, label %case.31, label %next.32
case.31:
  br label %matched.12
next.32:
  %t34 = call i64 @kern_string_literal(ptr @.string.560, i64 15)
  call void @kern_panic(i64 %t34)
  unreachable
matched.12:
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot3
  %t37 = load i64, ptr %slot2
  %t38 = inttoptr i64 %t37 to ptr
  %t39 = getelementptr { i64, i64 }, ptr %t38, i32 0, i32 1
  %t40 = load i64, ptr %t39
  %t41 = call i64 @"k.Generator.accepts"(i64 %t35, i64 %t36, i64 %t40)
  %t42 = icmp ne i64 %t41, 0
  br i1 %t42, label %then.43, label %else.44
then.43:
  %t46 = load i64, ptr %slot1
  %t47 = load i64, ptr %slot2
  %t48 = load i64, ptr %slot3
  %t49 = call i64 @"k.Generator.promote"(i64 %t46, i64 %t47, i64 %t48)
  ret i64 %t49
else.44:
  br label %end.45
end.45:
  %t50 = load i64, ptr %slot1
  %t51 = load i64, ptr %slot3
  %t52 = load i64, ptr %slot2
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr { i64, i64 }, ptr %t53, i32 0, i32 1
  %t55 = load i64, ptr %t54
  %t56 = call i64 @"k.Generator.mismatch"(i64 %t50, i64 %t51, i64 %t55)
  %t57 = load i64, ptr %slot2
  ret i64 %t57
}

define internal i64 @"k.Generator.coerce_local"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot20 = alloca i64
  %slot21 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot3
  %t7 = load i64, ptr %slot2
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64 }, ptr %t8, i32 0, i32 1
  %t10 = load i64, ptr %t9
  %t11 = call i64 @"k.Generator.accepts"(i64 %t5, i64 %t6, i64 %t10)
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %then.13, label %else.14
then.13:
  %t16 = load i64, ptr %slot1
  %t17 = load i64, ptr %slot2
  %t18 = load i64, ptr %slot3
  %t19 = call i64 @"k.Generator.coerce"(i64 %t16, i64 %t17, i64 %t18)
  ret i64 %t19
else.14:
  br label %end.15
end.15:
  %t22 = load i64, ptr %slot1
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t23, i32 0, i32 24
  %t25 = load i64, ptr %t24
  store i64 %t25, ptr %slot21
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %right.27, label %logic.28
right.27:
  %t29 = load i64, ptr %slot1
  %t30 = load i64, ptr %slot2
  %t31 = inttoptr i64 %t30 to ptr
  %t32 = getelementptr { i64, i64 }, ptr %t31, i32 0, i32 1
  %t33 = load i64, ptr %t32
  %t34 = call i64 @"k.Generator.is_tracked"(i64 %t29, i64 %t33)
  store i64 %t34, ptr %slot21
  br label %logic.28
logic.28:
  %t35 = load i64, ptr %slot21
  store i64 %t35, ptr %slot20
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %right.37, label %logic.38
right.37:
  %t39 = load i64, ptr %slot3
  %t40 = load i64, ptr %slot2
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64 }, ptr %t41, i32 0, i32 1
  %t43 = load i64, ptr %t42
  %t44 = call i64 @"k.untracked_type"(i64 %t43)
  %t45 = call i64 @"k.unify_types"(i64 %t39, i64 %t44)
  %t46 = inttoptr i64 %t45 to ptr
  %t47 = load i64, ptr %t46
  store i64 %t47, ptr %slot20
  br label %logic.38
logic.38:
  %t48 = load i64, ptr %slot20
  %t49 = icmp ne i64 %t48, 0
  br i1 %t49, label %then.50, label %else.51
then.50:
  %t53 = load i64, ptr %slot1
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t54, i32 0, i32 23
  %t56 = load i64, ptr %t55
  %t57 = load i64, ptr %slot4
  %t58 = call i64 @kern_map_contains(i64 %t56, i64 %t57)
  %t59 = xor i64 %t58, 1
  %t60 = icmp ne i64 %t59, 0
  br i1 %t60, label %then.61, label %else.62
then.61:
  %t64 = load i64, ptr %slot1
  %t65 = inttoptr i64 %t64 to ptr
  %t66 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t65, i32 0, i32 23
  %t67 = load i64, ptr %t66
  %t68 = load i64, ptr %slot4
  call void @kern_map_set(i64 %t67, i64 %t68, i64 1)
  %t69 = load i64, ptr %slot1
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t70, i32 0, i32 25
  %t72 = load i64, ptr %t71
  store i64 1, ptr %t71
  br label %end.63
else.62:
  br label %end.63
end.63:
  %t73 = load i64, ptr %slot1
  %t74 = load i64, ptr %slot2
  %t75 = call i64 @"k.Generator.detach_value"(i64 %t73, i64 %t74)
  ret i64 %t75
else.51:
  br label %end.52
end.52:
  %t76 = load i64, ptr %slot1
  %t77 = load i64, ptr %slot3
  %t78 = load i64, ptr %slot2
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr { i64, i64 }, ptr %t79, i32 0, i32 1
  %t81 = load i64, ptr %t80
  %t82 = call i64 @"k.Generator.mismatch"(i64 %t76, i64 %t77, i64 %t81)
  %t83 = load i64, ptr %slot2
  ret i64 %t83
}

define internal i64 @"k.Generator.root_name"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot16 = alloca i64
  %slot24 = alloca i64
  %slot28 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  %t8 = inttoptr i64 %t6 to ptr
  %t9 = load i64, ptr %t8
  %t12 = icmp eq i64 %t9, 4
  br i1 %t12, label %case.10, label %next.11
case.10:
  %t13 = inttoptr i64 %t6 to ptr
  %t14 = getelementptr { i64, i64 }, ptr %t13, i32 0, i32 1
  %t15 = load i64, ptr %t14
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot16
  ret i64 %t17
next.11:
  %t20 = icmp eq i64 %t9, 5
  br i1 %t20, label %case.18, label %next.19
case.18:
  %t21 = inttoptr i64 %t6 to ptr
  %t22 = getelementptr { i64, i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  store i64 %t23, ptr %slot24
  %t25 = inttoptr i64 %t6 to ptr
  %t26 = getelementptr { i64, i64, i64 }, ptr %t25, i32 0, i32 2
  %t27 = load i64, ptr %t26
  store i64 %t27, ptr %slot28
  %t29 = load i64, ptr %slot1
  %t30 = load i64, ptr %slot24
  %t31 = call i64 @"k.Generator.root_name"(i64 %t29, i64 %t30)
  ret i64 %t31
next.19:
  br i1 true, label %case.32, label %next.33
case.32:
  %t34 = call i64 @kern_string_literal(ptr @.string.561, i64 0)
  ret i64 %t34
next.33:
  %t35 = call i64 @kern_string_literal(ptr @.string.562, i64 15)
  call void @kern_panic(i64 %t35)
  unreachable
matched.7:
  unreachable
}

define internal i64 @"k.Generator.fresh"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t3, i32 0, i32 18
  %t5 = load i64, ptr %t4
  %t6 = add i64 %t5, 1
  store i64 %t6, ptr %t4
  %t7 = call i64 @kern_string_literal(ptr @.string.563, i64 2)
  %t8 = load i64, ptr %slot1
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t9, i32 0, i32 18
  %t11 = load i64, ptr %t10
  %t12 = call i64 @kern_string_from_int(i64 %t11)
  %t13 = call i64 @kern_string_concat(i64 %t7, i64 %t12)
  ret i64 %t13
}

define internal i64 @"k.Generator.label"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 18
  %t6 = load i64, ptr %t5
  %t7 = add i64 %t6, 1
  store i64 %t7, ptr %t5
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_string_literal(ptr @.string.564, i64 1)
  %t10 = call i64 @kern_string_concat(i64 %t8, i64 %t9)
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t12, i32 0, i32 18
  %t14 = load i64, ptr %t13
  %t15 = call i64 @kern_string_from_int(i64 %t14)
  %t16 = call i64 @kern_string_concat(i64 %t10, i64 %t15)
  ret i64 %t16
}

define internal i64 @"k.Generator.slot"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot15 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 18
  %t6 = load i64, ptr %t5
  %t7 = add i64 %t6, 1
  store i64 %t7, ptr %t5
  %t8 = call i64 @kern_string_literal(ptr @.string.565, i64 5)
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 18
  %t12 = load i64, ptr %t11
  %t13 = call i64 @kern_string_from_int(i64 %t12)
  %t14 = call i64 @kern_string_concat(i64 %t8, i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot1
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t17, i32 0, i32 14
  %t19 = load i64, ptr %t18
  %t20 = call i64 @kern_string_literal(ptr @.string.566, i64 2)
  %t21 = load i64, ptr %slot15
  %t22 = call i64 @kern_string_concat(i64 %t20, i64 %t21)
  %t23 = call i64 @kern_string_literal(ptr @.string.567, i64 10)
  %t24 = call i64 @kern_string_concat(i64 %t22, i64 %t23)
  %t25 = load i64, ptr %slot1
  %t26 = load i64, ptr %slot2
  %t27 = call i64 @"k.Generator.llvm_type"(i64 %t25, i64 %t26)
  %t28 = call i64 @kern_string_concat(i64 %t24, i64 %t27)
  call void @kern_list_append(i64 %t19, i64 %t28)
  %t29 = load i64, ptr %slot15
  ret i64 %t29
}

define internal i64 @"k.Generator.emit"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot5 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @"k.Generator.fresh"(i64 %t3)
  store i64 %t4, ptr %slot5
  %t6 = load i64, ptr %slot1
  %t7 = call i64 @kern_string_literal(ptr @.string.568, i64 2)
  %t8 = load i64, ptr %slot5
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @kern_string_literal(ptr @.string.569, i64 3)
  %t11 = call i64 @kern_string_concat(i64 %t9, i64 %t10)
  %t12 = load i64, ptr %slot2
  %t13 = call i64 @kern_string_concat(i64 %t11, i64 %t12)
  %t14 = call i64 @"k.Generator.out"(i64 %t6, i64 %t13)
  %t15 = load i64, ptr %slot5
  ret i64 %t15
}

define internal i64 @"k.Generator.start_block"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_string_literal(ptr @.string.570, i64 1)
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @"k.Generator.out"(i64 %t3, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t9, i32 0, i32 20
  %t11 = load i64, ptr %t10
  store i64 0, ptr %t10
  ret i64 0
}

define internal i64 @"k.Generator.branch"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 20
  %t6 = load i64, ptr %t5
  %t7 = xor i64 %t6, 1
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.571, i64 12)
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @kern_string_concat(i64 %t13, i64 %t14)
  %t16 = call i64 @"k.Generator.out"(i64 %t12, i64 %t15)
  br label %end.11
else.10:
  br label %end.11
end.11:
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t18, i32 0, i32 20
  %t20 = load i64, ptr %t19
  store i64 1, ptr %t19
  ret i64 0
}

define internal i64 @"k.Generator.conditional"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.572, i64 8)
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @kern_string_literal(ptr @.string.573, i64 9)
  %t10 = call i64 @kern_string_concat(i64 %t8, i64 %t9)
  %t11 = load i64, ptr %slot3
  %t12 = call i64 @kern_string_concat(i64 %t10, i64 %t11)
  %t13 = call i64 @kern_string_literal(ptr @.string.574, i64 9)
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = load i64, ptr %slot4
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = call i64 @"k.Generator.out"(i64 %t5, i64 %t16)
  ret i64 0
}

define internal i64 @"k.Generator.call"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot16 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = call i64 @kern_list_new()
  store i64 %t4, ptr %slot5
  %t7 = load i64, ptr %slot3
  store i64 0, ptr %slot6
  %t8 = call i64 @kern_list_length(i64 %t7)
  br label %for.9
for.9:
  %t13 = load i64, ptr %slot6
  %t14 = icmp slt i64 %t13, %t8
  br i1 %t14, label %body.10, label %done.12
body.10:
  %t15 = call i64 @kern_list_get(i64 %t7, i64 %t13)
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot5
  %t18 = call i64 @kern_string_literal(ptr @.string.575, i64 4)
  %t19 = load i64, ptr %slot16
  %t20 = call i64 @kern_string_concat(i64 %t18, i64 %t19)
  call void @kern_list_append(i64 %t17, i64 %t20)
  br label %step.11
step.11:
  %t21 = load i64, ptr %slot6
  %t22 = add i64 %t21, 1
  store i64 %t22, ptr %slot6
  br label %for.9
done.12:
  %t23 = load i64, ptr %slot2
  %t24 = call i64 @"k.runtime_returns"(i64 %t23)
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %then.26, label %else.27
then.26:
  %t29 = load i64, ptr %slot1
  %t30 = call i64 @kern_string_literal(ptr @.string.576, i64 10)
  %t31 = load i64, ptr %slot2
  %t32 = call i64 @kern_string_concat(i64 %t30, i64 %t31)
  %t33 = call i64 @kern_string_literal(ptr @.string.577, i64 1)
  %t34 = call i64 @kern_string_concat(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot5
  %t36 = call i64 @kern_string_literal(ptr @.string.578, i64 2)
  %t37 = call i64 @kern_string_join(i64 %t35, i64 %t36)
  %t38 = call i64 @kern_string_concat(i64 %t34, i64 %t37)
  %t39 = call i64 @kern_string_literal(ptr @.string.579, i64 1)
  %t40 = call i64 @kern_string_concat(i64 %t38, i64 %t39)
  %t41 = call i64 @"k.Generator.emit"(i64 %t29, i64 %t40)
  ret i64 %t41
else.27:
  br label %end.28
end.28:
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @kern_string_literal(ptr @.string.580, i64 13)
  %t44 = load i64, ptr %slot2
  %t45 = call i64 @kern_string_concat(i64 %t43, i64 %t44)
  %t46 = call i64 @kern_string_literal(ptr @.string.581, i64 1)
  %t47 = call i64 @kern_string_concat(i64 %t45, i64 %t46)
  %t48 = load i64, ptr %slot5
  %t49 = call i64 @kern_string_literal(ptr @.string.582, i64 2)
  %t50 = call i64 @kern_string_join(i64 %t48, i64 %t49)
  %t51 = call i64 @kern_string_concat(i64 %t47, i64 %t50)
  %t52 = call i64 @kern_string_literal(ptr @.string.583, i64 1)
  %t53 = call i64 @kern_string_concat(i64 %t51, i64 %t52)
  %t54 = call i64 @"k.Generator.out"(i64 %t42, i64 %t53)
  %t55 = call i64 @kern_string_literal(ptr @.string.584, i64 1)
  ret i64 %t55
}

define internal i64 @"k.Generator.string_literal"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot10 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_string_literal(ptr @.string.585, i64 9)
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 17
  %t7 = load i64, ptr %t6
  %t8 = call i64 @kern_string_from_int(i64 %t7)
  %t9 = call i64 @kern_string_concat(i64 %t3, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t12, i32 0, i32 17
  %t14 = load i64, ptr %t13
  %t15 = add i64 %t14, 1
  store i64 %t15, ptr %t13
  %t16 = load i64, ptr %slot1
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t17, i32 0, i32 11
  %t19 = load i64, ptr %t18
  %t20 = load i64, ptr %slot10
  %t21 = call i64 @kern_string_literal(ptr @.string.586, i64 21)
  %t22 = call i64 @kern_string_concat(i64 %t20, i64 %t21)
  %t23 = load i64, ptr %slot2
  %t24 = call i64 @kern_string_length(i64 %t23)
  %t25 = call i64 @kern_string_from_int(i64 %t24)
  %t26 = call i64 @kern_string_concat(i64 %t22, i64 %t25)
  %t27 = call i64 @kern_string_literal(ptr @.string.587, i64 9)
  %t28 = call i64 @kern_string_concat(i64 %t26, i64 %t27)
  %t29 = load i64, ptr %slot2
  %t30 = call i64 @"k.escape_llvm"(i64 %t29)
  %t31 = call i64 @kern_string_concat(i64 %t28, i64 %t30)
  %t32 = call i64 @kern_string_literal(ptr @.string.588, i64 1)
  %t33 = call i64 @kern_string_concat(i64 %t31, i64 %t32)
  call void @kern_list_append(i64 %t19, i64 %t33)
  %t34 = load i64, ptr %slot1
  %t35 = call i64 @kern_string_literal(ptr @.string.589, i64 34)
  %t36 = load i64, ptr %slot10
  %t37 = call i64 @kern_string_concat(i64 %t35, i64 %t36)
  %t38 = call i64 @kern_string_literal(ptr @.string.590, i64 6)
  %t39 = call i64 @kern_string_concat(i64 %t37, i64 %t38)
  %t40 = load i64, ptr %slot2
  %t41 = call i64 @kern_string_length(i64 %t40)
  %t42 = call i64 @kern_string_from_int(i64 %t41)
  %t43 = call i64 @kern_string_concat(i64 %t39, i64 %t42)
  %t44 = call i64 @kern_string_literal(ptr @.string.591, i64 1)
  %t45 = call i64 @kern_string_concat(i64 %t43, i64 %t44)
  %t46 = call i64 @"k.Generator.emit"(i64 %t34, i64 %t45)
  ret i64 %t46
}

define internal i64 @"k.Generator.truth"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.592, i64 12)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @kern_string_literal(ptr @.string.593, i64 3)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @"k.Generator.emit"(i64 %t3, i64 %t8)
  ret i64 %t9
}

define internal i64 @"k.Generator.lookup"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot9 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 15
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_list_length(i64 %t6)
  %t8 = sub i64 %t7, 1
  store i64 %t8, ptr %slot9
  br label %while.10
while.10:
  %t13 = load i64, ptr %slot9
  %t14 = icmp sge i64 %t13, 0
  %t15 = zext i1 %t14 to i64
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %body.11, label %done.12
body.11:
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t18, i32 0, i32 15
  %t20 = load i64, ptr %t19
  %t21 = load i64, ptr %slot9
  %t22 = call i64 @kern_list_get(i64 %t20, i64 %t21)
  %t23 = load i64, ptr %slot2
  %t24 = call i64 @kern_map_contains(i64 %t22, i64 %t23)
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %then.26, label %else.27
then.26:
  %t29 = load i64, ptr %slot1
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t30, i32 0, i32 15
  %t32 = load i64, ptr %t31
  %t33 = load i64, ptr %slot9
  %t34 = call i64 @kern_list_get(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot2
  %t36 = call i64 @kern_map_get(i64 %t34, i64 %t35)
  %t37 = call i64 @kern_allocate(i64 16)
  %t38 = inttoptr i64 %t37 to ptr
  store i64 1, ptr %t38
  %t39 = getelementptr { i64, i64 }, ptr %t38, i32 0, i32 1
  store i64 %t36, ptr %t39
  ret i64 %t37
else.27:
  br label %end.28
end.28:
  %t40 = load i64, ptr %slot9
  %t41 = sub i64 %t40, 1
  store i64 %t41, ptr %slot9
  br label %while.10
done.12:
  %t42 = call i64 @kern_allocate(i64 8)
  %t43 = inttoptr i64 %t42 to ptr
  store i64 0, ptr %t43
  ret i64 %t42
}

define internal i64 @"k.Generator.declare"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot3
  %t5 = load i64, ptr %slot1
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t6, i32 0, i32 15
  %t8 = load i64, ptr %t7
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 15
  %t12 = load i64, ptr %t11
  %t13 = call i64 @kern_list_length(i64 %t12)
  %t14 = sub i64 %t13, 1
  %t15 = call i64 @kern_list_get(i64 %t8, i64 %t14)
  %t16 = load i64, ptr %slot2
  call void @kern_map_set(i64 %t15, i64 %t16, i64 %t4)
  ret i64 0
}

define internal i64 @"k.Generator.block"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot8 = alloca i64
  %slot18 = alloca i64
  %slot30 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 15
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t6, i64 %t7)
  %t9 = load i64, ptr %slot2
  store i64 0, ptr %slot8
  %t10 = call i64 @kern_list_length(i64 %t9)
  br label %for.11
for.11:
  %t15 = load i64, ptr %slot8
  %t16 = icmp slt i64 %t15, %t10
  br i1 %t16, label %body.12, label %done.14
body.12:
  %t17 = call i64 @kern_list_get(i64 %t9, i64 %t15)
  store i64 %t17, ptr %slot18
  %t19 = load i64, ptr %slot1
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t20, i32 0, i32 20
  %t22 = load i64, ptr %t21
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %then.24, label %else.25
then.24:
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @kern_string_literal(ptr @.string.594, i64 4)
  %t29 = call i64 @"k.Generator.label"(i64 %t27, i64 %t28)
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot1
  %t32 = load i64, ptr %slot30
  %t33 = call i64 @"k.Generator.start_block"(i64 %t31, i64 %t32)
  br label %end.26
else.25:
  br label %end.26
end.26:
  %t34 = load i64, ptr %slot1
  %t35 = load i64, ptr %slot18
  %t36 = call i64 @"k.Generator.statement"(i64 %t34, i64 %t35)
  br label %step.13
step.13:
  %t37 = load i64, ptr %slot8
  %t38 = add i64 %t37, 1
  store i64 %t38, ptr %slot8
  br label %for.11
done.14:
  %t39 = load i64, ptr %slot1
  %t40 = inttoptr i64 %t39 to ptr
  %t41 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t40, i32 0, i32 15
  %t42 = load i64, ptr %t41
  %t43 = call i64 @kern_list_pop(i64 %t42)
  ret i64 0
}

define internal i64 @"k.Generator.load"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_string_literal(ptr @.string.595, i64 5)
  %t6 = load i64, ptr %slot1
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @"k.Generator.llvm_type"(i64 %t6, i64 %t7)
  %t9 = call i64 @kern_string_concat(i64 %t5, i64 %t8)
  %t10 = call i64 @kern_string_literal(ptr @.string.596, i64 6)
  %t11 = call i64 @kern_string_concat(i64 %t9, i64 %t10)
  %t12 = load i64, ptr %slot3
  %t13 = call i64 @kern_string_concat(i64 %t11, i64 %t12)
  %t14 = call i64 @"k.Generator.emit"(i64 %t4, i64 %t13)
  ret i64 %t14
}

define internal i64 @"k.Generator.store"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.597, i64 8)
  %t7 = load i64, ptr %slot1
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @"k.Generator.llvm_type"(i64 %t7, i64 %t8)
  %t10 = call i64 @kern_string_concat(i64 %t6, i64 %t9)
  %t11 = call i64 @kern_string_literal(ptr @.string.598, i64 1)
  %t12 = call i64 @kern_string_concat(i64 %t10, i64 %t11)
  %t13 = load i64, ptr %slot3
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.599, i64 6)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = load i64, ptr %slot4
  %t18 = call i64 @kern_string_concat(i64 %t16, i64 %t17)
  %t19 = call i64 @"k.Generator.out"(i64 %t5, i64 %t18)
  ret i64 0
}

define internal i64 @"k.Generator.pointer"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.600, i64 13)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @kern_string_literal(ptr @.string.601, i64 7)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @"k.Generator.emit"(i64 %t3, i64 %t8)
  ret i64 %t9
}

define internal i64 @"k.Generator.member_address"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.602, i64 14)
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @kern_string_literal(ptr @.string.603, i64 6)
  %t10 = call i64 @kern_string_concat(i64 %t8, i64 %t9)
  %t11 = load i64, ptr %slot3
  %t12 = call i64 @kern_string_concat(i64 %t10, i64 %t11)
  %t13 = call i64 @kern_string_literal(ptr @.string.604, i64 13)
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = load i64, ptr %slot4
  %t16 = call i64 @kern_string_from_int(i64 %t15)
  %t17 = call i64 @kern_string_concat(i64 %t14, i64 %t16)
  %t18 = call i64 @"k.Generator.emit"(i64 %t5, i64 %t17)
  ret i64 %t18
}

define internal i64 @"k.Generator.allocate_words"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot5 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = mul i64 8, %t3
  store i64 %t4, ptr %slot5
  %t6 = load i64, ptr %slot5
  %t7 = icmp eq i64 %t6, 0
  %t8 = zext i1 %t7 to i64
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  store i64 8, ptr %slot5
  br label %end.12
else.11:
  br label %end.12
end.12:
  %t13 = load i64, ptr %slot1
  %t14 = call i64 @kern_string_literal(ptr @.string.605, i64 13)
  %t15 = call i64 @kern_list_new()
  %t16 = load i64, ptr %slot5
  %t17 = call i64 @kern_string_from_int(i64 %t16)
  call void @kern_list_append(i64 %t15, i64 %t17)
  %t18 = call i64 @"k.Generator.call"(i64 %t13, i64 %t14, i64 %t15)
  ret i64 %t18
}

define internal i64 @"k.Generator.box"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot26 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64 }, ptr %t5, i32 0, i32 1
  %t7 = load i64, ptr %t6
  %t8 = call i64 @"k.Generator.is_value"(i64 %t3, i64 %t7)
  %t9 = xor i64 %t8, 1
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot2
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr { i64, i64 }, ptr %t15, i32 0, i32 0
  %t17 = load i64, ptr %t16
  ret i64 %t17
else.12:
  br label %end.13
end.13:
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot1
  %t20 = load i64, ptr %slot2
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr { i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  %t24 = call i64 @"k.Generator.leaves"(i64 %t19, i64 %t23)
  %t25 = call i64 @"k.Generator.allocate_words"(i64 %t18, i64 %t24)
  store i64 %t25, ptr %slot26
  %t27 = load i64, ptr %slot1
  %t28 = load i64, ptr %slot2
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr { i64, i64 }, ptr %t29, i32 0, i32 1
  %t31 = load i64, ptr %t30
  %t32 = load i64, ptr %slot2
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64 }, ptr %t33, i32 0, i32 0
  %t35 = load i64, ptr %t34
  %t36 = load i64, ptr %slot1
  %t37 = load i64, ptr %slot26
  %t38 = call i64 @"k.Generator.pointer"(i64 %t36, i64 %t37)
  %t39 = call i64 @"k.Generator.store"(i64 %t27, i64 %t31, i64 %t35, i64 %t38)
  %t40 = load i64, ptr %slot26
  ret i64 %t40
}

define internal i64 @"k.Generator.unbox"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @"k.Generator.is_value"(i64 %t4, i64 %t5)
  %t7 = xor i64 %t6, 1
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot2
  %t13 = load i64, ptr %slot3
  %t14 = call i64 @kern_allocate(i64 16)
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr { i64, i64 }, ptr %t15, i32 0, i32 0
  store i64 %t12, ptr %t16
  %t17 = getelementptr { i64, i64 }, ptr %t15, i32 0, i32 1
  store i64 %t13, ptr %t17
  ret i64 %t14
else.10:
  br label %end.11
end.11:
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot3
  %t20 = load i64, ptr %slot1
  %t21 = load i64, ptr %slot2
  %t22 = call i64 @"k.Generator.pointer"(i64 %t20, i64 %t21)
  %t23 = call i64 @"k.Generator.load"(i64 %t18, i64 %t19, i64 %t22)
  %t24 = load i64, ptr %slot3
  %t25 = call i64 @kern_allocate(i64 16)
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr { i64, i64 }, ptr %t26, i32 0, i32 0
  store i64 %t23, ptr %t27
  %t28 = getelementptr { i64, i64 }, ptr %t26, i32 0, i32 1
  store i64 %t24, ptr %t28
  ret i64 %t25
}

define internal i64 @"k.Generator.tag_of"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.606, i64 3)
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @"k.Generator.pointer"(i64 %t5, i64 %t6)
  %t8 = call i64 @"k.Generator.load"(i64 %t3, i64 %t4, i64 %t7)
  ret i64 %t8
}

define internal i64 @"k.Generator.case_field"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot15 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot1
  %t7 = load i64, ptr %slot3
  %t8 = call i64 @"k.Generator.case_layout"(i64 %t6, i64 %t7)
  %t9 = load i64, ptr %slot1
  %t10 = load i64, ptr %slot2
  %t11 = call i64 @"k.Generator.pointer"(i64 %t9, i64 %t10)
  %t12 = load i64, ptr %slot4
  %t13 = add i64 %t12, 1
  %t14 = call i64 @"k.Generator.member_address"(i64 %t5, i64 %t8, i64 %t11, i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot1
  %t17 = load i64, ptr %slot3
  %t18 = load i64, ptr %slot4
  %t19 = call i64 @kern_list_get(i64 %t17, i64 %t18)
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64, i64 }, ptr %t20, i32 0, i32 1
  %t22 = load i64, ptr %t21
  %t23 = load i64, ptr %slot15
  %t24 = call i64 @"k.Generator.load"(i64 %t16, i64 %t22, i64 %t23)
  %t25 = load i64, ptr %slot3
  %t26 = load i64, ptr %slot4
  %t27 = call i64 @kern_list_get(i64 %t25, i64 %t26)
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr { i64, i64, i64, i64 }, ptr %t28, i32 0, i32 1
  %t30 = load i64, ptr %t29
  %t31 = call i64 @kern_allocate(i64 16)
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr { i64, i64 }, ptr %t32, i32 0, i32 0
  store i64 %t24, ptr %t33
  %t34 = getelementptr { i64, i64 }, ptr %t32, i32 0, i32 1
  store i64 %t30, ptr %t34
  ret i64 %t31
}

define internal i64 @"k.Generator.unwrap_or"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot29 = alloca i64
  %slot38 = alloca i64
  %slot42 = alloca i64
  %slot46 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64 }, ptr %t5, i32 0, i32 1
  %t7 = load i64, ptr %t6
  %t8 = call i64 @kern_string_literal(ptr @.string.607, i64 9)
  %t9 = call i64 @"k.starts_with"(i64 %t7, i64 %t8)
  %t10 = xor i64 %t9, 1
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %then.12, label %else.13
then.12:
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.608, i64 41)
  %t17 = load i64, ptr %slot2
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_string_concat(i64 %t16, i64 %t20)
  %t22 = call i64 @"k.Generator.fail"(i64 %t15, i64 %t21)
  br label %end.14
else.13:
  br label %end.14
end.14:
  %t23 = load i64, ptr %slot1
  %t24 = load i64, ptr %slot2
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64 }, ptr %t25, i32 0, i32 1
  %t27 = load i64, ptr %t26
  %t28 = call i64 @"k.Generator.cases_of"(i64 %t23, i64 %t27)
  store i64 %t28, ptr %slot29
  %t30 = load i64, ptr %slot1
  %t31 = load i64, ptr %slot1
  %t32 = load i64, ptr %slot2
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64 }, ptr %t33, i32 0, i32 0
  %t35 = load i64, ptr %t34
  %t36 = call i64 @"k.Generator.tag_of"(i64 %t31, i64 %t35)
  %t37 = call i64 @"k.Generator.truth"(i64 %t30, i64 %t36)
  store i64 %t37, ptr %slot38
  %t39 = load i64, ptr %slot1
  %t40 = call i64 @kern_string_literal(ptr @.string.609, i64 7)
  %t41 = call i64 @"k.Generator.label"(i64 %t39, i64 %t40)
  store i64 %t41, ptr %slot42
  %t43 = load i64, ptr %slot1
  %t44 = call i64 @kern_string_literal(ptr @.string.610, i64 7)
  %t45 = call i64 @"k.Generator.label"(i64 %t43, i64 %t44)
  store i64 %t45, ptr %slot46
  %t47 = load i64, ptr %slot1
  %t48 = load i64, ptr %slot38
  %t49 = load i64, ptr %slot46
  %t50 = load i64, ptr %slot42
  %t51 = call i64 @"k.Generator.conditional"(i64 %t47, i64 %t48, i64 %t49, i64 %t50)
  %t52 = load i64, ptr %slot1
  %t53 = load i64, ptr %slot42
  %t54 = call i64 @"k.Generator.start_block"(i64 %t52, i64 %t53)
  %t55 = load i64, ptr %slot1
  %t56 = call i64 @kern_list_new()
  %t57 = load i64, ptr %slot3
  call void @kern_list_append(i64 %t56, i64 %t57)
  %t58 = call i64 @"k.Generator.block"(i64 %t55, i64 %t56)
  %t59 = load i64, ptr %slot1
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t60, i32 0, i32 20
  %t62 = load i64, ptr %t61
  %t63 = xor i64 %t62, 1
  %t64 = icmp ne i64 %t63, 0
  br i1 %t64, label %then.65, label %else.66
then.65:
  %t68 = load i64, ptr %slot1
  %t69 = call i64 @kern_string_literal(ptr @.string.611, i64 66)
  %t70 = call i64 @"k.Generator.fail"(i64 %t68, i64 %t69)
  br label %end.67
else.66:
  br label %end.67
end.67:
  %t71 = load i64, ptr %slot1
  %t72 = load i64, ptr %slot46
  %t73 = call i64 @"k.Generator.start_block"(i64 %t71, i64 %t72)
  %t74 = load i64, ptr %slot1
  %t75 = load i64, ptr %slot2
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr { i64, i64 }, ptr %t76, i32 0, i32 0
  %t78 = load i64, ptr %t77
  %t79 = load i64, ptr %slot29
  %t80 = call i64 @kern_list_get(i64 %t79, i64 1)
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = getelementptr { i64, i64 }, ptr %t81, i32 0, i32 1
  %t83 = load i64, ptr %t82
  %t84 = call i64 @"k.Generator.case_field"(i64 %t74, i64 %t78, i64 %t83, i64 0)
  ret i64 %t84
}

define internal i64 @"k.Generator.statement"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot24 = alloca i64
  %slot28 = alloca i64
  %slot32 = alloca i64
  %slot36 = alloca i64
  %slot40 = alloca i64
  %slot54 = alloca i64
  %slot58 = alloca i64
  %slot62 = alloca i64
  %slot74 = alloca i64
  %slot78 = alloca i64
  %slot82 = alloca i64
  %slot93 = alloca i64
  %slot108 = alloca i64
  %slot119 = alloca i64
  %slot129 = alloca i64
  %slot184 = alloca i64
  %slot188 = alloca i64
  %slot192 = alloca i64
  %slot204 = alloca i64
  %slot208 = alloca i64
  %slot212 = alloca i64
  %slot216 = alloca i64
  %slot220 = alloca i64
  %slot230 = alloca i64
  %slot244 = alloca i64
  %slot283 = alloca i64
  %slot287 = alloca i64
  %slot291 = alloca i64
  %slot303 = alloca i64
  %slot307 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 1
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 21
  %t10 = load i64, ptr %t9
  store i64 %t6, ptr %t9
  %t11 = load i64, ptr %slot2
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64 }, ptr %t12, i32 0, i32 0
  %t14 = load i64, ptr %t13
  %t16 = inttoptr i64 %t14 to ptr
  %t17 = load i64, ptr %t16
  %t20 = icmp eq i64 %t17, 0
  br i1 %t20, label %case.18, label %next.19
case.18:
  %t21 = inttoptr i64 %t14 to ptr
  %t22 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  store i64 %t23, ptr %slot24
  %t25 = inttoptr i64 %t14 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 2
  %t27 = load i64, ptr %t26
  store i64 %t27, ptr %slot28
  %t29 = inttoptr i64 %t14 to ptr
  %t30 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t29, i32 0, i32 3
  %t31 = load i64, ptr %t30
  store i64 %t31, ptr %slot32
  %t33 = inttoptr i64 %t14 to ptr
  %t34 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t33, i32 0, i32 4
  %t35 = load i64, ptr %t34
  store i64 %t35, ptr %slot36
  %t37 = inttoptr i64 %t14 to ptr
  %t38 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t37, i32 0, i32 5
  %t39 = load i64, ptr %t38
  store i64 %t39, ptr %slot40
  %t41 = load i64, ptr %slot1
  %t42 = load i64, ptr %slot24
  %t43 = load i64, ptr %slot28
  %t44 = load i64, ptr %slot32
  %t45 = load i64, ptr %slot36
  %t46 = load i64, ptr %slot40
  %t47 = call i64 @"k.Generator.bind"(i64 %t41, i64 %t42, i64 %t43, i64 %t44, i64 %t45, i64 %t46)
  br label %matched.15
next.19:
  %t50 = icmp eq i64 %t17, 1
  br i1 %t50, label %case.48, label %next.49
case.48:
  %t51 = inttoptr i64 %t14 to ptr
  %t52 = getelementptr { i64, i64, i64, i64 }, ptr %t51, i32 0, i32 1
  %t53 = load i64, ptr %t52
  store i64 %t53, ptr %slot54
  %t55 = inttoptr i64 %t14 to ptr
  %t56 = getelementptr { i64, i64, i64, i64 }, ptr %t55, i32 0, i32 2
  %t57 = load i64, ptr %t56
  store i64 %t57, ptr %slot58
  %t59 = inttoptr i64 %t14 to ptr
  %t60 = getelementptr { i64, i64, i64, i64 }, ptr %t59, i32 0, i32 3
  %t61 = load i64, ptr %t60
  store i64 %t61, ptr %slot62
  %t63 = load i64, ptr %slot1
  %t64 = load i64, ptr %slot54
  %t65 = load i64, ptr %slot58
  %t66 = load i64, ptr %slot62
  %t67 = call i64 @"k.Generator.assign"(i64 %t63, i64 %t64, i64 %t65, i64 %t66)
  br label %matched.15
next.49:
  %t70 = icmp eq i64 %t17, 2
  br i1 %t70, label %case.68, label %next.69
case.68:
  %t71 = inttoptr i64 %t14 to ptr
  %t72 = getelementptr { i64, i64, i64 }, ptr %t71, i32 0, i32 1
  %t73 = load i64, ptr %t72
  store i64 %t73, ptr %slot74
  %t75 = inttoptr i64 %t14 to ptr
  %t76 = getelementptr { i64, i64, i64 }, ptr %t75, i32 0, i32 2
  %t77 = load i64, ptr %t76
  store i64 %t77, ptr %slot78
  %t79 = load i64, ptr %slot1
  %t80 = load i64, ptr %slot74
  %t81 = call i64 @"k.Generator.expression"(i64 %t79, i64 %t80)
  store i64 %t81, ptr %slot82
  %t83 = load i64, ptr %slot78
  %t85 = inttoptr i64 %t83 to ptr
  %t86 = load i64, ptr %t85
  %t89 = icmp eq i64 %t86, 1
  br i1 %t89, label %case.87, label %next.88
case.87:
  %t90 = inttoptr i64 %t83 to ptr
  %t91 = getelementptr { i64, i64 }, ptr %t90, i32 0, i32 1
  %t92 = load i64, ptr %t91
  store i64 %t92, ptr %slot93
  %t94 = load i64, ptr %slot1
  %t95 = load i64, ptr %slot82
  %t96 = load i64, ptr %slot93
  %t97 = call i64 @"k.Generator.unwrap_or"(i64 %t94, i64 %t95, i64 %t96)
  br label %matched.84
next.88:
  %t100 = icmp eq i64 %t86, 0
  br i1 %t100, label %case.98, label %next.99
case.98:
  br label %matched.84
next.99:
  %t101 = call i64 @kern_string_literal(ptr @.string.612, i64 15)
  call void @kern_panic(i64 %t101)
  unreachable
matched.84:
  br label %matched.15
next.69:
  %t104 = icmp eq i64 %t17, 3
  br i1 %t104, label %case.102, label %next.103
case.102:
  %t105 = inttoptr i64 %t14 to ptr
  %t106 = getelementptr { i64, i64 }, ptr %t105, i32 0, i32 1
  %t107 = load i64, ptr %t106
  store i64 %t107, ptr %slot108
  %t109 = load i64, ptr %slot108
  %t111 = inttoptr i64 %t109 to ptr
  %t112 = load i64, ptr %t111
  %t115 = icmp eq i64 %t112, 1
  br i1 %t115, label %case.113, label %next.114
case.113:
  %t116 = inttoptr i64 %t109 to ptr
  %t117 = getelementptr { i64, i64 }, ptr %t116, i32 0, i32 1
  %t118 = load i64, ptr %t117
  store i64 %t118, ptr %slot119
  %t120 = load i64, ptr %slot1
  %t121 = load i64, ptr %slot1
  %t122 = load i64, ptr %slot119
  %t123 = call i64 @"k.Generator.expression"(i64 %t121, i64 %t122)
  %t124 = load i64, ptr %slot1
  %t125 = inttoptr i64 %t124 to ptr
  %t126 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t125, i32 0, i32 19
  %t127 = load i64, ptr %t126
  %t128 = call i64 @"k.Generator.coerce"(i64 %t120, i64 %t123, i64 %t127)
  store i64 %t128, ptr %slot129
  %t130 = load i64, ptr %slot1
  %t131 = call i64 @kern_string_literal(ptr @.string.613, i64 6)
  %t132 = load i64, ptr %slot1
  %t133 = load i64, ptr %slot129
  %t134 = inttoptr i64 %t133 to ptr
  %t135 = getelementptr { i64, i64 }, ptr %t134, i32 0, i32 1
  %t136 = load i64, ptr %t135
  %t137 = call i64 @"k.Generator.result_type"(i64 %t132, i64 %t136)
  %t138 = call i64 @kern_string_concat(i64 %t131, i64 %t137)
  %t139 = call i64 @kern_string_literal(ptr @.string.614, i64 1)
  %t140 = call i64 @kern_string_concat(i64 %t138, i64 %t139)
  %t141 = load i64, ptr %slot129
  %t142 = inttoptr i64 %t141 to ptr
  %t143 = getelementptr { i64, i64 }, ptr %t142, i32 0, i32 0
  %t144 = load i64, ptr %t143
  %t145 = call i64 @kern_string_concat(i64 %t140, i64 %t144)
  %t146 = call i64 @"k.Generator.out"(i64 %t130, i64 %t145)
  br label %matched.110
next.114:
  %t149 = icmp eq i64 %t112, 0
  br i1 %t149, label %case.147, label %next.148
case.147:
  %t150 = load i64, ptr %slot1
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t151, i32 0, i32 19
  %t153 = load i64, ptr %t152
  %t154 = call i64 @kern_string_literal(ptr @.string.615, i64 4)
  %t155 = call i64 @kern_string_compare(i64 %t153, i64 %t154)
  %t156 = icmp ne i64 %t155, 0
  %t157 = zext i1 %t156 to i64
  %t158 = icmp ne i64 %t157, 0
  br i1 %t158, label %then.159, label %else.160
then.159:
  %t162 = load i64, ptr %slot1
  %t163 = call i64 @kern_string_literal(ptr @.string.616, i64 15)
  %t164 = load i64, ptr %slot1
  %t165 = inttoptr i64 %t164 to ptr
  %t166 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t165, i32 0, i32 19
  %t167 = load i64, ptr %t166
  %t168 = call i64 @kern_string_concat(i64 %t163, i64 %t167)
  %t169 = call i64 @"k.Generator.fail"(i64 %t162, i64 %t168)
  br label %end.161
else.160:
  br label %end.161
end.161:
  %t170 = load i64, ptr %slot1
  %t171 = call i64 @kern_string_literal(ptr @.string.617, i64 11)
  %t172 = call i64 @"k.Generator.out"(i64 %t170, i64 %t171)
  br label %matched.110
next.148:
  %t173 = call i64 @kern_string_literal(ptr @.string.618, i64 15)
  call void @kern_panic(i64 %t173)
  unreachable
matched.110:
  %t174 = load i64, ptr %slot1
  %t175 = inttoptr i64 %t174 to ptr
  %t176 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t175, i32 0, i32 20
  %t177 = load i64, ptr %t176
  store i64 1, ptr %t176
  br label %matched.15
next.103:
  %t180 = icmp eq i64 %t17, 4
  br i1 %t180, label %case.178, label %next.179
case.178:
  %t181 = inttoptr i64 %t14 to ptr
  %t182 = getelementptr { i64, i64, i64, i64 }, ptr %t181, i32 0, i32 1
  %t183 = load i64, ptr %t182
  store i64 %t183, ptr %slot184
  %t185 = inttoptr i64 %t14 to ptr
  %t186 = getelementptr { i64, i64, i64, i64 }, ptr %t185, i32 0, i32 2
  %t187 = load i64, ptr %t186
  store i64 %t187, ptr %slot188
  %t189 = inttoptr i64 %t14 to ptr
  %t190 = getelementptr { i64, i64, i64, i64 }, ptr %t189, i32 0, i32 3
  %t191 = load i64, ptr %t190
  store i64 %t191, ptr %slot192
  %t193 = load i64, ptr %slot1
  %t194 = load i64, ptr %slot184
  %t195 = load i64, ptr %slot188
  %t196 = load i64, ptr %slot192
  %t197 = call i64 @"k.Generator.if_statement"(i64 %t193, i64 %t194, i64 %t195, i64 %t196)
  br label %matched.15
next.179:
  %t200 = icmp eq i64 %t17, 5
  br i1 %t200, label %case.198, label %next.199
case.198:
  %t201 = inttoptr i64 %t14 to ptr
  %t202 = getelementptr { i64, i64, i64 }, ptr %t201, i32 0, i32 1
  %t203 = load i64, ptr %t202
  store i64 %t203, ptr %slot204
  %t205 = inttoptr i64 %t14 to ptr
  %t206 = getelementptr { i64, i64, i64 }, ptr %t205, i32 0, i32 2
  %t207 = load i64, ptr %t206
  store i64 %t207, ptr %slot208
  %t209 = load i64, ptr %slot1
  %t210 = call i64 @kern_string_literal(ptr @.string.619, i64 5)
  %t211 = call i64 @"k.Generator.label"(i64 %t209, i64 %t210)
  store i64 %t211, ptr %slot212
  %t213 = load i64, ptr %slot1
  %t214 = call i64 @kern_string_literal(ptr @.string.620, i64 4)
  %t215 = call i64 @"k.Generator.label"(i64 %t213, i64 %t214)
  store i64 %t215, ptr %slot216
  %t217 = load i64, ptr %slot1
  %t218 = call i64 @kern_string_literal(ptr @.string.621, i64 4)
  %t219 = call i64 @"k.Generator.label"(i64 %t217, i64 %t218)
  store i64 %t219, ptr %slot220
  %t221 = load i64, ptr %slot1
  %t222 = load i64, ptr %slot212
  %t223 = call i64 @"k.Generator.branch"(i64 %t221, i64 %t222)
  %t224 = load i64, ptr %slot1
  %t225 = load i64, ptr %slot212
  %t226 = call i64 @"k.Generator.start_block"(i64 %t224, i64 %t225)
  %t227 = load i64, ptr %slot1
  %t228 = load i64, ptr %slot204
  %t229 = call i64 @"k.Generator.expression"(i64 %t227, i64 %t228)
  store i64 %t229, ptr %slot230
  %t231 = load i64, ptr %slot1
  %t232 = call i64 @kern_string_literal(ptr @.string.622, i64 4)
  %t233 = load i64, ptr %slot230
  %t234 = inttoptr i64 %t233 to ptr
  %t235 = getelementptr { i64, i64 }, ptr %t234, i32 0, i32 1
  %t236 = load i64, ptr %t235
  %t237 = call i64 @"k.Generator.check"(i64 %t231, i64 %t232, i64 %t236)
  %t238 = load i64, ptr %slot1
  %t239 = load i64, ptr %slot230
  %t240 = inttoptr i64 %t239 to ptr
  %t241 = getelementptr { i64, i64 }, ptr %t240, i32 0, i32 0
  %t242 = load i64, ptr %t241
  %t243 = call i64 @"k.Generator.truth"(i64 %t238, i64 %t242)
  store i64 %t243, ptr %slot244
  %t245 = load i64, ptr %slot1
  %t246 = load i64, ptr %slot244
  %t247 = load i64, ptr %slot216
  %t248 = load i64, ptr %slot220
  %t249 = call i64 @"k.Generator.conditional"(i64 %t245, i64 %t246, i64 %t247, i64 %t248)
  %t250 = load i64, ptr %slot1
  %t251 = load i64, ptr %slot216
  %t252 = call i64 @"k.Generator.start_block"(i64 %t250, i64 %t251)
  %t253 = load i64, ptr %slot1
  %t254 = inttoptr i64 %t253 to ptr
  %t255 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t254, i32 0, i32 16
  %t256 = load i64, ptr %t255
  %t257 = load i64, ptr %slot212
  %t258 = load i64, ptr %slot220
  %t259 = call i64 @kern_allocate(i64 16)
  %t260 = inttoptr i64 %t259 to ptr
  %t261 = getelementptr { i64, i64 }, ptr %t260, i32 0, i32 0
  store i64 %t257, ptr %t261
  %t262 = getelementptr { i64, i64 }, ptr %t260, i32 0, i32 1
  store i64 %t258, ptr %t262
  call void @kern_list_append(i64 %t256, i64 %t259)
  %t263 = load i64, ptr %slot1
  %t264 = load i64, ptr %slot208
  %t265 = call i64 @"k.Generator.block"(i64 %t263, i64 %t264)
  %t266 = load i64, ptr %slot1
  %t267 = inttoptr i64 %t266 to ptr
  %t268 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t267, i32 0, i32 16
  %t269 = load i64, ptr %t268
  %t270 = call i64 @kern_list_pop(i64 %t269)
  %t271 = load i64, ptr %slot1
  %t272 = load i64, ptr %slot212
  %t273 = call i64 @"k.Generator.branch"(i64 %t271, i64 %t272)
  %t274 = load i64, ptr %slot1
  %t275 = load i64, ptr %slot220
  %t276 = call i64 @"k.Generator.start_block"(i64 %t274, i64 %t275)
  br label %matched.15
next.199:
  %t279 = icmp eq i64 %t17, 6
  br i1 %t279, label %case.277, label %next.278
case.277:
  %t280 = inttoptr i64 %t14 to ptr
  %t281 = getelementptr { i64, i64, i64, i64 }, ptr %t280, i32 0, i32 1
  %t282 = load i64, ptr %t281
  store i64 %t282, ptr %slot283
  %t284 = inttoptr i64 %t14 to ptr
  %t285 = getelementptr { i64, i64, i64, i64 }, ptr %t284, i32 0, i32 2
  %t286 = load i64, ptr %t285
  store i64 %t286, ptr %slot287
  %t288 = inttoptr i64 %t14 to ptr
  %t289 = getelementptr { i64, i64, i64, i64 }, ptr %t288, i32 0, i32 3
  %t290 = load i64, ptr %t289
  store i64 %t290, ptr %slot291
  %t292 = load i64, ptr %slot1
  %t293 = load i64, ptr %slot283
  %t294 = load i64, ptr %slot287
  %t295 = load i64, ptr %slot291
  %t296 = call i64 @"k.Generator.for_loop"(i64 %t292, i64 %t293, i64 %t294, i64 %t295)
  br label %matched.15
next.278:
  %t299 = icmp eq i64 %t17, 7
  br i1 %t299, label %case.297, label %next.298
case.297:
  %t300 = inttoptr i64 %t14 to ptr
  %t301 = getelementptr { i64, i64, i64 }, ptr %t300, i32 0, i32 1
  %t302 = load i64, ptr %t301
  store i64 %t302, ptr %slot303
  %t304 = inttoptr i64 %t14 to ptr
  %t305 = getelementptr { i64, i64, i64 }, ptr %t304, i32 0, i32 2
  %t306 = load i64, ptr %t305
  store i64 %t306, ptr %slot307
  %t308 = load i64, ptr %slot1
  %t309 = load i64, ptr %slot303
  %t310 = load i64, ptr %slot307
  %t311 = call i64 @"k.Generator.match_statement"(i64 %t308, i64 %t309, i64 %t310)
  br label %matched.15
next.298:
  %t314 = icmp eq i64 %t17, 8
  br i1 %t314, label %case.312, label %next.313
case.312:
  %t315 = load i64, ptr %slot1
  %t316 = inttoptr i64 %t315 to ptr
  %t317 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t316, i32 0, i32 16
  %t318 = load i64, ptr %t317
  %t319 = call i64 @kern_list_length(i64 %t318)
  %t320 = icmp eq i64 %t319, 0
  %t321 = zext i1 %t320 to i64
  %t322 = icmp ne i64 %t321, 0
  br i1 %t322, label %then.323, label %else.324
then.323:
  %t326 = load i64, ptr %slot1
  %t327 = call i64 @kern_string_literal(ptr @.string.623, i64 20)
  %t328 = call i64 @"k.Generator.fail"(i64 %t326, i64 %t327)
  br label %end.325
else.324:
  br label %end.325
end.325:
  %t329 = load i64, ptr %slot1
  %t330 = load i64, ptr %slot1
  %t331 = inttoptr i64 %t330 to ptr
  %t332 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t331, i32 0, i32 16
  %t333 = load i64, ptr %t332
  %t334 = load i64, ptr %slot1
  %t335 = inttoptr i64 %t334 to ptr
  %t336 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t335, i32 0, i32 16
  %t337 = load i64, ptr %t336
  %t338 = call i64 @kern_list_length(i64 %t337)
  %t339 = sub i64 %t338, 1
  %t340 = call i64 @kern_list_get(i64 %t333, i64 %t339)
  %t341 = inttoptr i64 %t340 to ptr
  %t342 = getelementptr { i64, i64 }, ptr %t341, i32 0, i32 1
  %t343 = load i64, ptr %t342
  %t344 = call i64 @"k.Generator.branch"(i64 %t329, i64 %t343)
  br label %matched.15
next.313:
  %t347 = icmp eq i64 %t17, 9
  br i1 %t347, label %case.345, label %next.346
case.345:
  %t348 = load i64, ptr %slot1
  %t349 = inttoptr i64 %t348 to ptr
  %t350 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t349, i32 0, i32 16
  %t351 = load i64, ptr %t350
  %t352 = call i64 @kern_list_length(i64 %t351)
  %t353 = icmp eq i64 %t352, 0
  %t354 = zext i1 %t353 to i64
  %t355 = icmp ne i64 %t354, 0
  br i1 %t355, label %then.356, label %else.357
then.356:
  %t359 = load i64, ptr %slot1
  %t360 = call i64 @kern_string_literal(ptr @.string.624, i64 23)
  %t361 = call i64 @"k.Generator.fail"(i64 %t359, i64 %t360)
  br label %end.358
else.357:
  br label %end.358
end.358:
  %t362 = load i64, ptr %slot1
  %t363 = load i64, ptr %slot1
  %t364 = inttoptr i64 %t363 to ptr
  %t365 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t364, i32 0, i32 16
  %t366 = load i64, ptr %t365
  %t367 = load i64, ptr %slot1
  %t368 = inttoptr i64 %t367 to ptr
  %t369 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t368, i32 0, i32 16
  %t370 = load i64, ptr %t369
  %t371 = call i64 @kern_list_length(i64 %t370)
  %t372 = sub i64 %t371, 1
  %t373 = call i64 @kern_list_get(i64 %t366, i64 %t372)
  %t374 = inttoptr i64 %t373 to ptr
  %t375 = getelementptr { i64, i64 }, ptr %t374, i32 0, i32 0
  %t376 = load i64, ptr %t375
  %t377 = call i64 @"k.Generator.branch"(i64 %t362, i64 %t376)
  br label %matched.15
next.346:
  %t380 = icmp eq i64 %t17, 10
  br i1 %t380, label %case.378, label %next.379
case.378:
  br label %matched.15
next.379:
  %t381 = call i64 @kern_string_literal(ptr @.string.625, i64 15)
  call void @kern_panic(i64 %t381)
  unreachable
matched.15:
  ret i64 0
}

define internal i64 @"k.Generator.bind"(i64 %p0, i64 %p1, i64 %p2, i64 %p3, i64 %p4, i64 %p5) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot10 = alloca i64
  %slot21 = alloca i64
  %slot30 = alloca i64
  %slot41 = alloca i64
  %slot55 = alloca i64
  %slot56 = alloca i64
  %slot57 = alloca i64
  %slot87 = alloca i64
  %slot110 = alloca i64
  %slot146 = alloca i64
  %slot177 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  store i64 %p5, ptr %slot6
  %t7 = load i64, ptr %slot1
  %t8 = load i64, ptr %slot5
  %t9 = call i64 @"k.Generator.expression"(i64 %t7, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot6
  %t13 = inttoptr i64 %t11 to ptr
  %t14 = load i64, ptr %t13
  %t17 = icmp eq i64 %t14, 1
  br i1 %t17, label %case.15, label %next.16
case.15:
  %t18 = inttoptr i64 %t11 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  store i64 %t20, ptr %slot21
  %t22 = load i64, ptr %slot1
  %t23 = load i64, ptr %slot10
  %t24 = load i64, ptr %slot21
  %t25 = call i64 @"k.Generator.unwrap_or"(i64 %t22, i64 %t23, i64 %t24)
  store i64 %t25, ptr %slot10
  br label %matched.12
next.16:
  %t28 = icmp eq i64 %t14, 0
  br i1 %t28, label %case.26, label %next.27
case.26:
  br label %matched.12
next.27:
  %t29 = call i64 @kern_string_literal(ptr @.string.626, i64 15)
  call void @kern_panic(i64 %t29)
  unreachable
matched.12:
  store i64 0, ptr %slot30
  %t31 = load i64, ptr %slot4
  %t33 = inttoptr i64 %t31 to ptr
  %t34 = load i64, ptr %t33
  %t37 = icmp eq i64 %t34, 1
  br i1 %t37, label %case.35, label %next.36
case.35:
  %t38 = inttoptr i64 %t31 to ptr
  %t39 = getelementptr { i64, i64 }, ptr %t38, i32 0, i32 1
  %t40 = load i64, ptr %t39
  store i64 %t40, ptr %slot41
  %t42 = load i64, ptr %slot1
  %t43 = load i64, ptr %slot10
  %t44 = load i64, ptr %slot1
  %t45 = load i64, ptr %slot41
  %t46 = call i64 @"k.Generator.resolve"(i64 %t44, i64 %t45)
  %t47 = call i64 @"k.Generator.coerce"(i64 %t42, i64 %t43, i64 %t46)
  store i64 %t47, ptr %slot10
  store i64 1, ptr %slot30
  br label %matched.32
next.36:
  %t50 = icmp eq i64 %t34, 0
  br i1 %t50, label %case.48, label %next.49
case.48:
  br label %matched.32
next.49:
  %t51 = call i64 @kern_string_literal(ptr @.string.627, i64 15)
  call void @kern_panic(i64 %t51)
  unreachable
matched.32:
  %t52 = load i64, ptr %slot1
  %t53 = load i64, ptr %slot2
  %t54 = call i64 @"k.Generator.lookup"(i64 %t52, i64 %t53)
  store i64 %t54, ptr %slot55
  %t58 = load i64, ptr %slot55
  %t59 = inttoptr i64 %t58 to ptr
  %t60 = load i64, ptr %t59
  store i64 %t60, ptr %slot57
  %t61 = icmp ne i64 %t60, 0
  br i1 %t61, label %right.62, label %logic.63
right.62:
  %t64 = load i64, ptr %slot3
  %t65 = xor i64 %t64, 1
  store i64 %t65, ptr %slot57
  br label %logic.63
logic.63:
  %t66 = load i64, ptr %slot57
  store i64 %t66, ptr %slot56
  %t67 = icmp ne i64 %t66, 0
  br i1 %t67, label %right.68, label %logic.69
right.68:
  %t70 = load i64, ptr %slot30
  %t71 = xor i64 %t70, 1
  store i64 %t71, ptr %slot56
  br label %logic.69
logic.69:
  %t72 = load i64, ptr %slot56
  %t73 = icmp ne i64 %t72, 0
  br i1 %t73, label %then.74, label %else.75
then.74:
  %t77 = load i64, ptr %slot55
  %t79 = inttoptr i64 %t77 to ptr
  %t80 = load i64, ptr %t79
  %t83 = icmp eq i64 %t80, 1
  br i1 %t83, label %case.81, label %next.82
case.81:
  %t84 = inttoptr i64 %t77 to ptr
  %t85 = getelementptr { i64, i64 }, ptr %t84, i32 0, i32 1
  %t86 = load i64, ptr %t85
  store i64 %t86, ptr %slot87
  %t88 = load i64, ptr %slot87
  %t89 = inttoptr i64 %t88 to ptr
  %t90 = getelementptr { i64, i64, i64 }, ptr %t89, i32 0, i32 2
  %t91 = load i64, ptr %t90
  %t92 = xor i64 %t91, 1
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %then.94, label %else.95
then.94:
  %t97 = load i64, ptr %slot1
  %t98 = load i64, ptr %slot2
  %t99 = call i64 @kern_string_literal(ptr @.string.628, i64 15)
  %t100 = call i64 @kern_string_concat(i64 %t98, i64 %t99)
  %t101 = call i64 @"k.Generator.fail"(i64 %t97, i64 %t100)
  br label %end.96
else.95:
  br label %end.96
end.96:
  %t102 = load i64, ptr %slot1
  %t103 = load i64, ptr %slot10
  %t104 = load i64, ptr %slot87
  %t105 = inttoptr i64 %t104 to ptr
  %t106 = getelementptr { i64, i64, i64 }, ptr %t105, i32 0, i32 0
  %t107 = load i64, ptr %t106
  %t108 = load i64, ptr %slot2
  %t109 = call i64 @"k.Generator.coerce_local"(i64 %t102, i64 %t103, i64 %t107, i64 %t108)
  store i64 %t109, ptr %slot110
  %t111 = load i64, ptr %slot1
  %t112 = load i64, ptr %slot87
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr { i64, i64, i64 }, ptr %t113, i32 0, i32 0
  %t115 = load i64, ptr %t114
  %t116 = load i64, ptr %slot110
  %t117 = inttoptr i64 %t116 to ptr
  %t118 = getelementptr { i64, i64 }, ptr %t117, i32 0, i32 0
  %t119 = load i64, ptr %t118
  %t120 = load i64, ptr %slot87
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr { i64, i64, i64 }, ptr %t121, i32 0, i32 1
  %t123 = load i64, ptr %t122
  %t124 = call i64 @"k.Generator.store"(i64 %t111, i64 %t115, i64 %t119, i64 %t123)
  br label %matched.78
next.82:
  %t127 = icmp eq i64 %t80, 0
  br i1 %t127, label %case.125, label %next.126
case.125:
  br label %matched.78
next.126:
  %t128 = call i64 @kern_string_literal(ptr @.string.629, i64 15)
  call void @kern_panic(i64 %t128)
  unreachable
matched.78:
  ret i64 0
else.75:
  br label %end.76
end.76:
  %t129 = load i64, ptr %slot10
  %t130 = inttoptr i64 %t129 to ptr
  %t131 = getelementptr { i64, i64 }, ptr %t130, i32 0, i32 1
  %t132 = load i64, ptr %t131
  %t133 = call i64 @kern_string_literal(ptr @.string.630, i64 4)
  %t134 = call i64 @kern_string_compare(i64 %t132, i64 %t133)
  %t135 = icmp eq i64 %t134, 0
  %t136 = zext i1 %t135 to i64
  %t137 = icmp ne i64 %t136, 0
  br i1 %t137, label %then.138, label %else.139
then.138:
  %t141 = load i64, ptr %slot1
  %t142 = load i64, ptr %slot2
  %t143 = call i64 @kern_string_literal(ptr @.string.631, i64 20)
  %t144 = call i64 @kern_string_concat(i64 %t142, i64 %t143)
  %t145 = call i64 @"k.Generator.fail"(i64 %t141, i64 %t144)
  br label %end.140
else.139:
  br label %end.140
end.140:
  %t147 = load i64, ptr %slot3
  store i64 %t147, ptr %slot146
  %t148 = icmp ne i64 %t147, 0
  br i1 %t148, label %right.149, label %logic.150
right.149:
  %t151 = load i64, ptr %slot1
  %t152 = inttoptr i64 %t151 to ptr
  %t153 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t152, i32 0, i32 23
  %t154 = load i64, ptr %t153
  %t155 = load i64, ptr %slot2
  %t156 = call i64 @kern_map_contains(i64 %t154, i64 %t155)
  store i64 %t156, ptr %slot146
  br label %logic.150
logic.150:
  %t157 = load i64, ptr %slot146
  %t158 = icmp ne i64 %t157, 0
  br i1 %t158, label %then.159, label %else.160
then.159:
  %t162 = load i64, ptr %slot1
  %t163 = load i64, ptr %slot10
  %t164 = load i64, ptr %slot1
  %t165 = load i64, ptr %slot10
  %t166 = inttoptr i64 %t165 to ptr
  %t167 = getelementptr { i64, i64 }, ptr %t166, i32 0, i32 1
  %t168 = load i64, ptr %t167
  %t169 = call i64 @"k.Generator.tracked_type"(i64 %t164, i64 %t168)
  %t170 = call i64 @"k.Generator.promote"(i64 %t162, i64 %t163, i64 %t169)
  store i64 %t170, ptr %slot10
  br label %end.161
else.160:
  br label %end.161
end.161:
  %t171 = load i64, ptr %slot1
  %t172 = load i64, ptr %slot10
  %t173 = inttoptr i64 %t172 to ptr
  %t174 = getelementptr { i64, i64 }, ptr %t173, i32 0, i32 1
  %t175 = load i64, ptr %t174
  %t176 = call i64 @"k.Generator.slot"(i64 %t171, i64 %t175)
  store i64 %t176, ptr %slot177
  %t178 = load i64, ptr %slot1
  %t179 = load i64, ptr %slot10
  %t180 = inttoptr i64 %t179 to ptr
  %t181 = getelementptr { i64, i64 }, ptr %t180, i32 0, i32 1
  %t182 = load i64, ptr %t181
  %t183 = load i64, ptr %slot10
  %t184 = inttoptr i64 %t183 to ptr
  %t185 = getelementptr { i64, i64 }, ptr %t184, i32 0, i32 0
  %t186 = load i64, ptr %t185
  %t187 = load i64, ptr %slot177
  %t188 = call i64 @"k.Generator.store"(i64 %t178, i64 %t182, i64 %t186, i64 %t187)
  %t189 = load i64, ptr %slot1
  %t190 = load i64, ptr %slot2
  %t191 = load i64, ptr %slot10
  %t192 = inttoptr i64 %t191 to ptr
  %t193 = getelementptr { i64, i64 }, ptr %t192, i32 0, i32 1
  %t194 = load i64, ptr %t193
  %t195 = load i64, ptr %slot177
  %t196 = load i64, ptr %slot3
  %t197 = call i64 @kern_allocate(i64 24)
  %t198 = inttoptr i64 %t197 to ptr
  %t199 = getelementptr { i64, i64, i64 }, ptr %t198, i32 0, i32 0
  store i64 %t194, ptr %t199
  %t200 = getelementptr { i64, i64, i64 }, ptr %t198, i32 0, i32 1
  store i64 %t195, ptr %t200
  %t201 = getelementptr { i64, i64, i64 }, ptr %t198, i32 0, i32 2
  store i64 %t196, ptr %t201
  %t202 = call i64 @"k.Generator.declare"(i64 %t189, i64 %t190, i64 %t197)
  ret i64 0
}

define internal i64 @"k.Generator.combine"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_literal(ptr @.string.632, i64 1)
  %t7 = call i64 @kern_string_compare(i64 %t5, i64 %t6)
  %t8 = icmp eq i64 %t7, 0
  %t9 = zext i1 %t8 to i64
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot4
  ret i64 %t14
else.12:
  br label %end.13
end.13:
  %t15 = load i64, ptr %slot1
  %t16 = load i64, ptr %slot2
  %t17 = call i64 @kern_string_slice(i64 %t16, i64 0, i64 1)
  %t18 = load i64, ptr %slot3
  %t19 = load i64, ptr %slot4
  %t20 = call i64 @"k.Generator.arithmetic"(i64 %t15, i64 %t17, i64 %t18, i64 %t19)
  ret i64 %t20
}

define internal i64 @"k.Generator.address_of"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot24 = alloca i64
  %slot41 = alloca i64
  %slot60 = alloca i64
  %slot64 = alloca i64
  %slot68 = alloca i64
  %slot79 = alloca i64
  %slot87 = alloca i64
  %slot101 = alloca i64
  %slot117 = alloca i64
  %slot125 = alloca i64
  %slot141 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 1
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 21
  %t10 = load i64, ptr %t9
  store i64 %t6, ptr %t9
  %t11 = load i64, ptr %slot2
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64 }, ptr %t12, i32 0, i32 0
  %t14 = load i64, ptr %t13
  %t16 = inttoptr i64 %t14 to ptr
  %t17 = load i64, ptr %t16
  %t20 = icmp eq i64 %t17, 4
  br i1 %t20, label %case.18, label %next.19
case.18:
  %t21 = inttoptr i64 %t14 to ptr
  %t22 = getelementptr { i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  store i64 %t23, ptr %slot24
  %t25 = load i64, ptr %slot1
  %t26 = load i64, ptr %slot24
  %t27 = call i64 @"k.Generator.lookup"(i64 %t25, i64 %t26)
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = load i64, ptr %t28
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %present.32, label %missing.31
missing.31:
  %t33 = load i64, ptr %slot1
  %t34 = call i64 @kern_string_literal(ptr @.string.633, i64 13)
  %t35 = load i64, ptr %slot24
  %t36 = call i64 @kern_string_concat(i64 %t34, i64 %t35)
  %t37 = call i64 @"k.Generator.no_address"(i64 %t33, i64 %t36)
  ret i64 %t37
present.32:
  %t38 = inttoptr i64 %t27 to ptr
  %t39 = getelementptr { i64, i64 }, ptr %t38, i32 0, i32 1
  %t40 = load i64, ptr %t39
  store i64 %t40, ptr %slot41
  %t42 = load i64, ptr %slot41
  %t43 = inttoptr i64 %t42 to ptr
  %t44 = getelementptr { i64, i64, i64 }, ptr %t43, i32 0, i32 1
  %t45 = load i64, ptr %t44
  %t46 = load i64, ptr %slot41
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr { i64, i64, i64 }, ptr %t47, i32 0, i32 0
  %t49 = load i64, ptr %t48
  %t50 = call i64 @kern_allocate(i64 16)
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr { i64, i64 }, ptr %t51, i32 0, i32 0
  store i64 %t45, ptr %t52
  %t53 = getelementptr { i64, i64 }, ptr %t51, i32 0, i32 1
  store i64 %t49, ptr %t53
  ret i64 %t50
next.19:
  %t56 = icmp eq i64 %t17, 5
  br i1 %t56, label %case.54, label %next.55
case.54:
  %t57 = inttoptr i64 %t14 to ptr
  %t58 = getelementptr { i64, i64, i64 }, ptr %t57, i32 0, i32 1
  %t59 = load i64, ptr %t58
  store i64 %t59, ptr %slot60
  %t61 = inttoptr i64 %t14 to ptr
  %t62 = getelementptr { i64, i64, i64 }, ptr %t61, i32 0, i32 2
  %t63 = load i64, ptr %t62
  store i64 %t63, ptr %slot64
  %t65 = load i64, ptr %slot1
  %t66 = load i64, ptr %slot60
  %t67 = call i64 @"k.Generator.static_type"(i64 %t65, i64 %t66)
  store i64 %t67, ptr %slot68
  %t69 = load i64, ptr %slot1
  %t70 = load i64, ptr %slot68
  %t71 = call i64 @"k.Generator.is_value"(i64 %t69, i64 %t70)
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %then.73, label %else.74
then.73:
  %t76 = load i64, ptr %slot1
  %t77 = load i64, ptr %slot60
  %t78 = call i64 @"k.Generator.address_of"(i64 %t76, i64 %t77)
  store i64 %t78, ptr %slot79
  %t80 = load i64, ptr %slot1
  %t81 = load i64, ptr %slot79
  %t82 = inttoptr i64 %t81 to ptr
  %t83 = getelementptr { i64, i64 }, ptr %t82, i32 0, i32 1
  %t84 = load i64, ptr %t83
  %t85 = load i64, ptr %slot64
  %t86 = call i64 @"k.Generator.field_index"(i64 %t80, i64 %t84, i64 %t85)
  store i64 %t86, ptr %slot87
  %t88 = load i64, ptr %slot1
  %t89 = load i64, ptr %slot1
  %t90 = load i64, ptr %slot79
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr { i64, i64 }, ptr %t91, i32 0, i32 1
  %t93 = load i64, ptr %t92
  %t94 = call i64 @"k.Generator.llvm_type"(i64 %t89, i64 %t93)
  %t95 = load i64, ptr %slot79
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = getelementptr { i64, i64 }, ptr %t96, i32 0, i32 0
  %t98 = load i64, ptr %t97
  %t99 = load i64, ptr %slot87
  %t100 = call i64 @"k.Generator.member_address"(i64 %t88, i64 %t94, i64 %t98, i64 %t99)
  store i64 %t100, ptr %slot101
  %t102 = load i64, ptr %slot101
  %t103 = load i64, ptr %slot1
  %t104 = load i64, ptr %slot79
  %t105 = inttoptr i64 %t104 to ptr
  %t106 = getelementptr { i64, i64 }, ptr %t105, i32 0, i32 1
  %t107 = load i64, ptr %t106
  %t108 = load i64, ptr %slot64
  %t109 = call i64 @"k.Generator.field_type"(i64 %t103, i64 %t107, i64 %t108)
  %t110 = call i64 @kern_allocate(i64 16)
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr { i64, i64 }, ptr %t111, i32 0, i32 0
  store i64 %t102, ptr %t112
  %t113 = getelementptr { i64, i64 }, ptr %t111, i32 0, i32 1
  store i64 %t109, ptr %t113
  ret i64 %t110
else.74:
  br label %end.75
end.75:
  %t114 = load i64, ptr %slot1
  %t115 = load i64, ptr %slot60
  %t116 = call i64 @"k.Generator.expression"(i64 %t114, i64 %t115)
  store i64 %t116, ptr %slot117
  %t118 = load i64, ptr %slot1
  %t119 = load i64, ptr %slot117
  %t120 = inttoptr i64 %t119 to ptr
  %t121 = getelementptr { i64, i64 }, ptr %t120, i32 0, i32 1
  %t122 = load i64, ptr %t121
  %t123 = load i64, ptr %slot64
  %t124 = call i64 @"k.Generator.field_index"(i64 %t118, i64 %t122, i64 %t123)
  store i64 %t124, ptr %slot125
  %t126 = load i64, ptr %slot1
  %t127 = load i64, ptr %slot1
  %t128 = load i64, ptr %slot117
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = getelementptr { i64, i64 }, ptr %t129, i32 0, i32 1
  %t131 = load i64, ptr %t130
  %t132 = call i64 @"k.Generator.heap_layout"(i64 %t127, i64 %t131)
  %t133 = load i64, ptr %slot1
  %t134 = load i64, ptr %slot117
  %t135 = inttoptr i64 %t134 to ptr
  %t136 = getelementptr { i64, i64 }, ptr %t135, i32 0, i32 0
  %t137 = load i64, ptr %t136
  %t138 = call i64 @"k.Generator.pointer"(i64 %t133, i64 %t137)
  %t139 = load i64, ptr %slot125
  %t140 = call i64 @"k.Generator.member_address"(i64 %t126, i64 %t132, i64 %t138, i64 %t139)
  store i64 %t140, ptr %slot141
  %t142 = load i64, ptr %slot141
  %t143 = load i64, ptr %slot1
  %t144 = load i64, ptr %slot117
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = getelementptr { i64, i64 }, ptr %t145, i32 0, i32 1
  %t147 = load i64, ptr %t146
  %t148 = load i64, ptr %slot64
  %t149 = call i64 @"k.Generator.field_type"(i64 %t143, i64 %t147, i64 %t148)
  %t150 = call i64 @kern_allocate(i64 16)
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr { i64, i64 }, ptr %t151, i32 0, i32 0
  store i64 %t142, ptr %t152
  %t153 = getelementptr { i64, i64 }, ptr %t151, i32 0, i32 1
  store i64 %t149, ptr %t153
  ret i64 %t150
next.55:
  br i1 true, label %case.154, label %next.155
case.154:
  %t156 = load i64, ptr %slot1
  %t157 = call i64 @kern_string_literal(ptr @.string.634, i64 30)
  %t158 = call i64 @"k.Generator.no_address"(i64 %t156, i64 %t157)
  ret i64 %t158
next.155:
  %t159 = call i64 @kern_string_literal(ptr @.string.635, i64 15)
  call void @kern_panic(i64 %t159)
  unreachable
matched.15:
  unreachable
}

define internal i64 @"k.Generator.no_address"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.Generator.fail"(i64 %t3, i64 %t4)
  %t6 = call i64 @kern_string_literal(ptr @.string.636, i64 0)
  %t7 = call i64 @kern_string_literal(ptr @.string.637, i64 0)
  %t8 = call i64 @kern_allocate(i64 16)
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64 }, ptr %t9, i32 0, i32 0
  store i64 %t6, ptr %t10
  %t11 = getelementptr { i64, i64 }, ptr %t9, i32 0, i32 1
  store i64 %t7, ptr %t11
  ret i64 %t8
}

define internal i64 @"k.Generator.static_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot16 = alloca i64
  %slot20 = alloca i64
  %slot31 = alloca i64
  %slot65 = alloca i64
  %slot69 = alloca i64
  %slot73 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  %t8 = inttoptr i64 %t6 to ptr
  %t9 = load i64, ptr %t8
  %t12 = icmp eq i64 %t9, 4
  br i1 %t12, label %case.10, label %next.11
case.10:
  %t13 = inttoptr i64 %t6 to ptr
  %t14 = getelementptr { i64, i64 }, ptr %t13, i32 0, i32 1
  %t15 = load i64, ptr %t14
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot1
  %t18 = load i64, ptr %slot16
  %t19 = call i64 @"k.Generator.lookup"(i64 %t17, i64 %t18)
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot20
  %t23 = inttoptr i64 %t21 to ptr
  %t24 = load i64, ptr %t23
  %t27 = icmp eq i64 %t24, 1
  br i1 %t27, label %case.25, label %next.26
case.25:
  %t28 = inttoptr i64 %t21 to ptr
  %t29 = getelementptr { i64, i64 }, ptr %t28, i32 0, i32 1
  %t30 = load i64, ptr %t29
  store i64 %t30, ptr %slot31
  %t32 = load i64, ptr %slot31
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64, i64 }, ptr %t33, i32 0, i32 0
  %t35 = load i64, ptr %t34
  ret i64 %t35
next.26:
  %t38 = icmp eq i64 %t24, 0
  br i1 %t38, label %case.36, label %next.37
case.36:
  br label %matched.22
next.37:
  %t39 = call i64 @kern_string_literal(ptr @.string.638, i64 15)
  call void @kern_panic(i64 %t39)
  unreachable
matched.22:
  %t40 = load i64, ptr %slot1
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t41, i32 0, i32 5
  %t43 = load i64, ptr %t42
  %t44 = load i64, ptr %slot16
  %t45 = call i64 @kern_map_contains(i64 %t43, i64 %t44)
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %then.47, label %else.48
then.47:
  %t50 = load i64, ptr %slot1
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t51, i32 0, i32 5
  %t53 = load i64, ptr %t52
  %t54 = load i64, ptr %slot16
  %t55 = call i64 @kern_map_get(i64 %t53, i64 %t54)
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = getelementptr { i64, i64 }, ptr %t56, i32 0, i32 0
  %t58 = load i64, ptr %t57
  ret i64 %t58
else.48:
  br label %end.49
end.49:
  br label %matched.7
next.11:
  %t61 = icmp eq i64 %t9, 5
  br i1 %t61, label %case.59, label %next.60
case.59:
  %t62 = inttoptr i64 %t6 to ptr
  %t63 = getelementptr { i64, i64, i64 }, ptr %t62, i32 0, i32 1
  %t64 = load i64, ptr %t63
  store i64 %t64, ptr %slot65
  %t66 = inttoptr i64 %t6 to ptr
  %t67 = getelementptr { i64, i64, i64 }, ptr %t66, i32 0, i32 2
  %t68 = load i64, ptr %t67
  store i64 %t68, ptr %slot69
  %t70 = load i64, ptr %slot1
  %t71 = load i64, ptr %slot65
  %t72 = call i64 @"k.Generator.static_type"(i64 %t70, i64 %t71)
  store i64 %t72, ptr %slot73
  %t74 = load i64, ptr %slot1
  %t75 = inttoptr i64 %t74 to ptr
  %t76 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t75, i32 0, i32 1
  %t77 = load i64, ptr %t76
  %t78 = load i64, ptr %slot73
  %t79 = call i64 @kern_map_contains(i64 %t77, i64 %t78)
  %t80 = icmp ne i64 %t79, 0
  br i1 %t80, label %then.81, label %else.82
then.81:
  %t84 = load i64, ptr %slot1
  %t85 = load i64, ptr %slot73
  %t86 = load i64, ptr %slot69
  %t87 = call i64 @"k.Generator.field_type"(i64 %t84, i64 %t85, i64 %t86)
  ret i64 %t87
else.82:
  br label %end.83
end.83:
  br label %matched.7
next.60:
  br i1 true, label %case.88, label %next.89
case.88:
  br label %matched.7
next.89:
  %t90 = call i64 @kern_string_literal(ptr @.string.639, i64 15)
  call void @kern_panic(i64 %t90)
  unreachable
matched.7:
  %t91 = call i64 @kern_string_literal(ptr @.string.640, i64 0)
  ret i64 %t91
}

define internal i64 @"k.Generator.assign"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot22 = alloca i64
  %slot39 = alloca i64
  %slot72 = alloca i64
  %slot85 = alloca i64
  %slot106 = alloca i64
  %slot110 = alloca i64
  %slot114 = alloca i64
  %slot133 = alloca i64
  %slot148 = alloca i64
  %slot169 = alloca i64
  %slot173 = alloca i64
  %slot177 = alloca i64
  %slot181 = alloca i64
  %slot183 = alloca i64
  %slot185 = alloca i64
  %slot187 = alloca i64
  %slot250 = alloca i64
  %slot272 = alloca i64
  %slot285 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot4
  %t7 = call i64 @"k.Generator.expression"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot2
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64 }, ptr %t10, i32 0, i32 0
  %t12 = load i64, ptr %t11
  %t14 = inttoptr i64 %t12 to ptr
  %t15 = load i64, ptr %t14
  %t18 = icmp eq i64 %t15, 4
  br i1 %t18, label %case.16, label %next.17
case.16:
  %t19 = inttoptr i64 %t12 to ptr
  %t20 = getelementptr { i64, i64 }, ptr %t19, i32 0, i32 1
  %t21 = load i64, ptr %t20
  store i64 %t21, ptr %slot22
  %t23 = load i64, ptr %slot1
  %t24 = load i64, ptr %slot22
  %t25 = call i64 @"k.Generator.lookup"(i64 %t23, i64 %t24)
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = load i64, ptr %t26
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %present.30, label %missing.29
missing.29:
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @kern_string_literal(ptr @.string.641, i64 13)
  %t33 = load i64, ptr %slot22
  %t34 = call i64 @kern_string_concat(i64 %t32, i64 %t33)
  %t35 = call i64 @"k.Generator.fail"(i64 %t31, i64 %t34)
  ret i64 %t35
present.30:
  %t36 = inttoptr i64 %t25 to ptr
  %t37 = getelementptr { i64, i64 }, ptr %t36, i32 0, i32 1
  %t38 = load i64, ptr %t37
  store i64 %t38, ptr %slot39
  %t40 = load i64, ptr %slot39
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64, i64 }, ptr %t41, i32 0, i32 2
  %t43 = load i64, ptr %t42
  %t44 = xor i64 %t43, 1
  %t45 = icmp ne i64 %t44, 0
  br i1 %t45, label %then.46, label %else.47
then.46:
  %t49 = load i64, ptr %slot1
  %t50 = load i64, ptr %slot22
  %t51 = call i64 @kern_string_literal(ptr @.string.642, i64 15)
  %t52 = call i64 @kern_string_concat(i64 %t50, i64 %t51)
  %t53 = call i64 @"k.Generator.fail"(i64 %t49, i64 %t52)
  br label %end.48
else.47:
  br label %end.48
end.48:
  %t54 = load i64, ptr %slot1
  %t55 = load i64, ptr %slot39
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = getelementptr { i64, i64, i64 }, ptr %t56, i32 0, i32 0
  %t58 = load i64, ptr %t57
  %t59 = load i64, ptr %slot39
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr { i64, i64, i64 }, ptr %t60, i32 0, i32 1
  %t62 = load i64, ptr %t61
  %t63 = call i64 @"k.Generator.load"(i64 %t54, i64 %t58, i64 %t62)
  %t64 = load i64, ptr %slot39
  %t65 = inttoptr i64 %t64 to ptr
  %t66 = getelementptr { i64, i64, i64 }, ptr %t65, i32 0, i32 0
  %t67 = load i64, ptr %t66
  %t68 = call i64 @kern_allocate(i64 16)
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64 }, ptr %t69, i32 0, i32 0
  store i64 %t63, ptr %t70
  %t71 = getelementptr { i64, i64 }, ptr %t69, i32 0, i32 1
  store i64 %t67, ptr %t71
  store i64 %t68, ptr %slot72
  %t73 = load i64, ptr %slot1
  %t74 = load i64, ptr %slot1
  %t75 = load i64, ptr %slot3
  %t76 = load i64, ptr %slot72
  %t77 = load i64, ptr %slot8
  %t78 = call i64 @"k.Generator.combine"(i64 %t74, i64 %t75, i64 %t76, i64 %t77)
  %t79 = load i64, ptr %slot39
  %t80 = inttoptr i64 %t79 to ptr
  %t81 = getelementptr { i64, i64, i64 }, ptr %t80, i32 0, i32 0
  %t82 = load i64, ptr %t81
  %t83 = load i64, ptr %slot22
  %t84 = call i64 @"k.Generator.coerce_local"(i64 %t73, i64 %t78, i64 %t82, i64 %t83)
  store i64 %t84, ptr %slot85
  %t86 = load i64, ptr %slot1
  %t87 = load i64, ptr %slot39
  %t88 = inttoptr i64 %t87 to ptr
  %t89 = getelementptr { i64, i64, i64 }, ptr %t88, i32 0, i32 0
  %t90 = load i64, ptr %t89
  %t91 = load i64, ptr %slot85
  %t92 = inttoptr i64 %t91 to ptr
  %t93 = getelementptr { i64, i64 }, ptr %t92, i32 0, i32 0
  %t94 = load i64, ptr %t93
  %t95 = load i64, ptr %slot39
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = getelementptr { i64, i64, i64 }, ptr %t96, i32 0, i32 1
  %t98 = load i64, ptr %t97
  %t99 = call i64 @"k.Generator.store"(i64 %t86, i64 %t90, i64 %t94, i64 %t98)
  br label %matched.13
next.17:
  %t102 = icmp eq i64 %t15, 5
  br i1 %t102, label %case.100, label %next.101
case.100:
  %t103 = inttoptr i64 %t12 to ptr
  %t104 = getelementptr { i64, i64, i64 }, ptr %t103, i32 0, i32 1
  %t105 = load i64, ptr %t104
  store i64 %t105, ptr %slot106
  %t107 = inttoptr i64 %t12 to ptr
  %t108 = getelementptr { i64, i64, i64 }, ptr %t107, i32 0, i32 2
  %t109 = load i64, ptr %t108
  store i64 %t109, ptr %slot110
  %t111 = load i64, ptr %slot1
  %t112 = load i64, ptr %slot2
  %t113 = call i64 @"k.Generator.address_of"(i64 %t111, i64 %t112)
  store i64 %t113, ptr %slot114
  %t115 = load i64, ptr %slot1
  %t116 = load i64, ptr %slot114
  %t117 = inttoptr i64 %t116 to ptr
  %t118 = getelementptr { i64, i64 }, ptr %t117, i32 0, i32 1
  %t119 = load i64, ptr %t118
  %t120 = load i64, ptr %slot114
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr { i64, i64 }, ptr %t121, i32 0, i32 0
  %t123 = load i64, ptr %t122
  %t124 = call i64 @"k.Generator.load"(i64 %t115, i64 %t119, i64 %t123)
  %t125 = load i64, ptr %slot114
  %t126 = inttoptr i64 %t125 to ptr
  %t127 = getelementptr { i64, i64 }, ptr %t126, i32 0, i32 1
  %t128 = load i64, ptr %t127
  %t129 = call i64 @kern_allocate(i64 16)
  %t130 = inttoptr i64 %t129 to ptr
  %t131 = getelementptr { i64, i64 }, ptr %t130, i32 0, i32 0
  store i64 %t124, ptr %t131
  %t132 = getelementptr { i64, i64 }, ptr %t130, i32 0, i32 1
  store i64 %t128, ptr %t132
  store i64 %t129, ptr %slot133
  %t134 = load i64, ptr %slot1
  %t135 = load i64, ptr %slot1
  %t136 = load i64, ptr %slot3
  %t137 = load i64, ptr %slot133
  %t138 = load i64, ptr %slot8
  %t139 = call i64 @"k.Generator.combine"(i64 %t135, i64 %t136, i64 %t137, i64 %t138)
  %t140 = load i64, ptr %slot114
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = getelementptr { i64, i64 }, ptr %t141, i32 0, i32 1
  %t143 = load i64, ptr %t142
  %t144 = load i64, ptr %slot1
  %t145 = load i64, ptr %slot2
  %t146 = call i64 @"k.Generator.root_name"(i64 %t144, i64 %t145)
  %t147 = call i64 @"k.Generator.coerce_local"(i64 %t134, i64 %t139, i64 %t143, i64 %t146)
  store i64 %t147, ptr %slot148
  %t149 = load i64, ptr %slot1
  %t150 = load i64, ptr %slot114
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr { i64, i64 }, ptr %t151, i32 0, i32 1
  %t153 = load i64, ptr %t152
  %t154 = load i64, ptr %slot148
  %t155 = inttoptr i64 %t154 to ptr
  %t156 = getelementptr { i64, i64 }, ptr %t155, i32 0, i32 0
  %t157 = load i64, ptr %t156
  %t158 = load i64, ptr %slot114
  %t159 = inttoptr i64 %t158 to ptr
  %t160 = getelementptr { i64, i64 }, ptr %t159, i32 0, i32 0
  %t161 = load i64, ptr %t160
  %t162 = call i64 @"k.Generator.store"(i64 %t149, i64 %t153, i64 %t157, i64 %t161)
  br label %matched.13
next.101:
  %t165 = icmp eq i64 %t15, 6
  br i1 %t165, label %case.163, label %next.164
case.163:
  %t166 = inttoptr i64 %t12 to ptr
  %t167 = getelementptr { i64, i64, i64 }, ptr %t166, i32 0, i32 1
  %t168 = load i64, ptr %t167
  store i64 %t168, ptr %slot169
  %t170 = inttoptr i64 %t12 to ptr
  %t171 = getelementptr { i64, i64, i64 }, ptr %t170, i32 0, i32 2
  %t172 = load i64, ptr %t171
  store i64 %t172, ptr %slot173
  %t174 = load i64, ptr %slot1
  %t175 = load i64, ptr %slot169
  %t176 = call i64 @"k.Generator.expression"(i64 %t174, i64 %t175)
  store i64 %t176, ptr %slot177
  %t178 = load i64, ptr %slot1
  %t179 = load i64, ptr %slot173
  %t180 = call i64 @"k.Generator.expression"(i64 %t178, i64 %t179)
  store i64 %t180, ptr %slot181
  %t182 = call i64 @kern_string_literal(ptr @.string.643, i64 13)
  store i64 %t182, ptr %slot183
  %t184 = call i64 @kern_string_literal(ptr @.string.644, i64 13)
  store i64 %t184, ptr %slot185
  %t186 = call i64 @kern_string_literal(ptr @.string.645, i64 0)
  store i64 %t186, ptr %slot187
  %t188 = load i64, ptr %slot177
  %t189 = inttoptr i64 %t188 to ptr
  %t190 = getelementptr { i64, i64 }, ptr %t189, i32 0, i32 1
  %t191 = load i64, ptr %t190
  %t192 = call i64 @kern_string_literal(ptr @.string.646, i64 5)
  %t193 = call i64 @"k.starts_with"(i64 %t191, i64 %t192)
  %t194 = icmp ne i64 %t193, 0
  br i1 %t194, label %then.195, label %else.196
then.195:
  %t198 = load i64, ptr %slot1
  %t199 = call i64 @kern_string_literal(ptr @.string.647, i64 3)
  %t200 = load i64, ptr %slot181
  %t201 = inttoptr i64 %t200 to ptr
  %t202 = getelementptr { i64, i64 }, ptr %t201, i32 0, i32 1
  %t203 = load i64, ptr %t202
  %t204 = call i64 @"k.Generator.check"(i64 %t198, i64 %t199, i64 %t203)
  %t205 = load i64, ptr %slot177
  %t206 = inttoptr i64 %t205 to ptr
  %t207 = getelementptr { i64, i64 }, ptr %t206, i32 0, i32 1
  %t208 = load i64, ptr %t207
  %t209 = call i64 @kern_string_literal(ptr @.string.648, i64 5)
  %t210 = call i64 @"k.inner_type"(i64 %t208, i64 %t209)
  store i64 %t210, ptr %slot187
  br label %end.197
else.196:
  %t211 = load i64, ptr %slot177
  %t212 = inttoptr i64 %t211 to ptr
  %t213 = getelementptr { i64, i64 }, ptr %t212, i32 0, i32 1
  %t214 = load i64, ptr %t213
  %t215 = call i64 @kern_string_literal(ptr @.string.649, i64 4)
  %t216 = call i64 @"k.starts_with"(i64 %t214, i64 %t215)
  %t217 = icmp ne i64 %t216, 0
  br i1 %t217, label %then.218, label %else.219
then.218:
  %t221 = load i64, ptr %slot1
  %t222 = call i64 @kern_string_literal(ptr @.string.650, i64 6)
  %t223 = load i64, ptr %slot181
  %t224 = inttoptr i64 %t223 to ptr
  %t225 = getelementptr { i64, i64 }, ptr %t224, i32 0, i32 1
  %t226 = load i64, ptr %t225
  %t227 = call i64 @"k.Generator.check"(i64 %t221, i64 %t222, i64 %t226)
  %t228 = load i64, ptr %slot177
  %t229 = inttoptr i64 %t228 to ptr
  %t230 = getelementptr { i64, i64 }, ptr %t229, i32 0, i32 1
  %t231 = load i64, ptr %t230
  %t232 = call i64 @kern_string_literal(ptr @.string.651, i64 4)
  %t233 = call i64 @"k.inner_type"(i64 %t231, i64 %t232)
  store i64 %t233, ptr %slot187
  %t234 = call i64 @kern_string_literal(ptr @.string.652, i64 12)
  store i64 %t234, ptr %slot183
  %t235 = call i64 @kern_string_literal(ptr @.string.653, i64 12)
  store i64 %t235, ptr %slot185
  br label %end.220
else.219:
  %t236 = load i64, ptr %slot1
  %t237 = call i64 @kern_string_literal(ptr @.string.654, i64 13)
  %t238 = load i64, ptr %slot177
  %t239 = inttoptr i64 %t238 to ptr
  %t240 = getelementptr { i64, i64 }, ptr %t239, i32 0, i32 1
  %t241 = load i64, ptr %t240
  %t242 = call i64 @kern_string_concat(i64 %t237, i64 %t241)
  %t243 = call i64 @"k.Generator.fail"(i64 %t236, i64 %t242)
  br label %end.220
end.220:
  br label %end.197
end.197:
  %t244 = call i64 @kern_string_literal(ptr @.string.655, i64 1)
  %t245 = load i64, ptr %slot187
  %t246 = call i64 @kern_allocate(i64 16)
  %t247 = inttoptr i64 %t246 to ptr
  %t248 = getelementptr { i64, i64 }, ptr %t247, i32 0, i32 0
  store i64 %t244, ptr %t248
  %t249 = getelementptr { i64, i64 }, ptr %t247, i32 0, i32 1
  store i64 %t245, ptr %t249
  store i64 %t246, ptr %slot250
  %t251 = load i64, ptr %slot3
  %t252 = call i64 @kern_string_literal(ptr @.string.656, i64 1)
  %t253 = call i64 @kern_string_compare(i64 %t251, i64 %t252)
  %t254 = icmp ne i64 %t253, 0
  %t255 = zext i1 %t254 to i64
  %t256 = icmp ne i64 %t255, 0
  br i1 %t256, label %then.257, label %else.258
then.257:
  %t260 = load i64, ptr %slot1
  %t261 = load i64, ptr %slot183
  %t262 = call i64 @kern_list_new()
  %t263 = load i64, ptr %slot177
  %t264 = inttoptr i64 %t263 to ptr
  %t265 = getelementptr { i64, i64 }, ptr %t264, i32 0, i32 0
  %t266 = load i64, ptr %t265
  call void @kern_list_append(i64 %t262, i64 %t266)
  %t267 = load i64, ptr %slot181
  %t268 = inttoptr i64 %t267 to ptr
  %t269 = getelementptr { i64, i64 }, ptr %t268, i32 0, i32 0
  %t270 = load i64, ptr %t269
  call void @kern_list_append(i64 %t262, i64 %t270)
  %t271 = call i64 @"k.Generator.call"(i64 %t260, i64 %t261, i64 %t262)
  store i64 %t271, ptr %slot272
  %t273 = load i64, ptr %slot1
  %t274 = load i64, ptr %slot272
  %t275 = load i64, ptr %slot187
  %t276 = call i64 @"k.Generator.unbox"(i64 %t273, i64 %t274, i64 %t275)
  store i64 %t276, ptr %slot250
  br label %end.259
else.258:
  br label %end.259
end.259:
  %t277 = load i64, ptr %slot1
  %t278 = load i64, ptr %slot1
  %t279 = load i64, ptr %slot3
  %t280 = load i64, ptr %slot250
  %t281 = load i64, ptr %slot8
  %t282 = call i64 @"k.Generator.combine"(i64 %t278, i64 %t279, i64 %t280, i64 %t281)
  %t283 = load i64, ptr %slot187
  %t284 = call i64 @"k.Generator.coerce"(i64 %t277, i64 %t282, i64 %t283)
  store i64 %t284, ptr %slot285
  %t286 = load i64, ptr %slot1
  %t287 = load i64, ptr %slot185
  %t288 = call i64 @kern_list_new()
  %t289 = load i64, ptr %slot177
  %t290 = inttoptr i64 %t289 to ptr
  %t291 = getelementptr { i64, i64 }, ptr %t290, i32 0, i32 0
  %t292 = load i64, ptr %t291
  call void @kern_list_append(i64 %t288, i64 %t292)
  %t293 = load i64, ptr %slot181
  %t294 = inttoptr i64 %t293 to ptr
  %t295 = getelementptr { i64, i64 }, ptr %t294, i32 0, i32 0
  %t296 = load i64, ptr %t295
  call void @kern_list_append(i64 %t288, i64 %t296)
  %t297 = load i64, ptr %slot1
  %t298 = load i64, ptr %slot285
  %t299 = call i64 @"k.Generator.box"(i64 %t297, i64 %t298)
  call void @kern_list_append(i64 %t288, i64 %t299)
  %t300 = call i64 @"k.Generator.call"(i64 %t286, i64 %t287, i64 %t288)
  br label %matched.13
next.164:
  br i1 true, label %case.301, label %next.302
case.301:
  %t303 = load i64, ptr %slot1
  %t304 = call i64 @kern_string_literal(ptr @.string.657, i64 32)
  %t305 = call i64 @"k.Generator.fail"(i64 %t303, i64 %t304)
  br label %matched.13
next.302:
  %t306 = call i64 @kern_string_literal(ptr @.string.658, i64 15)
  call void @kern_panic(i64 %t306)
  unreachable
matched.13:
  ret i64 0
}

define internal i64 @"k.Generator.if_statement"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot22 = alloca i64
  %slot26 = alloca i64
  %slot30 = alloca i64
  %slot34 = alloca i64
  %slot50 = alloca i64
  %slot64 = alloca i64
  %slot71 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @"k.Generator.expression"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.659, i64 4)
  %t11 = load i64, ptr %slot8
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64 }, ptr %t12, i32 0, i32 1
  %t14 = load i64, ptr %t13
  %t15 = call i64 @"k.Generator.check"(i64 %t9, i64 %t10, i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = load i64, ptr %slot8
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 0
  %t20 = load i64, ptr %t19
  %t21 = call i64 @"k.Generator.truth"(i64 %t16, i64 %t20)
  store i64 %t21, ptr %slot22
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @kern_string_literal(ptr @.string.660, i64 4)
  %t25 = call i64 @"k.Generator.label"(i64 %t23, i64 %t24)
  store i64 %t25, ptr %slot26
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @kern_string_literal(ptr @.string.661, i64 4)
  %t29 = call i64 @"k.Generator.label"(i64 %t27, i64 %t28)
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @kern_string_literal(ptr @.string.662, i64 3)
  %t33 = call i64 @"k.Generator.label"(i64 %t31, i64 %t32)
  store i64 %t33, ptr %slot34
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot22
  %t37 = load i64, ptr %slot26
  %t38 = load i64, ptr %slot30
  %t39 = call i64 @"k.Generator.conditional"(i64 %t35, i64 %t36, i64 %t37, i64 %t38)
  %t40 = load i64, ptr %slot1
  %t41 = load i64, ptr %slot26
  %t42 = call i64 @"k.Generator.start_block"(i64 %t40, i64 %t41)
  %t43 = load i64, ptr %slot1
  %t44 = load i64, ptr %slot3
  %t45 = call i64 @"k.Generator.block"(i64 %t43, i64 %t44)
  %t46 = load i64, ptr %slot1
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t47, i32 0, i32 20
  %t49 = load i64, ptr %t48
  store i64 %t49, ptr %slot50
  %t51 = load i64, ptr %slot1
  %t52 = load i64, ptr %slot34
  %t53 = call i64 @"k.Generator.branch"(i64 %t51, i64 %t52)
  %t54 = load i64, ptr %slot1
  %t55 = load i64, ptr %slot30
  %t56 = call i64 @"k.Generator.start_block"(i64 %t54, i64 %t55)
  %t57 = load i64, ptr %slot1
  %t58 = load i64, ptr %slot4
  %t59 = call i64 @"k.Generator.block"(i64 %t57, i64 %t58)
  %t60 = load i64, ptr %slot1
  %t61 = inttoptr i64 %t60 to ptr
  %t62 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t61, i32 0, i32 20
  %t63 = load i64, ptr %t62
  store i64 %t63, ptr %slot64
  %t65 = load i64, ptr %slot1
  %t66 = load i64, ptr %slot34
  %t67 = call i64 @"k.Generator.branch"(i64 %t65, i64 %t66)
  %t68 = load i64, ptr %slot1
  %t69 = load i64, ptr %slot34
  %t70 = call i64 @"k.Generator.start_block"(i64 %t68, i64 %t69)
  %t72 = load i64, ptr %slot50
  store i64 %t72, ptr %slot71
  %t73 = icmp ne i64 %t72, 0
  br i1 %t73, label %right.74, label %logic.75
right.74:
  %t76 = load i64, ptr %slot64
  store i64 %t76, ptr %slot71
  br label %logic.75
logic.75:
  %t77 = load i64, ptr %slot71
  %t78 = icmp ne i64 %t77, 0
  br i1 %t78, label %then.79, label %else.80
then.79:
  %t82 = load i64, ptr %slot1
  %t83 = call i64 @kern_string_literal(ptr @.string.663, i64 13)
  %t84 = call i64 @"k.Generator.out"(i64 %t82, i64 %t83)
  %t85 = load i64, ptr %slot1
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t86, i32 0, i32 20
  %t88 = load i64, ptr %t87
  store i64 1, ptr %t87
  br label %end.81
else.80:
  br label %end.81
end.81:
  ret i64 0
}

define internal i64 @"k.Generator.for_loop"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot10 = alloca i64
  %slot12 = alloca i64
  %slot14 = alloca i64
  %slot15 = alloca i64
  %slot29 = alloca i64
  %slot33 = alloca i64
  %slot37 = alloca i64
  %slot41 = alloca i64
  %slot52 = alloca i64
  %slot78 = alloca i64
  %slot125 = alloca i64
  %slot129 = alloca i64
  %slot133 = alloca i64
  %slot137 = alloca i64
  %slot148 = alloca i64
  %slot150 = alloca i64
  %slot170 = alloca i64
  %slot185 = alloca i64
  %slot207 = alloca i64
  %slot264 = alloca i64
  %slot272 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.664, i64 3)
  %t7 = call i64 @"k.Generator.slot"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = call i64 @kern_string_literal(ptr @.string.665, i64 0)
  store i64 %t9, ptr %slot10
  %t11 = call i64 @kern_string_literal(ptr @.string.666, i64 3)
  store i64 %t11, ptr %slot12
  %t13 = call i64 @kern_string_literal(ptr @.string.667, i64 0)
  store i64 %t13, ptr %slot14
  store i64 0, ptr %slot15
  %t16 = load i64, ptr %slot3
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr { i64, i64 }, ptr %t17, i32 0, i32 0
  %t19 = load i64, ptr %t18
  %t21 = inttoptr i64 %t19 to ptr
  %t22 = load i64, ptr %t21
  %t25 = icmp eq i64 %t22, 10
  br i1 %t25, label %case.23, label %next.24
case.23:
  %t26 = inttoptr i64 %t19 to ptr
  %t27 = getelementptr { i64, i64, i64, i64 }, ptr %t26, i32 0, i32 1
  %t28 = load i64, ptr %t27
  store i64 %t28, ptr %slot29
  %t30 = inttoptr i64 %t19 to ptr
  %t31 = getelementptr { i64, i64, i64, i64 }, ptr %t30, i32 0, i32 2
  %t32 = load i64, ptr %t31
  store i64 %t32, ptr %slot33
  %t34 = inttoptr i64 %t19 to ptr
  %t35 = getelementptr { i64, i64, i64, i64 }, ptr %t34, i32 0, i32 3
  %t36 = load i64, ptr %t35
  store i64 %t36, ptr %slot37
  %t38 = load i64, ptr %slot1
  %t39 = load i64, ptr %slot29
  %t40 = call i64 @"k.Generator.expression"(i64 %t38, i64 %t39)
  store i64 %t40, ptr %slot41
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @kern_string_literal(ptr @.string.668, i64 3)
  %t44 = load i64, ptr %slot41
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr { i64, i64 }, ptr %t45, i32 0, i32 1
  %t47 = load i64, ptr %t46
  %t48 = call i64 @"k.Generator.check"(i64 %t42, i64 %t43, i64 %t47)
  %t49 = load i64, ptr %slot1
  %t50 = load i64, ptr %slot33
  %t51 = call i64 @"k.Generator.expression"(i64 %t49, i64 %t50)
  store i64 %t51, ptr %slot52
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @kern_string_literal(ptr @.string.669, i64 3)
  %t55 = load i64, ptr %slot52
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = getelementptr { i64, i64 }, ptr %t56, i32 0, i32 1
  %t58 = load i64, ptr %t57
  %t59 = call i64 @"k.Generator.check"(i64 %t53, i64 %t54, i64 %t58)
  %t60 = load i64, ptr %slot1
  %t61 = call i64 @kern_string_literal(ptr @.string.670, i64 3)
  %t62 = load i64, ptr %slot41
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = getelementptr { i64, i64 }, ptr %t63, i32 0, i32 0
  %t65 = load i64, ptr %t64
  %t66 = load i64, ptr %slot8
  %t67 = call i64 @"k.Generator.store"(i64 %t60, i64 %t61, i64 %t65, i64 %t66)
  %t68 = load i64, ptr %slot52
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64 }, ptr %t69, i32 0, i32 0
  %t71 = load i64, ptr %t70
  store i64 %t71, ptr %slot10
  %t72 = load i64, ptr %slot37
  store i64 %t72, ptr %slot15
  br label %matched.20
next.24:
  br i1 true, label %case.73, label %next.74
case.73:
  %t75 = load i64, ptr %slot1
  %t76 = load i64, ptr %slot3
  %t77 = call i64 @"k.Generator.expression"(i64 %t75, i64 %t76)
  store i64 %t77, ptr %slot78
  %t79 = load i64, ptr %slot78
  %t80 = inttoptr i64 %t79 to ptr
  %t81 = getelementptr { i64, i64 }, ptr %t80, i32 0, i32 1
  %t82 = load i64, ptr %t81
  %t83 = call i64 @kern_string_literal(ptr @.string.671, i64 5)
  %t84 = call i64 @"k.starts_with"(i64 %t82, i64 %t83)
  %t85 = xor i64 %t84, 1
  %t86 = icmp ne i64 %t85, 0
  br i1 %t86, label %then.87, label %else.88
then.87:
  %t90 = load i64, ptr %slot1
  %t91 = call i64 @kern_string_literal(ptr @.string.672, i64 17)
  %t92 = load i64, ptr %slot78
  %t93 = inttoptr i64 %t92 to ptr
  %t94 = getelementptr { i64, i64 }, ptr %t93, i32 0, i32 1
  %t95 = load i64, ptr %t94
  %t96 = call i64 @kern_string_concat(i64 %t91, i64 %t95)
  %t97 = call i64 @"k.Generator.fail"(i64 %t90, i64 %t96)
  br label %end.89
else.88:
  br label %end.89
end.89:
  %t98 = load i64, ptr %slot78
  %t99 = inttoptr i64 %t98 to ptr
  %t100 = getelementptr { i64, i64 }, ptr %t99, i32 0, i32 1
  %t101 = load i64, ptr %t100
  %t102 = call i64 @kern_string_literal(ptr @.string.673, i64 5)
  %t103 = call i64 @"k.inner_type"(i64 %t101, i64 %t102)
  store i64 %t103, ptr %slot12
  %t104 = load i64, ptr %slot1
  %t105 = call i64 @kern_string_literal(ptr @.string.674, i64 3)
  %t106 = call i64 @kern_string_literal(ptr @.string.675, i64 1)
  %t107 = load i64, ptr %slot8
  %t108 = call i64 @"k.Generator.store"(i64 %t104, i64 %t105, i64 %t106, i64 %t107)
  %t109 = load i64, ptr %slot1
  %t110 = call i64 @kern_string_literal(ptr @.string.676, i64 16)
  %t111 = call i64 @kern_list_new()
  %t112 = load i64, ptr %slot78
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr { i64, i64 }, ptr %t113, i32 0, i32 0
  %t115 = load i64, ptr %t114
  call void @kern_list_append(i64 %t111, i64 %t115)
  %t116 = call i64 @"k.Generator.call"(i64 %t109, i64 %t110, i64 %t111)
  store i64 %t116, ptr %slot10
  %t117 = load i64, ptr %slot78
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = getelementptr { i64, i64 }, ptr %t118, i32 0, i32 0
  %t120 = load i64, ptr %t119
  store i64 %t120, ptr %slot14
  br label %matched.20
next.74:
  %t121 = call i64 @kern_string_literal(ptr @.string.677, i64 15)
  call void @kern_panic(i64 %t121)
  unreachable
matched.20:
  %t122 = load i64, ptr %slot1
  %t123 = call i64 @kern_string_literal(ptr @.string.678, i64 3)
  %t124 = call i64 @"k.Generator.label"(i64 %t122, i64 %t123)
  store i64 %t124, ptr %slot125
  %t126 = load i64, ptr %slot1
  %t127 = call i64 @kern_string_literal(ptr @.string.679, i64 4)
  %t128 = call i64 @"k.Generator.label"(i64 %t126, i64 %t127)
  store i64 %t128, ptr %slot129
  %t130 = load i64, ptr %slot1
  %t131 = call i64 @kern_string_literal(ptr @.string.680, i64 4)
  %t132 = call i64 @"k.Generator.label"(i64 %t130, i64 %t131)
  store i64 %t132, ptr %slot133
  %t134 = load i64, ptr %slot1
  %t135 = call i64 @kern_string_literal(ptr @.string.681, i64 4)
  %t136 = call i64 @"k.Generator.label"(i64 %t134, i64 %t135)
  store i64 %t136, ptr %slot137
  %t138 = load i64, ptr %slot1
  %t139 = load i64, ptr %slot125
  %t140 = call i64 @"k.Generator.branch"(i64 %t138, i64 %t139)
  %t141 = load i64, ptr %slot1
  %t142 = load i64, ptr %slot125
  %t143 = call i64 @"k.Generator.start_block"(i64 %t141, i64 %t142)
  %t144 = load i64, ptr %slot1
  %t145 = call i64 @kern_string_literal(ptr @.string.682, i64 3)
  %t146 = load i64, ptr %slot8
  %t147 = call i64 @"k.Generator.load"(i64 %t144, i64 %t145, i64 %t146)
  store i64 %t147, ptr %slot148
  %t149 = call i64 @kern_string_literal(ptr @.string.683, i64 3)
  store i64 %t149, ptr %slot150
  %t151 = load i64, ptr %slot15
  %t152 = icmp ne i64 %t151, 0
  br i1 %t152, label %then.153, label %else.154
then.153:
  %t156 = call i64 @kern_string_literal(ptr @.string.684, i64 3)
  store i64 %t156, ptr %slot150
  br label %end.155
else.154:
  br label %end.155
end.155:
  %t157 = load i64, ptr %slot1
  %t158 = call i64 @kern_string_literal(ptr @.string.685, i64 5)
  %t159 = load i64, ptr %slot150
  %t160 = call i64 @kern_string_concat(i64 %t158, i64 %t159)
  %t161 = call i64 @kern_string_literal(ptr @.string.686, i64 5)
  %t162 = call i64 @kern_string_concat(i64 %t160, i64 %t161)
  %t163 = load i64, ptr %slot148
  %t164 = call i64 @kern_string_concat(i64 %t162, i64 %t163)
  %t165 = call i64 @kern_string_literal(ptr @.string.687, i64 2)
  %t166 = call i64 @kern_string_concat(i64 %t164, i64 %t165)
  %t167 = load i64, ptr %slot10
  %t168 = call i64 @kern_string_concat(i64 %t166, i64 %t167)
  %t169 = call i64 @"k.Generator.emit"(i64 %t157, i64 %t168)
  store i64 %t169, ptr %slot170
  %t171 = load i64, ptr %slot1
  %t172 = load i64, ptr %slot170
  %t173 = load i64, ptr %slot129
  %t174 = load i64, ptr %slot137
  %t175 = call i64 @"k.Generator.conditional"(i64 %t171, i64 %t172, i64 %t173, i64 %t174)
  %t176 = load i64, ptr %slot1
  %t177 = load i64, ptr %slot129
  %t178 = call i64 @"k.Generator.start_block"(i64 %t176, i64 %t177)
  %t179 = load i64, ptr %slot148
  %t180 = call i64 @kern_string_literal(ptr @.string.688, i64 3)
  %t181 = call i64 @kern_allocate(i64 16)
  %t182 = inttoptr i64 %t181 to ptr
  %t183 = getelementptr { i64, i64 }, ptr %t182, i32 0, i32 0
  store i64 %t179, ptr %t183
  %t184 = getelementptr { i64, i64 }, ptr %t182, i32 0, i32 1
  store i64 %t180, ptr %t184
  store i64 %t181, ptr %slot185
  %t186 = load i64, ptr %slot14
  %t187 = call i64 @kern_string_literal(ptr @.string.689, i64 0)
  %t188 = call i64 @kern_string_compare(i64 %t186, i64 %t187)
  %t189 = icmp ne i64 %t188, 0
  %t190 = zext i1 %t189 to i64
  %t191 = icmp ne i64 %t190, 0
  br i1 %t191, label %then.192, label %else.193
then.192:
  %t195 = load i64, ptr %slot1
  %t196 = load i64, ptr %slot1
  %t197 = call i64 @kern_string_literal(ptr @.string.690, i64 13)
  %t198 = call i64 @kern_list_new()
  %t199 = load i64, ptr %slot14
  call void @kern_list_append(i64 %t198, i64 %t199)
  %t200 = load i64, ptr %slot148
  call void @kern_list_append(i64 %t198, i64 %t200)
  %t201 = call i64 @"k.Generator.call"(i64 %t196, i64 %t197, i64 %t198)
  %t202 = load i64, ptr %slot12
  %t203 = call i64 @"k.Generator.unbox"(i64 %t195, i64 %t201, i64 %t202)
  store i64 %t203, ptr %slot185
  br label %end.194
else.193:
  br label %end.194
end.194:
  %t204 = load i64, ptr %slot1
  %t205 = load i64, ptr %slot12
  %t206 = call i64 @"k.Generator.slot"(i64 %t204, i64 %t205)
  store i64 %t206, ptr %slot207
  %t208 = load i64, ptr %slot1
  %t209 = load i64, ptr %slot12
  %t210 = load i64, ptr %slot185
  %t211 = inttoptr i64 %t210 to ptr
  %t212 = getelementptr { i64, i64 }, ptr %t211, i32 0, i32 0
  %t213 = load i64, ptr %t212
  %t214 = load i64, ptr %slot207
  %t215 = call i64 @"k.Generator.store"(i64 %t208, i64 %t209, i64 %t213, i64 %t214)
  %t216 = load i64, ptr %slot1
  %t217 = inttoptr i64 %t216 to ptr
  %t218 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t217, i32 0, i32 15
  %t219 = load i64, ptr %t218
  %t220 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t219, i64 %t220)
  %t221 = load i64, ptr %slot1
  %t222 = load i64, ptr %slot2
  %t223 = load i64, ptr %slot12
  %t224 = load i64, ptr %slot207
  %t225 = call i64 @kern_allocate(i64 24)
  %t226 = inttoptr i64 %t225 to ptr
  %t227 = getelementptr { i64, i64, i64 }, ptr %t226, i32 0, i32 0
  store i64 %t223, ptr %t227
  %t228 = getelementptr { i64, i64, i64 }, ptr %t226, i32 0, i32 1
  store i64 %t224, ptr %t228
  %t229 = getelementptr { i64, i64, i64 }, ptr %t226, i32 0, i32 2
  store i64 0, ptr %t229
  %t230 = call i64 @"k.Generator.declare"(i64 %t221, i64 %t222, i64 %t225)
  %t231 = load i64, ptr %slot1
  %t232 = inttoptr i64 %t231 to ptr
  %t233 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t232, i32 0, i32 16
  %t234 = load i64, ptr %t233
  %t235 = load i64, ptr %slot133
  %t236 = load i64, ptr %slot137
  %t237 = call i64 @kern_allocate(i64 16)
  %t238 = inttoptr i64 %t237 to ptr
  %t239 = getelementptr { i64, i64 }, ptr %t238, i32 0, i32 0
  store i64 %t235, ptr %t239
  %t240 = getelementptr { i64, i64 }, ptr %t238, i32 0, i32 1
  store i64 %t236, ptr %t240
  call void @kern_list_append(i64 %t234, i64 %t237)
  %t241 = load i64, ptr %slot1
  %t242 = load i64, ptr %slot4
  %t243 = call i64 @"k.Generator.block"(i64 %t241, i64 %t242)
  %t244 = load i64, ptr %slot1
  %t245 = inttoptr i64 %t244 to ptr
  %t246 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t245, i32 0, i32 16
  %t247 = load i64, ptr %t246
  %t248 = call i64 @kern_list_pop(i64 %t247)
  %t249 = load i64, ptr %slot1
  %t250 = inttoptr i64 %t249 to ptr
  %t251 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t250, i32 0, i32 15
  %t252 = load i64, ptr %t251
  %t253 = call i64 @kern_list_pop(i64 %t252)
  %t254 = load i64, ptr %slot1
  %t255 = load i64, ptr %slot133
  %t256 = call i64 @"k.Generator.branch"(i64 %t254, i64 %t255)
  %t257 = load i64, ptr %slot1
  %t258 = load i64, ptr %slot133
  %t259 = call i64 @"k.Generator.start_block"(i64 %t257, i64 %t258)
  %t260 = load i64, ptr %slot1
  %t261 = call i64 @kern_string_literal(ptr @.string.691, i64 3)
  %t262 = load i64, ptr %slot8
  %t263 = call i64 @"k.Generator.load"(i64 %t260, i64 %t261, i64 %t262)
  store i64 %t263, ptr %slot264
  %t265 = load i64, ptr %slot1
  %t266 = call i64 @kern_string_literal(ptr @.string.692, i64 8)
  %t267 = load i64, ptr %slot264
  %t268 = call i64 @kern_string_concat(i64 %t266, i64 %t267)
  %t269 = call i64 @kern_string_literal(ptr @.string.693, i64 3)
  %t270 = call i64 @kern_string_concat(i64 %t268, i64 %t269)
  %t271 = call i64 @"k.Generator.emit"(i64 %t265, i64 %t270)
  store i64 %t271, ptr %slot272
  %t273 = load i64, ptr %slot1
  %t274 = call i64 @kern_string_literal(ptr @.string.694, i64 3)
  %t275 = load i64, ptr %slot272
  %t276 = load i64, ptr %slot8
  %t277 = call i64 @"k.Generator.store"(i64 %t273, i64 %t274, i64 %t275, i64 %t276)
  %t278 = load i64, ptr %slot1
  %t279 = load i64, ptr %slot125
  %t280 = call i64 @"k.Generator.branch"(i64 %t278, i64 %t279)
  %t281 = load i64, ptr %slot1
  %t282 = load i64, ptr %slot137
  %t283 = call i64 @"k.Generator.start_block"(i64 %t281, i64 %t282)
  ret i64 0
}

define internal i64 @"k.Generator.cases_of"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot38 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 2
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @kern_map_contains(i64 %t6, i64 %t7)
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t14, i32 0, i32 2
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot2
  %t18 = call i64 @kern_map_get(i64 %t16, i64 %t17)
  ret i64 %t18
else.11:
  br label %end.12
end.12:
  %t19 = load i64, ptr %slot2
  %t20 = call i64 @kern_string_literal(ptr @.string.695, i64 9)
  %t21 = call i64 @"k.starts_with"(i64 %t19, i64 %t20)
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %then.23, label %else.24
then.23:
  %t26 = call i64 @kern_string_literal(ptr @.string.696, i64 5)
  %t27 = load i64, ptr %slot2
  %t28 = call i64 @kern_string_literal(ptr @.string.697, i64 9)
  %t29 = call i64 @"k.inner_type"(i64 %t27, i64 %t28)
  %t30 = call i64 @kern_allocate(i64 8)
  %t31 = inttoptr i64 %t30 to ptr
  store i64 0, ptr %t31
  %t32 = call i64 @kern_allocate(i64 32)
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64, i64, i64 }, ptr %t33, i32 0, i32 0
  store i64 %t26, ptr %t34
  %t35 = getelementptr { i64, i64, i64, i64 }, ptr %t33, i32 0, i32 1
  store i64 %t29, ptr %t35
  %t36 = getelementptr { i64, i64, i64, i64 }, ptr %t33, i32 0, i32 2
  store i64 %t30, ptr %t36
  %t37 = getelementptr { i64, i64, i64, i64 }, ptr %t33, i32 0, i32 3
  store i64 0, ptr %t37
  store i64 %t32, ptr %slot38
  %t39 = call i64 @kern_list_new()
  %t40 = call i64 @kern_string_literal(ptr @.string.698, i64 7)
  %t41 = call i64 @kern_list_new()
  %t42 = call i64 @kern_allocate(i64 16)
  %t43 = inttoptr i64 %t42 to ptr
  %t44 = getelementptr { i64, i64 }, ptr %t43, i32 0, i32 0
  store i64 %t40, ptr %t44
  %t45 = getelementptr { i64, i64 }, ptr %t43, i32 0, i32 1
  store i64 %t41, ptr %t45
  call void @kern_list_append(i64 %t39, i64 %t42)
  %t46 = call i64 @kern_string_literal(ptr @.string.699, i64 7)
  %t47 = call i64 @kern_list_new()
  %t48 = load i64, ptr %slot38
  call void @kern_list_append(i64 %t47, i64 %t48)
  %t49 = call i64 @kern_allocate(i64 16)
  %t50 = inttoptr i64 %t49 to ptr
  %t51 = getelementptr { i64, i64 }, ptr %t50, i32 0, i32 0
  store i64 %t46, ptr %t51
  %t52 = getelementptr { i64, i64 }, ptr %t50, i32 0, i32 1
  store i64 %t47, ptr %t52
  call void @kern_list_append(i64 %t39, i64 %t49)
  ret i64 %t39
else.24:
  br label %end.25
end.25:
  %t53 = load i64, ptr %slot1
  %t54 = load i64, ptr %slot2
  %t55 = call i64 @kern_string_literal(ptr @.string.700, i64 13)
  %t56 = call i64 @kern_string_concat(i64 %t54, i64 %t55)
  %t57 = call i64 @"k.Generator.fail"(i64 %t53, i64 %t56)
  %t58 = call i64 @kern_list_new()
  ret i64 %t58
}

define internal i64 @"k.Generator.case_index"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot14 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_list_length(i64 %t6)
  store i64 0, ptr %slot5
  br label %for.8
for.8:
  %t12 = load i64, ptr %slot5
  %t13 = icmp slt i64 %t12, %t7
  br i1 %t13, label %body.9, label %done.11
body.9:
  store i64 %t12, ptr %slot14
  %t15 = load i64, ptr %slot2
  %t16 = load i64, ptr %slot14
  %t17 = call i64 @kern_list_get(i64 %t15, i64 %t16)
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 0
  %t20 = load i64, ptr %t19
  %t21 = load i64, ptr %slot4
  %t22 = call i64 @kern_string_compare(i64 %t20, i64 %t21)
  %t23 = icmp eq i64 %t22, 0
  %t24 = zext i1 %t23 to i64
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %then.26, label %else.27
then.26:
  %t29 = load i64, ptr %slot14
  ret i64 %t29
else.27:
  br label %end.28
end.28:
  br label %step.10
step.10:
  %t30 = load i64, ptr %slot5
  %t31 = add i64 %t30, 1
  store i64 %t31, ptr %slot5
  br label %for.8
done.11:
  %t32 = load i64, ptr %slot1
  %t33 = load i64, ptr %slot3
  %t34 = call i64 @kern_string_literal(ptr @.string.701, i64 13)
  %t35 = call i64 @kern_string_concat(i64 %t33, i64 %t34)
  %t36 = load i64, ptr %slot4
  %t37 = call i64 @kern_string_concat(i64 %t35, i64 %t36)
  %t38 = call i64 @"k.Generator.fail"(i64 %t32, i64 %t37)
  ret i64 0
}

define internal i64 @"k.Generator.match_statement"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot7 = alloca i64
  %slot11 = alloca i64
  %slot12 = alloca i64
  %slot32 = alloca i64
  %slot34 = alloca i64
  %slot36 = alloca i64
  %slot54 = alloca i64
  %slot55 = alloca i64
  %slot57 = alloca i64
  %slot58 = alloca i64
  %slot68 = alloca i64
  %slot72 = alloca i64
  %slot76 = alloca i64
  %slot78 = alloca i64
  %slot80 = alloca i64
  %slot82 = alloca i64
  %slot83 = alloca i64
  %slot96 = alloca i64
  %slot112 = alloca i64
  %slot116 = alloca i64
  %slot141 = alloca i64
  %slot148 = alloca i64
  %slot149 = alloca i64
  %slot181 = alloca i64
  %slot233 = alloca i64
  %slot237 = alloca i64
  %slot243 = alloca i64
  %slot256 = alloca i64
  %slot257 = alloca i64
  %slot266 = alloca i64
  %slot293 = alloca i64
  %slot302 = alloca i64
  %slot316 = alloca i64
  %slot323 = alloca i64
  %slot363 = alloca i64
  %slot382 = alloca i64
  %slot383 = alloca i64
  %slot396 = alloca i64
  %slot397 = alloca i64
  %slot407 = alloca i64
  %slot444 = alloca i64
  %slot462 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @"k.Generator.expression"(i64 %t4, i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @kern_string_literal(ptr @.string.702, i64 7)
  %t10 = call i64 @"k.Generator.label"(i64 %t8, i64 %t9)
  store i64 %t10, ptr %slot11
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t14, i32 0, i32 2
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot7
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_map_contains(i64 %t16, i64 %t20)
  store i64 %t21, ptr %slot12
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %logic.24, label %right.23
right.23:
  %t25 = load i64, ptr %slot7
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr { i64, i64 }, ptr %t26, i32 0, i32 1
  %t28 = load i64, ptr %t27
  %t29 = call i64 @kern_string_literal(ptr @.string.703, i64 9)
  %t30 = call i64 @"k.starts_with"(i64 %t28, i64 %t29)
  store i64 %t30, ptr %slot12
  br label %logic.24
logic.24:
  %t31 = load i64, ptr %slot12
  store i64 %t31, ptr %slot32
  %t33 = call i64 @kern_list_new()
  store i64 %t33, ptr %slot34
  %t35 = call i64 @kern_string_literal(ptr @.string.704, i64 0)
  store i64 %t35, ptr %slot36
  %t37 = load i64, ptr %slot32
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = load i64, ptr %slot1
  %t43 = load i64, ptr %slot7
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr { i64, i64 }, ptr %t44, i32 0, i32 1
  %t46 = load i64, ptr %t45
  %t47 = call i64 @"k.Generator.cases_of"(i64 %t42, i64 %t46)
  store i64 %t47, ptr %slot34
  %t48 = load i64, ptr %slot1
  %t49 = load i64, ptr %slot7
  %t50 = inttoptr i64 %t49 to ptr
  %t51 = getelementptr { i64, i64 }, ptr %t50, i32 0, i32 0
  %t52 = load i64, ptr %t51
  %t53 = call i64 @"k.Generator.tag_of"(i64 %t48, i64 %t52)
  store i64 %t53, ptr %slot36
  br label %end.41
else.40:
  br label %end.41
end.41:
  store i64 1, ptr %slot54
  store i64 0, ptr %slot55
  %t56 = call i64 @kern_map_new()
  store i64 %t56, ptr %slot57
  %t59 = load i64, ptr %slot3
  store i64 0, ptr %slot58
  %t60 = call i64 @kern_list_length(i64 %t59)
  br label %for.61
for.61:
  %t65 = load i64, ptr %slot58
  %t66 = icmp slt i64 %t65, %t60
  br i1 %t66, label %body.62, label %done.64
body.62:
  %t67 = call i64 @kern_list_get(i64 %t59, i64 %t65)
  store i64 %t67, ptr %slot68
  %t69 = load i64, ptr %slot1
  %t70 = call i64 @kern_string_literal(ptr @.string.705, i64 4)
  %t71 = call i64 @"k.Generator.label"(i64 %t69, i64 %t70)
  store i64 %t71, ptr %slot72
  %t73 = load i64, ptr %slot1
  %t74 = call i64 @kern_string_literal(ptr @.string.706, i64 4)
  %t75 = call i64 @"k.Generator.label"(i64 %t73, i64 %t74)
  store i64 %t75, ptr %slot76
  %t77 = call i64 @kern_list_new()
  store i64 %t77, ptr %slot78
  %t79 = sub i64 0, 1
  store i64 %t79, ptr %slot80
  %t81 = call i64 @kern_list_new()
  store i64 %t81, ptr %slot82
  %t84 = load i64, ptr %slot68
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = getelementptr { i64, i64 }, ptr %t85, i32 0, i32 0
  %t87 = load i64, ptr %t86
  store i64 0, ptr %slot83
  %t88 = call i64 @kern_list_length(i64 %t87)
  br label %for.89
for.89:
  %t93 = load i64, ptr %slot83
  %t94 = icmp slt i64 %t93, %t88
  br i1 %t94, label %body.90, label %done.92
body.90:
  %t95 = call i64 @kern_list_get(i64 %t87, i64 %t93)
  store i64 %t95, ptr %slot96
  %t97 = load i64, ptr %slot96
  %t99 = inttoptr i64 %t97 to ptr
  %t100 = load i64, ptr %t99
  %t103 = icmp eq i64 %t100, 0
  br i1 %t103, label %case.101, label %next.102
case.101:
  store i64 1, ptr %slot55
  %t104 = load i64, ptr %slot82
  %t105 = call i64 @kern_string_literal(ptr @.string.707, i64 4)
  call void @kern_list_append(i64 %t104, i64 %t105)
  br label %matched.98
next.102:
  %t108 = icmp eq i64 %t100, 1
  br i1 %t108, label %case.106, label %next.107
case.106:
  %t109 = inttoptr i64 %t97 to ptr
  %t110 = getelementptr { i64, i64, i64 }, ptr %t109, i32 0, i32 1
  %t111 = load i64, ptr %t110
  store i64 %t111, ptr %slot112
  %t113 = inttoptr i64 %t97 to ptr
  %t114 = getelementptr { i64, i64, i64 }, ptr %t113, i32 0, i32 2
  %t115 = load i64, ptr %t114
  store i64 %t115, ptr %slot116
  %t117 = load i64, ptr %slot32
  %t118 = xor i64 %t117, 1
  %t119 = icmp ne i64 %t118, 0
  br i1 %t119, label %then.120, label %else.121
then.120:
  %t123 = load i64, ptr %slot1
  %t124 = load i64, ptr %slot112
  %t125 = call i64 @kern_string_literal(ptr @.string.708, i64 18)
  %t126 = call i64 @kern_string_concat(i64 %t124, i64 %t125)
  %t127 = load i64, ptr %slot7
  %t128 = inttoptr i64 %t127 to ptr
  %t129 = getelementptr { i64, i64 }, ptr %t128, i32 0, i32 1
  %t130 = load i64, ptr %t129
  %t131 = call i64 @kern_string_concat(i64 %t126, i64 %t130)
  %t132 = call i64 @"k.Generator.fail"(i64 %t123, i64 %t131)
  br label %end.122
else.121:
  br label %end.122
end.122:
  %t133 = load i64, ptr %slot1
  %t134 = load i64, ptr %slot34
  %t135 = load i64, ptr %slot7
  %t136 = inttoptr i64 %t135 to ptr
  %t137 = getelementptr { i64, i64 }, ptr %t136, i32 0, i32 1
  %t138 = load i64, ptr %t137
  %t139 = load i64, ptr %slot112
  %t140 = call i64 @"k.Generator.case_index"(i64 %t133, i64 %t134, i64 %t138, i64 %t139)
  store i64 %t140, ptr %slot141
  %t142 = load i64, ptr %slot34
  %t143 = load i64, ptr %slot141
  %t144 = call i64 @kern_list_get(i64 %t142, i64 %t143)
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = getelementptr { i64, i64 }, ptr %t145, i32 0, i32 1
  %t147 = load i64, ptr %t146
  store i64 %t147, ptr %slot148
  %t150 = load i64, ptr %slot116
  %t151 = call i64 @kern_list_length(i64 %t150)
  %t152 = icmp sgt i64 %t151, 0
  %t153 = zext i1 %t152 to i64
  store i64 %t153, ptr %slot149
  %t154 = icmp ne i64 %t153, 0
  br i1 %t154, label %right.155, label %logic.156
right.155:
  %t157 = load i64, ptr %slot116
  %t158 = call i64 @kern_list_length(i64 %t157)
  %t159 = load i64, ptr %slot148
  %t160 = call i64 @kern_list_length(i64 %t159)
  %t161 = icmp ne i64 %t158, %t160
  %t162 = zext i1 %t161 to i64
  store i64 %t162, ptr %slot149
  br label %logic.156
logic.156:
  %t163 = load i64, ptr %slot149
  %t164 = icmp ne i64 %t163, 0
  br i1 %t164, label %then.165, label %else.166
then.165:
  %t168 = load i64, ptr %slot1
  %t169 = call i64 @kern_string_literal(ptr @.string.709, i64 5)
  %t170 = load i64, ptr %slot112
  %t171 = call i64 @kern_string_concat(i64 %t169, i64 %t170)
  %t172 = call i64 @kern_string_literal(ptr @.string.710, i64 5)
  %t173 = call i64 @kern_string_concat(i64 %t171, i64 %t172)
  %t174 = load i64, ptr %slot148
  %t175 = call i64 @kern_list_length(i64 %t174)
  %t176 = call i64 @kern_string_from_int(i64 %t175)
  %t177 = call i64 @kern_string_concat(i64 %t173, i64 %t176)
  %t178 = call i64 @kern_string_literal(ptr @.string.711, i64 7)
  %t179 = call i64 @kern_string_concat(i64 %t177, i64 %t178)
  %t180 = call i64 @"k.Generator.fail"(i64 %t168, i64 %t179)
  br label %end.167
else.166:
  br label %end.167
end.167:
  %t182 = load i64, ptr %slot68
  %t183 = inttoptr i64 %t182 to ptr
  %t184 = getelementptr { i64, i64 }, ptr %t183, i32 0, i32 0
  %t185 = load i64, ptr %t184
  %t186 = call i64 @kern_list_length(i64 %t185)
  %t187 = icmp sgt i64 %t186, 1
  %t188 = zext i1 %t187 to i64
  store i64 %t188, ptr %slot181
  %t189 = icmp ne i64 %t188, 0
  br i1 %t189, label %right.190, label %logic.191
right.190:
  %t192 = load i64, ptr %slot116
  %t193 = call i64 @kern_list_length(i64 %t192)
  %t194 = icmp sgt i64 %t193, 0
  %t195 = zext i1 %t194 to i64
  store i64 %t195, ptr %slot181
  br label %logic.191
logic.191:
  %t196 = load i64, ptr %slot181
  %t197 = icmp ne i64 %t196, 0
  br i1 %t197, label %then.198, label %else.199
then.198:
  %t201 = load i64, ptr %slot1
  %t202 = call i64 @kern_string_literal(ptr @.string.712, i64 38)
  %t203 = call i64 @"k.Generator.fail"(i64 %t201, i64 %t202)
  br label %end.200
else.199:
  br label %end.200
end.200:
  %t204 = load i64, ptr %slot116
  %t205 = call i64 @kern_list_length(i64 %t204)
  %t206 = icmp sgt i64 %t205, 0
  %t207 = zext i1 %t206 to i64
  %t208 = icmp ne i64 %t207, 0
  br i1 %t208, label %then.209, label %else.210
then.209:
  %t212 = load i64, ptr %slot116
  store i64 %t212, ptr %slot78
  %t213 = load i64, ptr %slot141
  store i64 %t213, ptr %slot80
  br label %end.211
else.210:
  br label %end.211
end.211:
  %t214 = load i64, ptr %slot57
  %t215 = load i64, ptr %slot112
  call void @kern_map_set(i64 %t214, i64 %t215, i64 1)
  %t216 = load i64, ptr %slot82
  %t217 = load i64, ptr %slot1
  %t218 = call i64 @kern_string_literal(ptr @.string.713, i64 12)
  %t219 = load i64, ptr %slot36
  %t220 = call i64 @kern_string_concat(i64 %t218, i64 %t219)
  %t221 = call i64 @kern_string_literal(ptr @.string.714, i64 2)
  %t222 = call i64 @kern_string_concat(i64 %t220, i64 %t221)
  %t223 = load i64, ptr %slot141
  %t224 = call i64 @kern_string_from_int(i64 %t223)
  %t225 = call i64 @kern_string_concat(i64 %t222, i64 %t224)
  %t226 = call i64 @"k.Generator.emit"(i64 %t217, i64 %t225)
  call void @kern_list_append(i64 %t216, i64 %t226)
  br label %matched.98
next.107:
  %t229 = icmp eq i64 %t100, 2
  br i1 %t229, label %case.227, label %next.228
case.227:
  %t230 = inttoptr i64 %t97 to ptr
  %t231 = getelementptr { i64, i64 }, ptr %t230, i32 0, i32 1
  %t232 = load i64, ptr %t231
  store i64 %t232, ptr %slot233
  %t234 = load i64, ptr %slot1
  %t235 = load i64, ptr %slot233
  %t236 = call i64 @"k.Generator.expression"(i64 %t234, i64 %t235)
  store i64 %t236, ptr %slot237
  %t238 = load i64, ptr %slot1
  %t239 = call i64 @kern_string_literal(ptr @.string.715, i64 2)
  %t240 = load i64, ptr %slot7
  %t241 = load i64, ptr %slot237
  %t242 = call i64 @"k.Generator.compare"(i64 %t238, i64 %t239, i64 %t240, i64 %t241)
  store i64 %t242, ptr %slot243
  %t244 = load i64, ptr %slot82
  %t245 = load i64, ptr %slot1
  %t246 = load i64, ptr %slot243
  %t247 = inttoptr i64 %t246 to ptr
  %t248 = getelementptr { i64, i64 }, ptr %t247, i32 0, i32 0
  %t249 = load i64, ptr %t248
  %t250 = call i64 @"k.Generator.truth"(i64 %t245, i64 %t249)
  call void @kern_list_append(i64 %t244, i64 %t250)
  br label %matched.98
next.228:
  %t251 = call i64 @kern_string_literal(ptr @.string.716, i64 15)
  call void @kern_panic(i64 %t251)
  unreachable
matched.98:
  br label %step.91
step.91:
  %t252 = load i64, ptr %slot83
  %t253 = add i64 %t252, 1
  store i64 %t253, ptr %slot83
  br label %for.89
done.92:
  %t254 = load i64, ptr %slot82
  %t255 = call i64 @kern_list_get(i64 %t254, i64 0)
  store i64 %t255, ptr %slot256
  %t258 = load i64, ptr %slot82
  %t259 = call i64 @kern_list_length(i64 %t258)
  store i64 1, ptr %slot257
  br label %for.260
for.260:
  %t264 = load i64, ptr %slot257
  %t265 = icmp slt i64 %t264, %t259
  br i1 %t265, label %body.261, label %done.263
body.261:
  store i64 %t264, ptr %slot266
  %t267 = load i64, ptr %slot1
  %t268 = call i64 @kern_string_literal(ptr @.string.717, i64 6)
  %t269 = load i64, ptr %slot256
  %t270 = call i64 @kern_string_concat(i64 %t268, i64 %t269)
  %t271 = call i64 @kern_string_literal(ptr @.string.718, i64 2)
  %t272 = call i64 @kern_string_concat(i64 %t270, i64 %t271)
  %t273 = load i64, ptr %slot82
  %t274 = load i64, ptr %slot266
  %t275 = call i64 @kern_list_get(i64 %t273, i64 %t274)
  %t276 = call i64 @kern_string_concat(i64 %t272, i64 %t275)
  %t277 = call i64 @"k.Generator.emit"(i64 %t267, i64 %t276)
  store i64 %t277, ptr %slot256
  br label %step.262
step.262:
  %t278 = load i64, ptr %slot257
  %t279 = add i64 %t278, 1
  store i64 %t279, ptr %slot257
  br label %for.260
done.263:
  %t280 = load i64, ptr %slot1
  %t281 = load i64, ptr %slot256
  %t282 = load i64, ptr %slot72
  %t283 = load i64, ptr %slot76
  %t284 = call i64 @"k.Generator.conditional"(i64 %t280, i64 %t281, i64 %t282, i64 %t283)
  %t285 = load i64, ptr %slot1
  %t286 = load i64, ptr %slot72
  %t287 = call i64 @"k.Generator.start_block"(i64 %t285, i64 %t286)
  %t288 = load i64, ptr %slot1
  %t289 = inttoptr i64 %t288 to ptr
  %t290 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t289, i32 0, i32 15
  %t291 = load i64, ptr %t290
  %t292 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t291, i64 %t292)
  %t294 = load i64, ptr %slot78
  %t295 = call i64 @kern_list_length(i64 %t294)
  store i64 0, ptr %slot293
  br label %for.296
for.296:
  %t300 = load i64, ptr %slot293
  %t301 = icmp slt i64 %t300, %t295
  br i1 %t301, label %body.297, label %done.299
body.297:
  store i64 %t300, ptr %slot302
  %t303 = load i64, ptr %slot1
  %t304 = load i64, ptr %slot7
  %t305 = inttoptr i64 %t304 to ptr
  %t306 = getelementptr { i64, i64 }, ptr %t305, i32 0, i32 0
  %t307 = load i64, ptr %t306
  %t308 = load i64, ptr %slot34
  %t309 = load i64, ptr %slot80
  %t310 = call i64 @kern_list_get(i64 %t308, i64 %t309)
  %t311 = inttoptr i64 %t310 to ptr
  %t312 = getelementptr { i64, i64 }, ptr %t311, i32 0, i32 1
  %t313 = load i64, ptr %t312
  %t314 = load i64, ptr %slot302
  %t315 = call i64 @"k.Generator.case_field"(i64 %t303, i64 %t307, i64 %t313, i64 %t314)
  store i64 %t315, ptr %slot316
  %t317 = load i64, ptr %slot1
  %t318 = load i64, ptr %slot316
  %t319 = inttoptr i64 %t318 to ptr
  %t320 = getelementptr { i64, i64 }, ptr %t319, i32 0, i32 1
  %t321 = load i64, ptr %t320
  %t322 = call i64 @"k.Generator.slot"(i64 %t317, i64 %t321)
  store i64 %t322, ptr %slot323
  %t324 = load i64, ptr %slot1
  %t325 = load i64, ptr %slot316
  %t326 = inttoptr i64 %t325 to ptr
  %t327 = getelementptr { i64, i64 }, ptr %t326, i32 0, i32 1
  %t328 = load i64, ptr %t327
  %t329 = load i64, ptr %slot316
  %t330 = inttoptr i64 %t329 to ptr
  %t331 = getelementptr { i64, i64 }, ptr %t330, i32 0, i32 0
  %t332 = load i64, ptr %t331
  %t333 = load i64, ptr %slot323
  %t334 = call i64 @"k.Generator.store"(i64 %t324, i64 %t328, i64 %t332, i64 %t333)
  %t335 = load i64, ptr %slot1
  %t336 = load i64, ptr %slot78
  %t337 = load i64, ptr %slot302
  %t338 = call i64 @kern_list_get(i64 %t336, i64 %t337)
  %t339 = load i64, ptr %slot316
  %t340 = inttoptr i64 %t339 to ptr
  %t341 = getelementptr { i64, i64 }, ptr %t340, i32 0, i32 1
  %t342 = load i64, ptr %t341
  %t343 = load i64, ptr %slot323
  %t344 = call i64 @kern_allocate(i64 24)
  %t345 = inttoptr i64 %t344 to ptr
  %t346 = getelementptr { i64, i64, i64 }, ptr %t345, i32 0, i32 0
  store i64 %t342, ptr %t346
  %t347 = getelementptr { i64, i64, i64 }, ptr %t345, i32 0, i32 1
  store i64 %t343, ptr %t347
  %t348 = getelementptr { i64, i64, i64 }, ptr %t345, i32 0, i32 2
  store i64 0, ptr %t348
  %t349 = call i64 @"k.Generator.declare"(i64 %t335, i64 %t338, i64 %t344)
  br label %step.298
step.298:
  %t350 = load i64, ptr %slot293
  %t351 = add i64 %t350, 1
  store i64 %t351, ptr %slot293
  br label %for.296
done.299:
  %t352 = load i64, ptr %slot1
  %t353 = load i64, ptr %slot68
  %t354 = inttoptr i64 %t353 to ptr
  %t355 = getelementptr { i64, i64 }, ptr %t354, i32 0, i32 1
  %t356 = load i64, ptr %t355
  %t357 = call i64 @"k.Generator.block"(i64 %t352, i64 %t356)
  %t358 = load i64, ptr %slot1
  %t359 = inttoptr i64 %t358 to ptr
  %t360 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t359, i32 0, i32 15
  %t361 = load i64, ptr %t360
  %t362 = call i64 @kern_list_pop(i64 %t361)
  %t364 = load i64, ptr %slot54
  store i64 %t364, ptr %slot363
  %t365 = icmp ne i64 %t364, 0
  br i1 %t365, label %right.366, label %logic.367
right.366:
  %t368 = load i64, ptr %slot1
  %t369 = inttoptr i64 %t368 to ptr
  %t370 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t369, i32 0, i32 20
  %t371 = load i64, ptr %t370
  store i64 %t371, ptr %slot363
  br label %logic.367
logic.367:
  %t372 = load i64, ptr %slot363
  store i64 %t372, ptr %slot54
  %t373 = load i64, ptr %slot1
  %t374 = load i64, ptr %slot11
  %t375 = call i64 @"k.Generator.branch"(i64 %t373, i64 %t374)
  %t376 = load i64, ptr %slot1
  %t377 = load i64, ptr %slot76
  %t378 = call i64 @"k.Generator.start_block"(i64 %t376, i64 %t377)
  br label %step.63
step.63:
  %t379 = load i64, ptr %slot58
  %t380 = add i64 %t379, 1
  store i64 %t380, ptr %slot58
  br label %for.61
done.64:
  %t381 = load i64, ptr %slot55
  store i64 %t381, ptr %slot382
  %t384 = load i64, ptr %slot32
  store i64 %t384, ptr %slot383
  %t385 = icmp ne i64 %t384, 0
  br i1 %t385, label %right.386, label %logic.387
right.386:
  %t388 = load i64, ptr %slot55
  %t389 = xor i64 %t388, 1
  store i64 %t389, ptr %slot383
  br label %logic.387
logic.387:
  %t390 = load i64, ptr %slot383
  %t391 = icmp ne i64 %t390, 0
  br i1 %t391, label %then.392, label %else.393
then.392:
  %t395 = call i64 @kern_list_new()
  store i64 %t395, ptr %slot396
  %t398 = load i64, ptr %slot34
  store i64 0, ptr %slot397
  %t399 = call i64 @kern_list_length(i64 %t398)
  br label %for.400
for.400:
  %t404 = load i64, ptr %slot397
  %t405 = icmp slt i64 %t404, %t399
  br i1 %t405, label %body.401, label %done.403
body.401:
  %t406 = call i64 @kern_list_get(i64 %t398, i64 %t404)
  store i64 %t406, ptr %slot407
  %t408 = load i64, ptr %slot57
  %t409 = load i64, ptr %slot407
  %t410 = inttoptr i64 %t409 to ptr
  %t411 = getelementptr { i64, i64 }, ptr %t410, i32 0, i32 0
  %t412 = load i64, ptr %t411
  %t413 = call i64 @kern_map_contains(i64 %t408, i64 %t412)
  %t414 = xor i64 %t413, 1
  %t415 = icmp ne i64 %t414, 0
  br i1 %t415, label %then.416, label %else.417
then.416:
  %t419 = load i64, ptr %slot396
  %t420 = load i64, ptr %slot407
  %t421 = inttoptr i64 %t420 to ptr
  %t422 = getelementptr { i64, i64 }, ptr %t421, i32 0, i32 0
  %t423 = load i64, ptr %t422
  call void @kern_list_append(i64 %t419, i64 %t423)
  br label %end.418
else.417:
  br label %end.418
end.418:
  br label %step.402
step.402:
  %t424 = load i64, ptr %slot397
  %t425 = add i64 %t424, 1
  store i64 %t425, ptr %slot397
  br label %for.400
done.403:
  %t426 = load i64, ptr %slot396
  %t427 = call i64 @kern_list_length(i64 %t426)
  %t428 = icmp sgt i64 %t427, 0
  %t429 = zext i1 %t428 to i64
  %t430 = icmp ne i64 %t429, 0
  br i1 %t430, label %then.431, label %else.432
then.431:
  %t434 = load i64, ptr %slot1
  %t435 = call i64 @kern_string_literal(ptr @.string.719, i64 21)
  %t436 = load i64, ptr %slot396
  %t437 = call i64 @kern_string_literal(ptr @.string.720, i64 2)
  %t438 = call i64 @kern_string_join(i64 %t436, i64 %t437)
  %t439 = call i64 @kern_string_concat(i64 %t435, i64 %t438)
  %t440 = call i64 @"k.Generator.fail"(i64 %t434, i64 %t439)
  br label %end.433
else.432:
  br label %end.433
end.433:
  store i64 1, ptr %slot382
  br label %end.394
else.393:
  br label %end.394
end.394:
  %t441 = load i64, ptr %slot1
  %t442 = call i64 @kern_string_literal(ptr @.string.721, i64 15)
  %t443 = call i64 @"k.Generator.string_literal"(i64 %t441, i64 %t442)
  store i64 %t443, ptr %slot444
  %t445 = load i64, ptr %slot1
  %t446 = call i64 @kern_string_literal(ptr @.string.722, i64 28)
  %t447 = load i64, ptr %slot444
  %t448 = call i64 @kern_string_concat(i64 %t446, i64 %t447)
  %t449 = call i64 @kern_string_literal(ptr @.string.723, i64 1)
  %t450 = call i64 @kern_string_concat(i64 %t448, i64 %t449)
  %t451 = call i64 @"k.Generator.out"(i64 %t445, i64 %t450)
  %t452 = load i64, ptr %slot1
  %t453 = call i64 @kern_string_literal(ptr @.string.724, i64 13)
  %t454 = call i64 @"k.Generator.out"(i64 %t452, i64 %t453)
  %t455 = load i64, ptr %slot1
  %t456 = inttoptr i64 %t455 to ptr
  %t457 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t456, i32 0, i32 20
  %t458 = load i64, ptr %t457
  store i64 1, ptr %t457
  %t459 = load i64, ptr %slot1
  %t460 = load i64, ptr %slot11
  %t461 = call i64 @"k.Generator.start_block"(i64 %t459, i64 %t460)
  %t463 = load i64, ptr %slot54
  store i64 %t463, ptr %slot462
  %t464 = icmp ne i64 %t463, 0
  br i1 %t464, label %right.465, label %logic.466
right.465:
  %t467 = load i64, ptr %slot382
  store i64 %t467, ptr %slot462
  br label %logic.466
logic.466:
  %t468 = load i64, ptr %slot462
  %t469 = icmp ne i64 %t468, 0
  br i1 %t469, label %then.470, label %else.471
then.470:
  %t473 = load i64, ptr %slot1
  %t474 = call i64 @kern_string_literal(ptr @.string.725, i64 13)
  %t475 = call i64 @"k.Generator.out"(i64 %t473, i64 %t474)
  %t476 = load i64, ptr %slot1
  %t477 = inttoptr i64 %t476 to ptr
  %t478 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t477, i32 0, i32 20
  %t479 = load i64, ptr %t478
  store i64 1, ptr %t478
  br label %end.472
else.471:
  br label %end.472
end.472:
  ret i64 0
}

define internal i64 @"k.Generator.field_index"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot23 = alloca i64
  %slot24 = alloca i64
  %slot33 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 1
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_map_contains(i64 %t7, i64 %t8)
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot1
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t15, i32 0, i32 1
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot2
  %t19 = call i64 @kern_map_get(i64 %t17, i64 %t18)
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64 }, ptr %t20, i32 0, i32 0
  %t22 = load i64, ptr %t21
  store i64 %t22, ptr %slot23
  %t25 = load i64, ptr %slot23
  %t26 = call i64 @kern_list_length(i64 %t25)
  store i64 0, ptr %slot24
  br label %for.27
for.27:
  %t31 = load i64, ptr %slot24
  %t32 = icmp slt i64 %t31, %t26
  br i1 %t32, label %body.28, label %done.30
body.28:
  store i64 %t31, ptr %slot33
  %t34 = load i64, ptr %slot23
  %t35 = load i64, ptr %slot33
  %t36 = call i64 @kern_list_get(i64 %t34, i64 %t35)
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr { i64, i64, i64, i64 }, ptr %t37, i32 0, i32 0
  %t39 = load i64, ptr %t38
  %t40 = load i64, ptr %slot3
  %t41 = call i64 @kern_string_compare(i64 %t39, i64 %t40)
  %t42 = icmp eq i64 %t41, 0
  %t43 = zext i1 %t42 to i64
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %then.45, label %else.46
then.45:
  %t48 = load i64, ptr %slot33
  ret i64 %t48
else.46:
  br label %end.47
end.47:
  br label %step.29
step.29:
  %t49 = load i64, ptr %slot24
  %t50 = add i64 %t49, 1
  store i64 %t50, ptr %slot24
  br label %for.27
done.30:
  br label %end.13
else.12:
  br label %end.13
end.13:
  %t51 = load i64, ptr %slot1
  %t52 = load i64, ptr %slot2
  %t53 = call i64 @kern_string_literal(ptr @.string.726, i64 14)
  %t54 = call i64 @kern_string_concat(i64 %t52, i64 %t53)
  %t55 = load i64, ptr %slot3
  %t56 = call i64 @kern_string_concat(i64 %t54, i64 %t55)
  %t57 = call i64 @"k.Generator.fail"(i64 %t51, i64 %t56)
  ret i64 0
}

define internal i64 @"k.Generator.field_type"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 1
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_map_get(i64 %t7, i64 %t8)
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64 }, ptr %t10, i32 0, i32 0
  %t12 = load i64, ptr %t11
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot2
  %t15 = load i64, ptr %slot3
  %t16 = call i64 @"k.Generator.field_index"(i64 %t13, i64 %t14, i64 %t15)
  %t17 = call i64 @kern_list_get(i64 %t12, i64 %t16)
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64, i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  ret i64 %t20
}

define internal i64 @"k.Generator.float_type"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t3, i32 0, i32 22
  %t5 = load i64, ptr %t4
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %then.7, label %else.8
then.7:
  %t10 = call i64 @kern_string_literal(ptr @.string.727, i64 5)
  ret i64 %t10
else.8:
  br label %end.9
end.9:
  %t11 = call i64 @kern_string_literal(ptr @.string.728, i64 6)
  ret i64 %t11
}

define internal i64 @"k.Generator.to_double"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 22
  %t6 = load i64, ptr %t5
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = load i64, ptr %slot1
  %t12 = load i64, ptr %slot2
  %t13 = call i64 @"k.Generator.single"(i64 %t11, i64 %t12)
  ret i64 %t13
else.9:
  br label %end.10
end.10:
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_literal(ptr @.string.729, i64 12)
  %t16 = load i64, ptr %slot2
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = call i64 @kern_string_literal(ptr @.string.730, i64 10)
  %t19 = call i64 @kern_string_concat(i64 %t17, i64 %t18)
  %t20 = call i64 @"k.Generator.emit"(i64 %t14, i64 %t19)
  ret i64 %t20
}

define internal i64 @"k.Generator.from_double"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 22
  %t6 = load i64, ptr %t5
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = load i64, ptr %slot1
  %t12 = load i64, ptr %slot2
  %t13 = call i64 @"k.Generator.single_bits"(i64 %t11, i64 %t12)
  ret i64 %t13
else.9:
  br label %end.10
end.10:
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_literal(ptr @.string.731, i64 15)
  %t16 = load i64, ptr %slot2
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = call i64 @kern_string_literal(ptr @.string.732, i64 7)
  %t19 = call i64 @kern_string_concat(i64 %t17, i64 %t18)
  %t20 = call i64 @"k.Generator.emit"(i64 %t14, i64 %t19)
  ret i64 %t20
}

define internal i64 @"k.Generator.single"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot10 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.733, i64 10)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @kern_string_literal(ptr @.string.734, i64 7)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @"k.Generator.emit"(i64 %t3, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.735, i64 12)
  %t13 = load i64, ptr %slot10
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.736, i64 9)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = call i64 @"k.Generator.emit"(i64 %t11, i64 %t16)
  ret i64 %t17
}

define internal i64 @"k.Generator.single_bits"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot10 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.737, i64 14)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @kern_string_literal(ptr @.string.738, i64 7)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @"k.Generator.emit"(i64 %t3, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.739, i64 9)
  %t13 = load i64, ptr %slot10
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.740, i64 7)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = call i64 @"k.Generator.emit"(i64 %t11, i64 %t16)
  ret i64 %t17
}

define internal i64 @"k.Generator.float_literal"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot22 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 22
  %t6 = load i64, ptr %t5
  %t7 = xor i64 %t6, 1
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot2
  %t13 = call i64 @kern_string_from_int(i64 %t12)
  ret i64 %t13
else.10:
  br label %end.11
end.11:
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_literal(ptr @.string.741, i64 15)
  %t16 = load i64, ptr %slot2
  %t17 = call i64 @"k.hex_bits"(i64 %t16)
  %t18 = call i64 @kern_string_concat(i64 %t15, i64 %t17)
  %t19 = call i64 @kern_string_literal(ptr @.string.742, i64 9)
  %t20 = call i64 @kern_string_concat(i64 %t18, i64 %t19)
  %t21 = call i64 @"k.Generator.emit"(i64 %t14, i64 %t20)
  store i64 %t21, ptr %slot22
  %t23 = load i64, ptr %slot1
  %t24 = load i64, ptr %slot22
  %t25 = call i64 @"k.Generator.single_bits"(i64 %t23, i64 %t24)
  ret i64 %t25
}

define internal i64 @"k.Generator.as_double_bits"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot22 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 22
  %t6 = load i64, ptr %t5
  %t7 = xor i64 %t6, 1
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot2
  ret i64 %t12
else.10:
  br label %end.11
end.11:
  %t13 = load i64, ptr %slot1
  %t14 = call i64 @kern_string_literal(ptr @.string.743, i64 12)
  %t15 = load i64, ptr %slot1
  %t16 = load i64, ptr %slot2
  %t17 = call i64 @"k.Generator.single"(i64 %t15, i64 %t16)
  %t18 = call i64 @kern_string_concat(i64 %t14, i64 %t17)
  %t19 = call i64 @kern_string_literal(ptr @.string.744, i64 10)
  %t20 = call i64 @kern_string_concat(i64 %t18, i64 %t19)
  %t21 = call i64 @"k.Generator.emit"(i64 %t13, i64 %t20)
  store i64 %t21, ptr %slot22
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @kern_string_literal(ptr @.string.745, i64 15)
  %t25 = load i64, ptr %slot22
  %t26 = call i64 @kern_string_concat(i64 %t24, i64 %t25)
  %t27 = call i64 @kern_string_literal(ptr @.string.746, i64 7)
  %t28 = call i64 @kern_string_concat(i64 %t26, i64 %t27)
  %t29 = call i64 @"k.Generator.emit"(i64 %t23, i64 %t28)
  ret i64 %t29
}

define internal i64 @"k.Generator.arithmetic"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot34 = alloca i64
  %slot39 = alloca i64
  %slot41 = alloca i64
  %slot104 = alloca i64
  %slot115 = alloca i64
  %slot188 = alloca i64
  %slot235 = alloca i64
  %slot242 = alloca i64
  %slot259 = alloca i64
  %slot268 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t6 = load i64, ptr %slot3
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr { i64, i64 }, ptr %t7, i32 0, i32 1
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_string_literal(ptr @.string.747, i64 4)
  %t11 = call i64 @kern_string_compare(i64 %t9, i64 %t10)
  %t12 = icmp eq i64 %t11, 0
  %t13 = zext i1 %t12 to i64
  store i64 %t13, ptr %slot5
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %logic.16, label %right.15
right.15:
  %t17 = load i64, ptr %slot4
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_string_literal(ptr @.string.748, i64 4)
  %t22 = call i64 @kern_string_compare(i64 %t20, i64 %t21)
  %t23 = icmp eq i64 %t22, 0
  %t24 = zext i1 %t23 to i64
  store i64 %t24, ptr %slot5
  br label %logic.16
logic.16:
  %t25 = load i64, ptr %slot5
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %then.27, label %else.28
then.27:
  %t30 = load i64, ptr %slot1
  %t31 = load i64, ptr %slot3
  %t32 = call i64 @kern_string_literal(ptr @.string.749, i64 4)
  %t33 = call i64 @"k.Generator.coerce"(i64 %t30, i64 %t31, i64 %t32)
  store i64 %t33, ptr %slot34
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot4
  %t37 = call i64 @kern_string_literal(ptr @.string.750, i64 4)
  %t38 = call i64 @"k.Generator.coerce"(i64 %t35, i64 %t36, i64 %t37)
  store i64 %t38, ptr %slot39
  %t40 = call i64 @kern_string_literal(ptr @.string.751, i64 8)
  store i64 %t40, ptr %slot41
  %t42 = load i64, ptr %slot2
  %t43 = call i64 @kern_string_literal(ptr @.string.752, i64 1)
  %t44 = call i64 @kern_string_compare(i64 %t42, i64 %t43)
  %t45 = icmp eq i64 %t44, 0
  %t46 = zext i1 %t45 to i64
  %t47 = icmp ne i64 %t46, 0
  br i1 %t47, label %then.48, label %else.49
then.48:
  %t51 = call i64 @kern_string_literal(ptr @.string.753, i64 13)
  store i64 %t51, ptr %slot41
  br label %end.50
else.49:
  %t52 = load i64, ptr %slot2
  %t53 = call i64 @kern_string_literal(ptr @.string.754, i64 1)
  %t54 = call i64 @kern_string_compare(i64 %t52, i64 %t53)
  %t55 = icmp eq i64 %t54, 0
  %t56 = zext i1 %t55 to i64
  %t57 = icmp ne i64 %t56, 0
  br i1 %t57, label %then.58, label %else.59
then.58:
  %t61 = call i64 @kern_string_literal(ptr @.string.755, i64 13)
  store i64 %t61, ptr %slot41
  br label %end.60
else.59:
  %t62 = load i64, ptr %slot2
  %t63 = call i64 @kern_string_literal(ptr @.string.756, i64 1)
  %t64 = call i64 @kern_string_compare(i64 %t62, i64 %t63)
  %t65 = icmp eq i64 %t64, 0
  %t66 = zext i1 %t65 to i64
  %t67 = icmp ne i64 %t66, 0
  br i1 %t67, label %then.68, label %else.69
then.68:
  %t71 = call i64 @kern_string_literal(ptr @.string.757, i64 11)
  store i64 %t71, ptr %slot41
  br label %end.70
else.69:
  %t72 = load i64, ptr %slot2
  %t73 = call i64 @kern_string_literal(ptr @.string.758, i64 1)
  %t74 = call i64 @kern_string_compare(i64 %t72, i64 %t73)
  %t75 = icmp ne i64 %t74, 0
  %t76 = zext i1 %t75 to i64
  %t77 = icmp ne i64 %t76, 0
  br i1 %t77, label %then.78, label %else.79
then.78:
  %t81 = load i64, ptr %slot1
  %t82 = call i64 @kern_string_literal(ptr @.string.759, i64 13)
  %t83 = load i64, ptr %slot2
  %t84 = call i64 @kern_string_concat(i64 %t82, i64 %t83)
  %t85 = call i64 @kern_string_literal(ptr @.string.760, i64 8)
  %t86 = call i64 @kern_string_concat(i64 %t84, i64 %t85)
  %t87 = call i64 @"k.Generator.fail"(i64 %t81, i64 %t86)
  br label %end.80
else.79:
  br label %end.80
end.80:
  br label %end.70
end.70:
  br label %end.60
end.60:
  br label %end.50
end.50:
  %t88 = load i64, ptr %slot1
  %t89 = load i64, ptr %slot41
  %t90 = call i64 @kern_list_new()
  %t91 = load i64, ptr %slot34
  call void @kern_list_append(i64 %t90, i64 %t91)
  %t92 = load i64, ptr %slot39
  call void @kern_list_append(i64 %t90, i64 %t92)
  %t93 = call i64 @"k.Generator.call_library"(i64 %t88, i64 %t89, i64 %t90)
  ret i64 %t93
else.28:
  br label %end.29
end.29:
  %t94 = load i64, ptr %slot1
  %t95 = load i64, ptr %slot3
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = getelementptr { i64, i64 }, ptr %t96, i32 0, i32 1
  %t98 = load i64, ptr %t97
  %t99 = load i64, ptr %slot4
  %t100 = inttoptr i64 %t99 to ptr
  %t101 = getelementptr { i64, i64 }, ptr %t100, i32 0, i32 1
  %t102 = load i64, ptr %t101
  %t103 = call i64 @"k.Generator.check"(i64 %t94, i64 %t98, i64 %t102)
  store i64 %t103, ptr %slot104
  %t105 = load i64, ptr %slot104
  %t106 = call i64 @kern_string_literal(ptr @.string.761, i64 3)
  %t107 = call i64 @kern_string_compare(i64 %t105, i64 %t106)
  %t108 = icmp eq i64 %t107, 0
  %t109 = zext i1 %t108 to i64
  %t110 = icmp ne i64 %t109, 0
  br i1 %t110, label %then.111, label %else.112
then.111:
  %t114 = call i64 @kern_string_literal(ptr @.string.762, i64 3)
  store i64 %t114, ptr %slot115
  %t116 = load i64, ptr %slot2
  %t117 = call i64 @kern_string_literal(ptr @.string.763, i64 1)
  %t118 = call i64 @kern_string_compare(i64 %t116, i64 %t117)
  %t119 = icmp eq i64 %t118, 0
  %t120 = zext i1 %t119 to i64
  %t121 = icmp ne i64 %t120, 0
  br i1 %t121, label %then.122, label %else.123
then.122:
  %t125 = call i64 @kern_string_literal(ptr @.string.764, i64 3)
  store i64 %t125, ptr %slot115
  br label %end.124
else.123:
  %t126 = load i64, ptr %slot2
  %t127 = call i64 @kern_string_literal(ptr @.string.765, i64 1)
  %t128 = call i64 @kern_string_compare(i64 %t126, i64 %t127)
  %t129 = icmp eq i64 %t128, 0
  %t130 = zext i1 %t129 to i64
  %t131 = icmp ne i64 %t130, 0
  br i1 %t131, label %then.132, label %else.133
then.132:
  %t135 = call i64 @kern_string_literal(ptr @.string.766, i64 3)
  store i64 %t135, ptr %slot115
  br label %end.134
else.133:
  %t136 = load i64, ptr %slot2
  %t137 = call i64 @kern_string_literal(ptr @.string.767, i64 1)
  %t138 = call i64 @kern_string_compare(i64 %t136, i64 %t137)
  %t139 = icmp eq i64 %t138, 0
  %t140 = zext i1 %t139 to i64
  %t141 = icmp ne i64 %t140, 0
  br i1 %t141, label %then.142, label %else.143
then.142:
  %t145 = call i64 @kern_string_literal(ptr @.string.768, i64 4)
  store i64 %t145, ptr %slot115
  br label %end.144
else.143:
  %t146 = load i64, ptr %slot2
  %t147 = call i64 @kern_string_literal(ptr @.string.769, i64 1)
  %t148 = call i64 @kern_string_compare(i64 %t146, i64 %t147)
  %t149 = icmp eq i64 %t148, 0
  %t150 = zext i1 %t149 to i64
  %t151 = icmp ne i64 %t150, 0
  br i1 %t151, label %then.152, label %else.153
then.152:
  %t155 = call i64 @kern_string_literal(ptr @.string.770, i64 4)
  store i64 %t155, ptr %slot115
  br label %end.154
else.153:
  br label %end.154
end.154:
  br label %end.144
end.144:
  br label %end.134
end.134:
  br label %end.124
end.124:
  %t156 = load i64, ptr %slot1
  %t157 = load i64, ptr %slot115
  %t158 = call i64 @kern_string_literal(ptr @.string.771, i64 5)
  %t159 = call i64 @kern_string_concat(i64 %t157, i64 %t158)
  %t160 = load i64, ptr %slot3
  %t161 = inttoptr i64 %t160 to ptr
  %t162 = getelementptr { i64, i64 }, ptr %t161, i32 0, i32 0
  %t163 = load i64, ptr %t162
  %t164 = call i64 @kern_string_concat(i64 %t159, i64 %t163)
  %t165 = call i64 @kern_string_literal(ptr @.string.772, i64 2)
  %t166 = call i64 @kern_string_concat(i64 %t164, i64 %t165)
  %t167 = load i64, ptr %slot4
  %t168 = inttoptr i64 %t167 to ptr
  %t169 = getelementptr { i64, i64 }, ptr %t168, i32 0, i32 0
  %t170 = load i64, ptr %t169
  %t171 = call i64 @kern_string_concat(i64 %t166, i64 %t170)
  %t172 = call i64 @"k.Generator.emit"(i64 %t156, i64 %t171)
  %t173 = call i64 @kern_string_literal(ptr @.string.773, i64 3)
  %t174 = call i64 @kern_allocate(i64 16)
  %t175 = inttoptr i64 %t174 to ptr
  %t176 = getelementptr { i64, i64 }, ptr %t175, i32 0, i32 0
  store i64 %t172, ptr %t176
  %t177 = getelementptr { i64, i64 }, ptr %t175, i32 0, i32 1
  store i64 %t173, ptr %t177
  ret i64 %t174
else.112:
  br label %end.113
end.113:
  %t178 = load i64, ptr %slot104
  %t179 = call i64 @kern_string_literal(ptr @.string.774, i64 5)
  %t180 = call i64 @kern_string_compare(i64 %t178, i64 %t179)
  %t181 = icmp eq i64 %t180, 0
  %t182 = zext i1 %t181 to i64
  %t183 = icmp ne i64 %t182, 0
  br i1 %t183, label %then.184, label %else.185
then.184:
  %t187 = call i64 @kern_string_literal(ptr @.string.775, i64 4)
  store i64 %t187, ptr %slot188
  %t189 = load i64, ptr %slot2
  %t190 = call i64 @kern_string_literal(ptr @.string.776, i64 1)
  %t191 = call i64 @kern_string_compare(i64 %t189, i64 %t190)
  %t192 = icmp eq i64 %t191, 0
  %t193 = zext i1 %t192 to i64
  %t194 = icmp ne i64 %t193, 0
  br i1 %t194, label %then.195, label %else.196
then.195:
  %t198 = call i64 @kern_string_literal(ptr @.string.777, i64 4)
  store i64 %t198, ptr %slot188
  br label %end.197
else.196:
  %t199 = load i64, ptr %slot2
  %t200 = call i64 @kern_string_literal(ptr @.string.778, i64 1)
  %t201 = call i64 @kern_string_compare(i64 %t199, i64 %t200)
  %t202 = icmp eq i64 %t201, 0
  %t203 = zext i1 %t202 to i64
  %t204 = icmp ne i64 %t203, 0
  br i1 %t204, label %then.205, label %else.206
then.205:
  %t208 = call i64 @kern_string_literal(ptr @.string.779, i64 4)
  store i64 %t208, ptr %slot188
  br label %end.207
else.206:
  %t209 = load i64, ptr %slot2
  %t210 = call i64 @kern_string_literal(ptr @.string.780, i64 1)
  %t211 = call i64 @kern_string_compare(i64 %t209, i64 %t210)
  %t212 = icmp eq i64 %t211, 0
  %t213 = zext i1 %t212 to i64
  %t214 = icmp ne i64 %t213, 0
  br i1 %t214, label %then.215, label %else.216
then.215:
  %t218 = call i64 @kern_string_literal(ptr @.string.781, i64 4)
  store i64 %t218, ptr %slot188
  br label %end.217
else.216:
  %t219 = load i64, ptr %slot2
  %t220 = call i64 @kern_string_literal(ptr @.string.782, i64 1)
  %t221 = call i64 @kern_string_compare(i64 %t219, i64 %t220)
  %t222 = icmp eq i64 %t221, 0
  %t223 = zext i1 %t222 to i64
  %t224 = icmp ne i64 %t223, 0
  br i1 %t224, label %then.225, label %else.226
then.225:
  %t228 = call i64 @kern_string_literal(ptr @.string.783, i64 4)
  store i64 %t228, ptr %slot188
  br label %end.227
else.226:
  br label %end.227
end.227:
  br label %end.217
end.217:
  br label %end.207
end.207:
  br label %end.197
end.197:
  %t229 = load i64, ptr %slot1
  %t230 = load i64, ptr %slot3
  %t231 = inttoptr i64 %t230 to ptr
  %t232 = getelementptr { i64, i64 }, ptr %t231, i32 0, i32 0
  %t233 = load i64, ptr %t232
  %t234 = call i64 @"k.Generator.to_double"(i64 %t229, i64 %t233)
  store i64 %t234, ptr %slot235
  %t236 = load i64, ptr %slot1
  %t237 = load i64, ptr %slot4
  %t238 = inttoptr i64 %t237 to ptr
  %t239 = getelementptr { i64, i64 }, ptr %t238, i32 0, i32 0
  %t240 = load i64, ptr %t239
  %t241 = call i64 @"k.Generator.to_double"(i64 %t236, i64 %t240)
  store i64 %t241, ptr %slot242
  %t243 = load i64, ptr %slot1
  %t244 = load i64, ptr %slot188
  %t245 = call i64 @kern_string_literal(ptr @.string.784, i64 1)
  %t246 = call i64 @kern_string_concat(i64 %t244, i64 %t245)
  %t247 = load i64, ptr %slot1
  %t248 = call i64 @"k.Generator.float_type"(i64 %t247)
  %t249 = call i64 @kern_string_concat(i64 %t246, i64 %t248)
  %t250 = call i64 @kern_string_literal(ptr @.string.785, i64 1)
  %t251 = call i64 @kern_string_concat(i64 %t249, i64 %t250)
  %t252 = load i64, ptr %slot235
  %t253 = call i64 @kern_string_concat(i64 %t251, i64 %t252)
  %t254 = call i64 @kern_string_literal(ptr @.string.786, i64 2)
  %t255 = call i64 @kern_string_concat(i64 %t253, i64 %t254)
  %t256 = load i64, ptr %slot242
  %t257 = call i64 @kern_string_concat(i64 %t255, i64 %t256)
  %t258 = call i64 @"k.Generator.emit"(i64 %t243, i64 %t257)
  store i64 %t258, ptr %slot259
  %t260 = load i64, ptr %slot1
  %t261 = load i64, ptr %slot259
  %t262 = call i64 @"k.Generator.from_double"(i64 %t260, i64 %t261)
  %t263 = call i64 @kern_string_literal(ptr @.string.787, i64 5)
  %t264 = call i64 @kern_allocate(i64 16)
  %t265 = inttoptr i64 %t264 to ptr
  %t266 = getelementptr { i64, i64 }, ptr %t265, i32 0, i32 0
  store i64 %t262, ptr %t266
  %t267 = getelementptr { i64, i64 }, ptr %t265, i32 0, i32 1
  store i64 %t263, ptr %t267
  ret i64 %t264
else.185:
  br label %end.186
end.186:
  %t269 = load i64, ptr %slot104
  %t270 = call i64 @kern_string_literal(ptr @.string.788, i64 6)
  %t271 = call i64 @kern_string_compare(i64 %t269, i64 %t270)
  %t272 = icmp eq i64 %t271, 0
  %t273 = zext i1 %t272 to i64
  store i64 %t273, ptr %slot268
  %t274 = icmp ne i64 %t273, 0
  br i1 %t274, label %right.275, label %logic.276
right.275:
  %t277 = load i64, ptr %slot2
  %t278 = call i64 @kern_string_literal(ptr @.string.789, i64 1)
  %t279 = call i64 @kern_string_compare(i64 %t277, i64 %t278)
  %t280 = icmp eq i64 %t279, 0
  %t281 = zext i1 %t280 to i64
  store i64 %t281, ptr %slot268
  br label %logic.276
logic.276:
  %t282 = load i64, ptr %slot268
  %t283 = icmp ne i64 %t282, 0
  br i1 %t283, label %then.284, label %else.285
then.284:
  %t287 = load i64, ptr %slot1
  %t288 = call i64 @kern_string_literal(ptr @.string.790, i64 18)
  %t289 = call i64 @kern_list_new()
  %t290 = load i64, ptr %slot3
  %t291 = inttoptr i64 %t290 to ptr
  %t292 = getelementptr { i64, i64 }, ptr %t291, i32 0, i32 0
  %t293 = load i64, ptr %t292
  call void @kern_list_append(i64 %t289, i64 %t293)
  %t294 = load i64, ptr %slot4
  %t295 = inttoptr i64 %t294 to ptr
  %t296 = getelementptr { i64, i64 }, ptr %t295, i32 0, i32 0
  %t297 = load i64, ptr %t296
  call void @kern_list_append(i64 %t289, i64 %t297)
  %t298 = call i64 @"k.Generator.call"(i64 %t287, i64 %t288, i64 %t289)
  %t299 = call i64 @kern_string_literal(ptr @.string.791, i64 6)
  %t300 = call i64 @kern_allocate(i64 16)
  %t301 = inttoptr i64 %t300 to ptr
  %t302 = getelementptr { i64, i64 }, ptr %t301, i32 0, i32 0
  store i64 %t298, ptr %t302
  %t303 = getelementptr { i64, i64 }, ptr %t301, i32 0, i32 1
  store i64 %t299, ptr %t303
  ret i64 %t300
else.285:
  br label %end.286
end.286:
  %t304 = load i64, ptr %slot1
  %t305 = call i64 @kern_string_literal(ptr @.string.792, i64 13)
  %t306 = load i64, ptr %slot2
  %t307 = call i64 @kern_string_concat(i64 %t305, i64 %t306)
  %t308 = call i64 @kern_string_literal(ptr @.string.793, i64 4)
  %t309 = call i64 @kern_string_concat(i64 %t307, i64 %t308)
  %t310 = load i64, ptr %slot104
  %t311 = call i64 @kern_string_concat(i64 %t309, i64 %t310)
  %t312 = call i64 @"k.Generator.fail"(i64 %t304, i64 %t311)
  %t313 = load i64, ptr %slot3
  ret i64 %t313
}

define internal i64 @"k.Generator.integer_predicate"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @kern_string_literal(ptr @.string.794, i64 2)
  %t5 = call i64 @kern_string_compare(i64 %t3, i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = call i64 @kern_string_literal(ptr @.string.795, i64 2)
  ret i64 %t12
else.10:
  br label %end.11
end.11:
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @kern_string_literal(ptr @.string.796, i64 2)
  %t15 = call i64 @kern_string_compare(i64 %t13, i64 %t14)
  %t16 = icmp eq i64 %t15, 0
  %t17 = zext i1 %t16 to i64
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %then.19, label %else.20
then.19:
  %t22 = call i64 @kern_string_literal(ptr @.string.797, i64 2)
  ret i64 %t22
else.20:
  br label %end.21
end.21:
  %t23 = load i64, ptr %slot2
  %t24 = call i64 @kern_string_literal(ptr @.string.798, i64 1)
  %t25 = call i64 @kern_string_compare(i64 %t23, i64 %t24)
  %t26 = icmp eq i64 %t25, 0
  %t27 = zext i1 %t26 to i64
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %then.29, label %else.30
then.29:
  %t32 = call i64 @kern_string_literal(ptr @.string.799, i64 3)
  ret i64 %t32
else.30:
  br label %end.31
end.31:
  %t33 = load i64, ptr %slot2
  %t34 = call i64 @kern_string_literal(ptr @.string.800, i64 2)
  %t35 = call i64 @kern_string_compare(i64 %t33, i64 %t34)
  %t36 = icmp eq i64 %t35, 0
  %t37 = zext i1 %t36 to i64
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = call i64 @kern_string_literal(ptr @.string.801, i64 3)
  ret i64 %t42
else.40:
  br label %end.41
end.41:
  %t43 = load i64, ptr %slot2
  %t44 = call i64 @kern_string_literal(ptr @.string.802, i64 1)
  %t45 = call i64 @kern_string_compare(i64 %t43, i64 %t44)
  %t46 = icmp eq i64 %t45, 0
  %t47 = zext i1 %t46 to i64
  %t48 = icmp ne i64 %t47, 0
  br i1 %t48, label %then.49, label %else.50
then.49:
  %t52 = call i64 @kern_string_literal(ptr @.string.803, i64 3)
  ret i64 %t52
else.50:
  br label %end.51
end.51:
  %t53 = call i64 @kern_string_literal(ptr @.string.804, i64 3)
  ret i64 %t53
}

define internal i64 @"k.Generator.compare"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot12 = alloca i64
  %slot23 = alloca i64
  %slot25 = alloca i64
  %slot26 = alloca i64
  %slot76 = alloca i64
  %slot133 = alloca i64
  %slot140 = alloca i64
  %slot180 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot3
  %t7 = call i64 @"k.Generator.detach_value"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = load i64, ptr %slot4
  %t11 = call i64 @"k.Generator.detach_value"(i64 %t9, i64 %t10)
  store i64 %t11, ptr %slot12
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot8
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr { i64, i64 }, ptr %t15, i32 0, i32 1
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot12
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64 }, ptr %t19, i32 0, i32 1
  %t21 = load i64, ptr %t20
  %t22 = call i64 @"k.Generator.check"(i64 %t13, i64 %t17, i64 %t21)
  store i64 %t22, ptr %slot23
  %t24 = call i64 @kern_string_literal(ptr @.string.805, i64 0)
  store i64 %t24, ptr %slot25
  %t27 = load i64, ptr %slot23
  %t28 = call i64 @kern_string_literal(ptr @.string.806, i64 3)
  %t29 = call i64 @kern_string_compare(i64 %t27, i64 %t28)
  %t30 = icmp eq i64 %t29, 0
  %t31 = zext i1 %t30 to i64
  store i64 %t31, ptr %slot26
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %logic.34, label %right.33
right.33:
  %t35 = load i64, ptr %slot23
  %t36 = call i64 @kern_string_literal(ptr @.string.807, i64 4)
  %t37 = call i64 @kern_string_compare(i64 %t35, i64 %t36)
  %t38 = icmp eq i64 %t37, 0
  %t39 = zext i1 %t38 to i64
  store i64 %t39, ptr %slot26
  br label %logic.34
logic.34:
  %t40 = load i64, ptr %slot26
  %t41 = icmp ne i64 %t40, 0
  br i1 %t41, label %then.42, label %else.43
then.42:
  %t45 = load i64, ptr %slot1
  %t46 = call i64 @kern_string_literal(ptr @.string.808, i64 5)
  %t47 = load i64, ptr %slot1
  %t48 = load i64, ptr %slot2
  %t49 = call i64 @"k.Generator.integer_predicate"(i64 %t47, i64 %t48)
  %t50 = call i64 @kern_string_concat(i64 %t46, i64 %t49)
  %t51 = call i64 @kern_string_literal(ptr @.string.809, i64 5)
  %t52 = call i64 @kern_string_concat(i64 %t50, i64 %t51)
  %t53 = load i64, ptr %slot8
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = getelementptr { i64, i64 }, ptr %t54, i32 0, i32 0
  %t56 = load i64, ptr %t55
  %t57 = call i64 @kern_string_concat(i64 %t52, i64 %t56)
  %t58 = call i64 @kern_string_literal(ptr @.string.810, i64 2)
  %t59 = call i64 @kern_string_concat(i64 %t57, i64 %t58)
  %t60 = load i64, ptr %slot12
  %t61 = inttoptr i64 %t60 to ptr
  %t62 = getelementptr { i64, i64 }, ptr %t61, i32 0, i32 0
  %t63 = load i64, ptr %t62
  %t64 = call i64 @kern_string_concat(i64 %t59, i64 %t63)
  %t65 = call i64 @"k.Generator.emit"(i64 %t45, i64 %t64)
  store i64 %t65, ptr %slot25
  br label %end.44
else.43:
  %t66 = load i64, ptr %slot23
  %t67 = call i64 @kern_string_literal(ptr @.string.811, i64 5)
  %t68 = call i64 @kern_string_compare(i64 %t66, i64 %t67)
  %t69 = icmp eq i64 %t68, 0
  %t70 = zext i1 %t69 to i64
  %t71 = icmp ne i64 %t70, 0
  br i1 %t71, label %then.72, label %else.73
then.72:
  %t75 = call i64 @kern_string_literal(ptr @.string.812, i64 3)
  store i64 %t75, ptr %slot76
  %t77 = load i64, ptr %slot2
  %t78 = call i64 @kern_string_literal(ptr @.string.813, i64 2)
  %t79 = call i64 @kern_string_compare(i64 %t77, i64 %t78)
  %t80 = icmp eq i64 %t79, 0
  %t81 = zext i1 %t80 to i64
  %t82 = icmp ne i64 %t81, 0
  br i1 %t82, label %then.83, label %else.84
then.83:
  %t86 = call i64 @kern_string_literal(ptr @.string.814, i64 3)
  store i64 %t86, ptr %slot76
  br label %end.85
else.84:
  %t87 = load i64, ptr %slot2
  %t88 = call i64 @kern_string_literal(ptr @.string.815, i64 2)
  %t89 = call i64 @kern_string_compare(i64 %t87, i64 %t88)
  %t90 = icmp eq i64 %t89, 0
  %t91 = zext i1 %t90 to i64
  %t92 = icmp ne i64 %t91, 0
  br i1 %t92, label %then.93, label %else.94
then.93:
  %t96 = call i64 @kern_string_literal(ptr @.string.816, i64 3)
  store i64 %t96, ptr %slot76
  br label %end.95
else.94:
  %t97 = load i64, ptr %slot2
  %t98 = call i64 @kern_string_literal(ptr @.string.817, i64 1)
  %t99 = call i64 @kern_string_compare(i64 %t97, i64 %t98)
  %t100 = icmp eq i64 %t99, 0
  %t101 = zext i1 %t100 to i64
  %t102 = icmp ne i64 %t101, 0
  br i1 %t102, label %then.103, label %else.104
then.103:
  %t106 = call i64 @kern_string_literal(ptr @.string.818, i64 3)
  store i64 %t106, ptr %slot76
  br label %end.105
else.104:
  %t107 = load i64, ptr %slot2
  %t108 = call i64 @kern_string_literal(ptr @.string.819, i64 2)
  %t109 = call i64 @kern_string_compare(i64 %t107, i64 %t108)
  %t110 = icmp eq i64 %t109, 0
  %t111 = zext i1 %t110 to i64
  %t112 = icmp ne i64 %t111, 0
  br i1 %t112, label %then.113, label %else.114
then.113:
  %t116 = call i64 @kern_string_literal(ptr @.string.820, i64 3)
  store i64 %t116, ptr %slot76
  br label %end.115
else.114:
  %t117 = load i64, ptr %slot2
  %t118 = call i64 @kern_string_literal(ptr @.string.821, i64 1)
  %t119 = call i64 @kern_string_compare(i64 %t117, i64 %t118)
  %t120 = icmp eq i64 %t119, 0
  %t121 = zext i1 %t120 to i64
  %t122 = icmp ne i64 %t121, 0
  br i1 %t122, label %then.123, label %else.124
then.123:
  %t126 = call i64 @kern_string_literal(ptr @.string.822, i64 3)
  store i64 %t126, ptr %slot76
  br label %end.125
else.124:
  br label %end.125
end.125:
  br label %end.115
end.115:
  br label %end.105
end.105:
  br label %end.95
end.95:
  br label %end.85
end.85:
  %t127 = load i64, ptr %slot1
  %t128 = load i64, ptr %slot8
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = getelementptr { i64, i64 }, ptr %t129, i32 0, i32 0
  %t131 = load i64, ptr %t130
  %t132 = call i64 @"k.Generator.to_double"(i64 %t127, i64 %t131)
  store i64 %t132, ptr %slot133
  %t134 = load i64, ptr %slot1
  %t135 = load i64, ptr %slot12
  %t136 = inttoptr i64 %t135 to ptr
  %t137 = getelementptr { i64, i64 }, ptr %t136, i32 0, i32 0
  %t138 = load i64, ptr %t137
  %t139 = call i64 @"k.Generator.to_double"(i64 %t134, i64 %t138)
  store i64 %t139, ptr %slot140
  %t141 = load i64, ptr %slot1
  %t142 = call i64 @kern_string_literal(ptr @.string.823, i64 5)
  %t143 = load i64, ptr %slot76
  %t144 = call i64 @kern_string_concat(i64 %t142, i64 %t143)
  %t145 = call i64 @kern_string_literal(ptr @.string.824, i64 1)
  %t146 = call i64 @kern_string_concat(i64 %t144, i64 %t145)
  %t147 = load i64, ptr %slot1
  %t148 = call i64 @"k.Generator.float_type"(i64 %t147)
  %t149 = call i64 @kern_string_concat(i64 %t146, i64 %t148)
  %t150 = call i64 @kern_string_literal(ptr @.string.825, i64 1)
  %t151 = call i64 @kern_string_concat(i64 %t149, i64 %t150)
  %t152 = load i64, ptr %slot133
  %t153 = call i64 @kern_string_concat(i64 %t151, i64 %t152)
  %t154 = call i64 @kern_string_literal(ptr @.string.826, i64 2)
  %t155 = call i64 @kern_string_concat(i64 %t153, i64 %t154)
  %t156 = load i64, ptr %slot140
  %t157 = call i64 @kern_string_concat(i64 %t155, i64 %t156)
  %t158 = call i64 @"k.Generator.emit"(i64 %t141, i64 %t157)
  store i64 %t158, ptr %slot25
  br label %end.74
else.73:
  %t159 = load i64, ptr %slot23
  %t160 = call i64 @kern_string_literal(ptr @.string.827, i64 6)
  %t161 = call i64 @kern_string_compare(i64 %t159, i64 %t160)
  %t162 = icmp eq i64 %t161, 0
  %t163 = zext i1 %t162 to i64
  %t164 = icmp ne i64 %t163, 0
  br i1 %t164, label %then.165, label %else.166
then.165:
  %t168 = load i64, ptr %slot1
  %t169 = call i64 @kern_string_literal(ptr @.string.828, i64 19)
  %t170 = call i64 @kern_list_new()
  %t171 = load i64, ptr %slot8
  %t172 = inttoptr i64 %t171 to ptr
  %t173 = getelementptr { i64, i64 }, ptr %t172, i32 0, i32 0
  %t174 = load i64, ptr %t173
  call void @kern_list_append(i64 %t170, i64 %t174)
  %t175 = load i64, ptr %slot12
  %t176 = inttoptr i64 %t175 to ptr
  %t177 = getelementptr { i64, i64 }, ptr %t176, i32 0, i32 0
  %t178 = load i64, ptr %t177
  call void @kern_list_append(i64 %t170, i64 %t178)
  %t179 = call i64 @"k.Generator.call"(i64 %t168, i64 %t169, i64 %t170)
  store i64 %t179, ptr %slot180
  %t181 = load i64, ptr %slot1
  %t182 = call i64 @kern_string_literal(ptr @.string.829, i64 5)
  %t183 = load i64, ptr %slot1
  %t184 = load i64, ptr %slot2
  %t185 = call i64 @"k.Generator.integer_predicate"(i64 %t183, i64 %t184)
  %t186 = call i64 @kern_string_concat(i64 %t182, i64 %t185)
  %t187 = call i64 @kern_string_literal(ptr @.string.830, i64 5)
  %t188 = call i64 @kern_string_concat(i64 %t186, i64 %t187)
  %t189 = load i64, ptr %slot180
  %t190 = call i64 @kern_string_concat(i64 %t188, i64 %t189)
  %t191 = call i64 @kern_string_literal(ptr @.string.831, i64 3)
  %t192 = call i64 @kern_string_concat(i64 %t190, i64 %t191)
  %t193 = call i64 @"k.Generator.emit"(i64 %t181, i64 %t192)
  store i64 %t193, ptr %slot25
  br label %end.167
else.166:
  %t194 = load i64, ptr %slot1
  %t195 = call i64 @kern_string_literal(ptr @.string.832, i64 15)
  %t196 = load i64, ptr %slot23
  %t197 = call i64 @kern_string_concat(i64 %t195, i64 %t196)
  %t198 = call i64 @"k.Generator.fail"(i64 %t194, i64 %t197)
  br label %end.167
end.167:
  br label %end.74
end.74:
  br label %end.44
end.44:
  %t199 = load i64, ptr %slot1
  %t200 = call i64 @kern_string_literal(ptr @.string.833, i64 8)
  %t201 = load i64, ptr %slot25
  %t202 = call i64 @kern_string_concat(i64 %t200, i64 %t201)
  %t203 = call i64 @kern_string_literal(ptr @.string.834, i64 7)
  %t204 = call i64 @kern_string_concat(i64 %t202, i64 %t203)
  %t205 = call i64 @"k.Generator.emit"(i64 %t199, i64 %t204)
  %t206 = call i64 @kern_string_literal(ptr @.string.835, i64 4)
  %t207 = call i64 @kern_allocate(i64 16)
  %t208 = inttoptr i64 %t207 to ptr
  %t209 = getelementptr { i64, i64 }, ptr %t208, i32 0, i32 0
  store i64 %t205, ptr %t209
  %t210 = getelementptr { i64, i64 }, ptr %t208, i32 0, i32 1
  store i64 %t206, ptr %t210
  ret i64 %t207
}

define internal i64 @"k.Generator.expression"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot24 = alloca i64
  %slot38 = alloca i64
  %slot53 = alloca i64
  %slot77 = alloca i64
  %slot92 = alloca i64
  %slot96 = alloca i64
  %slot107 = alloca i64
  %slot146 = alloca i64
  %slot176 = alloca i64
  %slot180 = alloca i64
  %slot191 = alloca i64
  %slot195 = alloca i64
  %slot199 = alloca i64
  %slot203 = alloca i64
  %slot233 = alloca i64
  %slot272 = alloca i64
  %slot296 = alloca i64
  %slot300 = alloca i64
  %slot311 = alloca i64
  %slot315 = alloca i64
  %slot319 = alloca i64
  %slot320 = alloca i64
  %slot347 = alloca i64
  %slot351 = alloca i64
  %slot352 = alloca i64
  %slot353 = alloca i64
  %slot354 = alloca i64
  %slot355 = alloca i64
  %slot429 = alloca i64
  %slot433 = alloca i64
  %slot437 = alloca i64
  %slot438 = alloca i64
  %slot465 = alloca i64
  %slot500 = alloca i64
  %slot537 = alloca i64
  %slot546 = alloca i64
  %slot601 = alloca i64
  %slot605 = alloca i64
  %slot609 = alloca i64
  %slot619 = alloca i64
  %slot623 = alloca i64
  %slot633 = alloca i64
  %slot637 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 1
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 21
  %t10 = load i64, ptr %t9
  store i64 %t6, ptr %t9
  %t11 = load i64, ptr %slot2
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64 }, ptr %t12, i32 0, i32 0
  %t14 = load i64, ptr %t13
  %t16 = inttoptr i64 %t14 to ptr
  %t17 = load i64, ptr %t16
  %t20 = icmp eq i64 %t17, 0
  br i1 %t20, label %case.18, label %next.19
case.18:
  %t21 = inttoptr i64 %t14 to ptr
  %t22 = getelementptr { i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  store i64 %t23, ptr %slot24
  %t25 = load i64, ptr %slot24
  %t26 = call i64 @kern_string_from_int(i64 %t25)
  %t27 = call i64 @kern_string_literal(ptr @.string.836, i64 3)
  %t28 = call i64 @kern_allocate(i64 16)
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr { i64, i64 }, ptr %t29, i32 0, i32 0
  store i64 %t26, ptr %t30
  %t31 = getelementptr { i64, i64 }, ptr %t29, i32 0, i32 1
  store i64 %t27, ptr %t31
  ret i64 %t28
next.19:
  %t34 = icmp eq i64 %t17, 1
  br i1 %t34, label %case.32, label %next.33
case.32:
  %t35 = inttoptr i64 %t14 to ptr
  %t36 = getelementptr { i64, i64 }, ptr %t35, i32 0, i32 1
  %t37 = load i64, ptr %t36
  store i64 %t37, ptr %slot38
  %t39 = load i64, ptr %slot1
  %t40 = load i64, ptr %slot38
  %t41 = call i64 @"k.Generator.float_literal"(i64 %t39, i64 %t40)
  %t42 = call i64 @kern_string_literal(ptr @.string.837, i64 5)
  %t43 = call i64 @kern_allocate(i64 16)
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr { i64, i64 }, ptr %t44, i32 0, i32 0
  store i64 %t41, ptr %t45
  %t46 = getelementptr { i64, i64 }, ptr %t44, i32 0, i32 1
  store i64 %t42, ptr %t46
  ret i64 %t43
next.33:
  %t49 = icmp eq i64 %t17, 3
  br i1 %t49, label %case.47, label %next.48
case.47:
  %t50 = inttoptr i64 %t14 to ptr
  %t51 = getelementptr { i64, i64 }, ptr %t50, i32 0, i32 1
  %t52 = load i64, ptr %t51
  store i64 %t52, ptr %slot53
  %t54 = load i64, ptr %slot53
  %t55 = icmp ne i64 %t54, 0
  br i1 %t55, label %then.56, label %else.57
then.56:
  %t59 = call i64 @kern_string_literal(ptr @.string.838, i64 1)
  %t60 = call i64 @kern_string_literal(ptr @.string.839, i64 4)
  %t61 = call i64 @kern_allocate(i64 16)
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr { i64, i64 }, ptr %t62, i32 0, i32 0
  store i64 %t59, ptr %t63
  %t64 = getelementptr { i64, i64 }, ptr %t62, i32 0, i32 1
  store i64 %t60, ptr %t64
  ret i64 %t61
else.57:
  br label %end.58
end.58:
  %t65 = call i64 @kern_string_literal(ptr @.string.840, i64 1)
  %t66 = call i64 @kern_string_literal(ptr @.string.841, i64 4)
  %t67 = call i64 @kern_allocate(i64 16)
  %t68 = inttoptr i64 %t67 to ptr
  %t69 = getelementptr { i64, i64 }, ptr %t68, i32 0, i32 0
  store i64 %t65, ptr %t69
  %t70 = getelementptr { i64, i64 }, ptr %t68, i32 0, i32 1
  store i64 %t66, ptr %t70
  ret i64 %t67
next.48:
  %t73 = icmp eq i64 %t17, 2
  br i1 %t73, label %case.71, label %next.72
case.71:
  %t74 = inttoptr i64 %t14 to ptr
  %t75 = getelementptr { i64, i64 }, ptr %t74, i32 0, i32 1
  %t76 = load i64, ptr %t75
  store i64 %t76, ptr %slot77
  %t78 = load i64, ptr %slot1
  %t79 = load i64, ptr %slot77
  %t80 = call i64 @"k.Generator.string_literal"(i64 %t78, i64 %t79)
  %t81 = call i64 @kern_string_literal(ptr @.string.842, i64 6)
  %t82 = call i64 @kern_allocate(i64 16)
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = getelementptr { i64, i64 }, ptr %t83, i32 0, i32 0
  store i64 %t80, ptr %t84
  %t85 = getelementptr { i64, i64 }, ptr %t83, i32 0, i32 1
  store i64 %t81, ptr %t85
  ret i64 %t82
next.72:
  %t88 = icmp eq i64 %t17, 4
  br i1 %t88, label %case.86, label %next.87
case.86:
  %t89 = inttoptr i64 %t14 to ptr
  %t90 = getelementptr { i64, i64 }, ptr %t89, i32 0, i32 1
  %t91 = load i64, ptr %t90
  store i64 %t91, ptr %slot92
  %t93 = load i64, ptr %slot1
  %t94 = load i64, ptr %slot92
  %t95 = call i64 @"k.Generator.lookup"(i64 %t93, i64 %t94)
  store i64 %t95, ptr %slot96
  %t97 = load i64, ptr %slot96
  %t99 = inttoptr i64 %t97 to ptr
  %t100 = load i64, ptr %t99
  %t103 = icmp eq i64 %t100, 1
  br i1 %t103, label %case.101, label %next.102
case.101:
  %t104 = inttoptr i64 %t97 to ptr
  %t105 = getelementptr { i64, i64 }, ptr %t104, i32 0, i32 1
  %t106 = load i64, ptr %t105
  store i64 %t106, ptr %slot107
  %t108 = load i64, ptr %slot1
  %t109 = load i64, ptr %slot107
  %t110 = inttoptr i64 %t109 to ptr
  %t111 = getelementptr { i64, i64, i64 }, ptr %t110, i32 0, i32 0
  %t112 = load i64, ptr %t111
  %t113 = load i64, ptr %slot107
  %t114 = inttoptr i64 %t113 to ptr
  %t115 = getelementptr { i64, i64, i64 }, ptr %t114, i32 0, i32 1
  %t116 = load i64, ptr %t115
  %t117 = call i64 @"k.Generator.load"(i64 %t108, i64 %t112, i64 %t116)
  %t118 = load i64, ptr %slot107
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = getelementptr { i64, i64, i64 }, ptr %t119, i32 0, i32 0
  %t121 = load i64, ptr %t120
  %t122 = call i64 @kern_allocate(i64 16)
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr { i64, i64 }, ptr %t123, i32 0, i32 0
  store i64 %t117, ptr %t124
  %t125 = getelementptr { i64, i64 }, ptr %t123, i32 0, i32 1
  store i64 %t121, ptr %t125
  ret i64 %t122
next.102:
  %t128 = icmp eq i64 %t100, 0
  br i1 %t128, label %case.126, label %next.127
case.126:
  br label %matched.98
next.127:
  %t129 = call i64 @kern_string_literal(ptr @.string.843, i64 15)
  call void @kern_panic(i64 %t129)
  unreachable
matched.98:
  %t130 = load i64, ptr %slot1
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t131, i32 0, i32 5
  %t133 = load i64, ptr %t132
  %t134 = load i64, ptr %slot92
  %t135 = call i64 @kern_map_contains(i64 %t133, i64 %t134)
  %t136 = icmp ne i64 %t135, 0
  br i1 %t136, label %then.137, label %else.138
then.137:
  %t140 = load i64, ptr %slot1
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t141, i32 0, i32 5
  %t143 = load i64, ptr %t142
  %t144 = load i64, ptr %slot92
  %t145 = call i64 @kern_map_get(i64 %t143, i64 %t144)
  store i64 %t145, ptr %slot146
  %t147 = load i64, ptr %slot1
  %t148 = load i64, ptr %slot146
  %t149 = inttoptr i64 %t148 to ptr
  %t150 = getelementptr { i64, i64 }, ptr %t149, i32 0, i32 0
  %t151 = load i64, ptr %t150
  %t152 = load i64, ptr %slot146
  %t153 = inttoptr i64 %t152 to ptr
  %t154 = getelementptr { i64, i64 }, ptr %t153, i32 0, i32 1
  %t155 = load i64, ptr %t154
  %t156 = call i64 @"k.Generator.load"(i64 %t147, i64 %t151, i64 %t155)
  %t157 = load i64, ptr %slot146
  %t158 = inttoptr i64 %t157 to ptr
  %t159 = getelementptr { i64, i64 }, ptr %t158, i32 0, i32 0
  %t160 = load i64, ptr %t159
  %t161 = call i64 @kern_allocate(i64 16)
  %t162 = inttoptr i64 %t161 to ptr
  %t163 = getelementptr { i64, i64 }, ptr %t162, i32 0, i32 0
  store i64 %t156, ptr %t163
  %t164 = getelementptr { i64, i64 }, ptr %t162, i32 0, i32 1
  store i64 %t160, ptr %t164
  ret i64 %t161
else.138:
  br label %end.139
end.139:
  %t165 = load i64, ptr %slot1
  %t166 = call i64 @kern_string_literal(ptr @.string.844, i64 13)
  %t167 = load i64, ptr %slot92
  %t168 = call i64 @kern_string_concat(i64 %t166, i64 %t167)
  %t169 = call i64 @"k.Generator.fail"(i64 %t165, i64 %t168)
  br label %matched.15
next.87:
  %t172 = icmp eq i64 %t17, 5
  br i1 %t172, label %case.170, label %next.171
case.170:
  %t173 = inttoptr i64 %t14 to ptr
  %t174 = getelementptr { i64, i64, i64 }, ptr %t173, i32 0, i32 1
  %t175 = load i64, ptr %t174
  store i64 %t175, ptr %slot176
  %t177 = inttoptr i64 %t14 to ptr
  %t178 = getelementptr { i64, i64, i64 }, ptr %t177, i32 0, i32 2
  %t179 = load i64, ptr %t178
  store i64 %t179, ptr %slot180
  %t181 = load i64, ptr %slot1
  %t182 = load i64, ptr %slot176
  %t183 = load i64, ptr %slot180
  %t184 = call i64 @"k.Generator.field_expression"(i64 %t181, i64 %t182, i64 %t183)
  ret i64 %t184
next.171:
  %t187 = icmp eq i64 %t17, 6
  br i1 %t187, label %case.185, label %next.186
case.185:
  %t188 = inttoptr i64 %t14 to ptr
  %t189 = getelementptr { i64, i64, i64 }, ptr %t188, i32 0, i32 1
  %t190 = load i64, ptr %t189
  store i64 %t190, ptr %slot191
  %t192 = inttoptr i64 %t14 to ptr
  %t193 = getelementptr { i64, i64, i64 }, ptr %t192, i32 0, i32 2
  %t194 = load i64, ptr %t193
  store i64 %t194, ptr %slot195
  %t196 = load i64, ptr %slot1
  %t197 = load i64, ptr %slot191
  %t198 = call i64 @"k.Generator.expression"(i64 %t196, i64 %t197)
  store i64 %t198, ptr %slot199
  %t200 = load i64, ptr %slot1
  %t201 = load i64, ptr %slot195
  %t202 = call i64 @"k.Generator.expression"(i64 %t200, i64 %t201)
  store i64 %t202, ptr %slot203
  %t204 = load i64, ptr %slot199
  %t205 = inttoptr i64 %t204 to ptr
  %t206 = getelementptr { i64, i64 }, ptr %t205, i32 0, i32 1
  %t207 = load i64, ptr %t206
  %t208 = call i64 @kern_string_literal(ptr @.string.845, i64 5)
  %t209 = call i64 @"k.starts_with"(i64 %t207, i64 %t208)
  %t210 = icmp ne i64 %t209, 0
  br i1 %t210, label %then.211, label %else.212
then.211:
  %t214 = load i64, ptr %slot1
  %t215 = call i64 @kern_string_literal(ptr @.string.846, i64 3)
  %t216 = load i64, ptr %slot203
  %t217 = inttoptr i64 %t216 to ptr
  %t218 = getelementptr { i64, i64 }, ptr %t217, i32 0, i32 1
  %t219 = load i64, ptr %t218
  %t220 = call i64 @"k.Generator.check"(i64 %t214, i64 %t215, i64 %t219)
  %t221 = load i64, ptr %slot1
  %t222 = call i64 @kern_string_literal(ptr @.string.847, i64 13)
  %t223 = call i64 @kern_list_new()
  %t224 = load i64, ptr %slot199
  %t225 = inttoptr i64 %t224 to ptr
  %t226 = getelementptr { i64, i64 }, ptr %t225, i32 0, i32 0
  %t227 = load i64, ptr %t226
  call void @kern_list_append(i64 %t223, i64 %t227)
  %t228 = load i64, ptr %slot203
  %t229 = inttoptr i64 %t228 to ptr
  %t230 = getelementptr { i64, i64 }, ptr %t229, i32 0, i32 0
  %t231 = load i64, ptr %t230
  call void @kern_list_append(i64 %t223, i64 %t231)
  %t232 = call i64 @"k.Generator.call"(i64 %t221, i64 %t222, i64 %t223)
  store i64 %t232, ptr %slot233
  %t234 = load i64, ptr %slot1
  %t235 = load i64, ptr %slot233
  %t236 = load i64, ptr %slot199
  %t237 = inttoptr i64 %t236 to ptr
  %t238 = getelementptr { i64, i64 }, ptr %t237, i32 0, i32 1
  %t239 = load i64, ptr %t238
  %t240 = call i64 @kern_string_literal(ptr @.string.848, i64 5)
  %t241 = call i64 @"k.inner_type"(i64 %t239, i64 %t240)
  %t242 = call i64 @"k.Generator.unbox"(i64 %t234, i64 %t235, i64 %t241)
  ret i64 %t242
else.212:
  br label %end.213
end.213:
  %t243 = load i64, ptr %slot199
  %t244 = inttoptr i64 %t243 to ptr
  %t245 = getelementptr { i64, i64 }, ptr %t244, i32 0, i32 1
  %t246 = load i64, ptr %t245
  %t247 = call i64 @kern_string_literal(ptr @.string.849, i64 4)
  %t248 = call i64 @"k.starts_with"(i64 %t246, i64 %t247)
  %t249 = icmp ne i64 %t248, 0
  br i1 %t249, label %then.250, label %else.251
then.250:
  %t253 = load i64, ptr %slot1
  %t254 = call i64 @kern_string_literal(ptr @.string.850, i64 6)
  %t255 = load i64, ptr %slot203
  %t256 = inttoptr i64 %t255 to ptr
  %t257 = getelementptr { i64, i64 }, ptr %t256, i32 0, i32 1
  %t258 = load i64, ptr %t257
  %t259 = call i64 @"k.Generator.check"(i64 %t253, i64 %t254, i64 %t258)
  %t260 = load i64, ptr %slot1
  %t261 = call i64 @kern_string_literal(ptr @.string.851, i64 12)
  %t262 = call i64 @kern_list_new()
  %t263 = load i64, ptr %slot199
  %t264 = inttoptr i64 %t263 to ptr
  %t265 = getelementptr { i64, i64 }, ptr %t264, i32 0, i32 0
  %t266 = load i64, ptr %t265
  call void @kern_list_append(i64 %t262, i64 %t266)
  %t267 = load i64, ptr %slot203
  %t268 = inttoptr i64 %t267 to ptr
  %t269 = getelementptr { i64, i64 }, ptr %t268, i32 0, i32 0
  %t270 = load i64, ptr %t269
  call void @kern_list_append(i64 %t262, i64 %t270)
  %t271 = call i64 @"k.Generator.call"(i64 %t260, i64 %t261, i64 %t262)
  store i64 %t271, ptr %slot272
  %t273 = load i64, ptr %slot1
  %t274 = load i64, ptr %slot272
  %t275 = load i64, ptr %slot199
  %t276 = inttoptr i64 %t275 to ptr
  %t277 = getelementptr { i64, i64 }, ptr %t276, i32 0, i32 1
  %t278 = load i64, ptr %t277
  %t279 = call i64 @kern_string_literal(ptr @.string.852, i64 4)
  %t280 = call i64 @"k.inner_type"(i64 %t278, i64 %t279)
  %t281 = call i64 @"k.Generator.unbox"(i64 %t273, i64 %t274, i64 %t280)
  ret i64 %t281
else.251:
  br label %end.252
end.252:
  %t282 = load i64, ptr %slot1
  %t283 = call i64 @kern_string_literal(ptr @.string.853, i64 13)
  %t284 = load i64, ptr %slot199
  %t285 = inttoptr i64 %t284 to ptr
  %t286 = getelementptr { i64, i64 }, ptr %t285, i32 0, i32 1
  %t287 = load i64, ptr %t286
  %t288 = call i64 @kern_string_concat(i64 %t283, i64 %t287)
  %t289 = call i64 @"k.Generator.fail"(i64 %t282, i64 %t288)
  br label %matched.15
next.186:
  %t292 = icmp eq i64 %t17, 7
  br i1 %t292, label %case.290, label %next.291
case.290:
  %t293 = inttoptr i64 %t14 to ptr
  %t294 = getelementptr { i64, i64, i64 }, ptr %t293, i32 0, i32 1
  %t295 = load i64, ptr %t294
  store i64 %t295, ptr %slot296
  %t297 = inttoptr i64 %t14 to ptr
  %t298 = getelementptr { i64, i64, i64 }, ptr %t297, i32 0, i32 2
  %t299 = load i64, ptr %t298
  store i64 %t299, ptr %slot300
  %t301 = load i64, ptr %slot1
  %t302 = load i64, ptr %slot296
  %t303 = load i64, ptr %slot300
  %t304 = call i64 @"k.Generator.call_expression"(i64 %t301, i64 %t302, i64 %t303)
  ret i64 %t304
next.291:
  %t307 = icmp eq i64 %t17, 8
  br i1 %t307, label %case.305, label %next.306
case.305:
  %t308 = inttoptr i64 %t14 to ptr
  %t309 = getelementptr { i64, i64, i64, i64 }, ptr %t308, i32 0, i32 1
  %t310 = load i64, ptr %t309
  store i64 %t310, ptr %slot311
  %t312 = inttoptr i64 %t14 to ptr
  %t313 = getelementptr { i64, i64, i64, i64 }, ptr %t312, i32 0, i32 2
  %t314 = load i64, ptr %t313
  store i64 %t314, ptr %slot315
  %t316 = inttoptr i64 %t14 to ptr
  %t317 = getelementptr { i64, i64, i64, i64 }, ptr %t316, i32 0, i32 3
  %t318 = load i64, ptr %t317
  store i64 %t318, ptr %slot319
  %t321 = load i64, ptr %slot311
  %t322 = call i64 @kern_string_literal(ptr @.string.854, i64 3)
  %t323 = call i64 @kern_string_compare(i64 %t321, i64 %t322)
  %t324 = icmp eq i64 %t323, 0
  %t325 = zext i1 %t324 to i64
  store i64 %t325, ptr %slot320
  %t326 = icmp ne i64 %t325, 0
  br i1 %t326, label %logic.328, label %right.327
right.327:
  %t329 = load i64, ptr %slot311
  %t330 = call i64 @kern_string_literal(ptr @.string.855, i64 2)
  %t331 = call i64 @kern_string_compare(i64 %t329, i64 %t330)
  %t332 = icmp eq i64 %t331, 0
  %t333 = zext i1 %t332 to i64
  store i64 %t333, ptr %slot320
  br label %logic.328
logic.328:
  %t334 = load i64, ptr %slot320
  %t335 = icmp ne i64 %t334, 0
  br i1 %t335, label %then.336, label %else.337
then.336:
  %t339 = load i64, ptr %slot1
  %t340 = load i64, ptr %slot311
  %t341 = load i64, ptr %slot315
  %t342 = load i64, ptr %slot319
  %t343 = call i64 @"k.Generator.logical"(i64 %t339, i64 %t340, i64 %t341, i64 %t342)
  ret i64 %t343
else.337:
  br label %end.338
end.338:
  %t344 = load i64, ptr %slot1
  %t345 = load i64, ptr %slot315
  %t346 = call i64 @"k.Generator.expression"(i64 %t344, i64 %t345)
  store i64 %t346, ptr %slot347
  %t348 = load i64, ptr %slot1
  %t349 = load i64, ptr %slot319
  %t350 = call i64 @"k.Generator.expression"(i64 %t348, i64 %t349)
  store i64 %t350, ptr %slot351
  %t356 = load i64, ptr %slot311
  %t357 = call i64 @kern_string_literal(ptr @.string.856, i64 1)
  %t358 = call i64 @kern_string_compare(i64 %t356, i64 %t357)
  %t359 = icmp eq i64 %t358, 0
  %t360 = zext i1 %t359 to i64
  store i64 %t360, ptr %slot355
  %t361 = icmp ne i64 %t360, 0
  br i1 %t361, label %logic.363, label %right.362
right.362:
  %t364 = load i64, ptr %slot311
  %t365 = call i64 @kern_string_literal(ptr @.string.857, i64 1)
  %t366 = call i64 @kern_string_compare(i64 %t364, i64 %t365)
  %t367 = icmp eq i64 %t366, 0
  %t368 = zext i1 %t367 to i64
  store i64 %t368, ptr %slot355
  br label %logic.363
logic.363:
  %t369 = load i64, ptr %slot355
  store i64 %t369, ptr %slot354
  %t370 = icmp ne i64 %t369, 0
  br i1 %t370, label %logic.372, label %right.371
right.371:
  %t373 = load i64, ptr %slot311
  %t374 = call i64 @kern_string_literal(ptr @.string.858, i64 1)
  %t375 = call i64 @kern_string_compare(i64 %t373, i64 %t374)
  %t376 = icmp eq i64 %t375, 0
  %t377 = zext i1 %t376 to i64
  store i64 %t377, ptr %slot354
  br label %logic.372
logic.372:
  %t378 = load i64, ptr %slot354
  store i64 %t378, ptr %slot353
  %t379 = icmp ne i64 %t378, 0
  br i1 %t379, label %logic.381, label %right.380
right.380:
  %t382 = load i64, ptr %slot311
  %t383 = call i64 @kern_string_literal(ptr @.string.859, i64 1)
  %t384 = call i64 @kern_string_compare(i64 %t382, i64 %t383)
  %t385 = icmp eq i64 %t384, 0
  %t386 = zext i1 %t385 to i64
  store i64 %t386, ptr %slot353
  br label %logic.381
logic.381:
  %t387 = load i64, ptr %slot353
  store i64 %t387, ptr %slot352
  %t388 = icmp ne i64 %t387, 0
  br i1 %t388, label %logic.390, label %right.389
right.389:
  %t391 = load i64, ptr %slot311
  %t392 = call i64 @kern_string_literal(ptr @.string.860, i64 1)
  %t393 = call i64 @kern_string_compare(i64 %t391, i64 %t392)
  %t394 = icmp eq i64 %t393, 0
  %t395 = zext i1 %t394 to i64
  store i64 %t395, ptr %slot352
  br label %logic.390
logic.390:
  %t396 = load i64, ptr %slot352
  %t397 = icmp ne i64 %t396, 0
  br i1 %t397, label %then.398, label %else.399
then.398:
  %t401 = load i64, ptr %slot1
  %t402 = load i64, ptr %slot311
  %t403 = load i64, ptr %slot347
  %t404 = load i64, ptr %slot351
  %t405 = call i64 @"k.Generator.arithmetic"(i64 %t401, i64 %t402, i64 %t403, i64 %t404)
  ret i64 %t405
else.399:
  br label %end.400
end.400:
  %t406 = load i64, ptr %slot311
  %t407 = call i64 @kern_string_literal(ptr @.string.861, i64 1)
  %t408 = call i64 @kern_string_compare(i64 %t406, i64 %t407)
  %t409 = icmp eq i64 %t408, 0
  %t410 = zext i1 %t409 to i64
  %t411 = icmp ne i64 %t410, 0
  br i1 %t411, label %then.412, label %else.413
then.412:
  %t415 = load i64, ptr %slot1
  %t416 = call i64 @kern_string_literal(ptr @.string.862, i64 43)
  %t417 = call i64 @"k.Generator.fail"(i64 %t415, i64 %t416)
  br label %end.414
else.413:
  br label %end.414
end.414:
  %t418 = load i64, ptr %slot1
  %t419 = load i64, ptr %slot311
  %t420 = load i64, ptr %slot347
  %t421 = load i64, ptr %slot351
  %t422 = call i64 @"k.Generator.compare"(i64 %t418, i64 %t419, i64 %t420, i64 %t421)
  ret i64 %t422
next.306:
  %t425 = icmp eq i64 %t17, 9
  br i1 %t425, label %case.423, label %next.424
case.423:
  %t426 = inttoptr i64 %t14 to ptr
  %t427 = getelementptr { i64, i64, i64 }, ptr %t426, i32 0, i32 1
  %t428 = load i64, ptr %t427
  store i64 %t428, ptr %slot429
  %t430 = inttoptr i64 %t14 to ptr
  %t431 = getelementptr { i64, i64, i64 }, ptr %t430, i32 0, i32 2
  %t432 = load i64, ptr %t431
  store i64 %t432, ptr %slot433
  %t434 = load i64, ptr %slot1
  %t435 = load i64, ptr %slot433
  %t436 = call i64 @"k.Generator.expression"(i64 %t434, i64 %t435)
  store i64 %t436, ptr %slot437
  %t439 = load i64, ptr %slot429
  %t440 = call i64 @kern_string_literal(ptr @.string.863, i64 1)
  %t441 = call i64 @kern_string_compare(i64 %t439, i64 %t440)
  %t442 = icmp eq i64 %t441, 0
  %t443 = zext i1 %t442 to i64
  store i64 %t443, ptr %slot438
  %t444 = icmp ne i64 %t443, 0
  br i1 %t444, label %right.445, label %logic.446
right.445:
  %t447 = load i64, ptr %slot437
  %t448 = inttoptr i64 %t447 to ptr
  %t449 = getelementptr { i64, i64 }, ptr %t448, i32 0, i32 1
  %t450 = load i64, ptr %t449
  %t451 = call i64 @kern_string_literal(ptr @.string.864, i64 4)
  %t452 = call i64 @kern_string_compare(i64 %t450, i64 %t451)
  %t453 = icmp eq i64 %t452, 0
  %t454 = zext i1 %t453 to i64
  store i64 %t454, ptr %slot438
  br label %logic.446
logic.446:
  %t455 = load i64, ptr %slot438
  %t456 = icmp ne i64 %t455, 0
  br i1 %t456, label %then.457, label %else.458
then.457:
  %t460 = load i64, ptr %slot1
  %t461 = call i64 @kern_string_literal(ptr @.string.865, i64 11)
  %t462 = call i64 @kern_list_new()
  %t463 = load i64, ptr %slot437
  call void @kern_list_append(i64 %t462, i64 %t463)
  %t464 = call i64 @"k.Generator.call_library"(i64 %t460, i64 %t461, i64 %t462)
  ret i64 %t464
else.458:
  br label %end.459
end.459:
  %t466 = load i64, ptr %slot429
  %t467 = call i64 @kern_string_literal(ptr @.string.866, i64 1)
  %t468 = call i64 @kern_string_compare(i64 %t466, i64 %t467)
  %t469 = icmp eq i64 %t468, 0
  %t470 = zext i1 %t469 to i64
  store i64 %t470, ptr %slot465
  %t471 = icmp ne i64 %t470, 0
  br i1 %t471, label %right.472, label %logic.473
right.472:
  %t474 = load i64, ptr %slot437
  %t475 = inttoptr i64 %t474 to ptr
  %t476 = getelementptr { i64, i64 }, ptr %t475, i32 0, i32 1
  %t477 = load i64, ptr %t476
  %t478 = call i64 @kern_string_literal(ptr @.string.867, i64 3)
  %t479 = call i64 @kern_string_compare(i64 %t477, i64 %t478)
  %t480 = icmp eq i64 %t479, 0
  %t481 = zext i1 %t480 to i64
  store i64 %t481, ptr %slot465
  br label %logic.473
logic.473:
  %t482 = load i64, ptr %slot465
  %t483 = icmp ne i64 %t482, 0
  br i1 %t483, label %then.484, label %else.485
then.484:
  %t487 = load i64, ptr %slot1
  %t488 = call i64 @kern_string_literal(ptr @.string.868, i64 11)
  %t489 = load i64, ptr %slot437
  %t490 = inttoptr i64 %t489 to ptr
  %t491 = getelementptr { i64, i64 }, ptr %t490, i32 0, i32 0
  %t492 = load i64, ptr %t491
  %t493 = call i64 @kern_string_concat(i64 %t488, i64 %t492)
  %t494 = call i64 @"k.Generator.emit"(i64 %t487, i64 %t493)
  %t495 = call i64 @kern_string_literal(ptr @.string.869, i64 3)
  %t496 = call i64 @kern_allocate(i64 16)
  %t497 = inttoptr i64 %t496 to ptr
  %t498 = getelementptr { i64, i64 }, ptr %t497, i32 0, i32 0
  store i64 %t494, ptr %t498
  %t499 = getelementptr { i64, i64 }, ptr %t497, i32 0, i32 1
  store i64 %t495, ptr %t499
  ret i64 %t496
else.485:
  br label %end.486
end.486:
  %t501 = load i64, ptr %slot429
  %t502 = call i64 @kern_string_literal(ptr @.string.870, i64 1)
  %t503 = call i64 @kern_string_compare(i64 %t501, i64 %t502)
  %t504 = icmp eq i64 %t503, 0
  %t505 = zext i1 %t504 to i64
  store i64 %t505, ptr %slot500
  %t506 = icmp ne i64 %t505, 0
  br i1 %t506, label %right.507, label %logic.508
right.507:
  %t509 = load i64, ptr %slot437
  %t510 = inttoptr i64 %t509 to ptr
  %t511 = getelementptr { i64, i64 }, ptr %t510, i32 0, i32 1
  %t512 = load i64, ptr %t511
  %t513 = call i64 @kern_string_literal(ptr @.string.871, i64 5)
  %t514 = call i64 @kern_string_compare(i64 %t512, i64 %t513)
  %t515 = icmp eq i64 %t514, 0
  %t516 = zext i1 %t515 to i64
  store i64 %t516, ptr %slot500
  br label %logic.508
logic.508:
  %t517 = load i64, ptr %slot500
  %t518 = icmp ne i64 %t517, 0
  br i1 %t518, label %then.519, label %else.520
then.519:
  %t522 = load i64, ptr %slot1
  %t523 = call i64 @kern_string_literal(ptr @.string.872, i64 5)
  %t524 = load i64, ptr %slot1
  %t525 = call i64 @"k.Generator.float_type"(i64 %t524)
  %t526 = call i64 @kern_string_concat(i64 %t523, i64 %t525)
  %t527 = call i64 @kern_string_literal(ptr @.string.873, i64 1)
  %t528 = call i64 @kern_string_concat(i64 %t526, i64 %t527)
  %t529 = load i64, ptr %slot1
  %t530 = load i64, ptr %slot437
  %t531 = inttoptr i64 %t530 to ptr
  %t532 = getelementptr { i64, i64 }, ptr %t531, i32 0, i32 0
  %t533 = load i64, ptr %t532
  %t534 = call i64 @"k.Generator.to_double"(i64 %t529, i64 %t533)
  %t535 = call i64 @kern_string_concat(i64 %t528, i64 %t534)
  %t536 = call i64 @"k.Generator.emit"(i64 %t522, i64 %t535)
  store i64 %t536, ptr %slot537
  %t538 = load i64, ptr %slot1
  %t539 = load i64, ptr %slot537
  %t540 = call i64 @"k.Generator.from_double"(i64 %t538, i64 %t539)
  %t541 = call i64 @kern_string_literal(ptr @.string.874, i64 5)
  %t542 = call i64 @kern_allocate(i64 16)
  %t543 = inttoptr i64 %t542 to ptr
  %t544 = getelementptr { i64, i64 }, ptr %t543, i32 0, i32 0
  store i64 %t540, ptr %t544
  %t545 = getelementptr { i64, i64 }, ptr %t543, i32 0, i32 1
  store i64 %t541, ptr %t545
  ret i64 %t542
else.520:
  br label %end.521
end.521:
  %t547 = load i64, ptr %slot429
  %t548 = call i64 @kern_string_literal(ptr @.string.875, i64 3)
  %t549 = call i64 @kern_string_compare(i64 %t547, i64 %t548)
  %t550 = icmp eq i64 %t549, 0
  %t551 = zext i1 %t550 to i64
  store i64 %t551, ptr %slot546
  %t552 = icmp ne i64 %t551, 0
  br i1 %t552, label %right.553, label %logic.554
right.553:
  %t555 = load i64, ptr %slot437
  %t556 = inttoptr i64 %t555 to ptr
  %t557 = getelementptr { i64, i64 }, ptr %t556, i32 0, i32 1
  %t558 = load i64, ptr %t557
  %t559 = call i64 @kern_string_literal(ptr @.string.876, i64 4)
  %t560 = call i64 @kern_string_compare(i64 %t558, i64 %t559)
  %t561 = icmp eq i64 %t560, 0
  %t562 = zext i1 %t561 to i64
  store i64 %t562, ptr %slot546
  br label %logic.554
logic.554:
  %t563 = load i64, ptr %slot546
  %t564 = icmp ne i64 %t563, 0
  br i1 %t564, label %then.565, label %else.566
then.565:
  %t568 = load i64, ptr %slot1
  %t569 = call i64 @kern_string_literal(ptr @.string.877, i64 8)
  %t570 = load i64, ptr %slot437
  %t571 = inttoptr i64 %t570 to ptr
  %t572 = getelementptr { i64, i64 }, ptr %t571, i32 0, i32 0
  %t573 = load i64, ptr %t572
  %t574 = call i64 @kern_string_concat(i64 %t569, i64 %t573)
  %t575 = call i64 @kern_string_literal(ptr @.string.878, i64 3)
  %t576 = call i64 @kern_string_concat(i64 %t574, i64 %t575)
  %t577 = call i64 @"k.Generator.emit"(i64 %t568, i64 %t576)
  %t578 = call i64 @kern_string_literal(ptr @.string.879, i64 4)
  %t579 = call i64 @kern_allocate(i64 16)
  %t580 = inttoptr i64 %t579 to ptr
  %t581 = getelementptr { i64, i64 }, ptr %t580, i32 0, i32 0
  store i64 %t577, ptr %t581
  %t582 = getelementptr { i64, i64 }, ptr %t580, i32 0, i32 1
  store i64 %t578, ptr %t582
  ret i64 %t579
else.566:
  br label %end.567
end.567:
  %t583 = load i64, ptr %slot1
  %t584 = call i64 @kern_string_literal(ptr @.string.880, i64 13)
  %t585 = load i64, ptr %slot429
  %t586 = call i64 @kern_string_concat(i64 %t584, i64 %t585)
  %t587 = call i64 @kern_string_literal(ptr @.string.881, i64 4)
  %t588 = call i64 @kern_string_concat(i64 %t586, i64 %t587)
  %t589 = load i64, ptr %slot437
  %t590 = inttoptr i64 %t589 to ptr
  %t591 = getelementptr { i64, i64 }, ptr %t590, i32 0, i32 1
  %t592 = load i64, ptr %t591
  %t593 = call i64 @kern_string_concat(i64 %t588, i64 %t592)
  %t594 = call i64 @"k.Generator.fail"(i64 %t583, i64 %t593)
  br label %matched.15
next.424:
  %t597 = icmp eq i64 %t17, 10
  br i1 %t597, label %case.595, label %next.596
case.595:
  %t598 = inttoptr i64 %t14 to ptr
  %t599 = getelementptr { i64, i64, i64, i64 }, ptr %t598, i32 0, i32 1
  %t600 = load i64, ptr %t599
  store i64 %t600, ptr %slot601
  %t602 = inttoptr i64 %t14 to ptr
  %t603 = getelementptr { i64, i64, i64, i64 }, ptr %t602, i32 0, i32 2
  %t604 = load i64, ptr %t603
  store i64 %t604, ptr %slot605
  %t606 = inttoptr i64 %t14 to ptr
  %t607 = getelementptr { i64, i64, i64, i64 }, ptr %t606, i32 0, i32 3
  %t608 = load i64, ptr %t607
  store i64 %t608, ptr %slot609
  %t610 = load i64, ptr %slot1
  %t611 = call i64 @kern_string_literal(ptr @.string.882, i64 31)
  %t612 = call i64 @"k.Generator.fail"(i64 %t610, i64 %t611)
  br label %matched.15
next.596:
  %t615 = icmp eq i64 %t17, 11
  br i1 %t615, label %case.613, label %next.614
case.613:
  %t616 = inttoptr i64 %t14 to ptr
  %t617 = getelementptr { i64, i64, i64 }, ptr %t616, i32 0, i32 1
  %t618 = load i64, ptr %t617
  store i64 %t618, ptr %slot619
  %t620 = inttoptr i64 %t14 to ptr
  %t621 = getelementptr { i64, i64, i64 }, ptr %t620, i32 0, i32 2
  %t622 = load i64, ptr %t621
  store i64 %t622, ptr %slot623
  %t624 = load i64, ptr %slot1
  %t625 = call i64 @kern_string_literal(ptr @.string.883, i64 48)
  %t626 = call i64 @"k.Generator.fail"(i64 %t624, i64 %t625)
  br label %matched.15
next.614:
  %t629 = icmp eq i64 %t17, 12
  br i1 %t629, label %case.627, label %next.628
case.627:
  %t630 = inttoptr i64 %t14 to ptr
  %t631 = getelementptr { i64, i64, i64 }, ptr %t630, i32 0, i32 1
  %t632 = load i64, ptr %t631
  store i64 %t632, ptr %slot633
  %t634 = inttoptr i64 %t14 to ptr
  %t635 = getelementptr { i64, i64, i64 }, ptr %t634, i32 0, i32 2
  %t636 = load i64, ptr %t635
  store i64 %t636, ptr %slot637
  %t638 = load i64, ptr %slot1
  %t639 = load i64, ptr %slot633
  %t640 = load i64, ptr %slot637
  %t641 = call i64 @"k.Generator.gradient"(i64 %t638, i64 %t639, i64 %t640)
  ret i64 %t641
next.628:
  %t642 = call i64 @kern_string_literal(ptr @.string.884, i64 15)
  call void @kern_panic(i64 %t642)
  unreachable
matched.15:
  %t643 = call i64 @kern_string_literal(ptr @.string.885, i64 1)
  %t644 = call i64 @kern_string_literal(ptr @.string.886, i64 4)
  %t645 = call i64 @kern_allocate(i64 16)
  %t646 = inttoptr i64 %t645 to ptr
  %t647 = getelementptr { i64, i64 }, ptr %t646, i32 0, i32 0
  store i64 %t643, ptr %t647
  %t648 = getelementptr { i64, i64 }, ptr %t646, i32 0, i32 1
  store i64 %t644, ptr %t648
  ret i64 %t645
}

define internal i64 @"k.Generator.gradient"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot20 = alloca i64
  %slot62 = alloca i64
  %slot69 = alloca i64
  %slot102 = alloca i64
  %slot108 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @"k.Generator.lookup"(i64 %t4, i64 %t5)
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = load i64, ptr %t7
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %present.11, label %missing.10
missing.10:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.887, i64 13)
  %t14 = load i64, ptr %slot3
  %t15 = call i64 @kern_string_concat(i64 %t13, i64 %t14)
  %t16 = call i64 @"k.Generator.no_address"(i64 %t12, i64 %t15)
  ret i64 %t16
present.11:
  %t17 = inttoptr i64 %t6 to ptr
  %t18 = getelementptr { i64, i64 }, ptr %t17, i32 0, i32 1
  %t19 = load i64, ptr %t18
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot1
  %t22 = load i64, ptr %slot20
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64, i64 }, ptr %t23, i32 0, i32 0
  %t25 = load i64, ptr %t24
  %t26 = call i64 @kern_list_new()
  %t27 = call i64 @"k.Generator.contains_float"(i64 %t21, i64 %t25, i64 %t26)
  %t28 = xor i64 %t27, 1
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %then.30, label %else.31
then.30:
  %t33 = load i64, ptr %slot1
  %t34 = load i64, ptr %slot3
  %t35 = call i64 @kern_string_literal(ptr @.string.888, i64 31)
  %t36 = call i64 @kern_string_concat(i64 %t34, i64 %t35)
  %t37 = call i64 @"k.Generator.fail"(i64 %t33, i64 %t36)
  br label %end.32
else.31:
  br label %end.32
end.32:
  %t38 = load i64, ptr %slot1
  %t39 = call i64 @kern_string_literal(ptr @.string.889, i64 10)
  %t40 = call i64 @kern_list_new()
  %t41 = call i64 @"k.Generator.call_library"(i64 %t38, i64 %t39, i64 %t40)
  %t42 = load i64, ptr %slot1
  %t43 = load i64, ptr %slot1
  %t44 = load i64, ptr %slot20
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr { i64, i64, i64 }, ptr %t45, i32 0, i32 0
  %t47 = load i64, ptr %t46
  %t48 = load i64, ptr %slot20
  %t49 = inttoptr i64 %t48 to ptr
  %t50 = getelementptr { i64, i64, i64 }, ptr %t49, i32 0, i32 1
  %t51 = load i64, ptr %t50
  %t52 = call i64 @"k.Generator.load"(i64 %t43, i64 %t47, i64 %t51)
  %t53 = load i64, ptr %slot20
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = getelementptr { i64, i64, i64 }, ptr %t54, i32 0, i32 0
  %t56 = load i64, ptr %t55
  %t57 = call i64 @kern_allocate(i64 16)
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr { i64, i64 }, ptr %t58, i32 0, i32 0
  store i64 %t52, ptr %t59
  %t60 = getelementptr { i64, i64 }, ptr %t58, i32 0, i32 1
  store i64 %t56, ptr %t60
  %t61 = call i64 @"k.Generator.variables"(i64 %t42, i64 %t57)
  store i64 %t61, ptr %slot62
  %t63 = load i64, ptr %slot1
  %t64 = load i64, ptr %slot62
  %t65 = inttoptr i64 %t64 to ptr
  %t66 = getelementptr { i64, i64 }, ptr %t65, i32 0, i32 1
  %t67 = load i64, ptr %t66
  %t68 = call i64 @"k.Generator.slot"(i64 %t63, i64 %t67)
  store i64 %t68, ptr %slot69
  %t70 = load i64, ptr %slot1
  %t71 = load i64, ptr %slot62
  %t72 = inttoptr i64 %t71 to ptr
  %t73 = getelementptr { i64, i64 }, ptr %t72, i32 0, i32 1
  %t74 = load i64, ptr %t73
  %t75 = load i64, ptr %slot62
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr { i64, i64 }, ptr %t76, i32 0, i32 0
  %t78 = load i64, ptr %t77
  %t79 = load i64, ptr %slot69
  %t80 = call i64 @"k.Generator.store"(i64 %t70, i64 %t74, i64 %t78, i64 %t79)
  %t81 = load i64, ptr %slot1
  %t82 = inttoptr i64 %t81 to ptr
  %t83 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t82, i32 0, i32 15
  %t84 = load i64, ptr %t83
  %t85 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t84, i64 %t85)
  %t86 = load i64, ptr %slot1
  %t87 = load i64, ptr %slot3
  %t88 = load i64, ptr %slot62
  %t89 = inttoptr i64 %t88 to ptr
  %t90 = getelementptr { i64, i64 }, ptr %t89, i32 0, i32 1
  %t91 = load i64, ptr %t90
  %t92 = load i64, ptr %slot69
  %t93 = call i64 @kern_allocate(i64 24)
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr { i64, i64, i64 }, ptr %t94, i32 0, i32 0
  store i64 %t91, ptr %t95
  %t96 = getelementptr { i64, i64, i64 }, ptr %t94, i32 0, i32 1
  store i64 %t92, ptr %t96
  %t97 = getelementptr { i64, i64, i64 }, ptr %t94, i32 0, i32 2
  store i64 0, ptr %t97
  %t98 = call i64 @"k.Generator.declare"(i64 %t86, i64 %t87, i64 %t93)
  %t99 = load i64, ptr %slot1
  %t100 = load i64, ptr %slot2
  %t101 = call i64 @"k.Generator.expression"(i64 %t99, i64 %t100)
  store i64 %t101, ptr %slot102
  %t103 = load i64, ptr %slot1
  %t104 = inttoptr i64 %t103 to ptr
  %t105 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t104, i32 0, i32 15
  %t106 = load i64, ptr %t105
  %t107 = call i64 @kern_list_pop(i64 %t106)
  %t109 = load i64, ptr %slot102
  %t110 = inttoptr i64 %t109 to ptr
  %t111 = getelementptr { i64, i64 }, ptr %t110, i32 0, i32 1
  %t112 = load i64, ptr %t111
  %t113 = call i64 @kern_string_literal(ptr @.string.890, i64 4)
  %t114 = call i64 @kern_string_compare(i64 %t112, i64 %t113)
  %t115 = icmp ne i64 %t114, 0
  %t116 = zext i1 %t115 to i64
  store i64 %t116, ptr %slot108
  %t117 = icmp ne i64 %t116, 0
  br i1 %t117, label %right.118, label %logic.119
right.118:
  %t120 = load i64, ptr %slot102
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr { i64, i64 }, ptr %t121, i32 0, i32 1
  %t123 = load i64, ptr %t122
  %t124 = call i64 @kern_string_literal(ptr @.string.891, i64 5)
  %t125 = call i64 @kern_string_compare(i64 %t123, i64 %t124)
  %t126 = icmp ne i64 %t125, 0
  %t127 = zext i1 %t126 to i64
  store i64 %t127, ptr %slot108
  br label %logic.119
logic.119:
  %t128 = load i64, ptr %slot108
  %t129 = icmp ne i64 %t128, 0
  br i1 %t129, label %then.130, label %else.131
then.130:
  %t133 = load i64, ptr %slot1
  %t134 = call i64 @kern_string_literal(ptr @.string.892, i64 47)
  %t135 = call i64 @"k.Generator.fail"(i64 %t133, i64 %t134)
  br label %end.132
else.131:
  br label %end.132
end.132:
  %t136 = load i64, ptr %slot1
  %t137 = call i64 @kern_string_literal(ptr @.string.893, i64 13)
  %t138 = call i64 @kern_list_new()
  %t139 = load i64, ptr %slot1
  %t140 = load i64, ptr %slot102
  %t141 = call i64 @kern_string_literal(ptr @.string.894, i64 4)
  %t142 = call i64 @"k.Generator.coerce"(i64 %t139, i64 %t140, i64 %t141)
  call void @kern_list_append(i64 %t138, i64 %t142)
  %t143 = call i64 @"k.Generator.call_library"(i64 %t136, i64 %t137, i64 %t138)
  %t144 = load i64, ptr %slot1
  %t145 = load i64, ptr %slot1
  %t146 = load i64, ptr %slot62
  %t147 = inttoptr i64 %t146 to ptr
  %t148 = getelementptr { i64, i64 }, ptr %t147, i32 0, i32 1
  %t149 = load i64, ptr %t148
  %t150 = load i64, ptr %slot69
  %t151 = call i64 @"k.Generator.load"(i64 %t145, i64 %t149, i64 %t150)
  %t152 = load i64, ptr %slot62
  %t153 = inttoptr i64 %t152 to ptr
  %t154 = getelementptr { i64, i64 }, ptr %t153, i32 0, i32 1
  %t155 = load i64, ptr %t154
  %t156 = call i64 @kern_allocate(i64 16)
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr { i64, i64 }, ptr %t157, i32 0, i32 0
  store i64 %t151, ptr %t158
  %t159 = getelementptr { i64, i64 }, ptr %t157, i32 0, i32 1
  store i64 %t155, ptr %t159
  %t160 = call i64 @"k.Generator.collect"(i64 %t144, i64 %t156)
  ret i64 %t160
}

define internal i64 @"k.Generator.logical"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot12 = alloca i64
  %slot34 = alloca i64
  %slot38 = alloca i64
  %slot42 = alloca i64
  %slot68 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.895, i64 4)
  %t7 = call i64 @"k.Generator.slot"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = load i64, ptr %slot3
  %t11 = call i64 @"k.Generator.expression"(i64 %t9, i64 %t10)
  store i64 %t11, ptr %slot12
  %t13 = load i64, ptr %slot1
  %t14 = call i64 @kern_string_literal(ptr @.string.896, i64 4)
  %t15 = load i64, ptr %slot12
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64 }, ptr %t16, i32 0, i32 1
  %t18 = load i64, ptr %t17
  %t19 = call i64 @"k.Generator.check"(i64 %t13, i64 %t14, i64 %t18)
  %t20 = load i64, ptr %slot1
  %t21 = call i64 @kern_string_literal(ptr @.string.897, i64 4)
  %t22 = load i64, ptr %slot12
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64 }, ptr %t23, i32 0, i32 0
  %t25 = load i64, ptr %t24
  %t26 = load i64, ptr %slot8
  %t27 = call i64 @"k.Generator.store"(i64 %t20, i64 %t21, i64 %t25, i64 %t26)
  %t28 = load i64, ptr %slot1
  %t29 = load i64, ptr %slot12
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr { i64, i64 }, ptr %t30, i32 0, i32 0
  %t32 = load i64, ptr %t31
  %t33 = call i64 @"k.Generator.truth"(i64 %t28, i64 %t32)
  store i64 %t33, ptr %slot34
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @kern_string_literal(ptr @.string.898, i64 5)
  %t37 = call i64 @"k.Generator.label"(i64 %t35, i64 %t36)
  store i64 %t37, ptr %slot38
  %t39 = load i64, ptr %slot1
  %t40 = call i64 @kern_string_literal(ptr @.string.899, i64 5)
  %t41 = call i64 @"k.Generator.label"(i64 %t39, i64 %t40)
  store i64 %t41, ptr %slot42
  %t43 = load i64, ptr %slot2
  %t44 = call i64 @kern_string_literal(ptr @.string.900, i64 3)
  %t45 = call i64 @kern_string_compare(i64 %t43, i64 %t44)
  %t46 = icmp eq i64 %t45, 0
  %t47 = zext i1 %t46 to i64
  %t48 = icmp ne i64 %t47, 0
  br i1 %t48, label %then.49, label %else.50
then.49:
  %t52 = load i64, ptr %slot1
  %t53 = load i64, ptr %slot34
  %t54 = load i64, ptr %slot38
  %t55 = load i64, ptr %slot42
  %t56 = call i64 @"k.Generator.conditional"(i64 %t52, i64 %t53, i64 %t54, i64 %t55)
  br label %end.51
else.50:
  %t57 = load i64, ptr %slot1
  %t58 = load i64, ptr %slot34
  %t59 = load i64, ptr %slot42
  %t60 = load i64, ptr %slot38
  %t61 = call i64 @"k.Generator.conditional"(i64 %t57, i64 %t58, i64 %t59, i64 %t60)
  br label %end.51
end.51:
  %t62 = load i64, ptr %slot1
  %t63 = load i64, ptr %slot38
  %t64 = call i64 @"k.Generator.start_block"(i64 %t62, i64 %t63)
  %t65 = load i64, ptr %slot1
  %t66 = load i64, ptr %slot4
  %t67 = call i64 @"k.Generator.expression"(i64 %t65, i64 %t66)
  store i64 %t67, ptr %slot68
  %t69 = load i64, ptr %slot1
  %t70 = call i64 @kern_string_literal(ptr @.string.901, i64 4)
  %t71 = load i64, ptr %slot68
  %t72 = inttoptr i64 %t71 to ptr
  %t73 = getelementptr { i64, i64 }, ptr %t72, i32 0, i32 1
  %t74 = load i64, ptr %t73
  %t75 = call i64 @"k.Generator.check"(i64 %t69, i64 %t70, i64 %t74)
  %t76 = load i64, ptr %slot1
  %t77 = call i64 @kern_string_literal(ptr @.string.902, i64 4)
  %t78 = load i64, ptr %slot68
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr { i64, i64 }, ptr %t79, i32 0, i32 0
  %t81 = load i64, ptr %t80
  %t82 = load i64, ptr %slot8
  %t83 = call i64 @"k.Generator.store"(i64 %t76, i64 %t77, i64 %t81, i64 %t82)
  %t84 = load i64, ptr %slot1
  %t85 = load i64, ptr %slot42
  %t86 = call i64 @"k.Generator.branch"(i64 %t84, i64 %t85)
  %t87 = load i64, ptr %slot1
  %t88 = load i64, ptr %slot42
  %t89 = call i64 @"k.Generator.start_block"(i64 %t87, i64 %t88)
  %t90 = load i64, ptr %slot1
  %t91 = call i64 @kern_string_literal(ptr @.string.903, i64 4)
  %t92 = load i64, ptr %slot8
  %t93 = call i64 @"k.Generator.load"(i64 %t90, i64 %t91, i64 %t92)
  %t94 = call i64 @kern_string_literal(ptr @.string.904, i64 4)
  %t95 = call i64 @kern_allocate(i64 16)
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = getelementptr { i64, i64 }, ptr %t96, i32 0, i32 0
  store i64 %t93, ptr %t97
  %t98 = getelementptr { i64, i64 }, ptr %t96, i32 0, i32 1
  store i64 %t94, ptr %t98
  ret i64 %t95
}

define internal i64 @"k.Generator.construct_case"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot14 = alloca i64
  %slot21 = alloca i64
  %slot27 = alloca i64
  %slot29 = alloca i64
  %slot30 = alloca i64
  %slot76 = alloca i64
  %slot80 = alloca i64
  %slot90 = alloca i64
  %slot91 = alloca i64
  %slot100 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @"k.Generator.cases_of"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = load i64, ptr %slot8
  %t11 = load i64, ptr %slot2
  %t12 = load i64, ptr %slot3
  %t13 = call i64 @"k.Generator.case_index"(i64 %t9, i64 %t10, i64 %t11, i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot8
  %t16 = load i64, ptr %slot14
  %t17 = call i64 @kern_list_get(i64 %t15, i64 %t16)
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  store i64 %t20, ptr %slot21
  %t22 = load i64, ptr %slot1
  %t23 = load i64, ptr %slot21
  %t24 = load i64, ptr %slot4
  %t25 = load i64, ptr %slot3
  %t26 = call i64 @"k.Generator.arrange"(i64 %t22, i64 %t23, i64 %t24, i64 %t25)
  store i64 %t26, ptr %slot27
  %t28 = load i64, ptr %slot2
  store i64 %t28, ptr %slot29
  %t31 = load i64, ptr %slot2
  %t32 = call i64 @kern_string_literal(ptr @.string.905, i64 9)
  %t33 = call i64 @"k.starts_with"(i64 %t31, i64 %t32)
  store i64 %t33, ptr %slot30
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %right.35, label %logic.36
right.35:
  %t37 = load i64, ptr %slot3
  %t38 = call i64 @kern_string_literal(ptr @.string.906, i64 7)
  %t39 = call i64 @kern_string_compare(i64 %t37, i64 %t38)
  %t40 = icmp eq i64 %t39, 0
  %t41 = zext i1 %t40 to i64
  store i64 %t41, ptr %slot30
  br label %logic.36
logic.36:
  %t42 = load i64, ptr %slot30
  %t43 = icmp ne i64 %t42, 0
  br i1 %t43, label %then.44, label %else.45
then.44:
  %t47 = call i64 @kern_string_literal(ptr @.string.907, i64 9)
  %t48 = load i64, ptr %slot27
  %t49 = call i64 @kern_list_get(i64 %t48, i64 0)
  %t50 = inttoptr i64 %t49 to ptr
  %t51 = getelementptr { i64, i64 }, ptr %t50, i32 0, i32 1
  %t52 = load i64, ptr %t51
  %t53 = call i64 @kern_string_concat(i64 %t47, i64 %t52)
  %t54 = call i64 @kern_string_literal(ptr @.string.908, i64 1)
  %t55 = call i64 @kern_string_concat(i64 %t53, i64 %t54)
  store i64 %t55, ptr %slot29
  %t56 = call i64 @kern_list_new()
  %t57 = call i64 @kern_string_literal(ptr @.string.909, i64 5)
  %t58 = load i64, ptr %slot27
  %t59 = call i64 @kern_list_get(i64 %t58, i64 0)
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr { i64, i64 }, ptr %t60, i32 0, i32 1
  %t62 = load i64, ptr %t61
  %t63 = call i64 @kern_allocate(i64 8)
  %t64 = inttoptr i64 %t63 to ptr
  store i64 0, ptr %t64
  %t65 = call i64 @kern_allocate(i64 32)
  %t66 = inttoptr i64 %t65 to ptr
  %t67 = getelementptr { i64, i64, i64, i64 }, ptr %t66, i32 0, i32 0
  store i64 %t57, ptr %t67
  %t68 = getelementptr { i64, i64, i64, i64 }, ptr %t66, i32 0, i32 1
  store i64 %t62, ptr %t68
  %t69 = getelementptr { i64, i64, i64, i64 }, ptr %t66, i32 0, i32 2
  store i64 %t63, ptr %t69
  %t70 = getelementptr { i64, i64, i64, i64 }, ptr %t66, i32 0, i32 3
  store i64 0, ptr %t70
  call void @kern_list_append(i64 %t56, i64 %t65)
  store i64 %t56, ptr %slot21
  br label %end.46
else.45:
  br label %end.46
end.46:
  %t71 = load i64, ptr %slot1
  %t72 = load i64, ptr %slot1
  %t73 = load i64, ptr %slot21
  %t74 = call i64 @"k.Generator.case_size"(i64 %t72, i64 %t73)
  %t75 = call i64 @"k.Generator.allocate_words"(i64 %t71, i64 %t74)
  store i64 %t75, ptr %slot76
  %t77 = load i64, ptr %slot1
  %t78 = load i64, ptr %slot76
  %t79 = call i64 @"k.Generator.pointer"(i64 %t77, i64 %t78)
  store i64 %t79, ptr %slot80
  %t81 = load i64, ptr %slot1
  %t82 = call i64 @kern_string_literal(ptr @.string.910, i64 3)
  %t83 = load i64, ptr %slot14
  %t84 = call i64 @kern_string_from_int(i64 %t83)
  %t85 = load i64, ptr %slot80
  %t86 = call i64 @"k.Generator.store"(i64 %t81, i64 %t82, i64 %t84, i64 %t85)
  %t87 = load i64, ptr %slot1
  %t88 = load i64, ptr %slot21
  %t89 = call i64 @"k.Generator.case_layout"(i64 %t87, i64 %t88)
  store i64 %t89, ptr %slot90
  %t92 = load i64, ptr %slot27
  %t93 = call i64 @kern_list_length(i64 %t92)
  store i64 0, ptr %slot91
  br label %for.94
for.94:
  %t98 = load i64, ptr %slot91
  %t99 = icmp slt i64 %t98, %t93
  br i1 %t99, label %body.95, label %done.97
body.95:
  store i64 %t98, ptr %slot100
  %t101 = load i64, ptr %slot1
  %t102 = load i64, ptr %slot21
  %t103 = load i64, ptr %slot100
  %t104 = call i64 @kern_list_get(i64 %t102, i64 %t103)
  %t105 = inttoptr i64 %t104 to ptr
  %t106 = getelementptr { i64, i64, i64, i64 }, ptr %t105, i32 0, i32 1
  %t107 = load i64, ptr %t106
  %t108 = load i64, ptr %slot27
  %t109 = load i64, ptr %slot100
  %t110 = call i64 @kern_list_get(i64 %t108, i64 %t109)
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr { i64, i64 }, ptr %t111, i32 0, i32 0
  %t113 = load i64, ptr %t112
  %t114 = load i64, ptr %slot1
  %t115 = load i64, ptr %slot90
  %t116 = load i64, ptr %slot80
  %t117 = load i64, ptr %slot100
  %t118 = add i64 %t117, 1
  %t119 = call i64 @"k.Generator.member_address"(i64 %t114, i64 %t115, i64 %t116, i64 %t118)
  %t120 = call i64 @"k.Generator.store"(i64 %t101, i64 %t107, i64 %t113, i64 %t119)
  br label %step.96
step.96:
  %t121 = load i64, ptr %slot91
  %t122 = add i64 %t121, 1
  store i64 %t122, ptr %slot91
  br label %for.94
done.97:
  %t123 = load i64, ptr %slot76
  %t124 = load i64, ptr %slot29
  %t125 = call i64 @kern_allocate(i64 16)
  %t126 = inttoptr i64 %t125 to ptr
  %t127 = getelementptr { i64, i64 }, ptr %t126, i32 0, i32 0
  store i64 %t123, ptr %t127
  %t128 = getelementptr { i64, i64 }, ptr %t126, i32 0, i32 1
  store i64 %t124, ptr %t128
  ret i64 %t125
}

define internal i64 @"k.Generator.arrange_expressions"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot6 = alloca i64
  %slot7 = alloca i64
  %slot17 = alloca i64
  %slot23 = alloca i64
  %slot24 = alloca i64
  %slot34 = alloca i64
  %slot35 = alloca i64
  %slot49 = alloca i64
  %slot51 = alloca i64
  %slot52 = alloca i64
  %slot61 = alloca i64
  %slot148 = alloca i64
  %slot149 = alloca i64
  %slot158 = alloca i64
  %slot162 = alloca i64
  %slot166 = alloca i64
  %slot195 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = call i64 @kern_list_new()
  store i64 %t5, ptr %slot6
  %t8 = load i64, ptr %slot2
  store i64 0, ptr %slot7
  %t9 = call i64 @kern_list_length(i64 %t8)
  br label %for.10
for.10:
  %t14 = load i64, ptr %slot7
  %t15 = icmp slt i64 %t14, %t9
  br i1 %t15, label %body.11, label %done.13
body.11:
  %t16 = call i64 @kern_list_get(i64 %t8, i64 %t14)
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot6
  %t19 = call i64 @kern_allocate(i64 8)
  %t20 = inttoptr i64 %t19 to ptr
  store i64 0, ptr %t20
  call void @kern_list_append(i64 %t18, i64 %t19)
  br label %step.12
step.12:
  %t21 = load i64, ptr %slot7
  %t22 = add i64 %t21, 1
  store i64 %t22, ptr %slot7
  br label %for.10
done.13:
  store i64 0, ptr %slot23
  %t25 = load i64, ptr %slot3
  store i64 0, ptr %slot24
  %t26 = call i64 @kern_list_length(i64 %t25)
  br label %for.27
for.27:
  %t31 = load i64, ptr %slot24
  %t32 = icmp slt i64 %t31, %t26
  br i1 %t32, label %body.28, label %done.30
body.28:
  %t33 = call i64 @kern_list_get(i64 %t25, i64 %t31)
  store i64 %t33, ptr %slot34
  store i64 0, ptr %slot35
  %t36 = load i64, ptr %slot34
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr { i64, i64 }, ptr %t37, i32 0, i32 0
  %t39 = load i64, ptr %t38
  %t41 = inttoptr i64 %t39 to ptr
  %t42 = load i64, ptr %t41
  %t45 = icmp eq i64 %t42, 1
  br i1 %t45, label %case.43, label %next.44
case.43:
  %t46 = inttoptr i64 %t39 to ptr
  %t47 = getelementptr { i64, i64 }, ptr %t46, i32 0, i32 1
  %t48 = load i64, ptr %t47
  store i64 %t48, ptr %slot49
  %t50 = sub i64 0, 1
  store i64 %t50, ptr %slot51
  %t53 = load i64, ptr %slot2
  %t54 = call i64 @kern_list_length(i64 %t53)
  store i64 0, ptr %slot52
  br label %for.55
for.55:
  %t59 = load i64, ptr %slot52
  %t60 = icmp slt i64 %t59, %t54
  br i1 %t60, label %body.56, label %done.58
body.56:
  store i64 %t59, ptr %slot61
  %t62 = load i64, ptr %slot2
  %t63 = load i64, ptr %slot61
  %t64 = call i64 @kern_list_get(i64 %t62, i64 %t63)
  %t65 = inttoptr i64 %t64 to ptr
  %t66 = getelementptr { i64, i64, i64, i64 }, ptr %t65, i32 0, i32 0
  %t67 = load i64, ptr %t66
  %t68 = load i64, ptr %slot49
  %t69 = call i64 @kern_string_compare(i64 %t67, i64 %t68)
  %t70 = icmp eq i64 %t69, 0
  %t71 = zext i1 %t70 to i64
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %then.73, label %else.74
then.73:
  %t76 = load i64, ptr %slot61
  store i64 %t76, ptr %slot51
  br label %end.75
else.74:
  br label %end.75
end.75:
  br label %step.57
step.57:
  %t77 = load i64, ptr %slot52
  %t78 = add i64 %t77, 1
  store i64 %t78, ptr %slot52
  br label %for.55
done.58:
  %t79 = load i64, ptr %slot51
  %t80 = icmp slt i64 %t79, 0
  %t81 = zext i1 %t80 to i64
  %t82 = icmp ne i64 %t81, 0
  br i1 %t82, label %then.83, label %else.84
then.83:
  %t86 = load i64, ptr %slot1
  %t87 = load i64, ptr %slot4
  %t88 = call i64 @kern_string_literal(ptr @.string.911, i64 18)
  %t89 = call i64 @kern_string_concat(i64 %t87, i64 %t88)
  %t90 = load i64, ptr %slot49
  %t91 = call i64 @kern_string_concat(i64 %t89, i64 %t90)
  %t92 = call i64 @"k.Generator.fail"(i64 %t86, i64 %t91)
  br label %end.85
else.84:
  br label %end.85
end.85:
  %t93 = load i64, ptr %slot51
  store i64 %t93, ptr %slot35
  br label %matched.40
next.44:
  %t96 = icmp eq i64 %t42, 0
  br i1 %t96, label %case.94, label %next.95
case.94:
  %t97 = load i64, ptr %slot23
  store i64 %t97, ptr %slot35
  %t98 = load i64, ptr %slot23
  %t99 = add i64 %t98, 1
  store i64 %t99, ptr %slot23
  br label %matched.40
next.95:
  %t100 = call i64 @kern_string_literal(ptr @.string.912, i64 15)
  call void @kern_panic(i64 %t100)
  unreachable
matched.40:
  %t101 = load i64, ptr %slot35
  %t102 = load i64, ptr %slot2
  %t103 = call i64 @kern_list_length(i64 %t102)
  %t104 = icmp sge i64 %t101, %t103
  %t105 = zext i1 %t104 to i64
  %t106 = icmp ne i64 %t105, 0
  br i1 %t106, label %then.107, label %else.108
then.107:
  %t110 = load i64, ptr %slot1
  %t111 = call i64 @kern_string_literal(ptr @.string.913, i64 23)
  %t112 = load i64, ptr %slot4
  %t113 = call i64 @kern_string_concat(i64 %t111, i64 %t112)
  %t114 = call i64 @"k.Generator.fail"(i64 %t110, i64 %t113)
  br label %end.109
else.108:
  br label %end.109
end.109:
  %t115 = load i64, ptr %slot6
  %t116 = load i64, ptr %slot35
  %t117 = call i64 @kern_list_get(i64 %t115, i64 %t116)
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = load i64, ptr %t118
  %t120 = icmp ne i64 %t119, 0
  br i1 %t120, label %then.121, label %else.122
then.121:
  %t124 = load i64, ptr %slot1
  %t125 = load i64, ptr %slot2
  %t126 = load i64, ptr %slot35
  %t127 = call i64 @kern_list_get(i64 %t125, i64 %t126)
  %t128 = inttoptr i64 %t127 to ptr
  %t129 = getelementptr { i64, i64, i64, i64 }, ptr %t128, i32 0, i32 0
  %t130 = load i64, ptr %t129
  %t131 = call i64 @kern_string_literal(ptr @.string.914, i64 16)
  %t132 = call i64 @kern_string_concat(i64 %t130, i64 %t131)
  %t133 = load i64, ptr %slot4
  %t134 = call i64 @kern_string_concat(i64 %t132, i64 %t133)
  %t135 = call i64 @"k.Generator.fail"(i64 %t124, i64 %t134)
  br label %end.123
else.122:
  br label %end.123
end.123:
  %t136 = load i64, ptr %slot34
  %t137 = inttoptr i64 %t136 to ptr
  %t138 = getelementptr { i64, i64 }, ptr %t137, i32 0, i32 1
  %t139 = load i64, ptr %t138
  %t140 = call i64 @kern_allocate(i64 16)
  %t141 = inttoptr i64 %t140 to ptr
  store i64 1, ptr %t141
  %t142 = getelementptr { i64, i64 }, ptr %t141, i32 0, i32 1
  store i64 %t139, ptr %t142
  %t143 = load i64, ptr %slot6
  %t144 = load i64, ptr %slot35
  call void @kern_list_set(i64 %t143, i64 %t144, i64 %t140)
  br label %step.29
step.29:
  %t145 = load i64, ptr %slot24
  %t146 = add i64 %t145, 1
  store i64 %t146, ptr %slot24
  br label %for.27
done.30:
  %t147 = call i64 @kern_list_new()
  store i64 %t147, ptr %slot148
  %t150 = load i64, ptr %slot2
  %t151 = call i64 @kern_list_length(i64 %t150)
  store i64 0, ptr %slot149
  br label %for.152
for.152:
  %t156 = load i64, ptr %slot149
  %t157 = icmp slt i64 %t156, %t151
  br i1 %t157, label %body.153, label %done.155
body.153:
  store i64 %t156, ptr %slot158
  %t159 = load i64, ptr %slot2
  %t160 = load i64, ptr %slot158
  %t161 = call i64 @kern_list_get(i64 %t159, i64 %t160)
  store i64 %t161, ptr %slot162
  %t163 = load i64, ptr %slot6
  %t164 = load i64, ptr %slot158
  %t165 = call i64 @kern_list_get(i64 %t163, i64 %t164)
  store i64 %t165, ptr %slot166
  %t167 = load i64, ptr %slot166
  %t168 = inttoptr i64 %t167 to ptr
  %t169 = load i64, ptr %t168
  %t170 = xor i64 %t169, 1
  %t171 = icmp ne i64 %t170, 0
  br i1 %t171, label %then.172, label %else.173
then.172:
  %t175 = load i64, ptr %slot162
  %t176 = inttoptr i64 %t175 to ptr
  %t177 = getelementptr { i64, i64, i64, i64 }, ptr %t176, i32 0, i32 2
  %t178 = load i64, ptr %t177
  store i64 %t178, ptr %slot166
  br label %end.174
else.173:
  br label %end.174
end.174:
  %t179 = load i64, ptr %slot166
  %t180 = inttoptr i64 %t179 to ptr
  %t181 = load i64, ptr %t180
  %t182 = icmp ne i64 %t181, 0
  br i1 %t182, label %present.184, label %missing.183
missing.183:
  %t185 = load i64, ptr %slot1
  %t186 = load i64, ptr %slot4
  %t187 = load i64, ptr %slot162
  %t188 = inttoptr i64 %t187 to ptr
  %t189 = getelementptr { i64, i64, i64, i64 }, ptr %t188, i32 0, i32 0
  %t190 = load i64, ptr %t189
  %t191 = call i64 @"k.Generator.missing_argument"(i64 %t185, i64 %t186, i64 %t190)
  ret i64 %t191
present.184:
  %t192 = inttoptr i64 %t179 to ptr
  %t193 = getelementptr { i64, i64 }, ptr %t192, i32 0, i32 1
  %t194 = load i64, ptr %t193
  store i64 %t194, ptr %slot195
  %t196 = load i64, ptr %slot148
  %t197 = load i64, ptr %slot195
  call void @kern_list_append(i64 %t196, i64 %t197)
  br label %step.154
step.154:
  %t198 = load i64, ptr %slot149
  %t199 = add i64 %t198, 1
  store i64 %t199, ptr %slot149
  br label %for.152
done.155:
  %t200 = load i64, ptr %slot148
  ret i64 %t200
}

define internal i64 @"k.Generator.missing_argument"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_literal(ptr @.string.915, i64 7)
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot3
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Generator.fail"(i64 %t4, i64 %t9)
  %t11 = call i64 @kern_list_new()
  ret i64 %t11
}

define internal i64 @"k.Generator.arrange"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot12 = alloca i64
  %slot13 = alloca i64
  %slot22 = alloca i64
  %slot26 = alloca i64
  %slot40 = alloca i64
  %slot88 = alloca i64
  %slot98 = alloca i64
  %slot109 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = load i64, ptr %slot3
  %t8 = load i64, ptr %slot4
  %t9 = call i64 @"k.Generator.arrange_expressions"(i64 %t5, i64 %t6, i64 %t7, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = call i64 @kern_list_new()
  store i64 %t11, ptr %slot12
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @kern_list_length(i64 %t14)
  store i64 0, ptr %slot13
  br label %for.16
for.16:
  %t20 = load i64, ptr %slot13
  %t21 = icmp slt i64 %t20, %t15
  br i1 %t21, label %body.17, label %done.19
body.17:
  store i64 %t20, ptr %slot22
  %t23 = load i64, ptr %slot2
  %t24 = load i64, ptr %slot22
  %t25 = call i64 @kern_list_get(i64 %t23, i64 %t24)
  store i64 %t25, ptr %slot26
  %t27 = load i64, ptr %slot26
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr { i64, i64, i64, i64 }, ptr %t28, i32 0, i32 3
  %t30 = load i64, ptr %t29
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %then.32, label %else.33
then.32:
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot10
  %t37 = load i64, ptr %slot22
  %t38 = call i64 @kern_list_get(i64 %t36, i64 %t37)
  %t39 = call i64 @"k.Generator.address_of"(i64 %t35, i64 %t38)
  store i64 %t39, ptr %slot40
  %t41 = load i64, ptr %slot26
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr { i64, i64, i64, i64 }, ptr %t42, i32 0, i32 1
  %t44 = load i64, ptr %t43
  %t45 = load i64, ptr %slot40
  %t46 = inttoptr i64 %t45 to ptr
  %t47 = getelementptr { i64, i64 }, ptr %t46, i32 0, i32 1
  %t48 = load i64, ptr %t47
  %t49 = call i64 @"k.untracked_type"(i64 %t48)
  %t50 = call i64 @"k.unify_types"(i64 %t44, i64 %t49)
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = load i64, ptr %t51
  %t53 = xor i64 %t52, 1
  %t54 = icmp ne i64 %t53, 0
  br i1 %t54, label %then.55, label %else.56
then.55:
  %t58 = load i64, ptr %slot1
  %t59 = load i64, ptr %slot26
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr { i64, i64, i64, i64 }, ptr %t60, i32 0, i32 1
  %t62 = load i64, ptr %t61
  %t63 = load i64, ptr %slot40
  %t64 = inttoptr i64 %t63 to ptr
  %t65 = getelementptr { i64, i64 }, ptr %t64, i32 0, i32 1
  %t66 = load i64, ptr %t65
  %t67 = call i64 @"k.Generator.mismatch"(i64 %t58, i64 %t62, i64 %t66)
  br label %end.57
else.56:
  br label %end.57
end.57:
  %t68 = load i64, ptr %slot12
  %t69 = load i64, ptr %slot40
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr { i64, i64 }, ptr %t70, i32 0, i32 0
  %t72 = load i64, ptr %t71
  %t73 = call i64 @kern_string_literal(ptr @.string.916, i64 1)
  %t74 = load i64, ptr %slot40
  %t75 = inttoptr i64 %t74 to ptr
  %t76 = getelementptr { i64, i64 }, ptr %t75, i32 0, i32 1
  %t77 = load i64, ptr %t76
  %t78 = call i64 @kern_string_concat(i64 %t73, i64 %t77)
  %t79 = call i64 @kern_allocate(i64 16)
  %t80 = inttoptr i64 %t79 to ptr
  %t81 = getelementptr { i64, i64 }, ptr %t80, i32 0, i32 0
  store i64 %t72, ptr %t81
  %t82 = getelementptr { i64, i64 }, ptr %t80, i32 0, i32 1
  store i64 %t78, ptr %t82
  call void @kern_list_append(i64 %t68, i64 %t79)
  br label %end.34
else.33:
  %t83 = load i64, ptr %slot1
  %t84 = load i64, ptr %slot10
  %t85 = load i64, ptr %slot22
  %t86 = call i64 @kern_list_get(i64 %t84, i64 %t85)
  %t87 = call i64 @"k.Generator.expression"(i64 %t83, i64 %t86)
  store i64 %t87, ptr %slot88
  %t89 = load i64, ptr %slot26
  %t90 = inttoptr i64 %t89 to ptr
  %t91 = getelementptr { i64, i64, i64, i64 }, ptr %t90, i32 0, i32 1
  %t92 = load i64, ptr %t91
  %t93 = load i64, ptr %slot88
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr { i64, i64 }, ptr %t94, i32 0, i32 1
  %t96 = load i64, ptr %t95
  %t97 = call i64 @"k.unify_types"(i64 %t92, i64 %t96)
  store i64 %t97, ptr %slot98
  %t99 = load i64, ptr %slot98
  %t101 = inttoptr i64 %t99 to ptr
  %t102 = load i64, ptr %t101
  %t105 = icmp eq i64 %t102, 1
  br i1 %t105, label %case.103, label %next.104
case.103:
  %t106 = inttoptr i64 %t99 to ptr
  %t107 = getelementptr { i64, i64 }, ptr %t106, i32 0, i32 1
  %t108 = load i64, ptr %t107
  store i64 %t108, ptr %slot109
  %t110 = load i64, ptr %slot12
  %t111 = load i64, ptr %slot88
  %t112 = inttoptr i64 %t111 to ptr
  %t113 = getelementptr { i64, i64 }, ptr %t112, i32 0, i32 0
  %t114 = load i64, ptr %t113
  %t115 = load i64, ptr %slot109
  %t116 = call i64 @kern_allocate(i64 16)
  %t117 = inttoptr i64 %t116 to ptr
  %t118 = getelementptr { i64, i64 }, ptr %t117, i32 0, i32 0
  store i64 %t114, ptr %t118
  %t119 = getelementptr { i64, i64 }, ptr %t117, i32 0, i32 1
  store i64 %t115, ptr %t119
  call void @kern_list_append(i64 %t110, i64 %t116)
  br label %matched.100
next.104:
  %t122 = icmp eq i64 %t102, 0
  br i1 %t122, label %case.120, label %next.121
case.120:
  %t123 = load i64, ptr %slot1
  %t124 = load i64, ptr %slot26
  %t125 = inttoptr i64 %t124 to ptr
  %t126 = getelementptr { i64, i64, i64, i64 }, ptr %t125, i32 0, i32 1
  %t127 = load i64, ptr %t126
  %t128 = load i64, ptr %slot88
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = getelementptr { i64, i64 }, ptr %t129, i32 0, i32 1
  %t131 = load i64, ptr %t130
  %t132 = call i64 @"k.untracked_type"(i64 %t131)
  %t133 = call i64 @"k.Generator.accepts"(i64 %t123, i64 %t127, i64 %t132)
  %t134 = xor i64 %t133, 1
  %t135 = icmp ne i64 %t134, 0
  br i1 %t135, label %then.136, label %else.137
then.136:
  %t139 = load i64, ptr %slot1
  %t140 = load i64, ptr %slot26
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = getelementptr { i64, i64, i64, i64 }, ptr %t141, i32 0, i32 1
  %t143 = load i64, ptr %t142
  %t144 = load i64, ptr %slot88
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = getelementptr { i64, i64 }, ptr %t145, i32 0, i32 1
  %t147 = load i64, ptr %t146
  %t148 = call i64 @"k.Generator.mismatch"(i64 %t139, i64 %t143, i64 %t147)
  br label %end.138
else.137:
  br label %end.138
end.138:
  %t149 = load i64, ptr %slot12
  %t150 = load i64, ptr %slot88
  call void @kern_list_append(i64 %t149, i64 %t150)
  br label %matched.100
next.121:
  %t151 = call i64 @kern_string_literal(ptr @.string.917, i64 15)
  call void @kern_panic(i64 %t151)
  unreachable
matched.100:
  br label %end.34
end.34:
  br label %step.18
step.18:
  %t152 = load i64, ptr %slot13
  %t153 = add i64 %t152, 1
  store i64 %t153, ptr %slot13
  br label %for.16
done.19:
  %t154 = load i64, ptr %slot12
  ret i64 %t154
}

define internal i64 @"k.Generator.plain_type"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @kern_string_literal(ptr @.string.918, i64 1)
  %t5 = call i64 @"k.starts_with"(i64 %t3, i64 %t4)
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %then.7, label %else.8
then.7:
  %t10 = load i64, ptr %slot2
  %t11 = load i64, ptr %slot2
  %t12 = call i64 @kern_string_length(i64 %t11)
  %t13 = call i64 @kern_string_slice(i64 %t10, i64 1, i64 %t12)
  ret i64 %t13
else.8:
  br label %end.9
end.9:
  %t14 = load i64, ptr %slot2
  ret i64 %t14
}

define internal i64 @"k.Generator.needs_instance"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot13 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @kern_list_length(i64 %t5)
  store i64 0, ptr %slot4
  br label %for.7
for.7:
  %t11 = load i64, ptr %slot4
  %t12 = icmp slt i64 %t11, %t6
  br i1 %t12, label %body.8, label %done.10
body.8:
  store i64 %t11, ptr %slot13
  %t14 = load i64, ptr %slot1
  %t15 = load i64, ptr %slot3
  %t16 = load i64, ptr %slot13
  %t17 = call i64 @kern_list_get(i64 %t15, i64 %t16)
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @"k.Generator.plain_type"(i64 %t14, i64 %t20)
  %t22 = load i64, ptr %slot2
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t23, i32 0, i32 1
  %t25 = load i64, ptr %t24
  %t26 = load i64, ptr %slot13
  %t27 = call i64 @kern_list_get(i64 %t25, i64 %t26)
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr { i64, i64, i64, i64 }, ptr %t28, i32 0, i32 1
  %t30 = load i64, ptr %t29
  %t31 = call i64 @kern_string_compare(i64 %t21, i64 %t30)
  %t32 = icmp ne i64 %t31, 0
  %t33 = zext i1 %t32 to i64
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %then.35, label %else.36
then.35:
  ret i64 1
else.36:
  br label %end.37
end.37:
  br label %step.9
step.9:
  %t38 = load i64, ptr %slot4
  %t39 = add i64 %t38, 1
  store i64 %t39, ptr %slot4
  br label %for.7
done.10:
  ret i64 0
}

define internal i64 @"k.Generator.instance"(i64 %p0, i64 %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot7 = alloca i64
  %slot8 = alloca i64
  %slot18 = alloca i64
  %slot37 = alloca i64
  %slot55 = alloca i64
  %slot56 = alloca i64
  %slot68 = alloca i64
  %slot75 = alloca i64
  %slot119 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  %t6 = call i64 @kern_list_new()
  store i64 %t6, ptr %slot7
  %t9 = load i64, ptr %slot5
  store i64 0, ptr %slot8
  %t10 = call i64 @kern_list_length(i64 %t9)
  br label %for.11
for.11:
  %t15 = load i64, ptr %slot8
  %t16 = icmp slt i64 %t15, %t10
  br i1 %t16, label %body.12, label %done.14
body.12:
  %t17 = call i64 @kern_list_get(i64 %t9, i64 %t15)
  store i64 %t17, ptr %slot18
  %t19 = load i64, ptr %slot7
  %t20 = load i64, ptr %slot1
  %t21 = load i64, ptr %slot18
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr { i64, i64 }, ptr %t22, i32 0, i32 1
  %t24 = load i64, ptr %t23
  %t25 = call i64 @"k.Generator.plain_type"(i64 %t20, i64 %t24)
  call void @kern_list_append(i64 %t19, i64 %t25)
  br label %step.13
step.13:
  %t26 = load i64, ptr %slot8
  %t27 = add i64 %t26, 1
  store i64 %t27, ptr %slot8
  br label %for.11
done.14:
  %t28 = load i64, ptr %slot4
  %t29 = call i64 @kern_string_literal(ptr @.string.919, i64 1)
  %t30 = call i64 @kern_string_concat(i64 %t28, i64 %t29)
  %t31 = load i64, ptr %slot7
  %t32 = call i64 @kern_string_literal(ptr @.string.920, i64 1)
  %t33 = call i64 @kern_string_join(i64 %t31, i64 %t32)
  %t34 = call i64 @kern_string_concat(i64 %t30, i64 %t33)
  %t35 = call i64 @kern_string_literal(ptr @.string.921, i64 1)
  %t36 = call i64 @kern_string_concat(i64 %t34, i64 %t35)
  store i64 %t36, ptr %slot37
  %t38 = load i64, ptr %slot1
  %t39 = inttoptr i64 %t38 to ptr
  %t40 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t39, i32 0, i32 9
  %t41 = load i64, ptr %t40
  %t42 = load i64, ptr %slot37
  %t43 = call i64 @kern_map_contains(i64 %t41, i64 %t42)
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %then.45, label %else.46
then.45:
  %t48 = load i64, ptr %slot1
  %t49 = inttoptr i64 %t48 to ptr
  %t50 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t49, i32 0, i32 9
  %t51 = load i64, ptr %t50
  %t52 = load i64, ptr %slot37
  %t53 = call i64 @kern_map_get(i64 %t51, i64 %t52)
  ret i64 %t53
else.46:
  br label %end.47
end.47:
  %t54 = call i64 @kern_list_new()
  store i64 %t54, ptr %slot55
  %t57 = load i64, ptr %slot3
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t58, i32 0, i32 1
  %t60 = load i64, ptr %t59
  %t61 = call i64 @kern_list_length(i64 %t60)
  store i64 0, ptr %slot56
  br label %for.62
for.62:
  %t66 = load i64, ptr %slot56
  %t67 = icmp slt i64 %t66, %t61
  br i1 %t67, label %body.63, label %done.65
body.63:
  store i64 %t66, ptr %slot68
  %t69 = load i64, ptr %slot3
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t70, i32 0, i32 1
  %t72 = load i64, ptr %t71
  %t73 = load i64, ptr %slot68
  %t74 = call i64 @kern_list_get(i64 %t72, i64 %t73)
  store i64 %t74, ptr %slot75
  %t76 = load i64, ptr %slot55
  %t77 = load i64, ptr %slot75
  %t78 = inttoptr i64 %t77 to ptr
  %t79 = getelementptr { i64, i64, i64, i64 }, ptr %t78, i32 0, i32 0
  %t80 = load i64, ptr %t79
  %t81 = load i64, ptr %slot7
  %t82 = load i64, ptr %slot68
  %t83 = call i64 @kern_list_get(i64 %t81, i64 %t82)
  %t84 = load i64, ptr %slot75
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = getelementptr { i64, i64, i64, i64 }, ptr %t85, i32 0, i32 2
  %t87 = load i64, ptr %t86
  %t88 = load i64, ptr %slot75
  %t89 = inttoptr i64 %t88 to ptr
  %t90 = getelementptr { i64, i64, i64, i64 }, ptr %t89, i32 0, i32 3
  %t91 = load i64, ptr %t90
  %t92 = call i64 @kern_allocate(i64 32)
  %t93 = inttoptr i64 %t92 to ptr
  %t94 = getelementptr { i64, i64, i64, i64 }, ptr %t93, i32 0, i32 0
  store i64 %t80, ptr %t94
  %t95 = getelementptr { i64, i64, i64, i64 }, ptr %t93, i32 0, i32 1
  store i64 %t83, ptr %t95
  %t96 = getelementptr { i64, i64, i64, i64 }, ptr %t93, i32 0, i32 2
  store i64 %t87, ptr %t96
  %t97 = getelementptr { i64, i64, i64, i64 }, ptr %t93, i32 0, i32 3
  store i64 %t91, ptr %t97
  call void @kern_list_append(i64 %t76, i64 %t92)
  br label %step.64
step.64:
  %t98 = load i64, ptr %slot56
  %t99 = add i64 %t98, 1
  store i64 %t99, ptr %slot56
  br label %for.62
done.65:
  %t100 = call i64 @kern_string_literal(ptr @.string.922, i64 4)
  %t101 = load i64, ptr %slot37
  %t102 = call i64 @kern_string_concat(i64 %t100, i64 %t101)
  %t103 = call i64 @kern_string_literal(ptr @.string.923, i64 1)
  %t104 = call i64 @kern_string_concat(i64 %t102, i64 %t103)
  %t105 = load i64, ptr %slot55
  %t106 = load i64, ptr %slot1
  %t107 = load i64, ptr %slot3
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t108, i32 0, i32 2
  %t110 = load i64, ptr %t109
  %t111 = call i64 @"k.Generator.tracked_type"(i64 %t106, i64 %t110)
  %t112 = call i64 @kern_allocate(i64 40)
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t113, i32 0, i32 0
  store i64 %t104, ptr %t114
  %t115 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t113, i32 0, i32 1
  store i64 %t105, ptr %t115
  %t116 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t113, i32 0, i32 2
  store i64 %t111, ptr %t116
  %t117 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t113, i32 0, i32 3
  store i64 0, ptr %t117
  %t118 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t113, i32 0, i32 4
  store i64 1, ptr %t118
  store i64 %t112, ptr %slot119
  %t120 = load i64, ptr %slot119
  %t121 = load i64, ptr %slot1
  %t122 = inttoptr i64 %t121 to ptr
  %t123 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t122, i32 0, i32 9
  %t124 = load i64, ptr %t123
  %t125 = load i64, ptr %slot37
  call void @kern_map_set(i64 %t124, i64 %t125, i64 %t120)
  %t126 = load i64, ptr %slot1
  %t127 = inttoptr i64 %t126 to ptr
  %t128 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t127, i32 0, i32 10
  %t129 = load i64, ptr %t128
  %t130 = load i64, ptr %slot2
  %t131 = load i64, ptr %slot119
  %t132 = call i64 @kern_allocate(i64 16)
  %t133 = inttoptr i64 %t132 to ptr
  %t134 = getelementptr { i64, i64 }, ptr %t133, i32 0, i32 0
  store i64 %t130, ptr %t134
  %t135 = getelementptr { i64, i64 }, ptr %t133, i32 0, i32 1
  store i64 %t131, ptr %t135
  call void @kern_list_append(i64 %t129, i64 %t132)
  %t136 = load i64, ptr %slot119
  ret i64 %t136
}

define internal i64 @"k.Generator.plain_name"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot16 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  %t8 = inttoptr i64 %t6 to ptr
  %t9 = load i64, ptr %t8
  %t12 = icmp eq i64 %t9, 4
  br i1 %t12, label %case.10, label %next.11
case.10:
  %t13 = inttoptr i64 %t6 to ptr
  %t14 = getelementptr { i64, i64 }, ptr %t13, i32 0, i32 1
  %t15 = load i64, ptr %t14
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot1
  %t18 = load i64, ptr %slot16
  %t19 = call i64 @"k.Generator.lookup"(i64 %t17, i64 %t18)
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = load i64, ptr %t20
  %t22 = xor i64 %t21, 1
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %then.24, label %else.25
then.24:
  %t27 = load i64, ptr %slot16
  ret i64 %t27
else.25:
  br label %end.26
end.26:
  br label %matched.7
next.11:
  br i1 true, label %case.28, label %next.29
case.28:
  br label %matched.7
next.29:
  %t30 = call i64 @kern_string_literal(ptr @.string.924, i64 15)
  call void @kern_panic(i64 %t30)
  unreachable
matched.7:
  %t31 = call i64 @kern_string_literal(ptr @.string.925, i64 0)
  ret i64 %t31
}

define internal i64 @"k.Generator.field_expression"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot7 = alloca i64
  %slot23 = alloca i64
  %slot50 = alloca i64
  %slot51 = alloca i64
  %slot86 = alloca i64
  %slot119 = alloca i64
  %slot152 = alloca i64
  %slot190 = alloca i64
  %slot198 = alloca i64
  %slot231 = alloca i64
  %slot253 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @"k.Generator.plain_name"(i64 %t4, i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot1
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t9, i32 0, i32 2
  %t11 = load i64, ptr %t10
  %t12 = load i64, ptr %slot7
  %t13 = call i64 @kern_map_contains(i64 %t11, i64 %t12)
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %then.15, label %else.16
then.15:
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot7
  %t20 = load i64, ptr %slot3
  %t21 = call i64 @kern_list_new()
  %t22 = call i64 @"k.Generator.construct_case"(i64 %t18, i64 %t19, i64 %t20, i64 %t21)
  ret i64 %t22
else.16:
  br label %end.17
end.17:
  %t24 = load i64, ptr %slot7
  %t25 = call i64 @kern_string_literal(ptr @.string.926, i64 8)
  %t26 = call i64 @kern_string_compare(i64 %t24, i64 %t25)
  %t27 = icmp eq i64 %t26, 0
  %t28 = zext i1 %t27 to i64
  store i64 %t28, ptr %slot23
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %right.30, label %logic.31
right.30:
  %t32 = load i64, ptr %slot3
  %t33 = call i64 @kern_string_literal(ptr @.string.927, i64 7)
  %t34 = call i64 @kern_string_compare(i64 %t32, i64 %t33)
  %t35 = icmp eq i64 %t34, 0
  %t36 = zext i1 %t35 to i64
  store i64 %t36, ptr %slot23
  br label %logic.31
logic.31:
  %t37 = load i64, ptr %slot23
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @kern_string_literal(ptr @.string.928, i64 11)
  %t44 = call i64 @kern_string_literal(ptr @.string.929, i64 7)
  %t45 = call i64 @kern_list_new()
  %t46 = call i64 @"k.Generator.construct_case"(i64 %t42, i64 %t43, i64 %t44, i64 %t45)
  ret i64 %t46
else.40:
  br label %end.41
end.41:
  %t47 = load i64, ptr %slot1
  %t48 = load i64, ptr %slot2
  %t49 = call i64 @"k.Generator.expression"(i64 %t47, i64 %t48)
  store i64 %t49, ptr %slot50
  %t52 = load i64, ptr %slot50
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr { i64, i64 }, ptr %t53, i32 0, i32 1
  %t55 = load i64, ptr %t54
  %t56 = call i64 @kern_string_literal(ptr @.string.930, i64 6)
  %t57 = call i64 @kern_string_compare(i64 %t55, i64 %t56)
  %t58 = icmp eq i64 %t57, 0
  %t59 = zext i1 %t58 to i64
  store i64 %t59, ptr %slot51
  %t60 = icmp ne i64 %t59, 0
  br i1 %t60, label %right.61, label %logic.62
right.61:
  %t63 = load i64, ptr %slot3
  %t64 = call i64 @kern_string_literal(ptr @.string.931, i64 6)
  %t65 = call i64 @kern_string_compare(i64 %t63, i64 %t64)
  %t66 = icmp eq i64 %t65, 0
  %t67 = zext i1 %t66 to i64
  store i64 %t67, ptr %slot51
  br label %logic.62
logic.62:
  %t68 = load i64, ptr %slot51
  %t69 = icmp ne i64 %t68, 0
  br i1 %t69, label %then.70, label %else.71
then.70:
  %t73 = load i64, ptr %slot1
  %t74 = call i64 @kern_string_literal(ptr @.string.932, i64 18)
  %t75 = call i64 @kern_list_new()
  %t76 = load i64, ptr %slot50
  %t77 = inttoptr i64 %t76 to ptr
  %t78 = getelementptr { i64, i64 }, ptr %t77, i32 0, i32 0
  %t79 = load i64, ptr %t78
  call void @kern_list_append(i64 %t75, i64 %t79)
  %t80 = call i64 @"k.Generator.call"(i64 %t73, i64 %t74, i64 %t75)
  %t81 = call i64 @kern_string_literal(ptr @.string.933, i64 3)
  %t82 = call i64 @kern_allocate(i64 16)
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = getelementptr { i64, i64 }, ptr %t83, i32 0, i32 0
  store i64 %t80, ptr %t84
  %t85 = getelementptr { i64, i64 }, ptr %t83, i32 0, i32 1
  store i64 %t81, ptr %t85
  ret i64 %t82
else.71:
  br label %end.72
end.72:
  %t87 = load i64, ptr %slot50
  %t88 = inttoptr i64 %t87 to ptr
  %t89 = getelementptr { i64, i64 }, ptr %t88, i32 0, i32 1
  %t90 = load i64, ptr %t89
  %t91 = call i64 @kern_string_literal(ptr @.string.934, i64 5)
  %t92 = call i64 @"k.starts_with"(i64 %t90, i64 %t91)
  store i64 %t92, ptr %slot86
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %right.94, label %logic.95
right.94:
  %t96 = load i64, ptr %slot3
  %t97 = call i64 @kern_string_literal(ptr @.string.935, i64 6)
  %t98 = call i64 @kern_string_compare(i64 %t96, i64 %t97)
  %t99 = icmp eq i64 %t98, 0
  %t100 = zext i1 %t99 to i64
  store i64 %t100, ptr %slot86
  br label %logic.95
logic.95:
  %t101 = load i64, ptr %slot86
  %t102 = icmp ne i64 %t101, 0
  br i1 %t102, label %then.103, label %else.104
then.103:
  %t106 = load i64, ptr %slot1
  %t107 = call i64 @kern_string_literal(ptr @.string.936, i64 16)
  %t108 = call i64 @kern_list_new()
  %t109 = load i64, ptr %slot50
  %t110 = inttoptr i64 %t109 to ptr
  %t111 = getelementptr { i64, i64 }, ptr %t110, i32 0, i32 0
  %t112 = load i64, ptr %t111
  call void @kern_list_append(i64 %t108, i64 %t112)
  %t113 = call i64 @"k.Generator.call"(i64 %t106, i64 %t107, i64 %t108)
  %t114 = call i64 @kern_string_literal(ptr @.string.937, i64 3)
  %t115 = call i64 @kern_allocate(i64 16)
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = getelementptr { i64, i64 }, ptr %t116, i32 0, i32 0
  store i64 %t113, ptr %t117
  %t118 = getelementptr { i64, i64 }, ptr %t116, i32 0, i32 1
  store i64 %t114, ptr %t118
  ret i64 %t115
else.104:
  br label %end.105
end.105:
  %t120 = load i64, ptr %slot50
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr { i64, i64 }, ptr %t121, i32 0, i32 1
  %t123 = load i64, ptr %t122
  %t124 = call i64 @kern_string_literal(ptr @.string.938, i64 4)
  %t125 = call i64 @"k.starts_with"(i64 %t123, i64 %t124)
  store i64 %t125, ptr %slot119
  %t126 = icmp ne i64 %t125, 0
  br i1 %t126, label %right.127, label %logic.128
right.127:
  %t129 = load i64, ptr %slot3
  %t130 = call i64 @kern_string_literal(ptr @.string.939, i64 5)
  %t131 = call i64 @kern_string_compare(i64 %t129, i64 %t130)
  %t132 = icmp eq i64 %t131, 0
  %t133 = zext i1 %t132 to i64
  store i64 %t133, ptr %slot119
  br label %logic.128
logic.128:
  %t134 = load i64, ptr %slot119
  %t135 = icmp ne i64 %t134, 0
  br i1 %t135, label %then.136, label %else.137
then.136:
  %t139 = load i64, ptr %slot1
  %t140 = call i64 @kern_string_literal(ptr @.string.940, i64 14)
  %t141 = call i64 @kern_list_new()
  %t142 = load i64, ptr %slot50
  %t143 = inttoptr i64 %t142 to ptr
  %t144 = getelementptr { i64, i64 }, ptr %t143, i32 0, i32 0
  %t145 = load i64, ptr %t144
  call void @kern_list_append(i64 %t141, i64 %t145)
  %t146 = call i64 @"k.Generator.call"(i64 %t139, i64 %t140, i64 %t141)
  %t147 = call i64 @kern_string_literal(ptr @.string.941, i64 3)
  %t148 = call i64 @kern_allocate(i64 16)
  %t149 = inttoptr i64 %t148 to ptr
  %t150 = getelementptr { i64, i64 }, ptr %t149, i32 0, i32 0
  store i64 %t146, ptr %t150
  %t151 = getelementptr { i64, i64 }, ptr %t149, i32 0, i32 1
  store i64 %t147, ptr %t151
  ret i64 %t148
else.137:
  br label %end.138
end.138:
  %t153 = load i64, ptr %slot50
  %t154 = inttoptr i64 %t153 to ptr
  %t155 = getelementptr { i64, i64 }, ptr %t154, i32 0, i32 1
  %t156 = load i64, ptr %t155
  %t157 = call i64 @kern_string_literal(ptr @.string.942, i64 9)
  %t158 = call i64 @"k.starts_with"(i64 %t156, i64 %t157)
  store i64 %t158, ptr %slot152
  %t159 = icmp ne i64 %t158, 0
  br i1 %t159, label %right.160, label %logic.161
right.160:
  %t162 = load i64, ptr %slot3
  %t163 = call i64 @kern_string_literal(ptr @.string.943, i64 10)
  %t164 = call i64 @kern_string_compare(i64 %t162, i64 %t163)
  %t165 = icmp eq i64 %t164, 0
  %t166 = zext i1 %t165 to i64
  store i64 %t166, ptr %slot152
  br label %logic.161
logic.161:
  %t167 = load i64, ptr %slot152
  %t168 = icmp ne i64 %t167, 0
  br i1 %t168, label %then.169, label %else.170
then.169:
  %t172 = load i64, ptr %slot1
  %t173 = load i64, ptr %slot50
  %t174 = inttoptr i64 %t173 to ptr
  %t175 = getelementptr { i64, i64 }, ptr %t174, i32 0, i32 0
  %t176 = load i64, ptr %t175
  %t177 = call i64 @"k.Generator.tag_of"(i64 %t172, i64 %t176)
  %t178 = call i64 @kern_string_literal(ptr @.string.944, i64 4)
  %t179 = call i64 @kern_allocate(i64 16)
  %t180 = inttoptr i64 %t179 to ptr
  %t181 = getelementptr { i64, i64 }, ptr %t180, i32 0, i32 0
  store i64 %t177, ptr %t181
  %t182 = getelementptr { i64, i64 }, ptr %t180, i32 0, i32 1
  store i64 %t178, ptr %t182
  ret i64 %t179
else.170:
  br label %end.171
end.171:
  %t183 = load i64, ptr %slot1
  %t184 = load i64, ptr %slot50
  %t185 = inttoptr i64 %t184 to ptr
  %t186 = getelementptr { i64, i64 }, ptr %t185, i32 0, i32 1
  %t187 = load i64, ptr %t186
  %t188 = load i64, ptr %slot3
  %t189 = call i64 @"k.Generator.field_index"(i64 %t183, i64 %t187, i64 %t188)
  store i64 %t189, ptr %slot190
  %t191 = load i64, ptr %slot1
  %t192 = load i64, ptr %slot50
  %t193 = inttoptr i64 %t192 to ptr
  %t194 = getelementptr { i64, i64 }, ptr %t193, i32 0, i32 1
  %t195 = load i64, ptr %t194
  %t196 = load i64, ptr %slot3
  %t197 = call i64 @"k.Generator.field_type"(i64 %t191, i64 %t195, i64 %t196)
  store i64 %t197, ptr %slot198
  %t199 = load i64, ptr %slot1
  %t200 = load i64, ptr %slot50
  %t201 = inttoptr i64 %t200 to ptr
  %t202 = getelementptr { i64, i64 }, ptr %t201, i32 0, i32 1
  %t203 = load i64, ptr %t202
  %t204 = call i64 @"k.Generator.is_value"(i64 %t199, i64 %t203)
  %t205 = icmp ne i64 %t204, 0
  br i1 %t205, label %then.206, label %else.207
then.206:
  %t209 = load i64, ptr %slot1
  %t210 = call i64 @kern_string_literal(ptr @.string.945, i64 13)
  %t211 = load i64, ptr %slot1
  %t212 = load i64, ptr %slot50
  %t213 = inttoptr i64 %t212 to ptr
  %t214 = getelementptr { i64, i64 }, ptr %t213, i32 0, i32 1
  %t215 = load i64, ptr %t214
  %t216 = call i64 @"k.Generator.llvm_type"(i64 %t211, i64 %t215)
  %t217 = call i64 @kern_string_concat(i64 %t210, i64 %t216)
  %t218 = call i64 @kern_string_literal(ptr @.string.946, i64 1)
  %t219 = call i64 @kern_string_concat(i64 %t217, i64 %t218)
  %t220 = load i64, ptr %slot50
  %t221 = inttoptr i64 %t220 to ptr
  %t222 = getelementptr { i64, i64 }, ptr %t221, i32 0, i32 0
  %t223 = load i64, ptr %t222
  %t224 = call i64 @kern_string_concat(i64 %t219, i64 %t223)
  %t225 = call i64 @kern_string_literal(ptr @.string.947, i64 2)
  %t226 = call i64 @kern_string_concat(i64 %t224, i64 %t225)
  %t227 = load i64, ptr %slot190
  %t228 = call i64 @kern_string_from_int(i64 %t227)
  %t229 = call i64 @kern_string_concat(i64 %t226, i64 %t228)
  %t230 = call i64 @"k.Generator.emit"(i64 %t209, i64 %t229)
  store i64 %t230, ptr %slot231
  %t232 = load i64, ptr %slot231
  %t233 = load i64, ptr %slot198
  %t234 = call i64 @kern_allocate(i64 16)
  %t235 = inttoptr i64 %t234 to ptr
  %t236 = getelementptr { i64, i64 }, ptr %t235, i32 0, i32 0
  store i64 %t232, ptr %t236
  %t237 = getelementptr { i64, i64 }, ptr %t235, i32 0, i32 1
  store i64 %t233, ptr %t237
  ret i64 %t234
else.207:
  br label %end.208
end.208:
  %t238 = load i64, ptr %slot1
  %t239 = load i64, ptr %slot1
  %t240 = load i64, ptr %slot50
  %t241 = inttoptr i64 %t240 to ptr
  %t242 = getelementptr { i64, i64 }, ptr %t241, i32 0, i32 1
  %t243 = load i64, ptr %t242
  %t244 = call i64 @"k.Generator.heap_layout"(i64 %t239, i64 %t243)
  %t245 = load i64, ptr %slot1
  %t246 = load i64, ptr %slot50
  %t247 = inttoptr i64 %t246 to ptr
  %t248 = getelementptr { i64, i64 }, ptr %t247, i32 0, i32 0
  %t249 = load i64, ptr %t248
  %t250 = call i64 @"k.Generator.pointer"(i64 %t245, i64 %t249)
  %t251 = load i64, ptr %slot190
  %t252 = call i64 @"k.Generator.member_address"(i64 %t238, i64 %t244, i64 %t250, i64 %t251)
  store i64 %t252, ptr %slot253
  %t254 = load i64, ptr %slot1
  %t255 = load i64, ptr %slot198
  %t256 = load i64, ptr %slot253
  %t257 = call i64 @"k.Generator.load"(i64 %t254, i64 %t255, i64 %t256)
  %t258 = load i64, ptr %slot198
  %t259 = call i64 @kern_allocate(i64 16)
  %t260 = inttoptr i64 %t259 to ptr
  %t261 = getelementptr { i64, i64 }, ptr %t260, i32 0, i32 0
  store i64 %t257, ptr %t261
  %t262 = getelementptr { i64, i64 }, ptr %t260, i32 0, i32 1
  store i64 %t258, ptr %t262
  ret i64 %t259
}

define internal i64 @"k.Generator.call_expression"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot17 = alloca i64
  %slot38 = alloca i64
  %slot42 = alloca i64
  %slot46 = alloca i64
  %slot64 = alloca i64
  %slot120 = alloca i64
  %slot124 = alloca i64
  %slot128 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64 }, ptr %t5, i32 0, i32 0
  %t7 = load i64, ptr %t6
  %t9 = inttoptr i64 %t7 to ptr
  %t10 = load i64, ptr %t9
  %t13 = icmp eq i64 %t10, 4
  br i1 %t13, label %case.11, label %next.12
case.11:
  %t14 = inttoptr i64 %t7 to ptr
  %t15 = getelementptr { i64, i64 }, ptr %t14, i32 0, i32 1
  %t16 = load i64, ptr %t15
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot17
  %t20 = call i64 @"k.Generator.lookup"(i64 %t18, i64 %t19)
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = load i64, ptr %t21
  %t23 = xor i64 %t22, 1
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %then.25, label %else.26
then.25:
  %t28 = load i64, ptr %slot1
  %t29 = load i64, ptr %slot17
  %t30 = load i64, ptr %slot3
  %t31 = call i64 @"k.Generator.call_named"(i64 %t28, i64 %t29, i64 %t30)
  ret i64 %t31
else.26:
  br label %end.27
end.27:
  br label %matched.8
next.12:
  %t34 = icmp eq i64 %t10, 11
  br i1 %t34, label %case.32, label %next.33
case.32:
  %t35 = inttoptr i64 %t7 to ptr
  %t36 = getelementptr { i64, i64, i64 }, ptr %t35, i32 0, i32 1
  %t37 = load i64, ptr %t36
  store i64 %t37, ptr %slot38
  %t39 = inttoptr i64 %t7 to ptr
  %t40 = getelementptr { i64, i64, i64 }, ptr %t39, i32 0, i32 2
  %t41 = load i64, ptr %t40
  store i64 %t41, ptr %slot42
  %t43 = load i64, ptr %slot1
  %t44 = load i64, ptr %slot38
  %t45 = call i64 @"k.Generator.plain_name"(i64 %t43, i64 %t44)
  store i64 %t45, ptr %slot46
  %t47 = load i64, ptr %slot3
  %t48 = call i64 @kern_list_length(i64 %t47)
  %t49 = icmp sgt i64 %t48, 0
  %t50 = zext i1 %t49 to i64
  %t51 = icmp ne i64 %t50, 0
  br i1 %t51, label %then.52, label %else.53
then.52:
  %t55 = load i64, ptr %slot1
  %t56 = load i64, ptr %slot46
  %t57 = call i64 @kern_string_literal(ptr @.string.948, i64 26)
  %t58 = call i64 @kern_string_concat(i64 %t56, i64 %t57)
  %t59 = call i64 @"k.Generator.fail"(i64 %t55, i64 %t58)
  br label %end.54
else.53:
  br label %end.54
end.54:
  %t60 = load i64, ptr %slot1
  %t61 = load i64, ptr %slot42
  %t62 = call i64 @kern_list_get(i64 %t61, i64 0)
  %t63 = call i64 @"k.Generator.resolve"(i64 %t60, i64 %t62)
  store i64 %t63, ptr %slot64
  %t65 = load i64, ptr %slot46
  %t66 = call i64 @kern_string_literal(ptr @.string.949, i64 4)
  %t67 = call i64 @kern_string_compare(i64 %t65, i64 %t66)
  %t68 = icmp eq i64 %t67, 0
  %t69 = zext i1 %t68 to i64
  %t70 = icmp ne i64 %t69, 0
  br i1 %t70, label %then.71, label %else.72
then.71:
  %t74 = load i64, ptr %slot1
  %t75 = call i64 @kern_string_literal(ptr @.string.950, i64 13)
  %t76 = call i64 @kern_list_new()
  %t77 = call i64 @"k.Generator.call"(i64 %t74, i64 %t75, i64 %t76)
  %t78 = call i64 @kern_string_literal(ptr @.string.951, i64 5)
  %t79 = load i64, ptr %slot64
  %t80 = call i64 @kern_string_concat(i64 %t78, i64 %t79)
  %t81 = call i64 @kern_string_literal(ptr @.string.952, i64 1)
  %t82 = call i64 @kern_string_concat(i64 %t80, i64 %t81)
  %t83 = call i64 @kern_allocate(i64 16)
  %t84 = inttoptr i64 %t83 to ptr
  %t85 = getelementptr { i64, i64 }, ptr %t84, i32 0, i32 0
  store i64 %t77, ptr %t85
  %t86 = getelementptr { i64, i64 }, ptr %t84, i32 0, i32 1
  store i64 %t82, ptr %t86
  ret i64 %t83
else.72:
  br label %end.73
end.73:
  %t87 = load i64, ptr %slot46
  %t88 = call i64 @kern_string_literal(ptr @.string.953, i64 3)
  %t89 = call i64 @kern_string_compare(i64 %t87, i64 %t88)
  %t90 = icmp eq i64 %t89, 0
  %t91 = zext i1 %t90 to i64
  %t92 = icmp ne i64 %t91, 0
  br i1 %t92, label %then.93, label %else.94
then.93:
  %t96 = load i64, ptr %slot1
  %t97 = call i64 @kern_string_literal(ptr @.string.954, i64 12)
  %t98 = call i64 @kern_list_new()
  %t99 = call i64 @"k.Generator.call"(i64 %t96, i64 %t97, i64 %t98)
  %t100 = call i64 @kern_string_literal(ptr @.string.955, i64 4)
  %t101 = load i64, ptr %slot64
  %t102 = call i64 @kern_string_concat(i64 %t100, i64 %t101)
  %t103 = call i64 @kern_string_literal(ptr @.string.956, i64 1)
  %t104 = call i64 @kern_string_concat(i64 %t102, i64 %t103)
  %t105 = call i64 @kern_allocate(i64 16)
  %t106 = inttoptr i64 %t105 to ptr
  %t107 = getelementptr { i64, i64 }, ptr %t106, i32 0, i32 0
  store i64 %t99, ptr %t107
  %t108 = getelementptr { i64, i64 }, ptr %t106, i32 0, i32 1
  store i64 %t104, ptr %t108
  ret i64 %t105
else.94:
  br label %end.95
end.95:
  %t109 = load i64, ptr %slot1
  %t110 = call i64 @kern_string_literal(ptr @.string.957, i64 16)
  %t111 = load i64, ptr %slot46
  %t112 = call i64 @kern_string_concat(i64 %t110, i64 %t111)
  %t113 = call i64 @"k.Generator.fail"(i64 %t109, i64 %t112)
  br label %matched.8
next.33:
  %t116 = icmp eq i64 %t10, 5
  br i1 %t116, label %case.114, label %next.115
case.114:
  %t117 = inttoptr i64 %t7 to ptr
  %t118 = getelementptr { i64, i64, i64 }, ptr %t117, i32 0, i32 1
  %t119 = load i64, ptr %t118
  store i64 %t119, ptr %slot120
  %t121 = inttoptr i64 %t7 to ptr
  %t122 = getelementptr { i64, i64, i64 }, ptr %t121, i32 0, i32 2
  %t123 = load i64, ptr %t122
  store i64 %t123, ptr %slot124
  %t125 = load i64, ptr %slot1
  %t126 = load i64, ptr %slot120
  %t127 = call i64 @"k.Generator.plain_name"(i64 %t125, i64 %t126)
  store i64 %t127, ptr %slot128
  %t129 = load i64, ptr %slot1
  %t130 = inttoptr i64 %t129 to ptr
  %t131 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t130, i32 0, i32 2
  %t132 = load i64, ptr %t131
  %t133 = load i64, ptr %slot128
  %t134 = call i64 @kern_map_contains(i64 %t132, i64 %t133)
  %t135 = icmp ne i64 %t134, 0
  br i1 %t135, label %then.136, label %else.137
then.136:
  %t139 = load i64, ptr %slot1
  %t140 = load i64, ptr %slot128
  %t141 = load i64, ptr %slot124
  %t142 = load i64, ptr %slot3
  %t143 = call i64 @"k.Generator.construct_case"(i64 %t139, i64 %t140, i64 %t141, i64 %t142)
  ret i64 %t143
else.137:
  br label %end.138
end.138:
  %t144 = load i64, ptr %slot128
  %t145 = call i64 @kern_string_literal(ptr @.string.958, i64 8)
  %t146 = call i64 @kern_string_compare(i64 %t144, i64 %t145)
  %t147 = icmp eq i64 %t146, 0
  %t148 = zext i1 %t147 to i64
  %t149 = icmp ne i64 %t148, 0
  br i1 %t149, label %then.150, label %else.151
then.150:
  %t153 = load i64, ptr %slot1
  %t154 = call i64 @kern_string_literal(ptr @.string.959, i64 11)
  %t155 = load i64, ptr %slot124
  %t156 = load i64, ptr %slot3
  %t157 = call i64 @"k.Generator.construct_case"(i64 %t153, i64 %t154, i64 %t155, i64 %t156)
  ret i64 %t157
else.151:
  br label %end.152
end.152:
  %t158 = load i64, ptr %slot1
  %t159 = load i64, ptr %slot120
  %t160 = load i64, ptr %slot124
  %t161 = load i64, ptr %slot3
  %t162 = call i64 @"k.Generator.method_call"(i64 %t158, i64 %t159, i64 %t160, i64 %t161)
  ret i64 %t162
next.115:
  br i1 true, label %case.163, label %next.164
case.163:
  br label %matched.8
next.164:
  %t165 = call i64 @kern_string_literal(ptr @.string.960, i64 15)
  call void @kern_panic(i64 %t165)
  unreachable
matched.8:
  %t166 = load i64, ptr %slot1
  %t167 = call i64 @kern_string_literal(ptr @.string.961, i64 27)
  %t168 = call i64 @"k.Generator.fail"(i64 %t166, i64 %t167)
  %t169 = call i64 @kern_string_literal(ptr @.string.962, i64 1)
  %t170 = call i64 @kern_string_literal(ptr @.string.963, i64 4)
  %t171 = call i64 @kern_allocate(i64 16)
  %t172 = inttoptr i64 %t171 to ptr
  %t173 = getelementptr { i64, i64 }, ptr %t172, i32 0, i32 0
  store i64 %t169, ptr %t173
  %t174 = getelementptr { i64, i64 }, ptr %t172, i32 0, i32 1
  store i64 %t170, ptr %t174
  ret i64 %t171
}

define internal i64 @"k.Generator.call_signature"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot15 = alloca i64
  %slot19 = alloca i64
  %slot49 = alloca i64
  %slot91 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = call i64 @kern_list_new()
  store i64 %t4, ptr %slot5
  %t7 = load i64, ptr %slot3
  %t8 = call i64 @kern_list_length(i64 %t7)
  store i64 0, ptr %slot6
  br label %for.9
for.9:
  %t13 = load i64, ptr %slot6
  %t14 = icmp slt i64 %t13, %t8
  br i1 %t14, label %body.10, label %done.12
body.10:
  store i64 %t13, ptr %slot15
  %t16 = load i64, ptr %slot3
  %t17 = load i64, ptr %slot15
  %t18 = call i64 @kern_list_get(i64 %t16, i64 %t17)
  store i64 %t18, ptr %slot19
  %t20 = load i64, ptr %slot19
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr { i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  %t24 = call i64 @kern_string_literal(ptr @.string.964, i64 1)
  %t25 = call i64 @"k.starts_with"(i64 %t23, i64 %t24)
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %then.27, label %else.28
then.27:
  %t30 = load i64, ptr %slot5
  %t31 = call i64 @kern_string_literal(ptr @.string.965, i64 4)
  %t32 = load i64, ptr %slot19
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64 }, ptr %t33, i32 0, i32 0
  %t35 = load i64, ptr %t34
  %t36 = call i64 @kern_string_concat(i64 %t31, i64 %t35)
  call void @kern_list_append(i64 %t30, i64 %t36)
  br label %end.29
else.28:
  %t37 = load i64, ptr %slot1
  %t38 = load i64, ptr %slot19
  %t39 = load i64, ptr %slot2
  %t40 = inttoptr i64 %t39 to ptr
  %t41 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t40, i32 0, i32 1
  %t42 = load i64, ptr %t41
  %t43 = load i64, ptr %slot15
  %t44 = call i64 @kern_list_get(i64 %t42, i64 %t43)
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr { i64, i64, i64, i64 }, ptr %t45, i32 0, i32 1
  %t47 = load i64, ptr %t46
  %t48 = call i64 @"k.Generator.coerce"(i64 %t37, i64 %t38, i64 %t47)
  store i64 %t48, ptr %slot49
  %t50 = load i64, ptr %slot5
  %t51 = load i64, ptr %slot1
  %t52 = load i64, ptr %slot49
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr { i64, i64 }, ptr %t53, i32 0, i32 1
  %t55 = load i64, ptr %t54
  %t56 = call i64 @"k.Generator.llvm_type"(i64 %t51, i64 %t55)
  %t57 = call i64 @kern_string_literal(ptr @.string.966, i64 1)
  %t58 = call i64 @kern_string_concat(i64 %t56, i64 %t57)
  %t59 = load i64, ptr %slot49
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr { i64, i64 }, ptr %t60, i32 0, i32 0
  %t62 = load i64, ptr %t61
  %t63 = call i64 @kern_string_concat(i64 %t58, i64 %t62)
  call void @kern_list_append(i64 %t50, i64 %t63)
  br label %end.29
end.29:
  br label %step.11
step.11:
  %t64 = load i64, ptr %slot6
  %t65 = add i64 %t64, 1
  store i64 %t65, ptr %slot6
  br label %for.9
done.12:
  %t66 = load i64, ptr %slot1
  %t67 = call i64 @kern_string_literal(ptr @.string.967, i64 5)
  %t68 = load i64, ptr %slot1
  %t69 = load i64, ptr %slot2
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t70, i32 0, i32 2
  %t72 = load i64, ptr %t71
  %t73 = call i64 @"k.Generator.result_type"(i64 %t68, i64 %t72)
  %t74 = call i64 @kern_string_concat(i64 %t67, i64 %t73)
  %t75 = call i64 @kern_string_literal(ptr @.string.968, i64 1)
  %t76 = call i64 @kern_string_concat(i64 %t74, i64 %t75)
  %t77 = load i64, ptr %slot2
  %t78 = inttoptr i64 %t77 to ptr
  %t79 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t78, i32 0, i32 0
  %t80 = load i64, ptr %t79
  %t81 = call i64 @kern_string_concat(i64 %t76, i64 %t80)
  %t82 = call i64 @kern_string_literal(ptr @.string.969, i64 1)
  %t83 = call i64 @kern_string_concat(i64 %t81, i64 %t82)
  %t84 = load i64, ptr %slot5
  %t85 = call i64 @kern_string_literal(ptr @.string.970, i64 2)
  %t86 = call i64 @kern_string_join(i64 %t84, i64 %t85)
  %t87 = call i64 @kern_string_concat(i64 %t83, i64 %t86)
  %t88 = call i64 @kern_string_literal(ptr @.string.971, i64 1)
  %t89 = call i64 @kern_string_concat(i64 %t87, i64 %t88)
  %t90 = call i64 @"k.Generator.emit"(i64 %t66, i64 %t89)
  store i64 %t90, ptr %slot91
  %t92 = load i64, ptr %slot91
  %t93 = load i64, ptr %slot2
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t94, i32 0, i32 2
  %t96 = load i64, ptr %t95
  %t97 = call i64 @kern_allocate(i64 16)
  %t98 = inttoptr i64 %t97 to ptr
  %t99 = getelementptr { i64, i64 }, ptr %t98, i32 0, i32 0
  store i64 %t92, ptr %t99
  %t100 = getelementptr { i64, i64 }, ptr %t98, i32 0, i32 1
  store i64 %t96, ptr %t100
  ret i64 %t97
}

define internal i64 @"k.Generator.call_external"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot15 = alloca i64
  %slot33 = alloca i64
  %slot34 = alloca i64
  %slot44 = alloca i64
  %slot74 = alloca i64
  %slot75 = alloca i64
  %slot85 = alloca i64
  %slot103 = alloca i64
  %slot104 = alloca i64
  %slot114 = alloca i64
  %slot173 = alloca i64
  %slot200 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 0, ptr %slot4
  %t6 = load i64, ptr %slot3
  store i64 0, ptr %slot5
  %t7 = call i64 @kern_list_length(i64 %t6)
  br label %for.8
for.8:
  %t12 = load i64, ptr %slot5
  %t13 = icmp slt i64 %t12, %t7
  br i1 %t13, label %body.9, label %done.11
body.9:
  %t14 = call i64 @kern_list_get(i64 %t6, i64 %t12)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot1
  %t17 = load i64, ptr %slot15
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @"k.Generator.is_tracked"(i64 %t16, i64 %t20)
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %then.23, label %else.24
then.23:
  store i64 1, ptr %slot4
  br label %end.25
else.24:
  br label %end.25
end.25:
  br label %step.10
step.10:
  %t26 = load i64, ptr %slot5
  %t27 = add i64 %t26, 1
  store i64 %t27, ptr %slot5
  br label %for.8
done.11:
  %t28 = load i64, ptr %slot4
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %then.30, label %else.31
then.30:
  store i64 0, ptr %slot33
  %t35 = load i64, ptr @"constant.differentiable_externals"
  store i64 0, ptr %slot34
  %t36 = call i64 @kern_list_length(i64 %t35)
  br label %for.37
for.37:
  %t41 = load i64, ptr %slot34
  %t42 = icmp slt i64 %t41, %t36
  br i1 %t42, label %body.38, label %done.40
body.38:
  %t43 = call i64 @kern_list_get(i64 %t35, i64 %t41)
  store i64 %t43, ptr %slot44
  %t45 = load i64, ptr %slot44
  %t46 = load i64, ptr %slot2
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t47, i32 0, i32 0
  %t49 = load i64, ptr %t48
  %t50 = call i64 @kern_string_compare(i64 %t45, i64 %t49)
  %t51 = icmp eq i64 %t50, 0
  %t52 = zext i1 %t51 to i64
  %t53 = icmp ne i64 %t52, 0
  br i1 %t53, label %then.54, label %else.55
then.54:
  store i64 1, ptr %slot33
  br label %end.56
else.55:
  br label %end.56
end.56:
  br label %step.39
step.39:
  %t57 = load i64, ptr %slot34
  %t58 = add i64 %t57, 1
  store i64 %t58, ptr %slot34
  br label %for.37
done.40:
  %t59 = load i64, ptr %slot33
  %t60 = xor i64 %t59, 1
  %t61 = icmp ne i64 %t60, 0
  br i1 %t61, label %then.62, label %else.63
then.62:
  %t65 = load i64, ptr %slot1
  %t66 = load i64, ptr %slot2
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t67, i32 0, i32 0
  %t69 = load i64, ptr %t68
  %t70 = call i64 @kern_string_literal(ptr @.string.972, i64 18)
  %t71 = call i64 @kern_string_concat(i64 %t69, i64 %t70)
  %t72 = call i64 @"k.Generator.fail"(i64 %t65, i64 %t71)
  br label %end.64
else.63:
  br label %end.64
end.64:
  %t73 = call i64 @kern_list_new()
  store i64 %t73, ptr %slot74
  %t76 = load i64, ptr %slot3
  store i64 0, ptr %slot75
  %t77 = call i64 @kern_list_length(i64 %t76)
  br label %for.78
for.78:
  %t82 = load i64, ptr %slot75
  %t83 = icmp slt i64 %t82, %t77
  br i1 %t83, label %body.79, label %done.81
body.79:
  %t84 = call i64 @kern_list_get(i64 %t76, i64 %t82)
  store i64 %t84, ptr %slot85
  %t86 = load i64, ptr %slot74
  %t87 = load i64, ptr %slot1
  %t88 = load i64, ptr %slot85
  %t89 = call i64 @kern_string_literal(ptr @.string.973, i64 4)
  %t90 = call i64 @"k.Generator.coerce"(i64 %t87, i64 %t88, i64 %t89)
  call void @kern_list_append(i64 %t86, i64 %t90)
  br label %step.80
step.80:
  %t91 = load i64, ptr %slot75
  %t92 = add i64 %t91, 1
  store i64 %t92, ptr %slot75
  br label %for.78
done.81:
  %t93 = load i64, ptr %slot1
  %t94 = call i64 @kern_string_literal(ptr @.string.974, i64 5)
  %t95 = load i64, ptr %slot2
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t96, i32 0, i32 0
  %t98 = load i64, ptr %t97
  %t99 = call i64 @kern_string_concat(i64 %t94, i64 %t98)
  %t100 = load i64, ptr %slot74
  %t101 = call i64 @"k.Generator.call_library"(i64 %t93, i64 %t99, i64 %t100)
  ret i64 %t101
else.31:
  br label %end.32
end.32:
  %t102 = call i64 @kern_list_new()
  store i64 %t102, ptr %slot103
  %t105 = load i64, ptr %slot3
  store i64 0, ptr %slot104
  %t106 = call i64 @kern_list_length(i64 %t105)
  br label %for.107
for.107:
  %t111 = load i64, ptr %slot104
  %t112 = icmp slt i64 %t111, %t106
  br i1 %t112, label %body.108, label %done.110
body.108:
  %t113 = call i64 @kern_list_get(i64 %t105, i64 %t111)
  store i64 %t113, ptr %slot114
  %t115 = load i64, ptr %slot114
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = getelementptr { i64, i64 }, ptr %t116, i32 0, i32 1
  %t118 = load i64, ptr %t117
  %t119 = call i64 @kern_string_literal(ptr @.string.975, i64 5)
  %t120 = call i64 @kern_string_compare(i64 %t118, i64 %t119)
  %t121 = icmp eq i64 %t120, 0
  %t122 = zext i1 %t121 to i64
  %t123 = icmp ne i64 %t122, 0
  br i1 %t123, label %then.124, label %else.125
then.124:
  %t127 = load i64, ptr %slot103
  %t128 = load i64, ptr %slot1
  %t129 = call i64 @"k.Generator.float_type"(i64 %t128)
  %t130 = call i64 @kern_string_literal(ptr @.string.976, i64 1)
  %t131 = call i64 @kern_string_concat(i64 %t129, i64 %t130)
  %t132 = load i64, ptr %slot1
  %t133 = load i64, ptr %slot114
  %t134 = inttoptr i64 %t133 to ptr
  %t135 = getelementptr { i64, i64 }, ptr %t134, i32 0, i32 0
  %t136 = load i64, ptr %t135
  %t137 = call i64 @"k.Generator.to_double"(i64 %t132, i64 %t136)
  %t138 = call i64 @kern_string_concat(i64 %t131, i64 %t137)
  call void @kern_list_append(i64 %t127, i64 %t138)
  br label %end.126
else.125:
  %t139 = load i64, ptr %slot103
  %t140 = call i64 @kern_string_literal(ptr @.string.977, i64 4)
  %t141 = load i64, ptr %slot114
  %t142 = inttoptr i64 %t141 to ptr
  %t143 = getelementptr { i64, i64 }, ptr %t142, i32 0, i32 0
  %t144 = load i64, ptr %t143
  %t145 = call i64 @kern_string_concat(i64 %t140, i64 %t144)
  call void @kern_list_append(i64 %t139, i64 %t145)
  br label %end.126
end.126:
  br label %step.109
step.109:
  %t146 = load i64, ptr %slot104
  %t147 = add i64 %t146, 1
  store i64 %t147, ptr %slot104
  br label %for.107
done.110:
  %t148 = call i64 @kern_string_literal(ptr @.string.978, i64 5)
  %t149 = load i64, ptr %slot1
  %t150 = load i64, ptr %slot2
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t151, i32 0, i32 2
  %t153 = load i64, ptr %t152
  %t154 = call i64 @"k.Generator.external_type"(i64 %t149, i64 %t153)
  %t155 = call i64 @kern_string_concat(i64 %t148, i64 %t154)
  %t156 = call i64 @kern_string_literal(ptr @.string.979, i64 1)
  %t157 = call i64 @kern_string_concat(i64 %t155, i64 %t156)
  %t158 = call i64 @kern_string_literal(ptr @.string.980, i64 1)
  %t159 = call i64 @kern_string_concat(i64 %t157, i64 %t158)
  %t160 = load i64, ptr %slot2
  %t161 = inttoptr i64 %t160 to ptr
  %t162 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t161, i32 0, i32 0
  %t163 = load i64, ptr %t162
  %t164 = call i64 @kern_string_concat(i64 %t159, i64 %t163)
  %t165 = call i64 @kern_string_literal(ptr @.string.981, i64 1)
  %t166 = call i64 @kern_string_concat(i64 %t164, i64 %t165)
  %t167 = load i64, ptr %slot103
  %t168 = call i64 @kern_string_literal(ptr @.string.982, i64 2)
  %t169 = call i64 @kern_string_join(i64 %t167, i64 %t168)
  %t170 = call i64 @kern_string_concat(i64 %t166, i64 %t169)
  %t171 = call i64 @kern_string_literal(ptr @.string.983, i64 1)
  %t172 = call i64 @kern_string_concat(i64 %t170, i64 %t171)
  store i64 %t172, ptr %slot173
  %t174 = load i64, ptr %slot2
  %t175 = inttoptr i64 %t174 to ptr
  %t176 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t175, i32 0, i32 2
  %t177 = load i64, ptr %t176
  %t178 = call i64 @kern_string_literal(ptr @.string.984, i64 4)
  %t179 = call i64 @kern_string_compare(i64 %t177, i64 %t178)
  %t180 = icmp eq i64 %t179, 0
  %t181 = zext i1 %t180 to i64
  %t182 = icmp ne i64 %t181, 0
  br i1 %t182, label %then.183, label %else.184
then.183:
  %t186 = load i64, ptr %slot1
  %t187 = call i64 @kern_string_literal(ptr @.string.985, i64 2)
  %t188 = load i64, ptr %slot173
  %t189 = call i64 @kern_string_concat(i64 %t187, i64 %t188)
  %t190 = call i64 @"k.Generator.out"(i64 %t186, i64 %t189)
  %t191 = call i64 @kern_string_literal(ptr @.string.986, i64 1)
  %t192 = call i64 @kern_string_literal(ptr @.string.987, i64 4)
  %t193 = call i64 @kern_allocate(i64 16)
  %t194 = inttoptr i64 %t193 to ptr
  %t195 = getelementptr { i64, i64 }, ptr %t194, i32 0, i32 0
  store i64 %t191, ptr %t195
  %t196 = getelementptr { i64, i64 }, ptr %t194, i32 0, i32 1
  store i64 %t192, ptr %t196
  ret i64 %t193
else.184:
  br label %end.185
end.185:
  %t197 = load i64, ptr %slot1
  %t198 = load i64, ptr %slot173
  %t199 = call i64 @"k.Generator.emit"(i64 %t197, i64 %t198)
  store i64 %t199, ptr %slot200
  %t201 = load i64, ptr %slot2
  %t202 = inttoptr i64 %t201 to ptr
  %t203 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t202, i32 0, i32 2
  %t204 = load i64, ptr %t203
  %t205 = call i64 @kern_string_literal(ptr @.string.988, i64 5)
  %t206 = call i64 @kern_string_compare(i64 %t204, i64 %t205)
  %t207 = icmp eq i64 %t206, 0
  %t208 = zext i1 %t207 to i64
  %t209 = icmp ne i64 %t208, 0
  br i1 %t209, label %then.210, label %else.211
then.210:
  %t213 = load i64, ptr %slot1
  %t214 = load i64, ptr %slot200
  %t215 = call i64 @"k.Generator.from_double"(i64 %t213, i64 %t214)
  %t216 = call i64 @kern_string_literal(ptr @.string.989, i64 5)
  %t217 = call i64 @kern_allocate(i64 16)
  %t218 = inttoptr i64 %t217 to ptr
  %t219 = getelementptr { i64, i64 }, ptr %t218, i32 0, i32 0
  store i64 %t215, ptr %t219
  %t220 = getelementptr { i64, i64 }, ptr %t218, i32 0, i32 1
  store i64 %t216, ptr %t220
  ret i64 %t217
else.211:
  br label %end.212
end.212:
  %t221 = load i64, ptr %slot200
  %t222 = load i64, ptr %slot2
  %t223 = inttoptr i64 %t222 to ptr
  %t224 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t223, i32 0, i32 2
  %t225 = load i64, ptr %t224
  %t226 = call i64 @kern_allocate(i64 16)
  %t227 = inttoptr i64 %t226 to ptr
  %t228 = getelementptr { i64, i64 }, ptr %t227, i32 0, i32 0
  store i64 %t221, ptr %t228
  %t229 = getelementptr { i64, i64 }, ptr %t227, i32 0, i32 1
  store i64 %t225, ptr %t229
  ret i64 %t226
}

define internal i64 @"k.Generator.construct_struct"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot17 = alloca i64
  %slot19 = alloca i64
  %slot20 = alloca i64
  %slot30 = alloca i64
  %slot55 = alloca i64
  %slot57 = alloca i64
  %slot58 = alloca i64
  %slot67 = alloca i64
  %slot92 = alloca i64
  %slot94 = alloca i64
  %slot95 = alloca i64
  %slot104 = alloca i64
  %slot147 = alloca i64
  %slot148 = alloca i64
  %slot158 = alloca i64
  %slot172 = alloca i64
  %slot176 = alloca i64
  %slot180 = alloca i64
  %slot181 = alloca i64
  %slot190 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot1
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t6, i32 0, i32 1
  %t8 = load i64, ptr %t7
  %t9 = load i64, ptr %slot2
  %t10 = call i64 @kern_map_get(i64 %t8, i64 %t9)
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr { i64, i64 }, ptr %t11, i32 0, i32 0
  %t13 = load i64, ptr %t12
  %t14 = load i64, ptr %slot3
  %t15 = load i64, ptr %slot2
  %t16 = call i64 @"k.Generator.arrange"(i64 %t4, i64 %t13, i64 %t14, i64 %t15)
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot2
  store i64 %t18, ptr %slot19
  %t21 = load i64, ptr %slot17
  store i64 0, ptr %slot20
  %t22 = call i64 @kern_list_length(i64 %t21)
  br label %for.23
for.23:
  %t27 = load i64, ptr %slot20
  %t28 = icmp slt i64 %t27, %t22
  br i1 %t28, label %body.24, label %done.26
body.24:
  %t29 = call i64 @kern_list_get(i64 %t21, i64 %t27)
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot1
  %t32 = load i64, ptr %slot30
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64 }, ptr %t33, i32 0, i32 1
  %t35 = load i64, ptr %t34
  %t36 = call i64 @"k.Generator.is_tracked"(i64 %t31, i64 %t35)
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %then.38, label %else.39
then.38:
  %t41 = load i64, ptr %slot1
  %t42 = load i64, ptr %slot2
  %t43 = call i64 @"k.Generator.tracked_type"(i64 %t41, i64 %t42)
  store i64 %t43, ptr %slot19
  br label %end.40
else.39:
  br label %end.40
end.40:
  br label %step.25
step.25:
  %t44 = load i64, ptr %slot20
  %t45 = add i64 %t44, 1
  store i64 %t45, ptr %slot20
  br label %for.23
done.26:
  %t46 = load i64, ptr %slot1
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t47, i32 0, i32 1
  %t49 = load i64, ptr %t48
  %t50 = load i64, ptr %slot19
  %t51 = call i64 @kern_map_get(i64 %t49, i64 %t50)
  %t52 = inttoptr i64 %t51 to ptr
  %t53 = getelementptr { i64, i64 }, ptr %t52, i32 0, i32 0
  %t54 = load i64, ptr %t53
  store i64 %t54, ptr %slot55
  %t56 = call i64 @kern_list_new()
  store i64 %t56, ptr %slot57
  %t59 = load i64, ptr %slot17
  %t60 = call i64 @kern_list_length(i64 %t59)
  store i64 0, ptr %slot58
  br label %for.61
for.61:
  %t65 = load i64, ptr %slot58
  %t66 = icmp slt i64 %t65, %t60
  br i1 %t66, label %body.62, label %done.64
body.62:
  store i64 %t65, ptr %slot67
  %t68 = load i64, ptr %slot57
  %t69 = load i64, ptr %slot1
  %t70 = load i64, ptr %slot17
  %t71 = load i64, ptr %slot67
  %t72 = call i64 @kern_list_get(i64 %t70, i64 %t71)
  %t73 = load i64, ptr %slot55
  %t74 = load i64, ptr %slot67
  %t75 = call i64 @kern_list_get(i64 %t73, i64 %t74)
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr { i64, i64, i64, i64 }, ptr %t76, i32 0, i32 1
  %t78 = load i64, ptr %t77
  %t79 = call i64 @"k.Generator.coerce"(i64 %t69, i64 %t72, i64 %t78)
  call void @kern_list_append(i64 %t68, i64 %t79)
  br label %step.63
step.63:
  %t80 = load i64, ptr %slot58
  %t81 = add i64 %t80, 1
  store i64 %t81, ptr %slot58
  br label %for.61
done.64:
  %t82 = load i64, ptr %slot1
  %t83 = load i64, ptr %slot19
  %t84 = call i64 @"k.Generator.is_value"(i64 %t82, i64 %t83)
  %t85 = icmp ne i64 %t84, 0
  br i1 %t85, label %then.86, label %else.87
then.86:
  %t89 = load i64, ptr %slot1
  %t90 = load i64, ptr %slot19
  %t91 = call i64 @"k.Generator.llvm_type"(i64 %t89, i64 %t90)
  store i64 %t91, ptr %slot92
  %t93 = call i64 @kern_string_literal(ptr @.string.990, i64 6)
  store i64 %t93, ptr %slot94
  %t96 = load i64, ptr %slot57
  %t97 = call i64 @kern_list_length(i64 %t96)
  store i64 0, ptr %slot95
  br label %for.98
for.98:
  %t102 = load i64, ptr %slot95
  %t103 = icmp slt i64 %t102, %t97
  br i1 %t103, label %body.99, label %done.101
body.99:
  store i64 %t102, ptr %slot104
  %t105 = load i64, ptr %slot1
  %t106 = call i64 @kern_string_literal(ptr @.string.991, i64 12)
  %t107 = load i64, ptr %slot92
  %t108 = call i64 @kern_string_concat(i64 %t106, i64 %t107)
  %t109 = call i64 @kern_string_literal(ptr @.string.992, i64 1)
  %t110 = call i64 @kern_string_concat(i64 %t108, i64 %t109)
  %t111 = load i64, ptr %slot94
  %t112 = call i64 @kern_string_concat(i64 %t110, i64 %t111)
  %t113 = call i64 @kern_string_literal(ptr @.string.993, i64 2)
  %t114 = call i64 @kern_string_concat(i64 %t112, i64 %t113)
  %t115 = load i64, ptr %slot1
  %t116 = load i64, ptr %slot57
  %t117 = load i64, ptr %slot104
  %t118 = call i64 @kern_list_get(i64 %t116, i64 %t117)
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = getelementptr { i64, i64 }, ptr %t119, i32 0, i32 1
  %t121 = load i64, ptr %t120
  %t122 = call i64 @"k.Generator.llvm_type"(i64 %t115, i64 %t121)
  %t123 = call i64 @kern_string_concat(i64 %t114, i64 %t122)
  %t124 = call i64 @kern_string_literal(ptr @.string.994, i64 1)
  %t125 = call i64 @kern_string_concat(i64 %t123, i64 %t124)
  %t126 = load i64, ptr %slot57
  %t127 = load i64, ptr %slot104
  %t128 = call i64 @kern_list_get(i64 %t126, i64 %t127)
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = getelementptr { i64, i64 }, ptr %t129, i32 0, i32 0
  %t131 = load i64, ptr %t130
  %t132 = call i64 @kern_string_concat(i64 %t125, i64 %t131)
  %t133 = call i64 @kern_string_literal(ptr @.string.995, i64 2)
  %t134 = call i64 @kern_string_concat(i64 %t132, i64 %t133)
  %t135 = load i64, ptr %slot104
  %t136 = call i64 @kern_string_from_int(i64 %t135)
  %t137 = call i64 @kern_string_concat(i64 %t134, i64 %t136)
  %t138 = call i64 @"k.Generator.emit"(i64 %t105, i64 %t137)
  store i64 %t138, ptr %slot94
  br label %step.100
step.100:
  %t139 = load i64, ptr %slot95
  %t140 = add i64 %t139, 1
  store i64 %t140, ptr %slot95
  br label %for.98
done.101:
  %t141 = load i64, ptr %slot94
  %t142 = load i64, ptr %slot19
  %t143 = call i64 @kern_allocate(i64 16)
  %t144 = inttoptr i64 %t143 to ptr
  %t145 = getelementptr { i64, i64 }, ptr %t144, i32 0, i32 0
  store i64 %t141, ptr %t145
  %t146 = getelementptr { i64, i64 }, ptr %t144, i32 0, i32 1
  store i64 %t142, ptr %t146
  ret i64 %t143
else.87:
  br label %end.88
end.88:
  store i64 0, ptr %slot147
  %t149 = load i64, ptr %slot57
  store i64 0, ptr %slot148
  %t150 = call i64 @kern_list_length(i64 %t149)
  br label %for.151
for.151:
  %t155 = load i64, ptr %slot148
  %t156 = icmp slt i64 %t155, %t150
  br i1 %t156, label %body.152, label %done.154
body.152:
  %t157 = call i64 @kern_list_get(i64 %t149, i64 %t155)
  store i64 %t157, ptr %slot158
  %t159 = load i64, ptr %slot1
  %t160 = load i64, ptr %slot158
  %t161 = inttoptr i64 %t160 to ptr
  %t162 = getelementptr { i64, i64 }, ptr %t161, i32 0, i32 1
  %t163 = load i64, ptr %t162
  %t164 = call i64 @"k.Generator.leaves"(i64 %t159, i64 %t163)
  %t165 = load i64, ptr %slot147
  %t166 = add i64 %t165, %t164
  store i64 %t166, ptr %slot147
  br label %step.153
step.153:
  %t167 = load i64, ptr %slot148
  %t168 = add i64 %t167, 1
  store i64 %t168, ptr %slot148
  br label %for.151
done.154:
  %t169 = load i64, ptr %slot1
  %t170 = load i64, ptr %slot147
  %t171 = call i64 @"k.Generator.allocate_words"(i64 %t169, i64 %t170)
  store i64 %t171, ptr %slot172
  %t173 = load i64, ptr %slot1
  %t174 = load i64, ptr %slot172
  %t175 = call i64 @"k.Generator.pointer"(i64 %t173, i64 %t174)
  store i64 %t175, ptr %slot176
  %t177 = load i64, ptr %slot1
  %t178 = load i64, ptr %slot19
  %t179 = call i64 @"k.Generator.heap_layout"(i64 %t177, i64 %t178)
  store i64 %t179, ptr %slot180
  %t182 = load i64, ptr %slot57
  %t183 = call i64 @kern_list_length(i64 %t182)
  store i64 0, ptr %slot181
  br label %for.184
for.184:
  %t188 = load i64, ptr %slot181
  %t189 = icmp slt i64 %t188, %t183
  br i1 %t189, label %body.185, label %done.187
body.185:
  store i64 %t188, ptr %slot190
  %t191 = load i64, ptr %slot1
  %t192 = load i64, ptr %slot57
  %t193 = load i64, ptr %slot190
  %t194 = call i64 @kern_list_get(i64 %t192, i64 %t193)
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr { i64, i64 }, ptr %t195, i32 0, i32 1
  %t197 = load i64, ptr %t196
  %t198 = load i64, ptr %slot57
  %t199 = load i64, ptr %slot190
  %t200 = call i64 @kern_list_get(i64 %t198, i64 %t199)
  %t201 = inttoptr i64 %t200 to ptr
  %t202 = getelementptr { i64, i64 }, ptr %t201, i32 0, i32 0
  %t203 = load i64, ptr %t202
  %t204 = load i64, ptr %slot1
  %t205 = load i64, ptr %slot180
  %t206 = load i64, ptr %slot176
  %t207 = load i64, ptr %slot190
  %t208 = call i64 @"k.Generator.member_address"(i64 %t204, i64 %t205, i64 %t206, i64 %t207)
  %t209 = call i64 @"k.Generator.store"(i64 %t191, i64 %t197, i64 %t203, i64 %t208)
  br label %step.186
step.186:
  %t210 = load i64, ptr %slot181
  %t211 = add i64 %t210, 1
  store i64 %t211, ptr %slot181
  br label %for.184
done.187:
  %t212 = load i64, ptr %slot172
  %t213 = load i64, ptr %slot19
  %t214 = call i64 @kern_allocate(i64 16)
  %t215 = inttoptr i64 %t214 to ptr
  %t216 = getelementptr { i64, i64 }, ptr %t215, i32 0, i32 0
  store i64 %t212, ptr %t216
  %t217 = getelementptr { i64, i64 }, ptr %t215, i32 0, i32 1
  store i64 %t213, ptr %t217
  ret i64 %t214
}

define internal i64 @"k.Generator.single_argument"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot25 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @kern_list_length(i64 %t5)
  %t7 = icmp ne i64 %t6, 1
  %t8 = zext i1 %t7 to i64
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @kern_string_literal(ptr @.string.996, i64 17)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = call i64 @"k.Generator.fail"(i64 %t13, i64 %t16)
  br label %end.12
else.11:
  br label %end.12
end.12:
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot3
  %t20 = call i64 @kern_list_get(i64 %t19, i64 0)
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr { i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  %t24 = call i64 @"k.Generator.expression"(i64 %t18, i64 %t23)
  store i64 %t24, ptr %slot25
  %t26 = load i64, ptr %slot4
  %t27 = call i64 @kern_string_literal(ptr @.string.997, i64 1)
  %t28 = call i64 @kern_string_compare(i64 %t26, i64 %t27)
  %t29 = icmp ne i64 %t28, 0
  %t30 = zext i1 %t29 to i64
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %then.32, label %else.33
then.32:
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot4
  %t37 = load i64, ptr %slot25
  %t38 = inttoptr i64 %t37 to ptr
  %t39 = getelementptr { i64, i64 }, ptr %t38, i32 0, i32 1
  %t40 = load i64, ptr %t39
  %t41 = call i64 @"k.Generator.check"(i64 %t35, i64 %t36, i64 %t40)
  br label %end.34
else.33:
  br label %end.34
end.34:
  %t42 = load i64, ptr %slot25
  ret i64 %t42
}

define internal i64 @"k.Generator.bits_operation"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot5 = alloca i64
  %slot34 = alloca i64
  %slot44 = alloca i64
  %slot51 = alloca i64
  %slot59 = alloca i64
  %slot105 = alloca i64
  %slot110 = alloca i64
  %slot111 = alloca i64
  %slot112 = alloca i64
  %slot113 = alloca i64
  %slot163 = alloca i64
  %slot219 = alloca i64
  %slot233 = alloca i64
  %slot234 = alloca i64
  %slot244 = alloca i64
  %slot252 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = call i64 @kern_list_new()
  store i64 %t4, ptr %slot5
  %t6 = load i64, ptr %slot3
  %t7 = call i64 @kern_list_length(i64 %t6)
  %t8 = load i64, ptr %slot2
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64, i64, i64 }, ptr %t9, i32 0, i32 1
  %t11 = load i64, ptr %t10
  %t12 = icmp ne i64 %t7, %t11
  %t13 = zext i1 %t12 to i64
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %then.15, label %else.16
then.15:
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot2
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64, i64 }, ptr %t20, i32 0, i32 0
  %t22 = load i64, ptr %t21
  %t23 = call i64 @kern_string_literal(ptr @.string.998, i64 7)
  %t24 = call i64 @kern_string_concat(i64 %t22, i64 %t23)
  %t25 = load i64, ptr %slot2
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr { i64, i64, i64, i64 }, ptr %t26, i32 0, i32 1
  %t28 = load i64, ptr %t27
  %t29 = call i64 @kern_string_from_int(i64 %t28)
  %t30 = call i64 @kern_string_concat(i64 %t24, i64 %t29)
  %t31 = call i64 @kern_string_literal(ptr @.string.999, i64 10)
  %t32 = call i64 @kern_string_concat(i64 %t30, i64 %t31)
  %t33 = call i64 @"k.Generator.fail"(i64 %t18, i64 %t32)
  br label %end.17
else.16:
  br label %end.17
end.17:
  %t35 = load i64, ptr %slot3
  store i64 0, ptr %slot34
  %t36 = call i64 @kern_list_length(i64 %t35)
  br label %for.37
for.37:
  %t41 = load i64, ptr %slot34
  %t42 = icmp slt i64 %t41, %t36
  br i1 %t42, label %body.38, label %done.40
body.38:
  %t43 = call i64 @kern_list_get(i64 %t35, i64 %t41)
  store i64 %t43, ptr %slot44
  %t45 = load i64, ptr %slot1
  %t46 = load i64, ptr %slot44
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr { i64, i64 }, ptr %t47, i32 0, i32 1
  %t49 = load i64, ptr %t48
  %t50 = call i64 @"k.Generator.expression"(i64 %t45, i64 %t49)
  store i64 %t50, ptr %slot51
  %t52 = load i64, ptr %slot1
  %t53 = call i64 @kern_string_literal(ptr @.string.1000, i64 3)
  %t54 = load i64, ptr %slot51
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr { i64, i64 }, ptr %t55, i32 0, i32 1
  %t57 = load i64, ptr %t56
  %t58 = call i64 @"k.Generator.check"(i64 %t52, i64 %t53, i64 %t57)
  %t60 = load i64, ptr %slot2
  %t61 = inttoptr i64 %t60 to ptr
  %t62 = getelementptr { i64, i64, i64, i64 }, ptr %t61, i32 0, i32 2
  %t63 = load i64, ptr %t62
  %t64 = call i64 @kern_string_literal(ptr @.string.1001, i64 6)
  %t65 = call i64 @kern_string_compare(i64 %t63, i64 %t64)
  %t66 = icmp eq i64 %t65, 0
  %t67 = zext i1 %t66 to i64
  store i64 %t67, ptr %slot59
  %t68 = icmp ne i64 %t67, 0
  br i1 %t68, label %logic.70, label %right.69
right.69:
  %t71 = load i64, ptr %slot2
  %t72 = inttoptr i64 %t71 to ptr
  %t73 = getelementptr { i64, i64, i64, i64 }, ptr %t72, i32 0, i32 2
  %t74 = load i64, ptr %t73
  %t75 = call i64 @kern_string_literal(ptr @.string.1002, i64 6)
  %t76 = call i64 @kern_string_compare(i64 %t74, i64 %t75)
  %t77 = icmp eq i64 %t76, 0
  %t78 = zext i1 %t77 to i64
  store i64 %t78, ptr %slot59
  br label %logic.70
logic.70:
  %t79 = load i64, ptr %slot59
  %t80 = icmp ne i64 %t79, 0
  br i1 %t80, label %then.81, label %else.82
then.81:
  %t84 = load i64, ptr %slot5
  %t85 = load i64, ptr %slot1
  %t86 = call i64 @kern_string_literal(ptr @.string.1003, i64 10)
  %t87 = load i64, ptr %slot51
  %t88 = inttoptr i64 %t87 to ptr
  %t89 = getelementptr { i64, i64 }, ptr %t88, i32 0, i32 0
  %t90 = load i64, ptr %t89
  %t91 = call i64 @kern_string_concat(i64 %t86, i64 %t90)
  %t92 = call i64 @kern_string_literal(ptr @.string.1004, i64 7)
  %t93 = call i64 @kern_string_concat(i64 %t91, i64 %t92)
  %t94 = call i64 @"k.Generator.emit"(i64 %t85, i64 %t93)
  call void @kern_list_append(i64 %t84, i64 %t94)
  br label %end.83
else.82:
  %t95 = load i64, ptr %slot5
  %t96 = load i64, ptr %slot1
  %t97 = load i64, ptr %slot51
  %t98 = inttoptr i64 %t97 to ptr
  %t99 = getelementptr { i64, i64 }, ptr %t98, i32 0, i32 0
  %t100 = load i64, ptr %t99
  %t101 = call i64 @"k.Generator.single"(i64 %t96, i64 %t100)
  call void @kern_list_append(i64 %t95, i64 %t101)
  br label %end.83
end.83:
  br label %step.39
step.39:
  %t102 = load i64, ptr %slot34
  %t103 = add i64 %t102, 1
  store i64 %t103, ptr %slot34
  br label %for.37
done.40:
  %t104 = call i64 @kern_string_literal(ptr @.string.1005, i64 0)
  store i64 %t104, ptr %slot105
  %t106 = load i64, ptr %slot2
  %t107 = inttoptr i64 %t106 to ptr
  %t108 = getelementptr { i64, i64, i64, i64 }, ptr %t107, i32 0, i32 2
  %t109 = load i64, ptr %t108
  store i64 %t109, ptr %slot110
  %t114 = load i64, ptr %slot110
  %t115 = call i64 @kern_string_literal(ptr @.string.1006, i64 4)
  %t116 = call i64 @kern_string_compare(i64 %t114, i64 %t115)
  %t117 = icmp eq i64 %t116, 0
  %t118 = zext i1 %t117 to i64
  store i64 %t118, ptr %slot113
  %t119 = icmp ne i64 %t118, 0
  br i1 %t119, label %logic.121, label %right.120
right.120:
  %t122 = load i64, ptr %slot110
  %t123 = call i64 @kern_string_literal(ptr @.string.1007, i64 4)
  %t124 = call i64 @kern_string_compare(i64 %t122, i64 %t123)
  %t125 = icmp eq i64 %t124, 0
  %t126 = zext i1 %t125 to i64
  store i64 %t126, ptr %slot113
  br label %logic.121
logic.121:
  %t127 = load i64, ptr %slot113
  store i64 %t127, ptr %slot112
  %t128 = icmp ne i64 %t127, 0
  br i1 %t128, label %logic.130, label %right.129
right.129:
  %t131 = load i64, ptr %slot110
  %t132 = call i64 @kern_string_literal(ptr @.string.1008, i64 4)
  %t133 = call i64 @kern_string_compare(i64 %t131, i64 %t132)
  %t134 = icmp eq i64 %t133, 0
  %t135 = zext i1 %t134 to i64
  store i64 %t135, ptr %slot112
  br label %logic.130
logic.130:
  %t136 = load i64, ptr %slot112
  store i64 %t136, ptr %slot111
  %t137 = icmp ne i64 %t136, 0
  br i1 %t137, label %logic.139, label %right.138
right.138:
  %t140 = load i64, ptr %slot110
  %t141 = call i64 @kern_string_literal(ptr @.string.1009, i64 4)
  %t142 = call i64 @kern_string_compare(i64 %t140, i64 %t141)
  %t143 = icmp eq i64 %t142, 0
  %t144 = zext i1 %t143 to i64
  store i64 %t144, ptr %slot111
  br label %logic.139
logic.139:
  %t145 = load i64, ptr %slot111
  %t146 = icmp ne i64 %t145, 0
  br i1 %t146, label %then.147, label %else.148
then.147:
  %t150 = load i64, ptr %slot1
  %t151 = load i64, ptr %slot110
  %t152 = call i64 @kern_string_literal(ptr @.string.1010, i64 7)
  %t153 = call i64 @kern_string_concat(i64 %t151, i64 %t152)
  %t154 = load i64, ptr %slot5
  %t155 = call i64 @kern_list_get(i64 %t154, i64 0)
  %t156 = call i64 @kern_string_concat(i64 %t153, i64 %t155)
  %t157 = call i64 @kern_string_literal(ptr @.string.1011, i64 2)
  %t158 = call i64 @kern_string_concat(i64 %t156, i64 %t157)
  %t159 = load i64, ptr %slot5
  %t160 = call i64 @kern_list_get(i64 %t159, i64 1)
  %t161 = call i64 @kern_string_concat(i64 %t158, i64 %t160)
  %t162 = call i64 @"k.Generator.emit"(i64 %t150, i64 %t161)
  store i64 %t162, ptr %slot105
  br label %end.149
else.148:
  %t164 = load i64, ptr %slot110
  %t165 = call i64 @kern_string_literal(ptr @.string.1012, i64 6)
  %t166 = call i64 @kern_string_compare(i64 %t164, i64 %t165)
  %t167 = icmp eq i64 %t166, 0
  %t168 = zext i1 %t167 to i64
  store i64 %t168, ptr %slot163
  %t169 = icmp ne i64 %t168, 0
  br i1 %t169, label %logic.171, label %right.170
right.170:
  %t172 = load i64, ptr %slot110
  %t173 = call i64 @kern_string_literal(ptr @.string.1013, i64 6)
  %t174 = call i64 @kern_string_compare(i64 %t172, i64 %t173)
  %t175 = icmp eq i64 %t174, 0
  %t176 = zext i1 %t175 to i64
  store i64 %t176, ptr %slot163
  br label %logic.171
logic.171:
  %t177 = load i64, ptr %slot163
  %t178 = icmp ne i64 %t177, 0
  br i1 %t178, label %then.179, label %else.180
then.179:
  %t182 = load i64, ptr %slot1
  %t183 = load i64, ptr %slot110
  %t184 = call i64 @kern_string_literal(ptr @.string.1014, i64 5)
  %t185 = call i64 @kern_string_concat(i64 %t183, i64 %t184)
  %t186 = load i64, ptr %slot5
  %t187 = call i64 @kern_list_get(i64 %t186, i64 0)
  %t188 = call i64 @kern_string_concat(i64 %t185, i64 %t187)
  %t189 = call i64 @kern_string_literal(ptr @.string.1015, i64 9)
  %t190 = call i64 @kern_string_concat(i64 %t188, i64 %t189)
  %t191 = call i64 @"k.Generator.emit"(i64 %t182, i64 %t190)
  store i64 %t191, ptr %slot105
  br label %end.181
else.180:
  %t192 = load i64, ptr %slot2
  %t193 = inttoptr i64 %t192 to ptr
  %t194 = getelementptr { i64, i64, i64, i64 }, ptr %t193, i32 0, i32 3
  %t195 = load i64, ptr %t194
  %t196 = call i64 @kern_string_literal(ptr @.string.1016, i64 4)
  %t197 = call i64 @kern_string_compare(i64 %t195, i64 %t196)
  %t198 = icmp eq i64 %t197, 0
  %t199 = zext i1 %t198 to i64
  %t200 = icmp ne i64 %t199, 0
  br i1 %t200, label %then.201, label %else.202
then.201:
  %t204 = load i64, ptr %slot1
  %t205 = call i64 @kern_string_literal(ptr @.string.1017, i64 5)
  %t206 = load i64, ptr %slot110
  %t207 = call i64 @kern_string_concat(i64 %t205, i64 %t206)
  %t208 = call i64 @kern_string_literal(ptr @.string.1018, i64 7)
  %t209 = call i64 @kern_string_concat(i64 %t207, i64 %t208)
  %t210 = load i64, ptr %slot5
  %t211 = call i64 @kern_list_get(i64 %t210, i64 0)
  %t212 = call i64 @kern_string_concat(i64 %t209, i64 %t211)
  %t213 = call i64 @kern_string_literal(ptr @.string.1019, i64 2)
  %t214 = call i64 @kern_string_concat(i64 %t212, i64 %t213)
  %t215 = load i64, ptr %slot5
  %t216 = call i64 @kern_list_get(i64 %t215, i64 1)
  %t217 = call i64 @kern_string_concat(i64 %t214, i64 %t216)
  %t218 = call i64 @"k.Generator.emit"(i64 %t204, i64 %t217)
  store i64 %t218, ptr %slot219
  %t220 = load i64, ptr %slot1
  %t221 = call i64 @kern_string_literal(ptr @.string.1020, i64 8)
  %t222 = load i64, ptr %slot219
  %t223 = call i64 @kern_string_concat(i64 %t221, i64 %t222)
  %t224 = call i64 @kern_string_literal(ptr @.string.1021, i64 7)
  %t225 = call i64 @kern_string_concat(i64 %t223, i64 %t224)
  %t226 = call i64 @"k.Generator.emit"(i64 %t220, i64 %t225)
  %t227 = call i64 @kern_string_literal(ptr @.string.1022, i64 4)
  %t228 = call i64 @kern_allocate(i64 16)
  %t229 = inttoptr i64 %t228 to ptr
  %t230 = getelementptr { i64, i64 }, ptr %t229, i32 0, i32 0
  store i64 %t226, ptr %t230
  %t231 = getelementptr { i64, i64 }, ptr %t229, i32 0, i32 1
  store i64 %t227, ptr %t231
  ret i64 %t228
else.202:
  %t232 = call i64 @kern_list_new()
  store i64 %t232, ptr %slot233
  %t235 = load i64, ptr %slot5
  store i64 0, ptr %slot234
  %t236 = call i64 @kern_list_length(i64 %t235)
  br label %for.237
for.237:
  %t241 = load i64, ptr %slot234
  %t242 = icmp slt i64 %t241, %t236
  br i1 %t242, label %body.238, label %done.240
body.238:
  %t243 = call i64 @kern_list_get(i64 %t235, i64 %t241)
  store i64 %t243, ptr %slot244
  %t245 = load i64, ptr %slot233
  %t246 = call i64 @kern_string_literal(ptr @.string.1023, i64 6)
  %t247 = load i64, ptr %slot244
  %t248 = call i64 @kern_string_concat(i64 %t246, i64 %t247)
  call void @kern_list_append(i64 %t245, i64 %t248)
  br label %step.239
step.239:
  %t249 = load i64, ptr %slot234
  %t250 = add i64 %t249, 1
  store i64 %t250, ptr %slot234
  br label %for.237
done.240:
  %t251 = call i64 @kern_string_literal(ptr @.string.1024, i64 5)
  store i64 %t251, ptr %slot252
  %t253 = load i64, ptr %slot2
  %t254 = inttoptr i64 %t253 to ptr
  %t255 = getelementptr { i64, i64, i64, i64 }, ptr %t254, i32 0, i32 3
  %t256 = load i64, ptr %t255
  %t257 = call i64 @kern_string_literal(ptr @.string.1025, i64 3)
  %t258 = call i64 @kern_string_compare(i64 %t256, i64 %t257)
  %t259 = icmp eq i64 %t258, 0
  %t260 = zext i1 %t259 to i64
  %t261 = icmp ne i64 %t260, 0
  br i1 %t261, label %then.262, label %else.263
then.262:
  %t265 = call i64 @kern_string_literal(ptr @.string.1026, i64 3)
  store i64 %t265, ptr %slot252
  br label %end.264
else.263:
  br label %end.264
end.264:
  %t266 = load i64, ptr %slot1
  %t267 = call i64 @kern_string_literal(ptr @.string.1027, i64 5)
  %t268 = load i64, ptr %slot252
  %t269 = call i64 @kern_string_concat(i64 %t267, i64 %t268)
  %t270 = call i64 @kern_string_literal(ptr @.string.1028, i64 1)
  %t271 = call i64 @kern_string_concat(i64 %t269, i64 %t270)
  %t272 = load i64, ptr %slot110
  %t273 = call i64 @kern_string_concat(i64 %t271, i64 %t272)
  %t274 = call i64 @kern_string_literal(ptr @.string.1029, i64 1)
  %t275 = call i64 @kern_string_concat(i64 %t273, i64 %t274)
  %t276 = load i64, ptr %slot233
  %t277 = call i64 @kern_string_literal(ptr @.string.1030, i64 2)
  %t278 = call i64 @kern_string_join(i64 %t276, i64 %t277)
  %t279 = call i64 @kern_string_concat(i64 %t275, i64 %t278)
  %t280 = call i64 @kern_string_literal(ptr @.string.1031, i64 1)
  %t281 = call i64 @kern_string_concat(i64 %t279, i64 %t280)
  %t282 = call i64 @"k.Generator.emit"(i64 %t266, i64 %t281)
  store i64 %t282, ptr %slot105
  %t283 = load i64, ptr %slot2
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = getelementptr { i64, i64, i64, i64 }, ptr %t284, i32 0, i32 3
  %t286 = load i64, ptr %t285
  %t287 = call i64 @kern_string_literal(ptr @.string.1032, i64 3)
  %t288 = call i64 @kern_string_compare(i64 %t286, i64 %t287)
  %t289 = icmp eq i64 %t288, 0
  %t290 = zext i1 %t289 to i64
  %t291 = icmp ne i64 %t290, 0
  br i1 %t291, label %then.292, label %else.293
then.292:
  %t295 = load i64, ptr %slot1
  %t296 = call i64 @kern_string_literal(ptr @.string.1033, i64 9)
  %t297 = load i64, ptr %slot105
  %t298 = call i64 @kern_string_concat(i64 %t296, i64 %t297)
  %t299 = call i64 @kern_string_literal(ptr @.string.1034, i64 7)
  %t300 = call i64 @kern_string_concat(i64 %t298, i64 %t299)
  %t301 = call i64 @"k.Generator.emit"(i64 %t295, i64 %t300)
  %t302 = call i64 @kern_string_literal(ptr @.string.1035, i64 3)
  %t303 = call i64 @kern_allocate(i64 16)
  %t304 = inttoptr i64 %t303 to ptr
  %t305 = getelementptr { i64, i64 }, ptr %t304, i32 0, i32 0
  store i64 %t301, ptr %t305
  %t306 = getelementptr { i64, i64 }, ptr %t304, i32 0, i32 1
  store i64 %t302, ptr %t306
  ret i64 %t303
else.293:
  br label %end.294
end.294:
  br label %end.203
end.203:
  br label %end.181
end.181:
  br label %end.149
end.149:
  %t307 = load i64, ptr %slot1
  %t308 = load i64, ptr %slot105
  %t309 = call i64 @"k.Generator.single_bits"(i64 %t307, i64 %t308)
  %t310 = call i64 @kern_string_literal(ptr @.string.1036, i64 3)
  %t311 = call i64 @kern_allocate(i64 16)
  %t312 = inttoptr i64 %t311 to ptr
  %t313 = getelementptr { i64, i64 }, ptr %t312, i32 0, i32 0
  store i64 %t309, ptr %t313
  %t314 = getelementptr { i64, i64 }, ptr %t312, i32 0, i32 1
  store i64 %t310, ptr %t314
  ret i64 %t311
}

define internal i64 @"k.Generator.integer_operands"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot16 = alloca i64
  %slot23 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = call i64 @kern_list_new()
  store i64 %t4, ptr %slot5
  %t7 = load i64, ptr %slot3
  store i64 0, ptr %slot6
  %t8 = call i64 @kern_list_length(i64 %t7)
  br label %for.9
for.9:
  %t13 = load i64, ptr %slot6
  %t14 = icmp slt i64 %t13, %t8
  br i1 %t14, label %body.10, label %done.12
body.10:
  %t15 = call i64 @kern_list_get(i64 %t7, i64 %t13)
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot1
  %t18 = load i64, ptr %slot16
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64 }, ptr %t19, i32 0, i32 1
  %t21 = load i64, ptr %t20
  %t22 = call i64 @"k.Generator.expression"(i64 %t17, i64 %t21)
  store i64 %t22, ptr %slot23
  %t24 = load i64, ptr %slot1
  %t25 = call i64 @kern_string_literal(ptr @.string.1037, i64 3)
  %t26 = load i64, ptr %slot23
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 1
  %t29 = load i64, ptr %t28
  %t30 = call i64 @"k.Generator.check"(i64 %t24, i64 %t25, i64 %t29)
  %t31 = load i64, ptr %slot5
  %t32 = load i64, ptr %slot23
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64 }, ptr %t33, i32 0, i32 0
  %t35 = load i64, ptr %t34
  call void @kern_list_append(i64 %t31, i64 %t35)
  br label %step.11
step.11:
  %t36 = load i64, ptr %slot6
  %t37 = add i64 %t36, 1
  store i64 %t37, ptr %slot6
  br label %for.9
done.12:
  %t38 = load i64, ptr %slot5
  %t39 = call i64 @kern_list_length(i64 %t38)
  %t40 = icmp ne i64 %t39, 2
  %t41 = zext i1 %t40 to i64
  %t42 = icmp ne i64 %t41, 0
  br i1 %t42, label %then.43, label %else.44
then.43:
  %t46 = load i64, ptr %slot1
  %t47 = load i64, ptr %slot2
  %t48 = call i64 @kern_string_literal(ptr @.string.1038, i64 18)
  %t49 = call i64 @kern_string_concat(i64 %t47, i64 %t48)
  %t50 = call i64 @"k.Generator.fail"(i64 %t46, i64 %t49)
  br label %end.45
else.44:
  br label %end.45
end.45:
  %t51 = load i64, ptr %slot5
  ret i64 %t51
}

define internal i64 @"k.Generator.call_named"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot20 = alloca i64
  %slot29 = alloca i64
  %slot82 = alloca i64
  %slot92 = alloca i64
  %slot133 = alloca i64
  %slot134 = alloca i64
  %slot143 = alloca i64
  %slot154 = alloca i64
  %slot191 = alloca i64
  %slot192 = alloca i64
  %slot193 = alloca i64
  %slot194 = alloca i64
  %slot244 = alloca i64
  %slot246 = alloca i64
  %slot319 = alloca i64
  %slot333 = alloca i64
  %slot358 = alloca i64
  %slot402 = alloca i64
  %slot411 = alloca i64
  %slot434 = alloca i64
  %slot485 = alloca i64
  %slot512 = alloca i64
  %slot514 = alloca i64
  %slot548 = alloca i64
  %slot573 = alloca i64
  %slot631 = alloca i64
  %slot668 = alloca i64
  %slot678 = alloca i64
  %slot755 = alloca i64
  %slot881 = alloca i64
  %slot925 = alloca i64
  %slot941 = alloca i64
  %slot949 = alloca i64
  %slot957 = alloca i64
  %slot960 = alloca i64
  %slot964 = alloca i64
  %slot997 = alloca i64
  %slot999 = alloca i64
  %slot1000 = alloca i64
  %slot1010 = alloca i64
  %slot1017 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 3
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_map_contains(i64 %t7, i64 %t8)
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot1
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t15, i32 0, i32 3
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot2
  %t19 = call i64 @kern_map_get(i64 %t17, i64 %t18)
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot1
  %t22 = load i64, ptr %slot20
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t23, i32 0, i32 1
  %t25 = load i64, ptr %t24
  %t26 = load i64, ptr %slot3
  %t27 = load i64, ptr %slot2
  %t28 = call i64 @"k.Generator.arrange"(i64 %t21, i64 %t25, i64 %t26, i64 %t27)
  store i64 %t28, ptr %slot29
  %t30 = load i64, ptr %slot20
  %t31 = inttoptr i64 %t30 to ptr
  %t32 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t31, i32 0, i32 3
  %t33 = load i64, ptr %t32
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %then.35, label %else.36
then.35:
  %t38 = load i64, ptr %slot1
  %t39 = load i64, ptr %slot20
  %t40 = load i64, ptr %slot29
  %t41 = call i64 @"k.Generator.call_external"(i64 %t38, i64 %t39, i64 %t40)
  ret i64 %t41
else.36:
  br label %end.37
end.37:
  %t42 = load i64, ptr %slot1
  %t43 = load i64, ptr %slot20
  %t44 = load i64, ptr %slot29
  %t45 = call i64 @"k.Generator.needs_instance"(i64 %t42, i64 %t43, i64 %t44)
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %then.47, label %else.48
then.47:
  %t50 = load i64, ptr %slot1
  %t51 = load i64, ptr %slot1
  %t52 = load i64, ptr %slot1
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t53, i32 0, i32 7
  %t55 = load i64, ptr %t54
  %t56 = load i64, ptr %slot2
  %t57 = call i64 @kern_map_get(i64 %t55, i64 %t56)
  %t58 = load i64, ptr %slot20
  %t59 = load i64, ptr %slot2
  %t60 = load i64, ptr %slot29
  %t61 = call i64 @"k.Generator.instance"(i64 %t51, i64 %t57, i64 %t58, i64 %t59, i64 %t60)
  %t62 = load i64, ptr %slot29
  %t63 = call i64 @"k.Generator.call_signature"(i64 %t50, i64 %t61, i64 %t62)
  ret i64 %t63
else.48:
  br label %end.49
end.49:
  %t64 = load i64, ptr %slot1
  %t65 = load i64, ptr %slot20
  %t66 = load i64, ptr %slot29
  %t67 = call i64 @"k.Generator.call_signature"(i64 %t64, i64 %t65, i64 %t66)
  ret i64 %t67
else.12:
  br label %end.13
end.13:
  %t68 = load i64, ptr %slot1
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t69, i32 0, i32 1
  %t71 = load i64, ptr %t70
  %t72 = load i64, ptr %slot2
  %t73 = call i64 @kern_map_contains(i64 %t71, i64 %t72)
  %t74 = icmp ne i64 %t73, 0
  br i1 %t74, label %then.75, label %else.76
then.75:
  %t78 = load i64, ptr %slot1
  %t79 = load i64, ptr %slot2
  %t80 = load i64, ptr %slot3
  %t81 = call i64 @"k.Generator.construct_struct"(i64 %t78, i64 %t79, i64 %t80)
  ret i64 %t81
else.76:
  br label %end.77
end.77:
  %t83 = load i64, ptr @"constant.builtins"
  store i64 0, ptr %slot82
  %t84 = call i64 @kern_list_length(i64 %t83)
  br label %for.85
for.85:
  %t89 = load i64, ptr %slot82
  %t90 = icmp slt i64 %t89, %t84
  br i1 %t90, label %body.86, label %done.88
body.86:
  %t91 = call i64 @kern_list_get(i64 %t83, i64 %t89)
  store i64 %t91, ptr %slot92
  %t93 = load i64, ptr %slot92
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr { i64, i64, i64, i64 }, ptr %t94, i32 0, i32 0
  %t96 = load i64, ptr %t95
  %t97 = load i64, ptr %slot2
  %t98 = call i64 @kern_string_compare(i64 %t96, i64 %t97)
  %t99 = icmp eq i64 %t98, 0
  %t100 = zext i1 %t99 to i64
  %t101 = icmp ne i64 %t100, 0
  br i1 %t101, label %then.102, label %else.103
then.102:
  %t105 = load i64, ptr %slot3
  %t106 = call i64 @kern_list_length(i64 %t105)
  %t107 = load i64, ptr %slot92
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = getelementptr { i64, i64, i64, i64 }, ptr %t108, i32 0, i32 1
  %t110 = load i64, ptr %t109
  %t111 = call i64 @kern_list_length(i64 %t110)
  %t112 = icmp ne i64 %t106, %t111
  %t113 = zext i1 %t112 to i64
  %t114 = icmp ne i64 %t113, 0
  br i1 %t114, label %then.115, label %else.116
then.115:
  %t118 = load i64, ptr %slot1
  %t119 = load i64, ptr %slot2
  %t120 = call i64 @kern_string_literal(ptr @.string.1039, i64 7)
  %t121 = call i64 @kern_string_concat(i64 %t119, i64 %t120)
  %t122 = load i64, ptr %slot92
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr { i64, i64, i64, i64 }, ptr %t123, i32 0, i32 1
  %t125 = load i64, ptr %t124
  %t126 = call i64 @kern_list_length(i64 %t125)
  %t127 = call i64 @kern_string_from_int(i64 %t126)
  %t128 = call i64 @kern_string_concat(i64 %t121, i64 %t127)
  %t129 = call i64 @kern_string_literal(ptr @.string.1040, i64 10)
  %t130 = call i64 @kern_string_concat(i64 %t128, i64 %t129)
  %t131 = call i64 @"k.Generator.fail"(i64 %t118, i64 %t130)
  br label %end.117
else.116:
  br label %end.117
end.117:
  %t132 = call i64 @kern_list_new()
  store i64 %t132, ptr %slot133
  %t135 = load i64, ptr %slot3
  %t136 = call i64 @kern_list_length(i64 %t135)
  store i64 0, ptr %slot134
  br label %for.137
for.137:
  %t141 = load i64, ptr %slot134
  %t142 = icmp slt i64 %t141, %t136
  br i1 %t142, label %body.138, label %done.140
body.138:
  store i64 %t141, ptr %slot143
  %t144 = load i64, ptr %slot1
  %t145 = load i64, ptr %slot1
  %t146 = load i64, ptr %slot3
  %t147 = load i64, ptr %slot143
  %t148 = call i64 @kern_list_get(i64 %t146, i64 %t147)
  %t149 = inttoptr i64 %t148 to ptr
  %t150 = getelementptr { i64, i64 }, ptr %t149, i32 0, i32 1
  %t151 = load i64, ptr %t150
  %t152 = call i64 @"k.Generator.expression"(i64 %t145, i64 %t151)
  %t153 = call i64 @"k.Generator.detach_value"(i64 %t144, i64 %t152)
  store i64 %t153, ptr %slot154
  %t155 = load i64, ptr %slot1
  %t156 = load i64, ptr %slot92
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr { i64, i64, i64, i64 }, ptr %t157, i32 0, i32 1
  %t159 = load i64, ptr %t158
  %t160 = load i64, ptr %slot143
  %t161 = call i64 @kern_list_get(i64 %t159, i64 %t160)
  %t162 = load i64, ptr %slot154
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = getelementptr { i64, i64 }, ptr %t163, i32 0, i32 1
  %t165 = load i64, ptr %t164
  %t166 = call i64 @"k.Generator.check"(i64 %t155, i64 %t161, i64 %t165)
  %t167 = load i64, ptr %slot133
  %t168 = load i64, ptr %slot154
  %t169 = inttoptr i64 %t168 to ptr
  %t170 = getelementptr { i64, i64 }, ptr %t169, i32 0, i32 0
  %t171 = load i64, ptr %t170
  call void @kern_list_append(i64 %t167, i64 %t171)
  br label %step.139
step.139:
  %t172 = load i64, ptr %slot134
  %t173 = add i64 %t172, 1
  store i64 %t173, ptr %slot134
  br label %for.137
done.140:
  %t174 = load i64, ptr %slot1
  %t175 = load i64, ptr %slot92
  %t176 = inttoptr i64 %t175 to ptr
  %t177 = getelementptr { i64, i64, i64, i64 }, ptr %t176, i32 0, i32 3
  %t178 = load i64, ptr %t177
  %t179 = load i64, ptr %slot133
  %t180 = call i64 @"k.Generator.call"(i64 %t174, i64 %t178, i64 %t179)
  %t181 = load i64, ptr %slot92
  %t182 = inttoptr i64 %t181 to ptr
  %t183 = getelementptr { i64, i64, i64, i64 }, ptr %t182, i32 0, i32 2
  %t184 = load i64, ptr %t183
  %t185 = call i64 @kern_allocate(i64 16)
  %t186 = inttoptr i64 %t185 to ptr
  %t187 = getelementptr { i64, i64 }, ptr %t186, i32 0, i32 0
  store i64 %t180, ptr %t187
  %t188 = getelementptr { i64, i64 }, ptr %t186, i32 0, i32 1
  store i64 %t184, ptr %t188
  ret i64 %t185
else.103:
  br label %end.104
end.104:
  br label %step.87
step.87:
  %t189 = load i64, ptr %slot82
  %t190 = add i64 %t189, 1
  store i64 %t190, ptr %slot82
  br label %for.85
done.88:
  %t195 = load i64, ptr %slot2
  %t196 = call i64 @kern_string_literal(ptr @.string.1041, i64 7)
  %t197 = call i64 @kern_string_compare(i64 %t195, i64 %t196)
  %t198 = icmp eq i64 %t197, 0
  %t199 = zext i1 %t198 to i64
  store i64 %t199, ptr %slot194
  %t200 = icmp ne i64 %t199, 0
  br i1 %t200, label %logic.202, label %right.201
right.201:
  %t203 = load i64, ptr %slot2
  %t204 = call i64 @kern_string_literal(ptr @.string.1042, i64 6)
  %t205 = call i64 @kern_string_compare(i64 %t203, i64 %t204)
  %t206 = icmp eq i64 %t205, 0
  %t207 = zext i1 %t206 to i64
  store i64 %t207, ptr %slot194
  br label %logic.202
logic.202:
  %t208 = load i64, ptr %slot194
  store i64 %t208, ptr %slot193
  %t209 = icmp ne i64 %t208, 0
  br i1 %t209, label %logic.211, label %right.210
right.210:
  %t212 = load i64, ptr %slot2
  %t213 = call i64 @kern_string_literal(ptr @.string.1043, i64 7)
  %t214 = call i64 @kern_string_compare(i64 %t212, i64 %t213)
  %t215 = icmp eq i64 %t214, 0
  %t216 = zext i1 %t215 to i64
  store i64 %t216, ptr %slot193
  br label %logic.211
logic.211:
  %t217 = load i64, ptr %slot193
  store i64 %t217, ptr %slot192
  %t218 = icmp ne i64 %t217, 0
  br i1 %t218, label %logic.220, label %right.219
right.219:
  %t221 = load i64, ptr %slot2
  %t222 = call i64 @kern_string_literal(ptr @.string.1044, i64 10)
  %t223 = call i64 @kern_string_compare(i64 %t221, i64 %t222)
  %t224 = icmp eq i64 %t223, 0
  %t225 = zext i1 %t224 to i64
  store i64 %t225, ptr %slot192
  br label %logic.220
logic.220:
  %t226 = load i64, ptr %slot192
  store i64 %t226, ptr %slot191
  %t227 = icmp ne i64 %t226, 0
  br i1 %t227, label %logic.229, label %right.228
right.228:
  %t230 = load i64, ptr %slot2
  %t231 = call i64 @kern_string_literal(ptr @.string.1045, i64 11)
  %t232 = call i64 @kern_string_compare(i64 %t230, i64 %t231)
  %t233 = icmp eq i64 %t232, 0
  %t234 = zext i1 %t233 to i64
  store i64 %t234, ptr %slot191
  br label %logic.229
logic.229:
  %t235 = load i64, ptr %slot191
  %t236 = icmp ne i64 %t235, 0
  br i1 %t236, label %then.237, label %else.238
then.237:
  %t240 = load i64, ptr %slot1
  %t241 = load i64, ptr %slot2
  %t242 = load i64, ptr %slot3
  %t243 = call i64 @"k.Generator.integer_operands"(i64 %t240, i64 %t241, i64 %t242)
  store i64 %t243, ptr %slot244
  %t245 = call i64 @kern_string_literal(ptr @.string.1046, i64 3)
  store i64 %t245, ptr %slot246
  %t247 = load i64, ptr %slot2
  %t248 = call i64 @kern_string_literal(ptr @.string.1047, i64 6)
  %t249 = call i64 @kern_string_compare(i64 %t247, i64 %t248)
  %t250 = icmp eq i64 %t249, 0
  %t251 = zext i1 %t250 to i64
  %t252 = icmp ne i64 %t251, 0
  br i1 %t252, label %then.253, label %else.254
then.253:
  %t256 = call i64 @kern_string_literal(ptr @.string.1048, i64 2)
  store i64 %t256, ptr %slot246
  br label %end.255
else.254:
  %t257 = load i64, ptr %slot2
  %t258 = call i64 @kern_string_literal(ptr @.string.1049, i64 7)
  %t259 = call i64 @kern_string_compare(i64 %t257, i64 %t258)
  %t260 = icmp eq i64 %t259, 0
  %t261 = zext i1 %t260 to i64
  %t262 = icmp ne i64 %t261, 0
  br i1 %t262, label %then.263, label %else.264
then.263:
  %t266 = call i64 @kern_string_literal(ptr @.string.1050, i64 3)
  store i64 %t266, ptr %slot246
  br label %end.265
else.264:
  %t267 = load i64, ptr %slot2
  %t268 = call i64 @kern_string_literal(ptr @.string.1051, i64 10)
  %t269 = call i64 @kern_string_compare(i64 %t267, i64 %t268)
  %t270 = icmp eq i64 %t269, 0
  %t271 = zext i1 %t270 to i64
  %t272 = icmp ne i64 %t271, 0
  br i1 %t272, label %then.273, label %else.274
then.273:
  %t276 = call i64 @kern_string_literal(ptr @.string.1052, i64 3)
  store i64 %t276, ptr %slot246
  br label %end.275
else.274:
  %t277 = load i64, ptr %slot2
  %t278 = call i64 @kern_string_literal(ptr @.string.1053, i64 11)
  %t279 = call i64 @kern_string_compare(i64 %t277, i64 %t278)
  %t280 = icmp eq i64 %t279, 0
  %t281 = zext i1 %t280 to i64
  %t282 = icmp ne i64 %t281, 0
  br i1 %t282, label %then.283, label %else.284
then.283:
  %t286 = call i64 @kern_string_literal(ptr @.string.1054, i64 4)
  store i64 %t286, ptr %slot246
  br label %end.285
else.284:
  br label %end.285
end.285:
  br label %end.275
end.275:
  br label %end.265
end.265:
  br label %end.255
end.255:
  %t287 = load i64, ptr %slot1
  %t288 = load i64, ptr %slot246
  %t289 = call i64 @kern_string_literal(ptr @.string.1055, i64 5)
  %t290 = call i64 @kern_string_concat(i64 %t288, i64 %t289)
  %t291 = load i64, ptr %slot244
  %t292 = call i64 @kern_list_get(i64 %t291, i64 0)
  %t293 = call i64 @kern_string_concat(i64 %t290, i64 %t292)
  %t294 = call i64 @kern_string_literal(ptr @.string.1056, i64 2)
  %t295 = call i64 @kern_string_concat(i64 %t293, i64 %t294)
  %t296 = load i64, ptr %slot244
  %t297 = call i64 @kern_list_get(i64 %t296, i64 1)
  %t298 = call i64 @kern_string_concat(i64 %t295, i64 %t297)
  %t299 = call i64 @"k.Generator.emit"(i64 %t287, i64 %t298)
  %t300 = call i64 @kern_string_literal(ptr @.string.1057, i64 3)
  %t301 = call i64 @kern_allocate(i64 16)
  %t302 = inttoptr i64 %t301 to ptr
  %t303 = getelementptr { i64, i64 }, ptr %t302, i32 0, i32 0
  store i64 %t299, ptr %t303
  %t304 = getelementptr { i64, i64 }, ptr %t302, i32 0, i32 1
  store i64 %t300, ptr %t304
  ret i64 %t301
else.238:
  br label %end.239
end.239:
  %t305 = load i64, ptr %slot2
  %t306 = call i64 @kern_string_literal(ptr @.string.1058, i64 5)
  %t307 = call i64 @kern_string_compare(i64 %t305, i64 %t306)
  %t308 = icmp eq i64 %t307, 0
  %t309 = zext i1 %t308 to i64
  %t310 = icmp ne i64 %t309, 0
  br i1 %t310, label %then.311, label %else.312
then.311:
  %t314 = load i64, ptr %slot1
  %t315 = load i64, ptr %slot2
  %t316 = load i64, ptr %slot3
  %t317 = call i64 @kern_string_literal(ptr @.string.1059, i64 3)
  %t318 = call i64 @"k.Generator.single_argument"(i64 %t314, i64 %t315, i64 %t316, i64 %t317)
  store i64 %t318, ptr %slot319
  %t320 = load i64, ptr %slot1
  %t321 = call i64 @kern_string_literal(ptr @.string.1060, i64 11)
  %t322 = load i64, ptr %slot319
  %t323 = inttoptr i64 %t322 to ptr
  %t324 = getelementptr { i64, i64 }, ptr %t323, i32 0, i32 0
  %t325 = load i64, ptr %t324
  %t326 = call i64 @kern_string_concat(i64 %t321, i64 %t325)
  %t327 = call i64 @kern_string_literal(ptr @.string.1061, i64 4)
  %t328 = call i64 @kern_string_concat(i64 %t326, i64 %t327)
  %t329 = load i64, ptr %slot1
  %t330 = call i64 @"k.Generator.float_type"(i64 %t329)
  %t331 = call i64 @kern_string_concat(i64 %t328, i64 %t330)
  %t332 = call i64 @"k.Generator.emit"(i64 %t320, i64 %t331)
  store i64 %t332, ptr %slot333
  %t334 = load i64, ptr %slot1
  %t335 = load i64, ptr %slot333
  %t336 = call i64 @"k.Generator.from_double"(i64 %t334, i64 %t335)
  %t337 = call i64 @kern_string_literal(ptr @.string.1062, i64 5)
  %t338 = call i64 @kern_allocate(i64 16)
  %t339 = inttoptr i64 %t338 to ptr
  %t340 = getelementptr { i64, i64 }, ptr %t339, i32 0, i32 0
  store i64 %t336, ptr %t340
  %t341 = getelementptr { i64, i64 }, ptr %t339, i32 0, i32 1
  store i64 %t337, ptr %t341
  ret i64 %t338
else.312:
  br label %end.313
end.313:
  %t342 = load i64, ptr %slot2
  %t343 = call i64 @kern_string_literal(ptr @.string.1063, i64 3)
  %t344 = call i64 @kern_string_compare(i64 %t342, i64 %t343)
  %t345 = icmp eq i64 %t344, 0
  %t346 = zext i1 %t345 to i64
  %t347 = icmp ne i64 %t346, 0
  br i1 %t347, label %then.348, label %else.349
then.348:
  %t351 = load i64, ptr %slot1
  %t352 = load i64, ptr %slot1
  %t353 = load i64, ptr %slot2
  %t354 = load i64, ptr %slot3
  %t355 = call i64 @kern_string_literal(ptr @.string.1064, i64 1)
  %t356 = call i64 @"k.Generator.single_argument"(i64 %t352, i64 %t353, i64 %t354, i64 %t355)
  %t357 = call i64 @"k.Generator.detach_value"(i64 %t351, i64 %t356)
  store i64 %t357, ptr %slot358
  %t359 = load i64, ptr %slot1
  %t360 = call i64 @kern_string_literal(ptr @.string.1065, i64 5)
  %t361 = load i64, ptr %slot358
  %t362 = inttoptr i64 %t361 to ptr
  %t363 = getelementptr { i64, i64 }, ptr %t362, i32 0, i32 1
  %t364 = load i64, ptr %t363
  %t365 = call i64 @"k.Generator.check"(i64 %t359, i64 %t360, i64 %t364)
  %t366 = load i64, ptr %slot1
  %t367 = call i64 @kern_string_literal(ptr @.string.1066, i64 7)
  %t368 = load i64, ptr %slot1
  %t369 = call i64 @"k.Generator.float_type"(i64 %t368)
  %t370 = call i64 @kern_string_concat(i64 %t367, i64 %t369)
  %t371 = call i64 @kern_string_literal(ptr @.string.1067, i64 1)
  %t372 = call i64 @kern_string_concat(i64 %t370, i64 %t371)
  %t373 = load i64, ptr %slot1
  %t374 = load i64, ptr %slot358
  %t375 = inttoptr i64 %t374 to ptr
  %t376 = getelementptr { i64, i64 }, ptr %t375, i32 0, i32 0
  %t377 = load i64, ptr %t376
  %t378 = call i64 @"k.Generator.to_double"(i64 %t373, i64 %t377)
  %t379 = call i64 @kern_string_concat(i64 %t372, i64 %t378)
  %t380 = call i64 @kern_string_literal(ptr @.string.1068, i64 7)
  %t381 = call i64 @kern_string_concat(i64 %t379, i64 %t380)
  %t382 = call i64 @"k.Generator.emit"(i64 %t366, i64 %t381)
  %t383 = call i64 @kern_string_literal(ptr @.string.1069, i64 3)
  %t384 = call i64 @kern_allocate(i64 16)
  %t385 = inttoptr i64 %t384 to ptr
  %t386 = getelementptr { i64, i64 }, ptr %t385, i32 0, i32 0
  store i64 %t382, ptr %t386
  %t387 = getelementptr { i64, i64 }, ptr %t385, i32 0, i32 1
  store i64 %t383, ptr %t387
  ret i64 %t384
else.349:
  br label %end.350
end.350:
  %t388 = load i64, ptr %slot2
  %t389 = call i64 @kern_string_literal(ptr @.string.1070, i64 11)
  %t390 = call i64 @kern_string_compare(i64 %t388, i64 %t389)
  %t391 = icmp eq i64 %t390, 0
  %t392 = zext i1 %t391 to i64
  %t393 = icmp ne i64 %t392, 0
  br i1 %t393, label %then.394, label %else.395
then.394:
  %t397 = load i64, ptr %slot1
  %t398 = load i64, ptr %slot2
  %t399 = load i64, ptr %slot3
  %t400 = call i64 @kern_string_literal(ptr @.string.1071, i64 6)
  %t401 = call i64 @"k.Generator.single_argument"(i64 %t397, i64 %t398, i64 %t399, i64 %t400)
  store i64 %t401, ptr %slot402
  %t403 = load i64, ptr %slot1
  %t404 = call i64 @kern_string_literal(ptr @.string.1072, i64 16)
  %t405 = call i64 @kern_list_new()
  %t406 = load i64, ptr %slot402
  %t407 = inttoptr i64 %t406 to ptr
  %t408 = getelementptr { i64, i64 }, ptr %t407, i32 0, i32 0
  %t409 = load i64, ptr %t408
  call void @kern_list_append(i64 %t405, i64 %t409)
  %t410 = call i64 @"k.Generator.call"(i64 %t403, i64 %t404, i64 %t405)
  store i64 %t410, ptr %slot411
  %t412 = load i64, ptr %slot1
  %t413 = inttoptr i64 %t412 to ptr
  %t414 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t413, i32 0, i32 22
  %t415 = load i64, ptr %t414
  %t416 = xor i64 %t415, 1
  %t417 = icmp ne i64 %t416, 0
  br i1 %t417, label %then.418, label %else.419
then.418:
  %t421 = load i64, ptr %slot411
  %t422 = call i64 @kern_string_literal(ptr @.string.1073, i64 5)
  %t423 = call i64 @kern_allocate(i64 16)
  %t424 = inttoptr i64 %t423 to ptr
  %t425 = getelementptr { i64, i64 }, ptr %t424, i32 0, i32 0
  store i64 %t421, ptr %t425
  %t426 = getelementptr { i64, i64 }, ptr %t424, i32 0, i32 1
  store i64 %t422, ptr %t426
  ret i64 %t423
else.419:
  br label %end.420
end.420:
  %t427 = load i64, ptr %slot1
  %t428 = call i64 @kern_string_literal(ptr @.string.1074, i64 12)
  %t429 = load i64, ptr %slot411
  %t430 = call i64 @kern_string_concat(i64 %t428, i64 %t429)
  %t431 = call i64 @kern_string_literal(ptr @.string.1075, i64 10)
  %t432 = call i64 @kern_string_concat(i64 %t430, i64 %t431)
  %t433 = call i64 @"k.Generator.emit"(i64 %t427, i64 %t432)
  store i64 %t433, ptr %slot434
  %t435 = load i64, ptr %slot1
  %t436 = load i64, ptr %slot1
  %t437 = call i64 @kern_string_literal(ptr @.string.1076, i64 15)
  %t438 = load i64, ptr %slot434
  %t439 = call i64 @kern_string_concat(i64 %t437, i64 %t438)
  %t440 = call i64 @kern_string_literal(ptr @.string.1077, i64 9)
  %t441 = call i64 @kern_string_concat(i64 %t439, i64 %t440)
  %t442 = call i64 @"k.Generator.emit"(i64 %t436, i64 %t441)
  %t443 = call i64 @"k.Generator.single_bits"(i64 %t435, i64 %t442)
  %t444 = call i64 @kern_string_literal(ptr @.string.1078, i64 5)
  %t445 = call i64 @kern_allocate(i64 16)
  %t446 = inttoptr i64 %t445 to ptr
  %t447 = getelementptr { i64, i64 }, ptr %t446, i32 0, i32 0
  store i64 %t443, ptr %t447
  %t448 = getelementptr { i64, i64 }, ptr %t446, i32 0, i32 1
  store i64 %t444, ptr %t448
  ret i64 %t445
else.395:
  br label %end.396
end.396:
  %t449 = load i64, ptr %slot2
  %t450 = call i64 @kern_string_literal(ptr @.string.1079, i64 9)
  %t451 = call i64 @kern_string_compare(i64 %t449, i64 %t450)
  %t452 = icmp eq i64 %t451, 0
  %t453 = zext i1 %t452 to i64
  %t454 = icmp ne i64 %t453, 0
  br i1 %t454, label %then.455, label %else.456
then.455:
  %t458 = load i64, ptr %slot1
  %t459 = load i64, ptr %slot2
  %t460 = load i64, ptr %slot3
  %t461 = call i64 @kern_string_literal(ptr @.string.1080, i64 3)
  %t462 = call i64 @"k.Generator.single_argument"(i64 %t458, i64 %t459, i64 %t460, i64 %t461)
  %t463 = inttoptr i64 %t462 to ptr
  %t464 = getelementptr { i64, i64 }, ptr %t463, i32 0, i32 0
  %t465 = load i64, ptr %t464
  %t466 = call i64 @kern_string_literal(ptr @.string.1081, i64 5)
  %t467 = call i64 @kern_allocate(i64 16)
  %t468 = inttoptr i64 %t467 to ptr
  %t469 = getelementptr { i64, i64 }, ptr %t468, i32 0, i32 0
  store i64 %t465, ptr %t469
  %t470 = getelementptr { i64, i64 }, ptr %t468, i32 0, i32 1
  store i64 %t466, ptr %t470
  ret i64 %t467
else.456:
  br label %end.457
end.457:
  %t471 = load i64, ptr %slot2
  %t472 = call i64 @kern_string_literal(ptr @.string.1082, i64 11)
  %t473 = call i64 @kern_string_compare(i64 %t471, i64 %t472)
  %t474 = icmp eq i64 %t473, 0
  %t475 = zext i1 %t474 to i64
  %t476 = icmp ne i64 %t475, 0
  br i1 %t476, label %then.477, label %else.478
then.477:
  %t480 = load i64, ptr %slot1
  %t481 = load i64, ptr %slot2
  %t482 = load i64, ptr %slot3
  %t483 = call i64 @kern_string_literal(ptr @.string.1083, i64 1)
  %t484 = call i64 @"k.Generator.single_argument"(i64 %t480, i64 %t481, i64 %t482, i64 %t483)
  store i64 %t484, ptr %slot485
  %t486 = load i64, ptr %slot485
  %t487 = inttoptr i64 %t486 to ptr
  %t488 = getelementptr { i64, i64 }, ptr %t487, i32 0, i32 1
  %t489 = load i64, ptr %t488
  %t490 = call i64 @kern_string_literal(ptr @.string.1084, i64 4)
  %t491 = call i64 @kern_string_compare(i64 %t489, i64 %t490)
  %t492 = icmp eq i64 %t491, 0
  %t493 = zext i1 %t492 to i64
  %t494 = icmp ne i64 %t493, 0
  br i1 %t494, label %then.495, label %else.496
then.495:
  %t498 = load i64, ptr %slot1
  %t499 = call i64 @kern_string_literal(ptr @.string.1085, i64 9)
  %t500 = call i64 @kern_list_new()
  %t501 = load i64, ptr %slot485
  call void @kern_list_append(i64 %t500, i64 %t501)
  %t502 = call i64 @"k.Generator.call_library"(i64 %t498, i64 %t499, i64 %t500)
  ret i64 %t502
else.496:
  br label %end.497
end.497:
  %t503 = load i64, ptr %slot1
  %t504 = call i64 @kern_string_literal(ptr @.string.1086, i64 5)
  %t505 = load i64, ptr %slot485
  %t506 = inttoptr i64 %t505 to ptr
  %t507 = getelementptr { i64, i64 }, ptr %t506, i32 0, i32 1
  %t508 = load i64, ptr %t507
  %t509 = call i64 @"k.Generator.check"(i64 %t503, i64 %t504, i64 %t508)
  %t510 = load i64, ptr %slot1
  %t511 = call i64 @"k.Generator.float_type"(i64 %t510)
  store i64 %t511, ptr %slot512
  %t513 = call i64 @kern_string_literal(ptr @.string.1087, i64 3)
  store i64 %t513, ptr %slot514
  %t515 = load i64, ptr %slot1
  %t516 = inttoptr i64 %t515 to ptr
  %t517 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t516, i32 0, i32 22
  %t518 = load i64, ptr %t517
  %t519 = icmp ne i64 %t518, 0
  br i1 %t519, label %then.520, label %else.521
then.520:
  %t523 = call i64 @kern_string_literal(ptr @.string.1088, i64 3)
  store i64 %t523, ptr %slot514
  br label %end.522
else.521:
  br label %end.522
end.522:
  %t524 = load i64, ptr %slot1
  %t525 = call i64 @kern_string_literal(ptr @.string.1089, i64 5)
  %t526 = load i64, ptr %slot512
  %t527 = call i64 @kern_string_concat(i64 %t525, i64 %t526)
  %t528 = call i64 @kern_string_literal(ptr @.string.1090, i64 12)
  %t529 = call i64 @kern_string_concat(i64 %t527, i64 %t528)
  %t530 = load i64, ptr %slot514
  %t531 = call i64 @kern_string_concat(i64 %t529, i64 %t530)
  %t532 = call i64 @kern_string_literal(ptr @.string.1091, i64 1)
  %t533 = call i64 @kern_string_concat(i64 %t531, i64 %t532)
  %t534 = load i64, ptr %slot512
  %t535 = call i64 @kern_string_concat(i64 %t533, i64 %t534)
  %t536 = call i64 @kern_string_literal(ptr @.string.1092, i64 1)
  %t537 = call i64 @kern_string_concat(i64 %t535, i64 %t536)
  %t538 = load i64, ptr %slot1
  %t539 = load i64, ptr %slot485
  %t540 = inttoptr i64 %t539 to ptr
  %t541 = getelementptr { i64, i64 }, ptr %t540, i32 0, i32 0
  %t542 = load i64, ptr %t541
  %t543 = call i64 @"k.Generator.to_double"(i64 %t538, i64 %t542)
  %t544 = call i64 @kern_string_concat(i64 %t537, i64 %t543)
  %t545 = call i64 @kern_string_literal(ptr @.string.1093, i64 1)
  %t546 = call i64 @kern_string_concat(i64 %t544, i64 %t545)
  %t547 = call i64 @"k.Generator.emit"(i64 %t524, i64 %t546)
  store i64 %t547, ptr %slot548
  %t549 = load i64, ptr %slot1
  %t550 = load i64, ptr %slot548
  %t551 = call i64 @"k.Generator.from_double"(i64 %t549, i64 %t550)
  %t552 = call i64 @kern_string_literal(ptr @.string.1094, i64 5)
  %t553 = call i64 @kern_allocate(i64 16)
  %t554 = inttoptr i64 %t553 to ptr
  %t555 = getelementptr { i64, i64 }, ptr %t554, i32 0, i32 0
  store i64 %t551, ptr %t555
  %t556 = getelementptr { i64, i64 }, ptr %t554, i32 0, i32 1
  store i64 %t552, ptr %t556
  ret i64 %t553
else.478:
  br label %end.479
end.479:
  %t557 = load i64, ptr %slot2
  %t558 = call i64 @kern_string_literal(ptr @.string.1095, i64 12)
  %t559 = call i64 @kern_string_compare(i64 %t557, i64 %t558)
  %t560 = icmp eq i64 %t559, 0
  %t561 = zext i1 %t560 to i64
  %t562 = icmp ne i64 %t561, 0
  br i1 %t562, label %then.563, label %else.564
then.563:
  %t566 = load i64, ptr %slot1
  %t567 = load i64, ptr %slot1
  %t568 = load i64, ptr %slot2
  %t569 = load i64, ptr %slot3
  %t570 = call i64 @kern_string_literal(ptr @.string.1096, i64 1)
  %t571 = call i64 @"k.Generator.single_argument"(i64 %t567, i64 %t568, i64 %t569, i64 %t570)
  %t572 = call i64 @"k.Generator.detach_value"(i64 %t566, i64 %t571)
  store i64 %t572, ptr %slot573
  %t574 = load i64, ptr %slot1
  %t575 = call i64 @kern_string_literal(ptr @.string.1097, i64 5)
  %t576 = load i64, ptr %slot573
  %t577 = inttoptr i64 %t576 to ptr
  %t578 = getelementptr { i64, i64 }, ptr %t577, i32 0, i32 1
  %t579 = load i64, ptr %t578
  %t580 = call i64 @"k.Generator.check"(i64 %t574, i64 %t575, i64 %t579)
  %t581 = load i64, ptr %slot1
  %t582 = inttoptr i64 %t581 to ptr
  %t583 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t582, i32 0, i32 22
  %t584 = load i64, ptr %t583
  %t585 = icmp ne i64 %t584, 0
  br i1 %t585, label %then.586, label %else.587
then.586:
  %t589 = load i64, ptr %slot573
  %t590 = inttoptr i64 %t589 to ptr
  %t591 = getelementptr { i64, i64 }, ptr %t590, i32 0, i32 0
  %t592 = load i64, ptr %t591
  %t593 = call i64 @kern_string_literal(ptr @.string.1098, i64 3)
  %t594 = call i64 @kern_allocate(i64 16)
  %t595 = inttoptr i64 %t594 to ptr
  %t596 = getelementptr { i64, i64 }, ptr %t595, i32 0, i32 0
  store i64 %t592, ptr %t596
  %t597 = getelementptr { i64, i64 }, ptr %t595, i32 0, i32 1
  store i64 %t593, ptr %t597
  ret i64 %t594
else.587:
  br label %end.588
end.588:
  %t598 = load i64, ptr %slot1
  %t599 = load i64, ptr %slot1
  %t600 = call i64 @kern_string_literal(ptr @.string.1099, i64 15)
  %t601 = load i64, ptr %slot1
  %t602 = load i64, ptr %slot573
  %t603 = inttoptr i64 %t602 to ptr
  %t604 = getelementptr { i64, i64 }, ptr %t603, i32 0, i32 0
  %t605 = load i64, ptr %t604
  %t606 = call i64 @"k.Generator.to_double"(i64 %t601, i64 %t605)
  %t607 = call i64 @kern_string_concat(i64 %t600, i64 %t606)
  %t608 = call i64 @kern_string_literal(ptr @.string.1100, i64 9)
  %t609 = call i64 @kern_string_concat(i64 %t607, i64 %t608)
  %t610 = call i64 @"k.Generator.emit"(i64 %t599, i64 %t609)
  %t611 = call i64 @"k.Generator.single_bits"(i64 %t598, i64 %t610)
  %t612 = call i64 @kern_string_literal(ptr @.string.1101, i64 3)
  %t613 = call i64 @kern_allocate(i64 16)
  %t614 = inttoptr i64 %t613 to ptr
  %t615 = getelementptr { i64, i64 }, ptr %t614, i32 0, i32 0
  store i64 %t611, ptr %t615
  %t616 = getelementptr { i64, i64 }, ptr %t614, i32 0, i32 1
  store i64 %t612, ptr %t616
  ret i64 %t613
else.564:
  br label %end.565
end.565:
  %t617 = load i64, ptr %slot2
  %t618 = call i64 @kern_string_literal(ptr @.string.1102, i64 18)
  %t619 = call i64 @kern_string_compare(i64 %t617, i64 %t618)
  %t620 = icmp eq i64 %t619, 0
  %t621 = zext i1 %t620 to i64
  %t622 = icmp ne i64 %t621, 0
  br i1 %t622, label %then.623, label %else.624
then.623:
  %t626 = load i64, ptr %slot1
  %t627 = load i64, ptr %slot2
  %t628 = load i64, ptr %slot3
  %t629 = call i64 @kern_string_literal(ptr @.string.1103, i64 3)
  %t630 = call i64 @"k.Generator.single_argument"(i64 %t626, i64 %t627, i64 %t628, i64 %t629)
  store i64 %t630, ptr %slot631
  %t632 = load i64, ptr %slot1
  %t633 = inttoptr i64 %t632 to ptr
  %t634 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t633, i32 0, i32 22
  %t635 = load i64, ptr %t634
  %t636 = icmp ne i64 %t635, 0
  br i1 %t636, label %then.637, label %else.638
then.637:
  %t640 = load i64, ptr %slot631
  %t641 = inttoptr i64 %t640 to ptr
  %t642 = getelementptr { i64, i64 }, ptr %t641, i32 0, i32 0
  %t643 = load i64, ptr %t642
  %t644 = call i64 @kern_string_literal(ptr @.string.1104, i64 5)
  %t645 = call i64 @kern_allocate(i64 16)
  %t646 = inttoptr i64 %t645 to ptr
  %t647 = getelementptr { i64, i64 }, ptr %t646, i32 0, i32 0
  store i64 %t643, ptr %t647
  %t648 = getelementptr { i64, i64 }, ptr %t646, i32 0, i32 1
  store i64 %t644, ptr %t648
  ret i64 %t645
else.638:
  br label %end.639
end.639:
  %t649 = load i64, ptr %slot1
  %t650 = load i64, ptr %slot1
  %t651 = call i64 @kern_string_literal(ptr @.string.1105, i64 12)
  %t652 = load i64, ptr %slot1
  %t653 = load i64, ptr %slot631
  %t654 = inttoptr i64 %t653 to ptr
  %t655 = getelementptr { i64, i64 }, ptr %t654, i32 0, i32 0
  %t656 = load i64, ptr %t655
  %t657 = call i64 @"k.Generator.single"(i64 %t652, i64 %t656)
  %t658 = call i64 @kern_string_concat(i64 %t651, i64 %t657)
  %t659 = call i64 @kern_string_literal(ptr @.string.1106, i64 10)
  %t660 = call i64 @kern_string_concat(i64 %t658, i64 %t659)
  %t661 = call i64 @"k.Generator.emit"(i64 %t650, i64 %t660)
  %t662 = call i64 @"k.Generator.from_double"(i64 %t649, i64 %t661)
  %t663 = call i64 @kern_string_literal(ptr @.string.1107, i64 5)
  %t664 = call i64 @kern_allocate(i64 16)
  %t665 = inttoptr i64 %t664 to ptr
  %t666 = getelementptr { i64, i64 }, ptr %t665, i32 0, i32 0
  store i64 %t662, ptr %t666
  %t667 = getelementptr { i64, i64 }, ptr %t665, i32 0, i32 1
  store i64 %t663, ptr %t667
  ret i64 %t664
else.624:
  br label %end.625
end.625:
  %t669 = load i64, ptr @"constant.bits_operations"
  store i64 0, ptr %slot668
  %t670 = call i64 @kern_list_length(i64 %t669)
  br label %for.671
for.671:
  %t675 = load i64, ptr %slot668
  %t676 = icmp slt i64 %t675, %t670
  br i1 %t676, label %body.672, label %done.674
body.672:
  %t677 = call i64 @kern_list_get(i64 %t669, i64 %t675)
  store i64 %t677, ptr %slot678
  %t679 = load i64, ptr %slot678
  %t680 = inttoptr i64 %t679 to ptr
  %t681 = getelementptr { i64, i64, i64, i64 }, ptr %t680, i32 0, i32 0
  %t682 = load i64, ptr %t681
  %t683 = load i64, ptr %slot2
  %t684 = call i64 @kern_string_compare(i64 %t682, i64 %t683)
  %t685 = icmp eq i64 %t684, 0
  %t686 = zext i1 %t685 to i64
  %t687 = icmp ne i64 %t686, 0
  br i1 %t687, label %then.688, label %else.689
then.688:
  %t691 = load i64, ptr %slot1
  %t692 = load i64, ptr %slot678
  %t693 = load i64, ptr %slot3
  %t694 = call i64 @"k.Generator.bits_operation"(i64 %t691, i64 %t692, i64 %t693)
  ret i64 %t694
else.689:
  br label %end.690
end.690:
  br label %step.673
step.673:
  %t695 = load i64, ptr %slot668
  %t696 = add i64 %t695, 1
  store i64 %t696, ptr %slot668
  br label %for.671
done.674:
  %t697 = load i64, ptr %slot2
  %t698 = call i64 @kern_string_literal(ptr @.string.1108, i64 6)
  %t699 = call i64 @kern_string_compare(i64 %t697, i64 %t698)
  %t700 = icmp eq i64 %t699, 0
  %t701 = zext i1 %t700 to i64
  %t702 = icmp ne i64 %t701, 0
  br i1 %t702, label %then.703, label %else.704
then.703:
  %t706 = load i64, ptr %slot3
  %t707 = call i64 @kern_list_length(i64 %t706)
  %t708 = icmp ne i64 %t707, 1
  %t709 = zext i1 %t708 to i64
  %t710 = icmp ne i64 %t709, 0
  br i1 %t710, label %then.711, label %else.712
then.711:
  %t714 = load i64, ptr %slot1
  %t715 = call i64 @kern_string_literal(ptr @.string.1109, i64 23)
  %t716 = call i64 @"k.Generator.fail"(i64 %t714, i64 %t715)
  br label %end.713
else.712:
  br label %end.713
end.713:
  %t717 = load i64, ptr %slot1
  %t718 = load i64, ptr %slot1
  %t719 = load i64, ptr %slot3
  %t720 = call i64 @kern_list_get(i64 %t719, i64 0)
  %t721 = inttoptr i64 %t720 to ptr
  %t722 = getelementptr { i64, i64 }, ptr %t721, i32 0, i32 1
  %t723 = load i64, ptr %t722
  %t724 = call i64 @"k.Generator.expression"(i64 %t718, i64 %t723)
  %t725 = call i64 @"k.Generator.detach_value"(i64 %t717, i64 %t724)
  ret i64 %t725
else.704:
  br label %end.705
end.705:
  %t726 = load i64, ptr %slot2
  %t727 = call i64 @kern_string_literal(ptr @.string.1110, i64 6)
  %t728 = call i64 @kern_string_compare(i64 %t726, i64 %t727)
  %t729 = icmp eq i64 %t728, 0
  %t730 = zext i1 %t729 to i64
  %t731 = icmp ne i64 %t730, 0
  br i1 %t731, label %then.732, label %else.733
then.732:
  %t735 = load i64, ptr %slot3
  %t736 = call i64 @kern_list_length(i64 %t735)
  %t737 = icmp ne i64 %t736, 1
  %t738 = zext i1 %t737 to i64
  %t739 = icmp ne i64 %t738, 0
  br i1 %t739, label %then.740, label %else.741
then.740:
  %t743 = load i64, ptr %slot1
  %t744 = call i64 @kern_string_literal(ptr @.string.1111, i64 23)
  %t745 = call i64 @"k.Generator.fail"(i64 %t743, i64 %t744)
  br label %end.742
else.741:
  br label %end.742
end.742:
  %t746 = load i64, ptr %slot1
  %t747 = load i64, ptr %slot1
  %t748 = load i64, ptr %slot3
  %t749 = call i64 @kern_list_get(i64 %t748, i64 0)
  %t750 = inttoptr i64 %t749 to ptr
  %t751 = getelementptr { i64, i64 }, ptr %t750, i32 0, i32 1
  %t752 = load i64, ptr %t751
  %t753 = call i64 @"k.Generator.expression"(i64 %t747, i64 %t752)
  %t754 = call i64 @"k.Generator.detach_value"(i64 %t746, i64 %t753)
  store i64 %t754, ptr %slot755
  %t756 = load i64, ptr %slot755
  %t757 = inttoptr i64 %t756 to ptr
  %t758 = getelementptr { i64, i64 }, ptr %t757, i32 0, i32 1
  %t759 = load i64, ptr %t758
  %t760 = call i64 @kern_string_literal(ptr @.string.1112, i64 3)
  %t761 = call i64 @kern_string_compare(i64 %t759, i64 %t760)
  %t762 = icmp eq i64 %t761, 0
  %t763 = zext i1 %t762 to i64
  %t764 = icmp ne i64 %t763, 0
  br i1 %t764, label %then.765, label %else.766
then.765:
  %t768 = load i64, ptr %slot1
  %t769 = call i64 @kern_string_literal(ptr @.string.1113, i64 20)
  %t770 = call i64 @kern_list_new()
  %t771 = load i64, ptr %slot755
  %t772 = inttoptr i64 %t771 to ptr
  %t773 = getelementptr { i64, i64 }, ptr %t772, i32 0, i32 0
  %t774 = load i64, ptr %t773
  call void @kern_list_append(i64 %t770, i64 %t774)
  %t775 = call i64 @"k.Generator.call"(i64 %t768, i64 %t769, i64 %t770)
  %t776 = call i64 @kern_string_literal(ptr @.string.1114, i64 6)
  %t777 = call i64 @kern_allocate(i64 16)
  %t778 = inttoptr i64 %t777 to ptr
  %t779 = getelementptr { i64, i64 }, ptr %t778, i32 0, i32 0
  store i64 %t775, ptr %t779
  %t780 = getelementptr { i64, i64 }, ptr %t778, i32 0, i32 1
  store i64 %t776, ptr %t780
  ret i64 %t777
else.766:
  br label %end.767
end.767:
  %t781 = load i64, ptr %slot755
  %t782 = inttoptr i64 %t781 to ptr
  %t783 = getelementptr { i64, i64 }, ptr %t782, i32 0, i32 1
  %t784 = load i64, ptr %t783
  %t785 = call i64 @kern_string_literal(ptr @.string.1115, i64 5)
  %t786 = call i64 @kern_string_compare(i64 %t784, i64 %t785)
  %t787 = icmp eq i64 %t786, 0
  %t788 = zext i1 %t787 to i64
  %t789 = icmp ne i64 %t788, 0
  br i1 %t789, label %then.790, label %else.791
then.790:
  %t793 = load i64, ptr %slot1
  %t794 = call i64 @kern_string_literal(ptr @.string.1116, i64 22)
  %t795 = call i64 @kern_list_new()
  %t796 = load i64, ptr %slot1
  %t797 = load i64, ptr %slot755
  %t798 = inttoptr i64 %t797 to ptr
  %t799 = getelementptr { i64, i64 }, ptr %t798, i32 0, i32 0
  %t800 = load i64, ptr %t799
  %t801 = call i64 @"k.Generator.as_double_bits"(i64 %t796, i64 %t800)
  call void @kern_list_append(i64 %t795, i64 %t801)
  %t802 = call i64 @"k.Generator.call"(i64 %t793, i64 %t794, i64 %t795)
  %t803 = call i64 @kern_string_literal(ptr @.string.1117, i64 6)
  %t804 = call i64 @kern_allocate(i64 16)
  %t805 = inttoptr i64 %t804 to ptr
  %t806 = getelementptr { i64, i64 }, ptr %t805, i32 0, i32 0
  store i64 %t802, ptr %t806
  %t807 = getelementptr { i64, i64 }, ptr %t805, i32 0, i32 1
  store i64 %t803, ptr %t807
  ret i64 %t804
else.791:
  br label %end.792
end.792:
  %t808 = load i64, ptr %slot755
  %t809 = inttoptr i64 %t808 to ptr
  %t810 = getelementptr { i64, i64 }, ptr %t809, i32 0, i32 1
  %t811 = load i64, ptr %t810
  %t812 = call i64 @kern_string_literal(ptr @.string.1118, i64 4)
  %t813 = call i64 @kern_string_compare(i64 %t811, i64 %t812)
  %t814 = icmp eq i64 %t813, 0
  %t815 = zext i1 %t814 to i64
  %t816 = icmp ne i64 %t815, 0
  br i1 %t816, label %then.817, label %else.818
then.817:
  %t820 = load i64, ptr %slot1
  %t821 = call i64 @kern_string_literal(ptr @.string.1119, i64 21)
  %t822 = call i64 @kern_list_new()
  %t823 = load i64, ptr %slot755
  %t824 = inttoptr i64 %t823 to ptr
  %t825 = getelementptr { i64, i64 }, ptr %t824, i32 0, i32 0
  %t826 = load i64, ptr %t825
  call void @kern_list_append(i64 %t822, i64 %t826)
  %t827 = call i64 @"k.Generator.call"(i64 %t820, i64 %t821, i64 %t822)
  %t828 = call i64 @kern_string_literal(ptr @.string.1120, i64 6)
  %t829 = call i64 @kern_allocate(i64 16)
  %t830 = inttoptr i64 %t829 to ptr
  %t831 = getelementptr { i64, i64 }, ptr %t830, i32 0, i32 0
  store i64 %t827, ptr %t831
  %t832 = getelementptr { i64, i64 }, ptr %t830, i32 0, i32 1
  store i64 %t828, ptr %t832
  ret i64 %t829
else.818:
  br label %end.819
end.819:
  %t833 = load i64, ptr %slot755
  %t834 = inttoptr i64 %t833 to ptr
  %t835 = getelementptr { i64, i64 }, ptr %t834, i32 0, i32 1
  %t836 = load i64, ptr %t835
  %t837 = call i64 @kern_string_literal(ptr @.string.1121, i64 6)
  %t838 = call i64 @kern_string_compare(i64 %t836, i64 %t837)
  %t839 = icmp eq i64 %t838, 0
  %t840 = zext i1 %t839 to i64
  %t841 = icmp ne i64 %t840, 0
  br i1 %t841, label %then.842, label %else.843
then.842:
  %t845 = load i64, ptr %slot755
  ret i64 %t845
else.843:
  br label %end.844
end.844:
  %t846 = load i64, ptr %slot1
  %t847 = call i64 @kern_string_literal(ptr @.string.1122, i64 26)
  %t848 = load i64, ptr %slot755
  %t849 = inttoptr i64 %t848 to ptr
  %t850 = getelementptr { i64, i64 }, ptr %t849, i32 0, i32 1
  %t851 = load i64, ptr %t850
  %t852 = call i64 @kern_string_concat(i64 %t847, i64 %t851)
  %t853 = call i64 @"k.Generator.fail"(i64 %t846, i64 %t852)
  br label %end.734
else.733:
  br label %end.734
end.734:
  %t854 = load i64, ptr %slot2
  %t855 = call i64 @kern_string_literal(ptr @.string.1123, i64 4)
  %t856 = call i64 @kern_string_compare(i64 %t854, i64 %t855)
  %t857 = icmp eq i64 %t856, 0
  %t858 = zext i1 %t857 to i64
  %t859 = icmp ne i64 %t858, 0
  br i1 %t859, label %then.860, label %else.861
then.860:
  %t863 = load i64, ptr %slot3
  %t864 = call i64 @kern_list_length(i64 %t863)
  %t865 = icmp ne i64 %t864, 1
  %t866 = zext i1 %t865 to i64
  %t867 = icmp ne i64 %t866, 0
  br i1 %t867, label %then.868, label %else.869
then.868:
  %t871 = load i64, ptr %slot1
  %t872 = call i64 @kern_string_literal(ptr @.string.1124, i64 21)
  %t873 = call i64 @"k.Generator.fail"(i64 %t871, i64 %t872)
  br label %end.870
else.869:
  br label %end.870
end.870:
  %t874 = load i64, ptr %slot1
  %t875 = load i64, ptr %slot3
  %t876 = call i64 @kern_list_get(i64 %t875, i64 0)
  %t877 = inttoptr i64 %t876 to ptr
  %t878 = getelementptr { i64, i64 }, ptr %t877, i32 0, i32 1
  %t879 = load i64, ptr %t878
  %t880 = call i64 @"k.Generator.expression"(i64 %t874, i64 %t879)
  store i64 %t880, ptr %slot881
  %t882 = load i64, ptr %slot1
  %t883 = call i64 @kern_string_literal(ptr @.string.1125, i64 5)
  %t884 = load i64, ptr %slot881
  %t885 = inttoptr i64 %t884 to ptr
  %t886 = getelementptr { i64, i64 }, ptr %t885, i32 0, i32 1
  %t887 = load i64, ptr %t886
  %t888 = call i64 @"k.Generator.check"(i64 %t882, i64 %t883, i64 %t887)
  %t889 = load i64, ptr %slot881
  %t890 = inttoptr i64 %t889 to ptr
  %t891 = getelementptr { i64, i64 }, ptr %t890, i32 0, i32 0
  %t892 = load i64, ptr %t891
  %t893 = call i64 @kern_string_literal(ptr @.string.1126, i64 3)
  %t894 = call i64 @kern_allocate(i64 16)
  %t895 = inttoptr i64 %t894 to ptr
  %t896 = getelementptr { i64, i64 }, ptr %t895, i32 0, i32 0
  store i64 %t892, ptr %t896
  %t897 = getelementptr { i64, i64 }, ptr %t895, i32 0, i32 1
  store i64 %t893, ptr %t897
  ret i64 %t894
else.861:
  br label %end.862
end.862:
  %t898 = load i64, ptr %slot2
  %t899 = call i64 @kern_string_literal(ptr @.string.1127, i64 9)
  %t900 = call i64 @kern_string_compare(i64 %t898, i64 %t899)
  %t901 = icmp eq i64 %t900, 0
  %t902 = zext i1 %t901 to i64
  %t903 = icmp ne i64 %t902, 0
  br i1 %t903, label %then.904, label %else.905
then.904:
  %t907 = load i64, ptr %slot3
  %t908 = call i64 @kern_list_length(i64 %t907)
  %t909 = icmp ne i64 %t908, 1
  %t910 = zext i1 %t909 to i64
  %t911 = icmp ne i64 %t910, 0
  br i1 %t911, label %then.912, label %else.913
then.912:
  %t915 = load i64, ptr %slot1
  %t916 = call i64 @kern_string_literal(ptr @.string.1128, i64 26)
  %t917 = call i64 @"k.Generator.fail"(i64 %t915, i64 %t916)
  br label %end.914
else.913:
  br label %end.914
end.914:
  %t918 = load i64, ptr %slot1
  %t919 = load i64, ptr %slot3
  %t920 = call i64 @kern_list_get(i64 %t919, i64 0)
  %t921 = inttoptr i64 %t920 to ptr
  %t922 = getelementptr { i64, i64 }, ptr %t921, i32 0, i32 1
  %t923 = load i64, ptr %t922
  %t924 = call i64 @"k.Generator.expression"(i64 %t918, i64 %t923)
  store i64 %t924, ptr %slot925
  %t926 = load i64, ptr %slot1
  %t927 = call i64 @kern_string_literal(ptr @.string.1129, i64 6)
  %t928 = load i64, ptr %slot925
  %t929 = inttoptr i64 %t928 to ptr
  %t930 = getelementptr { i64, i64 }, ptr %t929, i32 0, i32 1
  %t931 = load i64, ptr %t930
  %t932 = call i64 @"k.Generator.check"(i64 %t926, i64 %t927, i64 %t931)
  %t933 = load i64, ptr %slot1
  %t934 = call i64 @kern_string_literal(ptr @.string.1130, i64 14)
  %t935 = call i64 @kern_list_new()
  %t936 = load i64, ptr %slot925
  %t937 = inttoptr i64 %t936 to ptr
  %t938 = getelementptr { i64, i64 }, ptr %t937, i32 0, i32 0
  %t939 = load i64, ptr %t938
  call void @kern_list_append(i64 %t935, i64 %t939)
  %t940 = call i64 @"k.Generator.call"(i64 %t933, i64 %t934, i64 %t935)
  store i64 %t940, ptr %slot941
  %t942 = load i64, ptr %slot1
  %t943 = call i64 @kern_string_literal(ptr @.string.1131, i64 12)
  %t944 = load i64, ptr %slot941
  %t945 = call i64 @kern_string_concat(i64 %t943, i64 %t944)
  %t946 = call i64 @kern_string_literal(ptr @.string.1132, i64 3)
  %t947 = call i64 @kern_string_concat(i64 %t945, i64 %t946)
  %t948 = call i64 @"k.Generator.emit"(i64 %t942, i64 %t947)
  store i64 %t948, ptr %slot949
  %t950 = load i64, ptr %slot1
  %t951 = call i64 @kern_string_literal(ptr @.string.1133, i64 8)
  %t952 = load i64, ptr %slot949
  %t953 = call i64 @kern_string_concat(i64 %t951, i64 %t952)
  %t954 = call i64 @kern_string_literal(ptr @.string.1134, i64 7)
  %t955 = call i64 @kern_string_concat(i64 %t953, i64 %t954)
  %t956 = call i64 @"k.Generator.emit"(i64 %t950, i64 %t955)
  store i64 %t956, ptr %slot957
  %t958 = load i64, ptr %slot1
  %t959 = call i64 @"k.Generator.allocate_words"(i64 %t958, i64 2)
  store i64 %t959, ptr %slot960
  %t961 = load i64, ptr %slot1
  %t962 = load i64, ptr %slot960
  %t963 = call i64 @"k.Generator.pointer"(i64 %t961, i64 %t962)
  store i64 %t963, ptr %slot964
  %t965 = load i64, ptr %slot1
  %t966 = call i64 @kern_string_literal(ptr @.string.1135, i64 3)
  %t967 = load i64, ptr %slot957
  %t968 = load i64, ptr %slot964
  %t969 = call i64 @"k.Generator.store"(i64 %t965, i64 %t966, i64 %t967, i64 %t968)
  %t970 = load i64, ptr %slot1
  %t971 = call i64 @kern_string_literal(ptr @.string.1136, i64 3)
  %t972 = load i64, ptr %slot941
  %t973 = load i64, ptr %slot1
  %t974 = call i64 @kern_string_literal(ptr @.string.1137, i64 12)
  %t975 = load i64, ptr %slot964
  %t976 = call i64 @"k.Generator.member_address"(i64 %t973, i64 %t974, i64 %t975, i64 1)
  %t977 = call i64 @"k.Generator.store"(i64 %t970, i64 %t971, i64 %t972, i64 %t976)
  %t978 = load i64, ptr %slot960
  %t979 = call i64 @kern_string_literal(ptr @.string.1138, i64 16)
  %t980 = call i64 @kern_allocate(i64 16)
  %t981 = inttoptr i64 %t980 to ptr
  %t982 = getelementptr { i64, i64 }, ptr %t981, i32 0, i32 0
  store i64 %t978, ptr %t982
  %t983 = getelementptr { i64, i64 }, ptr %t981, i32 0, i32 1
  store i64 %t979, ptr %t983
  ret i64 %t980
else.905:
  br label %end.906
end.906:
  %t984 = load i64, ptr %slot2
  %t985 = call i64 @kern_string_literal(ptr @.string.1139, i64 4)
  %t986 = call i64 @kern_string_compare(i64 %t984, i64 %t985)
  %t987 = icmp eq i64 %t986, 0
  %t988 = zext i1 %t987 to i64
  %t989 = icmp ne i64 %t988, 0
  br i1 %t989, label %then.990, label %else.991
then.990:
  %t993 = load i64, ptr %slot1
  %t994 = call i64 @kern_string_literal(ptr @.string.1140, i64 13)
  %t995 = call i64 @kern_list_new()
  %t996 = call i64 @"k.Generator.call"(i64 %t993, i64 %t994, i64 %t995)
  store i64 %t996, ptr %slot997
  %t998 = call i64 @kern_string_literal(ptr @.string.1141, i64 1)
  store i64 %t998, ptr %slot999
  %t1001 = load i64, ptr %slot3
  store i64 0, ptr %slot1000
  %t1002 = call i64 @kern_list_length(i64 %t1001)
  br label %for.1003
for.1003:
  %t1007 = load i64, ptr %slot1000
  %t1008 = icmp slt i64 %t1007, %t1002
  br i1 %t1008, label %body.1004, label %done.1006
body.1004:
  %t1009 = call i64 @kern_list_get(i64 %t1001, i64 %t1007)
  store i64 %t1009, ptr %slot1010
  %t1011 = load i64, ptr %slot1
  %t1012 = load i64, ptr %slot1010
  %t1013 = inttoptr i64 %t1012 to ptr
  %t1014 = getelementptr { i64, i64 }, ptr %t1013, i32 0, i32 1
  %t1015 = load i64, ptr %t1014
  %t1016 = call i64 @"k.Generator.expression"(i64 %t1011, i64 %t1015)
  store i64 %t1016, ptr %slot1017
  %t1018 = load i64, ptr %slot1
  %t1019 = load i64, ptr %slot999
  %t1020 = load i64, ptr %slot1017
  %t1021 = inttoptr i64 %t1020 to ptr
  %t1022 = getelementptr { i64, i64 }, ptr %t1021, i32 0, i32 1
  %t1023 = load i64, ptr %t1022
  %t1024 = call i64 @"k.Generator.check"(i64 %t1018, i64 %t1019, i64 %t1023)
  store i64 %t1024, ptr %slot999
  %t1025 = load i64, ptr %slot1
  %t1026 = call i64 @kern_string_literal(ptr @.string.1142, i64 16)
  %t1027 = call i64 @kern_list_new()
  %t1028 = load i64, ptr %slot997
  call void @kern_list_append(i64 %t1027, i64 %t1028)
  %t1029 = load i64, ptr %slot1
  %t1030 = load i64, ptr %slot1017
  %t1031 = call i64 @"k.Generator.box"(i64 %t1029, i64 %t1030)
  call void @kern_list_append(i64 %t1027, i64 %t1031)
  %t1032 = call i64 @"k.Generator.call"(i64 %t1025, i64 %t1026, i64 %t1027)
  br label %step.1005
step.1005:
  %t1033 = load i64, ptr %slot1000
  %t1034 = add i64 %t1033, 1
  store i64 %t1034, ptr %slot1000
  br label %for.1003
done.1006:
  %t1035 = load i64, ptr %slot997
  %t1036 = call i64 @kern_string_literal(ptr @.string.1143, i64 5)
  %t1037 = load i64, ptr %slot999
  %t1038 = call i64 @kern_string_concat(i64 %t1036, i64 %t1037)
  %t1039 = call i64 @kern_string_literal(ptr @.string.1144, i64 1)
  %t1040 = call i64 @kern_string_concat(i64 %t1038, i64 %t1039)
  %t1041 = call i64 @kern_allocate(i64 16)
  %t1042 = inttoptr i64 %t1041 to ptr
  %t1043 = getelementptr { i64, i64 }, ptr %t1042, i32 0, i32 0
  store i64 %t1035, ptr %t1043
  %t1044 = getelementptr { i64, i64 }, ptr %t1042, i32 0, i32 1
  store i64 %t1040, ptr %t1044
  ret i64 %t1041
else.991:
  br label %end.992
end.992:
  %t1045 = load i64, ptr %slot1
  %t1046 = call i64 @kern_string_literal(ptr @.string.1145, i64 17)
  %t1047 = load i64, ptr %slot2
  %t1048 = call i64 @kern_string_concat(i64 %t1046, i64 %t1047)
  %t1049 = call i64 @"k.Generator.fail"(i64 %t1045, i64 %t1048)
  %t1050 = call i64 @kern_string_literal(ptr @.string.1146, i64 1)
  %t1051 = call i64 @kern_string_literal(ptr @.string.1147, i64 4)
  %t1052 = call i64 @kern_allocate(i64 16)
  %t1053 = inttoptr i64 %t1052 to ptr
  %t1054 = getelementptr { i64, i64 }, ptr %t1053, i32 0, i32 0
  store i64 %t1050, ptr %t1054
  %t1055 = getelementptr { i64, i64 }, ptr %t1053, i32 0, i32 1
  store i64 %t1051, ptr %t1055
  ret i64 %t1052
}

define internal i64 @"k.Generator.method_signature"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot6 = alloca i64
  %slot29 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.untracked_type"(i64 %t4)
  store i64 %t5, ptr %slot6
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 1
  %t10 = load i64, ptr %t9
  %t11 = load i64, ptr %slot6
  %t12 = call i64 @kern_map_contains(i64 %t10, i64 %t11)
  %t13 = xor i64 %t12, 1
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %then.15, label %else.16
then.15:
  %t18 = call i64 @kern_allocate(i64 8)
  %t19 = inttoptr i64 %t18 to ptr
  store i64 0, ptr %t19
  ret i64 %t18
else.16:
  br label %end.17
end.17:
  %t20 = load i64, ptr %slot1
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t21, i32 0, i32 1
  %t23 = load i64, ptr %t22
  %t24 = load i64, ptr %slot6
  %t25 = call i64 @kern_map_get(i64 %t23, i64 %t24)
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr { i64, i64 }, ptr %t26, i32 0, i32 1
  %t28 = load i64, ptr %t27
  store i64 %t28, ptr %slot29
  %t30 = load i64, ptr %slot29
  %t31 = load i64, ptr %slot3
  %t32 = call i64 @kern_map_contains(i64 %t30, i64 %t31)
  %t33 = xor i64 %t32, 1
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %then.35, label %else.36
then.35:
  %t38 = call i64 @kern_allocate(i64 8)
  %t39 = inttoptr i64 %t38 to ptr
  store i64 0, ptr %t39
  ret i64 %t38
else.36:
  br label %end.37
end.37:
  %t40 = load i64, ptr %slot29
  %t41 = load i64, ptr %slot3
  %t42 = call i64 @kern_map_get(i64 %t40, i64 %t41)
  %t43 = call i64 @kern_allocate(i64 16)
  %t44 = inttoptr i64 %t43 to ptr
  store i64 1, ptr %t44
  %t45 = getelementptr { i64, i64 }, ptr %t44, i32 0, i32 1
  store i64 %t42, ptr %t45
  ret i64 %t43
}

define internal i64 @"k.Generator.method_call"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot20 = alloca i64
  %slot31 = alloca i64
  %slot47 = alloca i64
  %slot74 = alloca i64
  %slot79 = alloca i64
  %slot94 = alloca i64
  %slot108 = alloca i64
  %slot137 = alloca i64
  %slot139 = alloca i64
  %slot141 = alloca i64
  %slot142 = alloca i64
  %slot152 = alloca i64
  %slot159 = alloca i64
  %slot174 = alloca i64
  %slot211 = alloca i64
  %slot253 = alloca i64
  %slot277 = alloca i64
  %slot283 = alloca i64
  %slot301 = alloca i64
  %slot331 = alloca i64
  %slot366 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @"k.Generator.static_type"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = load i64, ptr %slot8
  %t11 = call i64 @"k.Generator.is_value"(i64 %t9, i64 %t10)
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %then.13, label %else.14
then.13:
  %t16 = load i64, ptr %slot1
  %t17 = load i64, ptr %slot8
  %t18 = load i64, ptr %slot3
  %t19 = call i64 @"k.Generator.method_signature"(i64 %t16, i64 %t17, i64 %t18)
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot20
  %t23 = inttoptr i64 %t21 to ptr
  %t24 = load i64, ptr %t23
  %t27 = icmp eq i64 %t24, 1
  br i1 %t27, label %case.25, label %next.26
case.25:
  %t28 = inttoptr i64 %t21 to ptr
  %t29 = getelementptr { i64, i64 }, ptr %t28, i32 0, i32 1
  %t30 = load i64, ptr %t29
  store i64 %t30, ptr %slot31
  %t32 = load i64, ptr %slot31
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t33, i32 0, i32 1
  %t35 = load i64, ptr %t34
  %t36 = call i64 @kern_list_get(i64 %t35, i64 0)
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr { i64, i64, i64, i64 }, ptr %t37, i32 0, i32 3
  %t39 = load i64, ptr %t38
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %then.41, label %else.42
then.41:
  %t44 = load i64, ptr %slot1
  %t45 = load i64, ptr %slot2
  %t46 = call i64 @"k.Generator.address_of"(i64 %t44, i64 %t45)
  store i64 %t46, ptr %slot47
  %t48 = load i64, ptr %slot1
  %t49 = load i64, ptr %slot31
  %t50 = load i64, ptr %slot47
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr { i64, i64 }, ptr %t51, i32 0, i32 0
  %t53 = load i64, ptr %t52
  %t54 = call i64 @kern_string_literal(ptr @.string.1148, i64 1)
  %t55 = load i64, ptr %slot47
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = getelementptr { i64, i64 }, ptr %t56, i32 0, i32 1
  %t58 = load i64, ptr %t57
  %t59 = call i64 @kern_string_concat(i64 %t54, i64 %t58)
  %t60 = call i64 @kern_allocate(i64 16)
  %t61 = inttoptr i64 %t60 to ptr
  %t62 = getelementptr { i64, i64 }, ptr %t61, i32 0, i32 0
  store i64 %t53, ptr %t62
  %t63 = getelementptr { i64, i64 }, ptr %t61, i32 0, i32 1
  store i64 %t59, ptr %t63
  %t64 = load i64, ptr %slot4
  %t65 = load i64, ptr %slot3
  %t66 = call i64 @"k.Generator.call_method"(i64 %t48, i64 %t49, i64 %t60, i64 %t64, i64 %t65)
  ret i64 %t66
else.42:
  br label %end.43
end.43:
  br label %matched.22
next.26:
  %t69 = icmp eq i64 %t24, 0
  br i1 %t69, label %case.67, label %next.68
case.67:
  br label %matched.22
next.68:
  %t70 = call i64 @kern_string_literal(ptr @.string.1149, i64 15)
  call void @kern_panic(i64 %t70)
  unreachable
matched.22:
  br label %end.15
else.14:
  br label %end.15
end.15:
  %t71 = load i64, ptr %slot1
  %t72 = load i64, ptr %slot2
  %t73 = call i64 @"k.Generator.expression"(i64 %t71, i64 %t72)
  store i64 %t73, ptr %slot74
  %t75 = load i64, ptr %slot74
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr { i64, i64 }, ptr %t76, i32 0, i32 1
  %t78 = load i64, ptr %t77
  store i64 %t78, ptr %slot79
  %t80 = load i64, ptr %slot1
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t81, i32 0, i32 1
  %t83 = load i64, ptr %t82
  %t84 = load i64, ptr %slot79
  %t85 = call i64 @kern_map_contains(i64 %t83, i64 %t84)
  %t86 = icmp ne i64 %t85, 0
  br i1 %t86, label %then.87, label %else.88
then.87:
  %t90 = load i64, ptr %slot1
  %t91 = load i64, ptr %slot79
  %t92 = load i64, ptr %slot3
  %t93 = call i64 @"k.Generator.method_signature"(i64 %t90, i64 %t91, i64 %t92)
  store i64 %t93, ptr %slot94
  %t95 = load i64, ptr %slot94
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = load i64, ptr %t96
  %t98 = icmp ne i64 %t97, 0
  br i1 %t98, label %present.100, label %missing.99
missing.99:
  %t101 = load i64, ptr %slot1
  %t102 = load i64, ptr %slot79
  %t103 = load i64, ptr %slot3
  %t104 = call i64 @"k.Generator.no_method"(i64 %t101, i64 %t102, i64 %t103)
  ret i64 %t104
present.100:
  %t105 = inttoptr i64 %t95 to ptr
  %t106 = getelementptr { i64, i64 }, ptr %t105, i32 0, i32 1
  %t107 = load i64, ptr %t106
  store i64 %t107, ptr %slot108
  %t109 = load i64, ptr %slot108
  %t110 = inttoptr i64 %t109 to ptr
  %t111 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t110, i32 0, i32 1
  %t112 = load i64, ptr %t111
  %t113 = call i64 @kern_list_get(i64 %t112, i64 0)
  %t114 = inttoptr i64 %t113 to ptr
  %t115 = getelementptr { i64, i64, i64, i64 }, ptr %t114, i32 0, i32 3
  %t116 = load i64, ptr %t115
  %t117 = icmp ne i64 %t116, 0
  br i1 %t117, label %then.118, label %else.119
then.118:
  %t121 = load i64, ptr %slot1
  %t122 = load i64, ptr %slot3
  %t123 = call i64 @kern_string_literal(ptr @.string.1150, i64 56)
  %t124 = call i64 @kern_string_concat(i64 %t122, i64 %t123)
  %t125 = call i64 @"k.Generator.fail"(i64 %t121, i64 %t124)
  br label %end.120
else.119:
  br label %end.120
end.120:
  %t126 = load i64, ptr %slot1
  %t127 = load i64, ptr %slot108
  %t128 = load i64, ptr %slot74
  %t129 = load i64, ptr %slot4
  %t130 = load i64, ptr %slot3
  %t131 = call i64 @"k.Generator.call_method"(i64 %t126, i64 %t127, i64 %t128, i64 %t129, i64 %t130)
  ret i64 %t131
else.88:
  br label %end.89
end.89:
  %t132 = call i64 @kern_list_new()
  %t133 = load i64, ptr %slot74
  %t134 = inttoptr i64 %t133 to ptr
  %t135 = getelementptr { i64, i64 }, ptr %t134, i32 0, i32 0
  %t136 = load i64, ptr %t135
  call void @kern_list_append(i64 %t132, i64 %t136)
  store i64 %t132, ptr %slot137
  %t138 = call i64 @kern_list_new()
  store i64 %t138, ptr %slot139
  %t140 = call i64 @kern_list_new()
  store i64 %t140, ptr %slot141
  %t143 = load i64, ptr %slot4
  store i64 0, ptr %slot142
  %t144 = call i64 @kern_list_length(i64 %t143)
  br label %for.145
for.145:
  %t149 = load i64, ptr %slot142
  %t150 = icmp slt i64 %t149, %t144
  br i1 %t150, label %body.146, label %done.148
body.146:
  %t151 = call i64 @kern_list_get(i64 %t143, i64 %t149)
  store i64 %t151, ptr %slot152
  %t153 = load i64, ptr %slot1
  %t154 = load i64, ptr %slot152
  %t155 = inttoptr i64 %t154 to ptr
  %t156 = getelementptr { i64, i64 }, ptr %t155, i32 0, i32 1
  %t157 = load i64, ptr %t156
  %t158 = call i64 @"k.Generator.expression"(i64 %t153, i64 %t157)
  store i64 %t158, ptr %slot159
  %t160 = load i64, ptr %slot137
  %t161 = load i64, ptr %slot159
  %t162 = inttoptr i64 %t161 to ptr
  %t163 = getelementptr { i64, i64 }, ptr %t162, i32 0, i32 0
  %t164 = load i64, ptr %t163
  call void @kern_list_append(i64 %t160, i64 %t164)
  %t165 = load i64, ptr %slot139
  %t166 = load i64, ptr %slot159
  %t167 = inttoptr i64 %t166 to ptr
  %t168 = getelementptr { i64, i64 }, ptr %t167, i32 0, i32 1
  %t169 = load i64, ptr %t168
  call void @kern_list_append(i64 %t165, i64 %t169)
  %t170 = load i64, ptr %slot141
  %t171 = load i64, ptr %slot159
  call void @kern_list_append(i64 %t170, i64 %t171)
  br label %step.147
step.147:
  %t172 = load i64, ptr %slot142
  %t173 = add i64 %t172, 1
  store i64 %t173, ptr %slot142
  br label %for.145
done.148:
  %t175 = load i64, ptr %slot79
  %t176 = call i64 @kern_string_literal(ptr @.string.1151, i64 6)
  %t177 = call i64 @kern_string_compare(i64 %t175, i64 %t176)
  %t178 = icmp eq i64 %t177, 0
  %t179 = zext i1 %t178 to i64
  store i64 %t179, ptr %slot174
  %t180 = icmp ne i64 %t179, 0
  br i1 %t180, label %right.181, label %logic.182
right.181:
  %t183 = load i64, ptr %slot3
  %t184 = call i64 @kern_string_literal(ptr @.string.1152, i64 4)
  %t185 = call i64 @kern_string_compare(i64 %t183, i64 %t184)
  %t186 = icmp eq i64 %t185, 0
  %t187 = zext i1 %t186 to i64
  store i64 %t187, ptr %slot174
  br label %logic.182
logic.182:
  %t188 = load i64, ptr %slot174
  %t189 = icmp ne i64 %t188, 0
  br i1 %t189, label %then.190, label %else.191
then.190:
  %t193 = load i64, ptr %slot1
  %t194 = load i64, ptr %slot3
  %t195 = load i64, ptr %slot139
  %t196 = call i64 @"k.Generator.arity"(i64 %t193, i64 %t194, i64 %t195, i64 1)
  %t197 = load i64, ptr %slot1
  %t198 = call i64 @kern_string_literal(ptr @.string.1153, i64 3)
  %t199 = load i64, ptr %slot139
  %t200 = call i64 @kern_list_get(i64 %t199, i64 0)
  %t201 = call i64 @"k.Generator.check"(i64 %t197, i64 %t198, i64 %t200)
  %t202 = load i64, ptr %slot1
  %t203 = call i64 @kern_string_literal(ptr @.string.1154, i64 16)
  %t204 = load i64, ptr %slot137
  %t205 = call i64 @"k.Generator.call"(i64 %t202, i64 %t203, i64 %t204)
  %t206 = call i64 @kern_string_literal(ptr @.string.1155, i64 3)
  %t207 = call i64 @kern_allocate(i64 16)
  %t208 = inttoptr i64 %t207 to ptr
  %t209 = getelementptr { i64, i64 }, ptr %t208, i32 0, i32 0
  store i64 %t205, ptr %t209
  %t210 = getelementptr { i64, i64 }, ptr %t208, i32 0, i32 1
  store i64 %t206, ptr %t210
  ret i64 %t207
else.191:
  br label %end.192
end.192:
  %t212 = load i64, ptr %slot79
  %t213 = call i64 @kern_string_literal(ptr @.string.1156, i64 6)
  %t214 = call i64 @kern_string_compare(i64 %t212, i64 %t213)
  %t215 = icmp eq i64 %t214, 0
  %t216 = zext i1 %t215 to i64
  store i64 %t216, ptr %slot211
  %t217 = icmp ne i64 %t216, 0
  br i1 %t217, label %right.218, label %logic.219
right.218:
  %t220 = load i64, ptr %slot3
  %t221 = call i64 @kern_string_literal(ptr @.string.1157, i64 5)
  %t222 = call i64 @kern_string_compare(i64 %t220, i64 %t221)
  %t223 = icmp eq i64 %t222, 0
  %t224 = zext i1 %t223 to i64
  store i64 %t224, ptr %slot211
  br label %logic.219
logic.219:
  %t225 = load i64, ptr %slot211
  %t226 = icmp ne i64 %t225, 0
  br i1 %t226, label %then.227, label %else.228
then.227:
  %t230 = load i64, ptr %slot1
  %t231 = load i64, ptr %slot3
  %t232 = load i64, ptr %slot139
  %t233 = call i64 @"k.Generator.arity"(i64 %t230, i64 %t231, i64 %t232, i64 2)
  %t234 = load i64, ptr %slot1
  %t235 = call i64 @kern_string_literal(ptr @.string.1158, i64 3)
  %t236 = load i64, ptr %slot139
  %t237 = call i64 @kern_list_get(i64 %t236, i64 0)
  %t238 = call i64 @"k.Generator.check"(i64 %t234, i64 %t235, i64 %t237)
  %t239 = load i64, ptr %slot1
  %t240 = call i64 @kern_string_literal(ptr @.string.1159, i64 3)
  %t241 = load i64, ptr %slot139
  %t242 = call i64 @kern_list_get(i64 %t241, i64 1)
  %t243 = call i64 @"k.Generator.check"(i64 %t239, i64 %t240, i64 %t242)
  %t244 = load i64, ptr %slot1
  %t245 = call i64 @kern_string_literal(ptr @.string.1160, i64 17)
  %t246 = load i64, ptr %slot137
  %t247 = call i64 @"k.Generator.call"(i64 %t244, i64 %t245, i64 %t246)
  %t248 = call i64 @kern_string_literal(ptr @.string.1161, i64 6)
  %t249 = call i64 @kern_allocate(i64 16)
  %t250 = inttoptr i64 %t249 to ptr
  %t251 = getelementptr { i64, i64 }, ptr %t250, i32 0, i32 0
  store i64 %t247, ptr %t251
  %t252 = getelementptr { i64, i64 }, ptr %t250, i32 0, i32 1
  store i64 %t248, ptr %t252
  ret i64 %t249
else.228:
  br label %end.229
end.229:
  %t254 = load i64, ptr %slot79
  %t255 = call i64 @kern_string_literal(ptr @.string.1162, i64 5)
  %t256 = call i64 @"k.starts_with"(i64 %t254, i64 %t255)
  store i64 %t256, ptr %slot253
  %t257 = icmp ne i64 %t256, 0
  br i1 %t257, label %right.258, label %logic.259
right.258:
  %t260 = load i64, ptr %slot3
  %t261 = call i64 @kern_string_literal(ptr @.string.1163, i64 6)
  %t262 = call i64 @kern_string_compare(i64 %t260, i64 %t261)
  %t263 = icmp eq i64 %t262, 0
  %t264 = zext i1 %t263 to i64
  store i64 %t264, ptr %slot253
  br label %logic.259
logic.259:
  %t265 = load i64, ptr %slot253
  %t266 = icmp ne i64 %t265, 0
  br i1 %t266, label %then.267, label %else.268
then.267:
  %t270 = load i64, ptr %slot1
  %t271 = load i64, ptr %slot3
  %t272 = load i64, ptr %slot139
  %t273 = call i64 @"k.Generator.arity"(i64 %t270, i64 %t271, i64 %t272, i64 1)
  %t274 = load i64, ptr %slot79
  %t275 = call i64 @kern_string_literal(ptr @.string.1164, i64 5)
  %t276 = call i64 @"k.inner_type"(i64 %t274, i64 %t275)
  store i64 %t276, ptr %slot277
  %t278 = load i64, ptr %slot1
  %t279 = load i64, ptr %slot141
  %t280 = call i64 @kern_list_get(i64 %t279, i64 0)
  %t281 = load i64, ptr %slot277
  %t282 = call i64 @"k.Generator.coerce"(i64 %t278, i64 %t280, i64 %t281)
  store i64 %t282, ptr %slot283
  %t284 = load i64, ptr %slot1
  %t285 = call i64 @kern_string_literal(ptr @.string.1165, i64 16)
  %t286 = call i64 @kern_list_new()
  %t287 = load i64, ptr %slot74
  %t288 = inttoptr i64 %t287 to ptr
  %t289 = getelementptr { i64, i64 }, ptr %t288, i32 0, i32 0
  %t290 = load i64, ptr %t289
  call void @kern_list_append(i64 %t286, i64 %t290)
  %t291 = load i64, ptr %slot1
  %t292 = load i64, ptr %slot283
  %t293 = call i64 @"k.Generator.box"(i64 %t291, i64 %t292)
  call void @kern_list_append(i64 %t286, i64 %t293)
  %t294 = call i64 @"k.Generator.call"(i64 %t284, i64 %t285, i64 %t286)
  %t295 = call i64 @kern_string_literal(ptr @.string.1166, i64 1)
  %t296 = call i64 @kern_string_literal(ptr @.string.1167, i64 4)
  %t297 = call i64 @kern_allocate(i64 16)
  %t298 = inttoptr i64 %t297 to ptr
  %t299 = getelementptr { i64, i64 }, ptr %t298, i32 0, i32 0
  store i64 %t295, ptr %t299
  %t300 = getelementptr { i64, i64 }, ptr %t298, i32 0, i32 1
  store i64 %t296, ptr %t300
  ret i64 %t297
else.268:
  br label %end.269
end.269:
  %t302 = load i64, ptr %slot79
  %t303 = call i64 @kern_string_literal(ptr @.string.1168, i64 5)
  %t304 = call i64 @"k.starts_with"(i64 %t302, i64 %t303)
  store i64 %t304, ptr %slot301
  %t305 = icmp ne i64 %t304, 0
  br i1 %t305, label %right.306, label %logic.307
right.306:
  %t308 = load i64, ptr %slot3
  %t309 = call i64 @kern_string_literal(ptr @.string.1169, i64 3)
  %t310 = call i64 @kern_string_compare(i64 %t308, i64 %t309)
  %t311 = icmp eq i64 %t310, 0
  %t312 = zext i1 %t311 to i64
  store i64 %t312, ptr %slot301
  br label %logic.307
logic.307:
  %t313 = load i64, ptr %slot301
  %t314 = icmp ne i64 %t313, 0
  br i1 %t314, label %then.315, label %else.316
then.315:
  %t318 = load i64, ptr %slot1
  %t319 = load i64, ptr %slot3
  %t320 = load i64, ptr %slot139
  %t321 = call i64 @"k.Generator.arity"(i64 %t318, i64 %t319, i64 %t320, i64 0)
  %t322 = load i64, ptr %slot1
  %t323 = load i64, ptr %slot1
  %t324 = call i64 @kern_string_literal(ptr @.string.1170, i64 13)
  %t325 = load i64, ptr %slot137
  %t326 = call i64 @"k.Generator.call"(i64 %t323, i64 %t324, i64 %t325)
  %t327 = load i64, ptr %slot79
  %t328 = call i64 @kern_string_literal(ptr @.string.1171, i64 5)
  %t329 = call i64 @"k.inner_type"(i64 %t327, i64 %t328)
  %t330 = call i64 @"k.Generator.unbox"(i64 %t322, i64 %t326, i64 %t329)
  ret i64 %t330
else.316:
  br label %end.317
end.317:
  %t332 = load i64, ptr %slot79
  %t333 = call i64 @kern_string_literal(ptr @.string.1172, i64 4)
  %t334 = call i64 @"k.starts_with"(i64 %t332, i64 %t333)
  store i64 %t334, ptr %slot331
  %t335 = icmp ne i64 %t334, 0
  br i1 %t335, label %right.336, label %logic.337
right.336:
  %t338 = load i64, ptr %slot3
  %t339 = call i64 @kern_string_literal(ptr @.string.1173, i64 8)
  %t340 = call i64 @kern_string_compare(i64 %t338, i64 %t339)
  %t341 = icmp eq i64 %t340, 0
  %t342 = zext i1 %t341 to i64
  store i64 %t342, ptr %slot331
  br label %logic.337
logic.337:
  %t343 = load i64, ptr %slot331
  %t344 = icmp ne i64 %t343, 0
  br i1 %t344, label %then.345, label %else.346
then.345:
  %t348 = load i64, ptr %slot1
  %t349 = load i64, ptr %slot3
  %t350 = load i64, ptr %slot139
  %t351 = call i64 @"k.Generator.arity"(i64 %t348, i64 %t349, i64 %t350, i64 1)
  %t352 = load i64, ptr %slot1
  %t353 = call i64 @kern_string_literal(ptr @.string.1174, i64 6)
  %t354 = load i64, ptr %slot139
  %t355 = call i64 @kern_list_get(i64 %t354, i64 0)
  %t356 = call i64 @"k.Generator.check"(i64 %t352, i64 %t353, i64 %t355)
  %t357 = load i64, ptr %slot1
  %t358 = call i64 @kern_string_literal(ptr @.string.1175, i64 17)
  %t359 = load i64, ptr %slot137
  %t360 = call i64 @"k.Generator.call"(i64 %t357, i64 %t358, i64 %t359)
  %t361 = call i64 @kern_string_literal(ptr @.string.1176, i64 4)
  %t362 = call i64 @kern_allocate(i64 16)
  %t363 = inttoptr i64 %t362 to ptr
  %t364 = getelementptr { i64, i64 }, ptr %t363, i32 0, i32 0
  store i64 %t360, ptr %t364
  %t365 = getelementptr { i64, i64 }, ptr %t363, i32 0, i32 1
  store i64 %t361, ptr %t365
  ret i64 %t362
else.346:
  br label %end.347
end.347:
  %t367 = load i64, ptr %slot79
  %t368 = call i64 @kern_string_literal(ptr @.string.1177, i64 4)
  %t369 = call i64 @"k.starts_with"(i64 %t367, i64 %t368)
  store i64 %t369, ptr %slot366
  %t370 = icmp ne i64 %t369, 0
  br i1 %t370, label %right.371, label %logic.372
right.371:
  %t373 = load i64, ptr %slot3
  %t374 = call i64 @kern_string_literal(ptr @.string.1178, i64 4)
  %t375 = call i64 @kern_string_compare(i64 %t373, i64 %t374)
  %t376 = icmp eq i64 %t375, 0
  %t377 = zext i1 %t376 to i64
  store i64 %t377, ptr %slot366
  br label %logic.372
logic.372:
  %t378 = load i64, ptr %slot366
  %t379 = icmp ne i64 %t378, 0
  br i1 %t379, label %then.380, label %else.381
then.380:
  %t383 = load i64, ptr %slot1
  %t384 = load i64, ptr %slot3
  %t385 = load i64, ptr %slot139
  %t386 = call i64 @"k.Generator.arity"(i64 %t383, i64 %t384, i64 %t385, i64 0)
  %t387 = load i64, ptr %slot1
  %t388 = call i64 @kern_string_literal(ptr @.string.1179, i64 13)
  %t389 = load i64, ptr %slot137
  %t390 = call i64 @"k.Generator.call"(i64 %t387, i64 %t388, i64 %t389)
  %t391 = call i64 @kern_string_literal(ptr @.string.1180, i64 12)
  %t392 = call i64 @kern_allocate(i64 16)
  %t393 = inttoptr i64 %t392 to ptr
  %t394 = getelementptr { i64, i64 }, ptr %t393, i32 0, i32 0
  store i64 %t390, ptr %t394
  %t395 = getelementptr { i64, i64 }, ptr %t393, i32 0, i32 1
  store i64 %t391, ptr %t395
  ret i64 %t392
else.381:
  br label %end.382
end.382:
  %t396 = load i64, ptr %slot1
  %t397 = load i64, ptr %slot79
  %t398 = call i64 @kern_string_literal(ptr @.string.1181, i64 15)
  %t399 = call i64 @kern_string_concat(i64 %t397, i64 %t398)
  %t400 = load i64, ptr %slot3
  %t401 = call i64 @kern_string_concat(i64 %t399, i64 %t400)
  %t402 = call i64 @"k.Generator.fail"(i64 %t396, i64 %t401)
  %t403 = load i64, ptr %slot74
  ret i64 %t403
}

define internal i64 @"k.Generator.no_method"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_literal(ptr @.string.1182, i64 15)
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot3
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Generator.fail"(i64 %t4, i64 %t9)
  %t11 = call i64 @kern_string_literal(ptr @.string.1183, i64 0)
  %t12 = call i64 @kern_string_literal(ptr @.string.1184, i64 0)
  %t13 = call i64 @kern_allocate(i64 16)
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64 }, ptr %t14, i32 0, i32 0
  store i64 %t11, ptr %t15
  %t16 = getelementptr { i64, i64 }, ptr %t14, i32 0, i32 1
  store i64 %t12, ptr %t16
  ret i64 %t13
}

define internal i64 @"k.Generator.call_method"(i64 %p0, i64 %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot7 = alloca i64
  %slot8 = alloca i64
  %slot20 = alloca i64
  %slot32 = alloca i64
  %slot33 = alloca i64
  %slot47 = alloca i64
  %slot67 = alloca i64
  %slot78 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  %t6 = call i64 @kern_list_new()
  store i64 %t6, ptr %slot7
  %t9 = load i64, ptr %slot2
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 1
  %t12 = load i64, ptr %t11
  %t13 = call i64 @kern_list_length(i64 %t12)
  store i64 1, ptr %slot8
  br label %for.14
for.14:
  %t18 = load i64, ptr %slot8
  %t19 = icmp slt i64 %t18, %t13
  br i1 %t19, label %body.15, label %done.17
body.15:
  store i64 %t18, ptr %slot20
  %t21 = load i64, ptr %slot7
  %t22 = load i64, ptr %slot2
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t23, i32 0, i32 1
  %t25 = load i64, ptr %t24
  %t26 = load i64, ptr %slot20
  %t27 = call i64 @kern_list_get(i64 %t25, i64 %t26)
  call void @kern_list_append(i64 %t21, i64 %t27)
  br label %step.16
step.16:
  %t28 = load i64, ptr %slot8
  %t29 = add i64 %t28, 1
  store i64 %t29, ptr %slot8
  br label %for.14
done.17:
  %t30 = call i64 @kern_list_new()
  %t31 = load i64, ptr %slot3
  call void @kern_list_append(i64 %t30, i64 %t31)
  store i64 %t30, ptr %slot32
  %t34 = load i64, ptr %slot1
  %t35 = load i64, ptr %slot7
  %t36 = load i64, ptr %slot4
  %t37 = load i64, ptr %slot5
  %t38 = call i64 @"k.Generator.arrange"(i64 %t34, i64 %t35, i64 %t36, i64 %t37)
  store i64 0, ptr %slot33
  %t39 = call i64 @kern_list_length(i64 %t38)
  br label %for.40
for.40:
  %t44 = load i64, ptr %slot33
  %t45 = icmp slt i64 %t44, %t39
  br i1 %t45, label %body.41, label %done.43
body.41:
  %t46 = call i64 @kern_list_get(i64 %t38, i64 %t44)
  store i64 %t46, ptr %slot47
  %t48 = load i64, ptr %slot32
  %t49 = load i64, ptr %slot47
  call void @kern_list_append(i64 %t48, i64 %t49)
  br label %step.42
step.42:
  %t50 = load i64, ptr %slot33
  %t51 = add i64 %t50, 1
  store i64 %t51, ptr %slot33
  br label %for.40
done.43:
  %t52 = load i64, ptr %slot1
  %t53 = load i64, ptr %slot2
  %t54 = load i64, ptr %slot32
  %t55 = call i64 @"k.Generator.needs_instance"(i64 %t52, i64 %t53, i64 %t54)
  %t56 = icmp ne i64 %t55, 0
  br i1 %t56, label %then.57, label %else.58
then.57:
  %t60 = load i64, ptr %slot1
  %t61 = load i64, ptr %slot3
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr { i64, i64 }, ptr %t62, i32 0, i32 1
  %t64 = load i64, ptr %t63
  %t65 = call i64 @"k.Generator.plain_type"(i64 %t60, i64 %t64)
  %t66 = call i64 @"k.untracked_type"(i64 %t65)
  store i64 %t66, ptr %slot67
  %t68 = load i64, ptr %slot1
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t69, i32 0, i32 8
  %t71 = load i64, ptr %t70
  %t72 = load i64, ptr %slot67
  %t73 = call i64 @kern_string_literal(ptr @.string.1185, i64 1)
  %t74 = call i64 @kern_string_concat(i64 %t72, i64 %t73)
  %t75 = load i64, ptr %slot5
  %t76 = call i64 @kern_string_concat(i64 %t74, i64 %t75)
  %t77 = call i64 @kern_map_get(i64 %t71, i64 %t76)
  store i64 %t77, ptr %slot78
  %t79 = load i64, ptr %slot1
  %t80 = load i64, ptr %slot1
  %t81 = load i64, ptr %slot78
  %t82 = load i64, ptr %slot2
  %t83 = load i64, ptr %slot67
  %t84 = call i64 @kern_string_literal(ptr @.string.1186, i64 1)
  %t85 = call i64 @kern_string_concat(i64 %t83, i64 %t84)
  %t86 = load i64, ptr %slot5
  %t87 = call i64 @kern_string_concat(i64 %t85, i64 %t86)
  %t88 = load i64, ptr %slot32
  %t89 = call i64 @"k.Generator.instance"(i64 %t80, i64 %t81, i64 %t82, i64 %t87, i64 %t88)
  %t90 = load i64, ptr %slot32
  %t91 = call i64 @"k.Generator.call_signature"(i64 %t79, i64 %t89, i64 %t90)
  ret i64 %t91
else.58:
  br label %end.59
end.59:
  %t92 = load i64, ptr %slot1
  %t93 = load i64, ptr %slot2
  %t94 = load i64, ptr %slot32
  %t95 = call i64 @"k.Generator.call_signature"(i64 %t92, i64 %t93, i64 %t94)
  ret i64 %t95
}

define internal i64 @"k.Generator.arity"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @kern_list_length(i64 %t5)
  %t7 = load i64, ptr %slot4
  %t8 = icmp ne i64 %t6, %t7
  %t9 = zext i1 %t8 to i64
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot1
  %t15 = load i64, ptr %slot2
  %t16 = call i64 @kern_string_literal(ptr @.string.1187, i64 7)
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = load i64, ptr %slot4
  %t19 = call i64 @kern_string_from_int(i64 %t18)
  %t20 = call i64 @kern_string_concat(i64 %t17, i64 %t19)
  %t21 = call i64 @kern_string_literal(ptr @.string.1188, i64 10)
  %t22 = call i64 @kern_string_concat(i64 %t20, i64 %t21)
  %t23 = call i64 @"k.Generator.fail"(i64 %t14, i64 %t22)
  br label %end.13
else.12:
  br label %end.13
end.13:
  ret i64 0
}

define internal i64 @"k.generate"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot52 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_map_new()
  %t6 = call i64 @kern_map_new()
  %t7 = call i64 @kern_map_new()
  %t8 = call i64 @kern_list_new()
  %t9 = call i64 @kern_map_new()
  %t10 = call i64 @kern_map_new()
  %t11 = call i64 @kern_map_new()
  %t12 = call i64 @kern_map_new()
  %t13 = call i64 @kern_map_new()
  %t14 = call i64 @kern_list_new()
  %t15 = call i64 @kern_list_new()
  %t16 = call i64 @kern_list_new()
  %t17 = call i64 @kern_list_new()
  %t18 = call i64 @kern_list_new()
  %t19 = call i64 @kern_list_new()
  %t20 = call i64 @kern_list_new()
  %t21 = call i64 @kern_string_literal(ptr @.string.1189, i64 4)
  %t22 = load i64, ptr %slot3
  %t23 = call i64 @kern_map_new()
  %t24 = call i64 @kern_allocate(i64 208)
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 0
  store i64 %t4, ptr %t26
  %t27 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 1
  store i64 %t5, ptr %t27
  %t28 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 2
  store i64 %t6, ptr %t28
  %t29 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 3
  store i64 %t7, ptr %t29
  %t30 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 4
  store i64 %t8, ptr %t30
  %t31 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 5
  store i64 %t9, ptr %t31
  %t32 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 6
  store i64 %t10, ptr %t32
  %t33 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 7
  store i64 %t11, ptr %t33
  %t34 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 8
  store i64 %t12, ptr %t34
  %t35 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 9
  store i64 %t13, ptr %t35
  %t36 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 10
  store i64 %t14, ptr %t36
  %t37 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 11
  store i64 %t15, ptr %t37
  %t38 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 12
  store i64 %t16, ptr %t38
  %t39 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 13
  store i64 %t17, ptr %t39
  %t40 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 14
  store i64 %t18, ptr %t40
  %t41 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 15
  store i64 %t19, ptr %t41
  %t42 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 16
  store i64 %t20, ptr %t42
  %t43 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 17
  store i64 0, ptr %t43
  %t44 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 18
  store i64 0, ptr %t44
  %t45 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 19
  store i64 %t21, ptr %t45
  %t46 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 20
  store i64 0, ptr %t46
  %t47 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 21
  store i64 0, ptr %t47
  %t48 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 22
  store i64 %t22, ptr %t48
  %t49 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 23
  store i64 %t23, ptr %t49
  %t50 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 24
  store i64 0, ptr %t50
  %t51 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 25
  store i64 0, ptr %t51
  store i64 %t24, ptr %slot52
  %t53 = load i64, ptr %slot52
  %t54 = load i64, ptr %slot1
  %t55 = call i64 @"k.Generator.generate"(i64 %t53, i64 %t54)
  ret i64 %t55
}

define internal i64 @"k.expression"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_allocate(i64 16)
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64 }, ptr %t6, i32 0, i32 0
  store i64 %t3, ptr %t7
  %t8 = getelementptr { i64, i64 }, ptr %t6, i32 0, i32 1
  store i64 %t4, ptr %t8
  ret i64 %t5
}

define internal i64 @"k.statement"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_allocate(i64 16)
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64 }, ptr %t6, i32 0, i32 0
  store i64 %t3, ptr %t7
  %t8 = getelementptr { i64, i64 }, ptr %t6, i32 0, i32 1
  store i64 %t4, ptr %t8
  ret i64 %t5
}

define internal i64 @"k.Parser.fail"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot12 = alloca i64
  %slot17 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64 }, ptr %t8, i32 0, i32 2
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_list_get(i64 %t6, i64 %t10)
  store i64 %t11, ptr %slot12
  %t13 = load i64, ptr %slot12
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t14, i32 0, i32 0
  %t16 = load i64, ptr %t15
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot12
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t19, i32 0, i32 1
  %t21 = load i64, ptr %t20
  %t22 = call i64 @kern_string_literal(ptr @.string.1190, i64 0)
  %t23 = call i64 @kern_string_compare(i64 %t21, i64 %t22)
  %t24 = icmp ne i64 %t23, 0
  %t25 = zext i1 %t24 to i64
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %then.27, label %else.28
then.27:
  %t30 = load i64, ptr %slot17
  %t31 = call i64 @kern_string_literal(ptr @.string.1191, i64 2)
  %t32 = call i64 @kern_string_concat(i64 %t30, i64 %t31)
  %t33 = load i64, ptr %slot12
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t34, i32 0, i32 1
  %t36 = load i64, ptr %t35
  %t37 = call i64 @kern_string_concat(i64 %t32, i64 %t36)
  %t38 = call i64 @kern_string_literal(ptr @.string.1192, i64 1)
  %t39 = call i64 @kern_string_concat(i64 %t37, i64 %t38)
  store i64 %t39, ptr %slot17
  br label %end.29
else.28:
  br label %end.29
end.29:
  %t40 = load i64, ptr %slot1
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr { i64, i64, i64 }, ptr %t41, i32 0, i32 1
  %t43 = load i64, ptr %t42
  %t44 = call i64 @kern_string_literal(ptr @.string.1193, i64 1)
  %t45 = call i64 @kern_string_concat(i64 %t43, i64 %t44)
  %t46 = load i64, ptr %slot12
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t47, i32 0, i32 4
  %t49 = load i64, ptr %t48
  %t50 = call i64 @kern_string_from_int(i64 %t49)
  %t51 = call i64 @kern_string_concat(i64 %t45, i64 %t50)
  %t52 = call i64 @kern_string_literal(ptr @.string.1194, i64 1)
  %t53 = call i64 @kern_string_concat(i64 %t51, i64 %t52)
  %t54 = load i64, ptr %slot12
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t55, i32 0, i32 5
  %t57 = load i64, ptr %t56
  %t58 = call i64 @kern_string_from_int(i64 %t57)
  %t59 = call i64 @kern_string_concat(i64 %t53, i64 %t58)
  %t60 = call i64 @kern_string_literal(ptr @.string.1195, i64 2)
  %t61 = call i64 @kern_string_concat(i64 %t59, i64 %t60)
  %t62 = load i64, ptr %slot2
  %t63 = call i64 @kern_string_concat(i64 %t61, i64 %t62)
  %t64 = call i64 @kern_string_literal(ptr @.string.1196, i64 8)
  %t65 = call i64 @kern_string_concat(i64 %t63, i64 %t64)
  %t66 = load i64, ptr %slot17
  %t67 = call i64 @kern_string_concat(i64 %t65, i64 %t66)
  %t68 = call i64 @kern_string_literal(ptr @.string.1197, i64 1)
  %t69 = call i64 @kern_string_concat(i64 %t67, i64 %t68)
  call void @kern_print_error(i64 %t69)
  call void @kern_exit(i64 1)
  ret i64 0
}

define internal i64 @"k.Parser.peek"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64 }, ptr %t3, i32 0, i32 0
  %t5 = load i64, ptr %t4
  %t6 = load i64, ptr %slot1
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr { i64, i64, i64 }, ptr %t7, i32 0, i32 2
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_list_get(i64 %t5, i64 %t9)
  ret i64 %t10
}

define internal i64 @"k.Parser.peek_at"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot9 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64 }, ptr %t4, i32 0, i32 2
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot2
  %t8 = add i64 %t6, %t7
  store i64 %t8, ptr %slot9
  %t10 = load i64, ptr %slot9
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64, i64 }, ptr %t12, i32 0, i32 0
  %t14 = load i64, ptr %t13
  %t15 = call i64 @kern_list_length(i64 %t14)
  %t16 = icmp sge i64 %t10, %t15
  %t17 = zext i1 %t16 to i64
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %then.19, label %else.20
then.19:
  %t22 = load i64, ptr %slot1
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr { i64, i64, i64 }, ptr %t23, i32 0, i32 0
  %t25 = load i64, ptr %t24
  %t26 = call i64 @kern_list_length(i64 %t25)
  %t27 = sub i64 %t26, 1
  store i64 %t27, ptr %slot9
  br label %end.21
else.20:
  br label %end.21
end.21:
  %t28 = load i64, ptr %slot1
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr { i64, i64, i64 }, ptr %t29, i32 0, i32 0
  %t31 = load i64, ptr %t30
  %t32 = load i64, ptr %slot9
  %t33 = call i64 @kern_list_get(i64 %t31, i64 %t32)
  ret i64 %t33
}

define internal i64 @"k.Parser.line"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64 }, ptr %t3, i32 0, i32 0
  %t5 = load i64, ptr %t4
  %t6 = load i64, ptr %slot1
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr { i64, i64, i64 }, ptr %t7, i32 0, i32 2
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_list_get(i64 %t5, i64 %t9)
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t11, i32 0, i32 4
  %t13 = load i64, ptr %t12
  ret i64 %t13
}

define internal i64 @"k.Parser.advance"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64 }, ptr %t3, i32 0, i32 0
  %t5 = load i64, ptr %t4
  %t6 = load i64, ptr %slot1
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr { i64, i64, i64 }, ptr %t7, i32 0, i32 2
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_list_get(i64 %t5, i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr { i64, i64, i64 }, ptr %t13, i32 0, i32 2
  %t15 = load i64, ptr %t14
  %t16 = load i64, ptr %slot1
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr { i64, i64, i64 }, ptr %t17, i32 0, i32 0
  %t19 = load i64, ptr %t18
  %t20 = call i64 @kern_list_length(i64 %t19)
  %t21 = sub i64 %t20, 1
  %t22 = icmp slt i64 %t15, %t21
  %t23 = zext i1 %t22 to i64
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %then.25, label %else.26
then.25:
  %t28 = load i64, ptr %slot1
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr { i64, i64, i64 }, ptr %t29, i32 0, i32 2
  %t31 = load i64, ptr %t30
  %t32 = add i64 %t31, 1
  store i64 %t32, ptr %t30
  br label %end.27
else.26:
  br label %end.27
end.27:
  %t33 = load i64, ptr %slot11
  ret i64 %t33
}

define internal i64 @"k.Parser.is_kind"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @"k.Parser.peek"(i64 %t3)
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 0
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_string_compare(i64 %t7, i64 %t8)
  %t10 = icmp eq i64 %t9, 0
  %t11 = zext i1 %t10 to i64
  ret i64 %t11
}

define internal i64 @"k.Parser.is_op"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @"k.Parser.peek"(i64 %t3)
  store i64 %t4, ptr %slot5
  %t7 = load i64, ptr %slot5
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 0
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_string_literal(ptr @.string.1198, i64 8)
  %t12 = call i64 @kern_string_compare(i64 %t10, i64 %t11)
  %t13 = icmp eq i64 %t12, 0
  %t14 = zext i1 %t13 to i64
  store i64 %t14, ptr %slot6
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %right.16, label %logic.17
right.16:
  %t18 = load i64, ptr %slot5
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t19, i32 0, i32 1
  %t21 = load i64, ptr %t20
  %t22 = load i64, ptr %slot2
  %t23 = call i64 @kern_string_compare(i64 %t21, i64 %t22)
  %t24 = icmp eq i64 %t23, 0
  %t25 = zext i1 %t24 to i64
  store i64 %t25, ptr %slot6
  br label %logic.17
logic.17:
  %t26 = load i64, ptr %slot6
  ret i64 %t26
}

define internal i64 @"k.Parser.is_keyword"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @"k.Parser.peek"(i64 %t3)
  store i64 %t4, ptr %slot5
  %t7 = load i64, ptr %slot5
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 0
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_string_literal(ptr @.string.1199, i64 7)
  %t12 = call i64 @kern_string_compare(i64 %t10, i64 %t11)
  %t13 = icmp eq i64 %t12, 0
  %t14 = zext i1 %t13 to i64
  store i64 %t14, ptr %slot6
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %right.16, label %logic.17
right.16:
  %t18 = load i64, ptr %slot5
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t19, i32 0, i32 1
  %t21 = load i64, ptr %t20
  %t22 = load i64, ptr %slot2
  %t23 = call i64 @kern_string_compare(i64 %t21, i64 %t22)
  %t24 = icmp eq i64 %t23, 0
  %t25 = zext i1 %t24 to i64
  store i64 %t25, ptr %slot6
  br label %logic.17
logic.17:
  %t26 = load i64, ptr %slot6
  ret i64 %t26
}

define internal i64 @"k.Parser.accept_op"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.Parser.is_op"(i64 %t3, i64 %t4)
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %then.7, label %else.8
then.7:
  %t10 = load i64, ptr %slot1
  %t11 = call i64 @"k.Parser.advance"(i64 %t10)
  ret i64 1
else.8:
  br label %end.9
end.9:
  ret i64 0
}

define internal i64 @"k.Parser.accept_keyword"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.Parser.is_keyword"(i64 %t3, i64 %t4)
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %then.7, label %else.8
then.7:
  %t10 = load i64, ptr %slot1
  %t11 = call i64 @"k.Parser.advance"(i64 %t10)
  ret i64 1
else.8:
  br label %end.9
end.9:
  ret i64 0
}

define internal i64 @"k.Parser.expect_op"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.Parser.accept_op"(i64 %t3, i64 %t4)
  %t6 = xor i64 %t5, 1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1200, i64 10)
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.1201, i64 1)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = call i64 @"k.Parser.fail"(i64 %t11, i64 %t16)
  br label %end.10
else.9:
  br label %end.10
end.10:
  ret i64 0
}

define internal i64 @"k.Parser.expect_keyword"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @"k.Parser.accept_keyword"(i64 %t3, i64 %t4)
  %t6 = xor i64 %t5, 1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1202, i64 10)
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.1203, i64 1)
  %t16 = call i64 @kern_string_concat(i64 %t14, i64 %t15)
  %t17 = call i64 @"k.Parser.fail"(i64 %t11, i64 %t16)
  br label %end.10
else.9:
  br label %end.10
end.10:
  ret i64 0
}

define internal i64 @"k.Parser.expect_ident"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.1204, i64 10)
  %t4 = call i64 @"k.Parser.is_kind"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.advance"(i64 %t9)
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t11, i32 0, i32 1
  %t13 = load i64, ptr %t12
  ret i64 %t13
else.7:
  br label %end.8
end.8:
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_literal(ptr @.string.1205, i64 15)
  %t16 = call i64 @"k.Parser.fail"(i64 %t14, i64 %t15)
  %t17 = call i64 @kern_string_literal(ptr @.string.1206, i64 0)
  ret i64 %t17
}

define internal i64 @"k.Parser.expect_newline"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.1207, i64 7)
  %t4 = call i64 @"k.Parser.is_kind"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.advance"(i64 %t9)
  ret i64 0
else.7:
  br label %end.8
end.8:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.1208, i64 6)
  %t14 = call i64 @"k.Parser.is_kind"(i64 %t12, i64 %t13)
  store i64 %t14, ptr %slot11
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %logic.17, label %right.16
right.16:
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @kern_string_literal(ptr @.string.1209, i64 3)
  %t20 = call i64 @"k.Parser.is_kind"(i64 %t18, i64 %t19)
  store i64 %t20, ptr %slot11
  br label %logic.17
logic.17:
  %t21 = load i64, ptr %slot11
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %then.23, label %else.24
then.23:
  ret i64 0
else.24:
  br label %end.25
end.25:
  %t26 = load i64, ptr %slot1
  %t27 = call i64 @kern_string_literal(ptr @.string.1210, i64 28)
  %t28 = call i64 @"k.Parser.fail"(i64 %t26, i64 %t27)
  ret i64 0
}

define internal i64 @"k.Parser.expect_indent"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.1211, i64 6)
  %t5 = call i64 @"k.Parser.is_kind"(i64 %t3, i64 %t4)
  %t6 = xor i64 %t5, 1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1212, i64 9)
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @"k.Parser.fail"(i64 %t11, i64 %t14)
  br label %end.10
else.9:
  br label %end.10
end.10:
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @"k.Parser.advance"(i64 %t16)
  ret i64 0
}

define internal i64 @"k.Parser.skip_newlines"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  br label %while.2
while.2:
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1213, i64 7)
  %t7 = call i64 @"k.Parser.is_kind"(i64 %t5, i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %body.3, label %done.4
body.3:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.advance"(i64 %t9)
  br label %while.2
done.4:
  ret i64 0
}

define internal i64 @"k.Parser.at_block_end"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.1214, i64 6)
  %t5 = call i64 @"k.Parser.is_kind"(i64 %t3, i64 %t4)
  store i64 %t5, ptr %slot2
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %logic.8, label %right.7
right.7:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.1215, i64 3)
  %t11 = call i64 @"k.Parser.is_kind"(i64 %t9, i64 %t10)
  store i64 %t11, ptr %slot2
  br label %logic.8
logic.8:
  %t12 = load i64, ptr %slot2
  ret i64 %t12
}

define internal i64 @"k.Parser.parse_file"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_list_new()
  store i64 %t2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @"k.Parser.skip_newlines"(i64 %t4)
  br label %while.6
while.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.1216, i64 3)
  %t11 = call i64 @"k.Parser.is_kind"(i64 %t9, i64 %t10)
  %t12 = xor i64 %t11, 1
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %body.7, label %done.8
body.7:
  %t14 = load i64, ptr %slot3
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.parse_item"(i64 %t15)
  call void @kern_list_append(i64 %t14, i64 %t16)
  %t17 = load i64, ptr %slot1
  %t18 = call i64 @"k.Parser.skip_newlines"(i64 %t17)
  br label %while.6
done.8:
  %t19 = load i64, ptr %slot3
  ret i64 %t19
}

define internal i64 @"k.Parser.parse_dotted"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot5 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_list_new()
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @"k.Parser.expect_ident"(i64 %t3)
  call void @kern_list_append(i64 %t2, i64 %t4)
  store i64 %t2, ptr %slot5
  br label %while.6
while.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.1217, i64 1)
  %t11 = call i64 @"k.Parser.accept_op"(i64 %t9, i64 %t10)
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %body.7, label %done.8
body.7:
  %t13 = load i64, ptr %slot5
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.expect_ident"(i64 %t14)
  call void @kern_list_append(i64 %t13, i64 %t15)
  br label %while.6
done.8:
  %t16 = load i64, ptr %slot5
  ret i64 %t16
}

define internal i64 @"k.Parser.parse_item"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot14 = alloca i64
  %slot44 = alloca i64
  %slot78 = alloca i64
  %slot108 = alloca i64
  %slot111 = alloca i64
  %slot129 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1218, i64 4)
  %t7 = call i64 @"k.Parser.accept_keyword"(i64 %t5, i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.parse_dotted"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.1219, i64 6)
  %t17 = call i64 @"k.Parser.expect_keyword"(i64 %t15, i64 %t16)
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @"k.Parser.expect_ident"(i64 %t18)
  br label %while.20
while.20:
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @kern_string_literal(ptr @.string.1220, i64 1)
  %t25 = call i64 @"k.Parser.accept_op"(i64 %t23, i64 %t24)
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %body.21, label %done.22
body.21:
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @"k.Parser.expect_ident"(i64 %t27)
  br label %while.20
done.22:
  %t29 = load i64, ptr %slot1
  %t30 = call i64 @"k.Parser.expect_newline"(i64 %t29)
  %t31 = load i64, ptr %slot14
  %t32 = call i64 @kern_allocate(i64 16)
  %t33 = inttoptr i64 %t32 to ptr
  store i64 0, ptr %t33
  %t34 = getelementptr { i64, i64 }, ptr %t33, i32 0, i32 1
  store i64 %t31, ptr %t34
  ret i64 %t32
else.10:
  br label %end.11
end.11:
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @kern_string_literal(ptr @.string.1221, i64 6)
  %t37 = call i64 @"k.Parser.accept_keyword"(i64 %t35, i64 %t36)
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @"k.Parser.parse_dotted"(i64 %t42)
  store i64 %t43, ptr %slot44
  %t45 = load i64, ptr %slot1
  %t46 = call i64 @"k.Parser.expect_newline"(i64 %t45)
  %t47 = load i64, ptr %slot44
  %t48 = call i64 @kern_allocate(i64 16)
  %t49 = inttoptr i64 %t48 to ptr
  store i64 0, ptr %t49
  %t50 = getelementptr { i64, i64 }, ptr %t49, i32 0, i32 1
  store i64 %t47, ptr %t50
  ret i64 %t48
else.40:
  br label %end.41
end.41:
  %t51 = load i64, ptr %slot1
  %t52 = call i64 @kern_string_literal(ptr @.string.1222, i64 6)
  %t53 = call i64 @"k.Parser.is_keyword"(i64 %t51, i64 %t52)
  %t54 = icmp ne i64 %t53, 0
  br i1 %t54, label %then.55, label %else.56
then.55:
  %t58 = load i64, ptr %slot1
  %t59 = call i64 @"k.Parser.parse_struct"(i64 %t58)
  ret i64 %t59
else.56:
  br label %end.57
end.57:
  %t60 = load i64, ptr %slot1
  %t61 = call i64 @kern_string_literal(ptr @.string.1223, i64 4)
  %t62 = call i64 @"k.Parser.is_keyword"(i64 %t60, i64 %t61)
  %t63 = icmp ne i64 %t62, 0
  br i1 %t63, label %then.64, label %else.65
then.64:
  %t67 = load i64, ptr %slot1
  %t68 = call i64 @"k.Parser.parse_enum"(i64 %t67)
  ret i64 %t68
else.65:
  br label %end.66
end.66:
  %t69 = load i64, ptr %slot1
  %t70 = call i64 @kern_string_literal(ptr @.string.1224, i64 8)
  %t71 = call i64 @"k.Parser.accept_keyword"(i64 %t69, i64 %t70)
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %then.73, label %else.74
then.73:
  %t76 = load i64, ptr %slot1
  %t77 = call i64 @"k.Parser.parse_function_header"(i64 %t76)
  store i64 %t77, ptr %slot78
  %t79 = load i64, ptr %slot1
  %t80 = call i64 @"k.Parser.expect_newline"(i64 %t79)
  %t81 = load i64, ptr %slot78
  %t82 = call i64 @kern_allocate(i64 16)
  %t83 = inttoptr i64 %t82 to ptr
  store i64 4, ptr %t83
  %t84 = getelementptr { i64, i64 }, ptr %t83, i32 0, i32 1
  store i64 %t81, ptr %t84
  ret i64 %t82
else.74:
  br label %end.75
end.75:
  %t85 = load i64, ptr %slot1
  %t86 = call i64 @kern_string_literal(ptr @.string.1225, i64 8)
  %t87 = call i64 @"k.Parser.is_keyword"(i64 %t85, i64 %t86)
  %t88 = icmp ne i64 %t87, 0
  br i1 %t88, label %then.89, label %else.90
then.89:
  %t92 = load i64, ptr %slot1
  %t93 = call i64 @"k.Parser.parse_function"(i64 %t92)
  %t94 = call i64 @kern_allocate(i64 16)
  %t95 = inttoptr i64 %t94 to ptr
  store i64 3, ptr %t95
  %t96 = getelementptr { i64, i64 }, ptr %t95, i32 0, i32 1
  store i64 %t93, ptr %t96
  ret i64 %t94
else.90:
  br label %end.91
end.91:
  %t97 = load i64, ptr %slot1
  %t98 = call i64 @kern_string_literal(ptr @.string.1226, i64 7)
  %t99 = call i64 @"k.Parser.is_keyword"(i64 %t97, i64 %t98)
  %t100 = icmp ne i64 %t99, 0
  br i1 %t100, label %then.101, label %else.102
then.101:
  %t104 = load i64, ptr %slot1
  %t105 = call i64 @"k.Parser.parse_theorem"(i64 %t104)
  ret i64 %t105
else.102:
  br label %end.103
end.103:
  %t106 = load i64, ptr %slot1
  %t107 = call i64 @"k.Parser.expect_ident"(i64 %t106)
  store i64 %t107, ptr %slot108
  %t109 = call i64 @kern_allocate(i64 8)
  %t110 = inttoptr i64 %t109 to ptr
  store i64 0, ptr %t110
  store i64 %t109, ptr %slot111
  %t112 = load i64, ptr %slot1
  %t113 = call i64 @kern_string_literal(ptr @.string.1227, i64 1)
  %t114 = call i64 @"k.Parser.accept_op"(i64 %t112, i64 %t113)
  %t115 = icmp ne i64 %t114, 0
  br i1 %t115, label %then.116, label %else.117
then.116:
  %t119 = load i64, ptr %slot1
  %t120 = call i64 @"k.Parser.parse_type"(i64 %t119)
  %t121 = call i64 @kern_allocate(i64 16)
  %t122 = inttoptr i64 %t121 to ptr
  store i64 1, ptr %t122
  %t123 = getelementptr { i64, i64 }, ptr %t122, i32 0, i32 1
  store i64 %t120, ptr %t123
  store i64 %t121, ptr %slot111
  br label %end.118
else.117:
  br label %end.118
end.118:
  %t124 = load i64, ptr %slot1
  %t125 = call i64 @kern_string_literal(ptr @.string.1228, i64 1)
  %t126 = call i64 @"k.Parser.expect_op"(i64 %t124, i64 %t125)
  %t127 = load i64, ptr %slot1
  %t128 = call i64 @"k.Parser.parse_expr"(i64 %t127)
  store i64 %t128, ptr %slot129
  %t130 = load i64, ptr %slot1
  %t131 = call i64 @"k.Parser.expect_newline"(i64 %t130)
  %t132 = load i64, ptr %slot108
  %t133 = load i64, ptr %slot111
  %t134 = load i64, ptr %slot129
  %t135 = load i64, ptr %slot4
  %t136 = call i64 @kern_allocate(i64 40)
  %t137 = inttoptr i64 %t136 to ptr
  store i64 5, ptr %t137
  %t138 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t137, i32 0, i32 1
  store i64 %t132, ptr %t138
  %t139 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t137, i32 0, i32 2
  store i64 %t133, ptr %t139
  %t140 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t137, i32 0, i32 3
  store i64 %t134, ptr %t140
  %t141 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t137, i32 0, i32 4
  store i64 %t135, ptr %t141
  ret i64 %t136
}

define internal i64 @"k.Parser.parse_theorem"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot20 = alloca i64
  %slot22 = alloca i64
  %slot25 = alloca i64
  %slot26 = alloca i64
  %slot90 = alloca i64
  %slot93 = alloca i64
  %slot99 = alloca i64
  %slot107 = alloca i64
  %slot128 = alloca i64
  %slot203 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1229, i64 7)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1230, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.expect_newline"(i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.1231, i64 21)
  %t18 = call i64 @"k.Parser.expect_indent"(i64 %t16, i64 %t17)
  %t19 = call i64 @kern_list_new()
  store i64 %t19, ptr %slot20
  %t21 = call i64 @kern_list_new()
  store i64 %t21, ptr %slot22
  %t23 = call i64 @kern_allocate(i64 8)
  %t24 = inttoptr i64 %t23 to ptr
  store i64 0, ptr %t24
  store i64 %t23, ptr %slot25
  store i64 0, ptr %slot26
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @kern_string_literal(ptr @.string.1232, i64 3)
  %t29 = call i64 @"k.Parser.accept_keyword"(i64 %t27, i64 %t28)
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %then.31, label %else.32
then.31:
  %t34 = load i64, ptr %slot1
  %t35 = call i64 @"k.Parser.expect_ident"(i64 %t34)
  %t36 = call i64 @kern_string_literal(ptr @.string.1233, i64 3)
  %t37 = call i64 @kern_string_compare(i64 %t35, i64 %t36)
  %t38 = icmp ne i64 %t37, 0
  %t39 = zext i1 %t38 to i64
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %then.41, label %else.42
then.41:
  %t44 = load i64, ptr %slot1
  %t45 = call i64 @kern_string_literal(ptr @.string.1234, i64 18)
  %t46 = call i64 @"k.Parser.fail"(i64 %t44, i64 %t45)
  br label %end.43
else.42:
  br label %end.43
end.43:
  br label %while.47
while.47:
  %t50 = icmp ne i64 1, 0
  br i1 %t50, label %body.48, label %done.49
body.48:
  %t51 = load i64, ptr %slot20
  %t52 = load i64, ptr %slot1
  %t53 = call i64 @"k.Parser.expect_ident"(i64 %t52)
  call void @kern_list_append(i64 %t51, i64 %t53)
  %t54 = load i64, ptr %slot1
  %t55 = call i64 @kern_string_literal(ptr @.string.1235, i64 1)
  %t56 = call i64 @"k.Parser.expect_op"(i64 %t54, i64 %t55)
  %t57 = load i64, ptr %slot22
  %t58 = load i64, ptr %slot1
  %t59 = call i64 @"k.Parser.parse_type"(i64 %t58)
  call void @kern_list_append(i64 %t57, i64 %t59)
  %t60 = load i64, ptr %slot1
  %t61 = call i64 @kern_string_literal(ptr @.string.1236, i64 1)
  %t62 = call i64 @"k.Parser.accept_op"(i64 %t60, i64 %t61)
  %t63 = xor i64 %t62, 1
  %t64 = icmp ne i64 %t63, 0
  br i1 %t64, label %then.65, label %else.66
then.65:
  br label %done.49
else.66:
  br label %end.67
end.67:
  br label %while.47
done.49:
  %t68 = load i64, ptr %slot1
  %t69 = call i64 @kern_string_literal(ptr @.string.1237, i64 4)
  %t70 = call i64 @"k.Parser.accept_keyword"(i64 %t68, i64 %t69)
  %t71 = icmp ne i64 %t70, 0
  br i1 %t71, label %then.72, label %else.73
then.72:
  %t75 = load i64, ptr %slot1
  %t76 = call i64 @"k.Parser.parse_expr"(i64 %t75)
  %t77 = call i64 @kern_allocate(i64 16)
  %t78 = inttoptr i64 %t77 to ptr
  store i64 1, ptr %t78
  %t79 = getelementptr { i64, i64 }, ptr %t78, i32 0, i32 1
  store i64 %t76, ptr %t79
  store i64 %t77, ptr %slot25
  br label %end.74
else.73:
  br label %end.74
end.74:
  %t80 = load i64, ptr %slot1
  %t81 = call i64 @kern_string_literal(ptr @.string.1238, i64 1)
  %t82 = call i64 @"k.Parser.expect_op"(i64 %t80, i64 %t81)
  %t83 = load i64, ptr %slot1
  %t84 = call i64 @"k.Parser.expect_newline"(i64 %t83)
  %t85 = load i64, ptr %slot1
  %t86 = call i64 @kern_string_literal(ptr @.string.1239, i64 17)
  %t87 = call i64 @"k.Parser.expect_indent"(i64 %t85, i64 %t86)
  store i64 1, ptr %slot26
  br label %end.33
else.32:
  br label %end.33
end.33:
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @"k.Parser.parse_claim"(i64 %t88)
  store i64 %t89, ptr %slot90
  %t91 = load i64, ptr %slot1
  %t92 = call i64 @"k.Parser.expect_newline"(i64 %t91)
  store i64 1, ptr %slot93
  %t94 = load i64, ptr %slot26
  %t95 = icmp ne i64 %t94, 0
  br i1 %t95, label %then.96, label %else.97
then.96:
  store i64 2, ptr %slot93
  br label %end.98
else.97:
  br label %end.98
end.98:
  %t100 = load i64, ptr %slot93
  store i64 0, ptr %slot99
  br label %for.101
for.101:
  %t105 = load i64, ptr %slot99
  %t106 = icmp slt i64 %t105, %t100
  br i1 %t106, label %body.102, label %done.104
body.102:
  store i64 %t105, ptr %slot107
  %t108 = load i64, ptr %slot1
  %t109 = call i64 @kern_string_literal(ptr @.string.1240, i64 6)
  %t110 = call i64 @"k.Parser.is_kind"(i64 %t108, i64 %t109)
  %t111 = xor i64 %t110, 1
  %t112 = icmp ne i64 %t111, 0
  br i1 %t112, label %then.113, label %else.114
then.113:
  %t116 = load i64, ptr %slot1
  %t117 = call i64 @kern_string_literal(ptr @.string.1241, i64 41)
  %t118 = call i64 @"k.Parser.fail"(i64 %t116, i64 %t117)
  br label %end.115
else.114:
  br label %end.115
end.115:
  %t119 = load i64, ptr %slot1
  %t120 = call i64 @"k.Parser.advance"(i64 %t119)
  br label %step.103
step.103:
  %t121 = load i64, ptr %slot99
  %t122 = add i64 %t121, 1
  store i64 %t122, ptr %slot99
  br label %for.101
done.104:
  %t123 = load i64, ptr %slot1
  %t124 = call i64 @"k.Parser.skip_newlines"(i64 %t123)
  %t125 = load i64, ptr %slot1
  %t126 = call i64 @kern_string_literal(ptr @.string.1242, i64 5)
  %t127 = call i64 @"k.Parser.expect_keyword"(i64 %t125, i64 %t126)
  store i64 1, ptr %slot128
  %t129 = load i64, ptr %slot1
  %t130 = call i64 @kern_string_literal(ptr @.string.1243, i64 1)
  %t131 = call i64 @"k.Parser.accept_op"(i64 %t129, i64 %t130)
  %t132 = icmp ne i64 %t131, 0
  br i1 %t132, label %then.133, label %else.134
then.133:
  store i64 0, ptr %slot128
  %t136 = load i64, ptr %slot1
  %t137 = call i64 @"k.Parser.expect_newline"(i64 %t136)
  %t138 = load i64, ptr %slot1
  %t139 = call i64 @kern_string_literal(ptr @.string.1244, i64 20)
  %t140 = call i64 @"k.Parser.expect_indent"(i64 %t138, i64 %t139)
  br label %while.141
while.141:
  %t144 = icmp ne i64 1, 0
  br i1 %t144, label %body.142, label %done.143
body.142:
  %t145 = load i64, ptr %slot1
  %t146 = call i64 @"k.Parser.skip_newlines"(i64 %t145)
  %t147 = load i64, ptr %slot1
  %t148 = call i64 @"k.Parser.at_block_end"(i64 %t147)
  %t149 = icmp ne i64 %t148, 0
  br i1 %t149, label %then.150, label %else.151
then.150:
  %t153 = load i64, ptr %slot1
  %t154 = call i64 @"k.Parser.advance"(i64 %t153)
  br label %done.143
else.151:
  br label %end.152
end.152:
  %t155 = load i64, ptr %slot1
  %t156 = call i64 @"k.Parser.parse_claim"(i64 %t155)
  %t157 = load i64, ptr %slot1
  %t158 = call i64 @"k.Parser.expect_newline"(i64 %t157)
  br label %while.141
done.143:
  br label %end.135
else.134:
  %t159 = load i64, ptr %slot1
  %t160 = call i64 @"k.Parser.expect_ident"(i64 %t159)
  %t161 = call i64 @kern_string_literal(ptr @.string.1245, i64 2)
  %t162 = call i64 @kern_string_compare(i64 %t160, i64 %t161)
  %t163 = icmp ne i64 %t162, 0
  %t164 = zext i1 %t163 to i64
  %t165 = icmp ne i64 %t164, 0
  br i1 %t165, label %then.166, label %else.167
then.166:
  %t169 = load i64, ptr %slot1
  %t170 = call i64 @kern_string_literal(ptr @.string.1246, i64 42)
  %t171 = call i64 @"k.Parser.fail"(i64 %t169, i64 %t170)
  br label %end.168
else.167:
  br label %end.168
end.168:
  %t172 = load i64, ptr %slot1
  %t173 = call i64 @"k.Parser.expect_ident"(i64 %t172)
  %t174 = call i64 @kern_string_literal(ptr @.string.1247, i64 10)
  %t175 = call i64 @kern_string_compare(i64 %t173, i64 %t174)
  %t176 = icmp ne i64 %t175, 0
  %t177 = zext i1 %t176 to i64
  %t178 = icmp ne i64 %t177, 0
  br i1 %t178, label %then.179, label %else.180
then.179:
  %t182 = load i64, ptr %slot1
  %t183 = call i64 @kern_string_literal(ptr @.string.1248, i64 42)
  %t184 = call i64 @"k.Parser.fail"(i64 %t182, i64 %t183)
  br label %end.181
else.180:
  br label %end.181
end.181:
  %t185 = load i64, ptr %slot1
  %t186 = call i64 @"k.Parser.expect_newline"(i64 %t185)
  br label %end.135
end.135:
  %t187 = load i64, ptr %slot10
  %t188 = load i64, ptr %slot20
  %t189 = load i64, ptr %slot22
  %t190 = load i64, ptr %slot25
  %t191 = load i64, ptr %slot90
  %t192 = load i64, ptr %slot128
  %t193 = load i64, ptr %slot4
  %t194 = call i64 @kern_allocate(i64 56)
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 0
  store i64 %t187, ptr %t196
  %t197 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 1
  store i64 %t188, ptr %t197
  %t198 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 2
  store i64 %t189, ptr %t198
  %t199 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 3
  store i64 %t190, ptr %t199
  %t200 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 4
  store i64 %t191, ptr %t200
  %t201 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 5
  store i64 %t192, ptr %t201
  %t202 = getelementptr { i64, i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 6
  store i64 %t193, ptr %t202
  store i64 %t194, ptr %slot203
  %t204 = load i64, ptr %slot203
  %t205 = call i64 @kern_allocate(i64 16)
  %t206 = inttoptr i64 %t205 to ptr
  store i64 6, ptr %t206
  %t207 = getelementptr { i64, i64 }, ptr %t206, i32 0, i32 1
  store i64 %t204, ptr %t207
  ret i64 %t205
}

define internal i64 @"k.Parser.parse_claim"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot14 = alloca i64
  %slot19 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_expr"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1249, i64 1)
  %t7 = call i64 @"k.Parser.is_op"(i64 %t5, i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.line"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.advance"(i64 %t15)
  %t17 = load i64, ptr %slot1
  %t18 = call i64 @"k.Parser.parse_expr"(i64 %t17)
  store i64 %t18, ptr %slot19
  %t20 = call i64 @kern_string_literal(ptr @.string.1250, i64 1)
  %t21 = load i64, ptr %slot4
  %t22 = load i64, ptr %slot19
  %t23 = call i64 @kern_allocate(i64 32)
  %t24 = inttoptr i64 %t23 to ptr
  store i64 8, ptr %t24
  %t25 = getelementptr { i64, i64, i64, i64 }, ptr %t24, i32 0, i32 1
  store i64 %t20, ptr %t25
  %t26 = getelementptr { i64, i64, i64, i64 }, ptr %t24, i32 0, i32 2
  store i64 %t21, ptr %t26
  %t27 = getelementptr { i64, i64, i64, i64 }, ptr %t24, i32 0, i32 3
  store i64 %t22, ptr %t27
  %t28 = load i64, ptr %slot14
  %t29 = call i64 @"k.expression"(i64 %t23, i64 %t28)
  ret i64 %t29
else.10:
  br label %end.11
end.11:
  %t30 = load i64, ptr %slot4
  ret i64 %t30
}

define internal i64 @"k.Parser.parse_type"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot6 = alloca i64
  %slot8 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_dotted"(i64 %t2)
  %t4 = call i64 @kern_string_literal(ptr @.string.1251, i64 1)
  %t5 = call i64 @kern_string_join(i64 %t3, i64 %t4)
  store i64 %t5, ptr %slot6
  %t7 = call i64 @kern_list_new()
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.1252, i64 1)
  %t11 = call i64 @"k.Parser.accept_op"(i64 %t9, i64 %t10)
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %then.13, label %else.14
then.13:
  br label %while.16
while.16:
  %t19 = icmp ne i64 1, 0
  br i1 %t19, label %body.17, label %done.18
body.17:
  %t20 = load i64, ptr %slot8
  %t21 = load i64, ptr %slot1
  %t22 = call i64 @"k.Parser.parse_type"(i64 %t21)
  call void @kern_list_append(i64 %t20, i64 %t22)
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @kern_string_literal(ptr @.string.1253, i64 1)
  %t25 = call i64 @"k.Parser.accept_op"(i64 %t23, i64 %t24)
  %t26 = xor i64 %t25, 1
  %t27 = icmp ne i64 %t26, 0
  br i1 %t27, label %then.28, label %else.29
then.28:
  br label %done.18
else.29:
  br label %end.30
end.30:
  br label %while.16
done.18:
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @kern_string_literal(ptr @.string.1254, i64 1)
  %t33 = call i64 @"k.Parser.expect_op"(i64 %t31, i64 %t32)
  br label %end.15
else.14:
  br label %end.15
end.15:
  %t34 = load i64, ptr %slot6
  %t35 = load i64, ptr %slot8
  %t36 = call i64 @kern_allocate(i64 16)
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr { i64, i64 }, ptr %t37, i32 0, i32 0
  store i64 %t34, ptr %t38
  %t39 = getelementptr { i64, i64 }, ptr %t37, i32 0, i32 1
  store i64 %t35, ptr %t39
  ret i64 %t36
}

define internal i64 @"k.Parser.parse_field"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot7 = alloca i64
  %slot13 = alloca i64
  %slot16 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.1255, i64 7)
  %t4 = call i64 @"k.Parser.accept_keyword"(i64 %t2, i64 %t3)
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @"k.Parser.expect_ident"(i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @kern_string_literal(ptr @.string.1256, i64 1)
  %t10 = call i64 @"k.Parser.expect_op"(i64 %t8, i64 %t9)
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @"k.Parser.parse_type"(i64 %t11)
  store i64 %t12, ptr %slot13
  %t14 = call i64 @kern_allocate(i64 8)
  %t15 = inttoptr i64 %t14 to ptr
  store i64 0, ptr %t15
  store i64 %t14, ptr %slot16
  %t17 = load i64, ptr %slot1
  %t18 = call i64 @kern_string_literal(ptr @.string.1257, i64 1)
  %t19 = call i64 @"k.Parser.accept_op"(i64 %t17, i64 %t18)
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %then.21, label %else.22
then.21:
  %t24 = load i64, ptr %slot1
  %t25 = call i64 @"k.Parser.parse_expr"(i64 %t24)
  %t26 = call i64 @kern_allocate(i64 16)
  %t27 = inttoptr i64 %t26 to ptr
  store i64 1, ptr %t27
  %t28 = getelementptr { i64, i64 }, ptr %t27, i32 0, i32 1
  store i64 %t25, ptr %t28
  store i64 %t26, ptr %slot16
  br label %end.23
else.22:
  br label %end.23
end.23:
  %t29 = load i64, ptr %slot7
  %t30 = load i64, ptr %slot13
  %t31 = load i64, ptr %slot16
  %t32 = call i64 @kern_allocate(i64 24)
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64, i64 }, ptr %t33, i32 0, i32 0
  store i64 %t29, ptr %t34
  %t35 = getelementptr { i64, i64, i64 }, ptr %t33, i32 0, i32 1
  store i64 %t30, ptr %t35
  %t36 = getelementptr { i64, i64, i64 }, ptr %t33, i32 0, i32 2
  store i64 %t31, ptr %t36
  ret i64 %t32
}

define internal i64 @"k.Parser.parse_struct"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot20 = alloca i64
  %slot22 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1258, i64 6)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1259, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.expect_newline"(i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.1260, i64 23)
  %t18 = call i64 @"k.Parser.expect_indent"(i64 %t16, i64 %t17)
  %t19 = call i64 @kern_list_new()
  store i64 %t19, ptr %slot20
  %t21 = call i64 @kern_list_new()
  store i64 %t21, ptr %slot22
  br label %while.23
while.23:
  %t26 = icmp ne i64 1, 0
  br i1 %t26, label %body.24, label %done.25
body.24:
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @"k.Parser.skip_newlines"(i64 %t27)
  %t29 = load i64, ptr %slot1
  %t30 = call i64 @"k.Parser.at_block_end"(i64 %t29)
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %then.32, label %else.33
then.32:
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @"k.Parser.advance"(i64 %t35)
  br label %done.25
else.33:
  br label %end.34
end.34:
  %t37 = load i64, ptr %slot1
  %t38 = call i64 @kern_string_literal(ptr @.string.1261, i64 8)
  %t39 = call i64 @"k.Parser.is_keyword"(i64 %t37, i64 %t38)
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %then.41, label %else.42
then.41:
  %t44 = load i64, ptr %slot22
  %t45 = load i64, ptr %slot1
  %t46 = call i64 @"k.Parser.parse_function"(i64 %t45)
  call void @kern_list_append(i64 %t44, i64 %t46)
  br label %end.43
else.42:
  %t47 = load i64, ptr %slot1
  %t48 = call i64 @kern_string_literal(ptr @.string.1262, i64 4)
  %t49 = call i64 @"k.Parser.accept_keyword"(i64 %t47, i64 %t48)
  %t50 = icmp ne i64 %t49, 0
  br i1 %t50, label %then.51, label %else.52
then.51:
  %t54 = load i64, ptr %slot1
  %t55 = call i64 @"k.Parser.expect_newline"(i64 %t54)
  br label %end.53
else.52:
  %t56 = load i64, ptr %slot20
  %t57 = load i64, ptr %slot1
  %t58 = call i64 @"k.Parser.parse_field"(i64 %t57)
  call void @kern_list_append(i64 %t56, i64 %t58)
  %t59 = load i64, ptr %slot1
  %t60 = call i64 @"k.Parser.expect_newline"(i64 %t59)
  br label %end.53
end.53:
  br label %end.43
end.43:
  br label %while.23
done.25:
  %t61 = load i64, ptr %slot10
  %t62 = load i64, ptr %slot20
  %t63 = load i64, ptr %slot22
  %t64 = load i64, ptr %slot4
  %t65 = call i64 @kern_allocate(i64 40)
  %t66 = inttoptr i64 %t65 to ptr
  store i64 1, ptr %t66
  %t67 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t66, i32 0, i32 1
  store i64 %t61, ptr %t67
  %t68 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t66, i32 0, i32 2
  store i64 %t62, ptr %t68
  %t69 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t66, i32 0, i32 3
  store i64 %t63, ptr %t69
  %t70 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t66, i32 0, i32 4
  store i64 %t64, ptr %t70
  ret i64 %t65
}

define internal i64 @"k.Parser.parse_enum"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot20 = alloca i64
  %slot44 = alloca i64
  %slot46 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1263, i64 4)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1264, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.expect_newline"(i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.1265, i64 21)
  %t18 = call i64 @"k.Parser.expect_indent"(i64 %t16, i64 %t17)
  %t19 = call i64 @kern_list_new()
  store i64 %t19, ptr %slot20
  br label %while.21
while.21:
  %t24 = icmp ne i64 1, 0
  br i1 %t24, label %body.22, label %done.23
body.22:
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @"k.Parser.skip_newlines"(i64 %t25)
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @"k.Parser.at_block_end"(i64 %t27)
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %then.30, label %else.31
then.30:
  %t33 = load i64, ptr %slot1
  %t34 = call i64 @"k.Parser.advance"(i64 %t33)
  br label %done.23
else.31:
  br label %end.32
end.32:
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @kern_string_literal(ptr @.string.1266, i64 4)
  %t37 = call i64 @"k.Parser.expect_keyword"(i64 %t35, i64 %t36)
  br label %while.38
while.38:
  %t41 = icmp ne i64 1, 0
  br i1 %t41, label %body.39, label %done.40
body.39:
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @"k.Parser.expect_ident"(i64 %t42)
  store i64 %t43, ptr %slot44
  %t45 = call i64 @kern_list_new()
  store i64 %t45, ptr %slot46
  %t47 = load i64, ptr %slot1
  %t48 = call i64 @kern_string_literal(ptr @.string.1267, i64 1)
  %t49 = call i64 @"k.Parser.accept_op"(i64 %t47, i64 %t48)
  %t50 = icmp ne i64 %t49, 0
  br i1 %t50, label %then.51, label %else.52
then.51:
  %t54 = load i64, ptr %slot1
  %t55 = call i64 @kern_string_literal(ptr @.string.1268, i64 1)
  %t56 = call i64 @"k.Parser.is_op"(i64 %t54, i64 %t55)
  %t57 = xor i64 %t56, 1
  %t58 = icmp ne i64 %t57, 0
  br i1 %t58, label %then.59, label %else.60
then.59:
  br label %while.62
while.62:
  %t65 = icmp ne i64 1, 0
  br i1 %t65, label %body.63, label %done.64
body.63:
  %t66 = load i64, ptr %slot46
  %t67 = load i64, ptr %slot1
  %t68 = call i64 @"k.Parser.parse_field"(i64 %t67)
  call void @kern_list_append(i64 %t66, i64 %t68)
  %t69 = load i64, ptr %slot1
  %t70 = call i64 @kern_string_literal(ptr @.string.1269, i64 1)
  %t71 = call i64 @"k.Parser.accept_op"(i64 %t69, i64 %t70)
  %t72 = xor i64 %t71, 1
  %t73 = icmp ne i64 %t72, 0
  br i1 %t73, label %then.74, label %else.75
then.74:
  br label %done.64
else.75:
  br label %end.76
end.76:
  br label %while.62
done.64:
  br label %end.61
else.60:
  br label %end.61
end.61:
  %t77 = load i64, ptr %slot1
  %t78 = call i64 @kern_string_literal(ptr @.string.1270, i64 1)
  %t79 = call i64 @"k.Parser.expect_op"(i64 %t77, i64 %t78)
  br label %end.53
else.52:
  br label %end.53
end.53:
  %t80 = load i64, ptr %slot20
  %t81 = load i64, ptr %slot44
  %t82 = load i64, ptr %slot46
  %t83 = call i64 @kern_allocate(i64 16)
  %t84 = inttoptr i64 %t83 to ptr
  %t85 = getelementptr { i64, i64 }, ptr %t84, i32 0, i32 0
  store i64 %t81, ptr %t85
  %t86 = getelementptr { i64, i64 }, ptr %t84, i32 0, i32 1
  store i64 %t82, ptr %t86
  call void @kern_list_append(i64 %t80, i64 %t83)
  %t87 = load i64, ptr %slot1
  %t88 = call i64 @kern_string_literal(ptr @.string.1271, i64 1)
  %t89 = call i64 @"k.Parser.accept_op"(i64 %t87, i64 %t88)
  %t90 = xor i64 %t89, 1
  %t91 = icmp ne i64 %t90, 0
  br i1 %t91, label %then.92, label %else.93
then.92:
  br label %done.40
else.93:
  br label %end.94
end.94:
  br label %while.38
done.40:
  %t95 = load i64, ptr %slot1
  %t96 = call i64 @"k.Parser.expect_newline"(i64 %t95)
  br label %while.21
done.23:
  %t97 = load i64, ptr %slot10
  %t98 = load i64, ptr %slot20
  %t99 = load i64, ptr %slot4
  %t100 = call i64 @kern_allocate(i64 32)
  %t101 = inttoptr i64 %t100 to ptr
  store i64 2, ptr %t101
  %t102 = getelementptr { i64, i64, i64, i64 }, ptr %t101, i32 0, i32 1
  store i64 %t97, ptr %t102
  %t103 = getelementptr { i64, i64, i64, i64 }, ptr %t101, i32 0, i32 2
  store i64 %t98, ptr %t103
  %t104 = getelementptr { i64, i64, i64, i64 }, ptr %t101, i32 0, i32 3
  store i64 %t99, ptr %t104
  ret i64 %t100
}

define internal i64 @"k.Parser.parse_function_header"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot15 = alloca i64
  %slot31 = alloca i64
  %slot37 = alloca i64
  %slot40 = alloca i64
  %slot55 = alloca i64
  %slot92 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1272, i64 8)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1273, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = call i64 @kern_list_new()
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.1274, i64 1)
  %t18 = call i64 @"k.Parser.is_op"(i64 %t16, i64 %t17)
  %t19 = xor i64 %t18, 1
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %then.21, label %else.22
then.21:
  br label %while.24
while.24:
  %t27 = icmp ne i64 1, 0
  br i1 %t27, label %body.25, label %done.26
body.25:
  %t28 = load i64, ptr %slot1
  %t29 = call i64 @kern_string_literal(ptr @.string.1275, i64 7)
  %t30 = call i64 @"k.Parser.accept_keyword"(i64 %t28, i64 %t29)
  store i64 %t30, ptr %slot31
  %t32 = load i64, ptr %slot1
  %t33 = call i64 @kern_string_literal(ptr @.string.1276, i64 5)
  %t34 = call i64 @"k.Parser.accept_keyword"(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @"k.Parser.expect_ident"(i64 %t35)
  store i64 %t36, ptr %slot37
  %t38 = call i64 @kern_allocate(i64 8)
  %t39 = inttoptr i64 %t38 to ptr
  store i64 0, ptr %t39
  store i64 %t38, ptr %slot40
  %t41 = load i64, ptr %slot1
  %t42 = call i64 @kern_string_literal(ptr @.string.1277, i64 1)
  %t43 = call i64 @"k.Parser.accept_op"(i64 %t41, i64 %t42)
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %then.45, label %else.46
then.45:
  %t48 = load i64, ptr %slot1
  %t49 = call i64 @"k.Parser.parse_type"(i64 %t48)
  %t50 = call i64 @kern_allocate(i64 16)
  %t51 = inttoptr i64 %t50 to ptr
  store i64 1, ptr %t51
  %t52 = getelementptr { i64, i64 }, ptr %t51, i32 0, i32 1
  store i64 %t49, ptr %t52
  store i64 %t50, ptr %slot40
  br label %end.47
else.46:
  br label %end.47
end.47:
  %t53 = call i64 @kern_allocate(i64 8)
  %t54 = inttoptr i64 %t53 to ptr
  store i64 0, ptr %t54
  store i64 %t53, ptr %slot55
  %t56 = load i64, ptr %slot1
  %t57 = call i64 @kern_string_literal(ptr @.string.1278, i64 1)
  %t58 = call i64 @"k.Parser.accept_op"(i64 %t56, i64 %t57)
  %t59 = icmp ne i64 %t58, 0
  br i1 %t59, label %then.60, label %else.61
then.60:
  %t63 = load i64, ptr %slot1
  %t64 = call i64 @"k.Parser.parse_expr"(i64 %t63)
  %t65 = call i64 @kern_allocate(i64 16)
  %t66 = inttoptr i64 %t65 to ptr
  store i64 1, ptr %t66
  %t67 = getelementptr { i64, i64 }, ptr %t66, i32 0, i32 1
  store i64 %t64, ptr %t67
  store i64 %t65, ptr %slot55
  br label %end.62
else.61:
  br label %end.62
end.62:
  %t68 = load i64, ptr %slot15
  %t69 = load i64, ptr %slot37
  %t70 = load i64, ptr %slot40
  %t71 = load i64, ptr %slot31
  %t72 = load i64, ptr %slot55
  %t73 = call i64 @kern_allocate(i64 32)
  %t74 = inttoptr i64 %t73 to ptr
  %t75 = getelementptr { i64, i64, i64, i64 }, ptr %t74, i32 0, i32 0
  store i64 %t69, ptr %t75
  %t76 = getelementptr { i64, i64, i64, i64 }, ptr %t74, i32 0, i32 1
  store i64 %t70, ptr %t76
  %t77 = getelementptr { i64, i64, i64, i64 }, ptr %t74, i32 0, i32 2
  store i64 %t71, ptr %t77
  %t78 = getelementptr { i64, i64, i64, i64 }, ptr %t74, i32 0, i32 3
  store i64 %t72, ptr %t78
  call void @kern_list_append(i64 %t68, i64 %t73)
  %t79 = load i64, ptr %slot1
  %t80 = call i64 @kern_string_literal(ptr @.string.1279, i64 1)
  %t81 = call i64 @"k.Parser.accept_op"(i64 %t79, i64 %t80)
  %t82 = xor i64 %t81, 1
  %t83 = icmp ne i64 %t82, 0
  br i1 %t83, label %then.84, label %else.85
then.84:
  br label %done.26
else.85:
  br label %end.86
end.86:
  br label %while.24
done.26:
  br label %end.23
else.22:
  br label %end.23
end.23:
  %t87 = load i64, ptr %slot1
  %t88 = call i64 @kern_string_literal(ptr @.string.1280, i64 1)
  %t89 = call i64 @"k.Parser.expect_op"(i64 %t87, i64 %t88)
  %t90 = call i64 @kern_allocate(i64 8)
  %t91 = inttoptr i64 %t90 to ptr
  store i64 0, ptr %t91
  store i64 %t90, ptr %slot92
  %t93 = load i64, ptr %slot1
  %t94 = call i64 @kern_string_literal(ptr @.string.1281, i64 2)
  %t95 = call i64 @"k.Parser.accept_op"(i64 %t93, i64 %t94)
  %t96 = icmp ne i64 %t95, 0
  br i1 %t96, label %then.97, label %else.98
then.97:
  %t100 = load i64, ptr %slot1
  %t101 = call i64 @"k.Parser.parse_type"(i64 %t100)
  %t102 = call i64 @kern_allocate(i64 16)
  %t103 = inttoptr i64 %t102 to ptr
  store i64 1, ptr %t103
  %t104 = getelementptr { i64, i64 }, ptr %t103, i32 0, i32 1
  store i64 %t101, ptr %t104
  store i64 %t102, ptr %slot92
  br label %end.99
else.98:
  br label %end.99
end.99:
  %t105 = load i64, ptr %slot10
  %t106 = load i64, ptr %slot15
  %t107 = load i64, ptr %slot92
  %t108 = call i64 @kern_list_new()
  %t109 = load i64, ptr %slot4
  %t110 = call i64 @kern_allocate(i64 40)
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t111, i32 0, i32 0
  store i64 %t105, ptr %t112
  %t113 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t111, i32 0, i32 1
  store i64 %t106, ptr %t113
  %t114 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t111, i32 0, i32 2
  store i64 %t107, ptr %t114
  %t115 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t111, i32 0, i32 3
  store i64 %t108, ptr %t115
  %t116 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t111, i32 0, i32 4
  store i64 %t109, ptr %t116
  ret i64 %t110
}

define internal i64 @"k.Parser.parse_function"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_function_header"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1282, i64 1)
  %t7 = call i64 @"k.Parser.expect_op"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.parse_block"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot4
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t12, i32 0, i32 0
  %t14 = load i64, ptr %t13
  %t15 = load i64, ptr %slot4
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 1
  %t18 = load i64, ptr %t17
  %t19 = load i64, ptr %slot4
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t20, i32 0, i32 2
  %t22 = load i64, ptr %t21
  %t23 = load i64, ptr %slot10
  %t24 = load i64, ptr %slot4
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 4
  %t27 = load i64, ptr %t26
  %t28 = call i64 @kern_allocate(i64 40)
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t29, i32 0, i32 0
  store i64 %t14, ptr %t30
  %t31 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t29, i32 0, i32 1
  store i64 %t18, ptr %t31
  %t32 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t29, i32 0, i32 2
  store i64 %t22, ptr %t32
  %t33 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t29, i32 0, i32 3
  store i64 %t23, ptr %t33
  %t34 = getelementptr { i64, i64, i64, i64, i64 }, ptr %t29, i32 0, i32 4
  store i64 %t27, ptr %t34
  ret i64 %t28
}

define internal i64 @"k.Parser.parse_block"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_list_new()
  store i64 %t2, ptr %slot3
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1283, i64 7)
  %t7 = call i64 @"k.Parser.is_kind"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot4
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %right.9, label %logic.10
right.9:
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @"k.Parser.peek_at"(i64 %t11, i64 1)
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t13, i32 0, i32 0
  %t15 = load i64, ptr %t14
  %t16 = call i64 @kern_string_literal(ptr @.string.1284, i64 6)
  %t17 = call i64 @kern_string_compare(i64 %t15, i64 %t16)
  %t18 = icmp eq i64 %t17, 0
  %t19 = zext i1 %t18 to i64
  store i64 %t19, ptr %slot4
  br label %logic.10
logic.10:
  %t20 = load i64, ptr %slot4
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @"k.Parser.advance"(i64 %t25)
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @"k.Parser.advance"(i64 %t27)
  br label %while.29
while.29:
  %t32 = icmp ne i64 1, 0
  br i1 %t32, label %body.30, label %done.31
body.30:
  %t33 = load i64, ptr %slot1
  %t34 = call i64 @"k.Parser.skip_newlines"(i64 %t33)
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @"k.Parser.at_block_end"(i64 %t35)
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %then.38, label %else.39
then.38:
  %t41 = load i64, ptr %slot1
  %t42 = call i64 @"k.Parser.advance"(i64 %t41)
  br label %done.31
else.39:
  br label %end.40
end.40:
  %t43 = load i64, ptr %slot3
  %t44 = load i64, ptr %slot1
  %t45 = call i64 @"k.Parser.parse_statement"(i64 %t44)
  call void @kern_list_append(i64 %t43, i64 %t45)
  br label %while.29
done.31:
  %t46 = load i64, ptr %slot3
  ret i64 %t46
else.23:
  br label %end.24
end.24:
  %t47 = load i64, ptr %slot3
  %t48 = load i64, ptr %slot1
  %t49 = call i64 @"k.Parser.parse_statement"(i64 %t48)
  call void @kern_list_append(i64 %t47, i64 %t49)
  %t50 = load i64, ptr %slot3
  ret i64 %t50
}

define internal i64 @"k.Parser.parse_fallback"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.1285, i64 9)
  %t4 = call i64 @"k.Parser.accept_keyword"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.parse_statement"(i64 %t9)
  %t11 = call i64 @kern_allocate(i64 16)
  %t12 = inttoptr i64 %t11 to ptr
  store i64 1, ptr %t12
  %t13 = getelementptr { i64, i64 }, ptr %t12, i32 0, i32 1
  store i64 %t10, ptr %t13
  ret i64 %t11
else.7:
  br label %end.8
end.8:
  %t14 = call i64 @kern_allocate(i64 8)
  %t15 = inttoptr i64 %t14 to ptr
  store i64 0, ptr %t15
  ret i64 %t14
}

define internal i64 @"k.Parser.finish_binding"(i64 %p0, i64 %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot8 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  %t6 = load i64, ptr %slot1
  %t7 = call i64 @"k.Parser.parse_expr"(i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.parse_fallback"(i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot11
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = load i64, ptr %t13
  %t15 = xor i64 %t14, 1
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %then.17, label %else.18
then.17:
  %t20 = load i64, ptr %slot1
  %t21 = call i64 @"k.Parser.expect_newline"(i64 %t20)
  br label %end.19
else.18:
  br label %end.19
end.19:
  %t22 = load i64, ptr %slot2
  %t23 = load i64, ptr %slot3
  %t24 = load i64, ptr %slot4
  %t25 = load i64, ptr %slot8
  %t26 = load i64, ptr %slot11
  %t27 = call i64 @kern_allocate(i64 48)
  %t28 = inttoptr i64 %t27 to ptr
  store i64 0, ptr %t28
  %t29 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t28, i32 0, i32 1
  store i64 %t22, ptr %t29
  %t30 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t28, i32 0, i32 2
  store i64 %t23, ptr %t30
  %t31 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t28, i32 0, i32 3
  store i64 %t24, ptr %t31
  %t32 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t28, i32 0, i32 4
  store i64 %t25, ptr %t32
  %t33 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t28, i32 0, i32 5
  store i64 %t26, ptr %t33
  %t34 = load i64, ptr %slot5
  %t35 = call i64 @"k.statement"(i64 %t27, i64 %t34)
  ret i64 %t35
}

define internal i64 @"k.Parser.parse_statement"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot14 = alloca i64
  %slot15 = alloca i64
  %slot100 = alloca i64
  %slot122 = alloca i64
  %slot128 = alloca i64
  %slot162 = alloca i64
  %slot165 = alloca i64
  %slot186 = alloca i64
  %slot187 = alloca i64
  %slot226 = alloca i64
  %slot231 = alloca i64
  %slot245 = alloca i64
  %slot248 = alloca i64
  %slot249 = alloca i64
  %slot261 = alloca i64
  %slot262 = alloca i64
  %slot263 = alloca i64
  %slot264 = alloca i64
  %slot341 = alloca i64
  %slot365 = alloca i64
  %slot383 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1286, i64 6)
  %t7 = call i64 @"k.Parser.accept_keyword"(i64 %t5, i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = call i64 @kern_allocate(i64 8)
  %t13 = inttoptr i64 %t12 to ptr
  store i64 0, ptr %t13
  store i64 %t12, ptr %slot14
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.1287, i64 7)
  %t18 = call i64 @"k.Parser.is_kind"(i64 %t16, i64 %t17)
  store i64 %t18, ptr %slot15
  %t19 = icmp ne i64 %t18, 0
  br i1 %t19, label %logic.21, label %right.20
right.20:
  %t22 = load i64, ptr %slot1
  %t23 = call i64 @"k.Parser.at_block_end"(i64 %t22)
  store i64 %t23, ptr %slot15
  br label %logic.21
logic.21:
  %t24 = load i64, ptr %slot15
  %t25 = xor i64 %t24, 1
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %then.27, label %else.28
then.27:
  %t30 = load i64, ptr %slot1
  %t31 = call i64 @"k.Parser.parse_expr"(i64 %t30)
  %t32 = call i64 @kern_allocate(i64 16)
  %t33 = inttoptr i64 %t32 to ptr
  store i64 1, ptr %t33
  %t34 = getelementptr { i64, i64 }, ptr %t33, i32 0, i32 1
  store i64 %t31, ptr %t34
  store i64 %t32, ptr %slot14
  br label %end.29
else.28:
  br label %end.29
end.29:
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @"k.Parser.expect_newline"(i64 %t35)
  %t37 = load i64, ptr %slot14
  %t38 = call i64 @kern_allocate(i64 16)
  %t39 = inttoptr i64 %t38 to ptr
  store i64 3, ptr %t39
  %t40 = getelementptr { i64, i64 }, ptr %t39, i32 0, i32 1
  store i64 %t37, ptr %t40
  %t41 = load i64, ptr %slot4
  %t42 = call i64 @"k.statement"(i64 %t38, i64 %t41)
  ret i64 %t42
else.10:
  br label %end.11
end.11:
  %t43 = load i64, ptr %slot1
  %t44 = call i64 @kern_string_literal(ptr @.string.1288, i64 5)
  %t45 = call i64 @"k.Parser.accept_keyword"(i64 %t43, i64 %t44)
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %then.47, label %else.48
then.47:
  %t50 = load i64, ptr %slot1
  %t51 = call i64 @"k.Parser.expect_newline"(i64 %t50)
  %t52 = call i64 @kern_allocate(i64 8)
  %t53 = inttoptr i64 %t52 to ptr
  store i64 8, ptr %t53
  %t54 = load i64, ptr %slot4
  %t55 = call i64 @"k.statement"(i64 %t52, i64 %t54)
  ret i64 %t55
else.48:
  br label %end.49
end.49:
  %t56 = load i64, ptr %slot1
  %t57 = call i64 @kern_string_literal(ptr @.string.1289, i64 8)
  %t58 = call i64 @"k.Parser.accept_keyword"(i64 %t56, i64 %t57)
  %t59 = icmp ne i64 %t58, 0
  br i1 %t59, label %then.60, label %else.61
then.60:
  %t63 = load i64, ptr %slot1
  %t64 = call i64 @"k.Parser.expect_newline"(i64 %t63)
  %t65 = call i64 @kern_allocate(i64 8)
  %t66 = inttoptr i64 %t65 to ptr
  store i64 9, ptr %t66
  %t67 = load i64, ptr %slot4
  %t68 = call i64 @"k.statement"(i64 %t65, i64 %t67)
  ret i64 %t68
else.61:
  br label %end.62
end.62:
  %t69 = load i64, ptr %slot1
  %t70 = call i64 @kern_string_literal(ptr @.string.1290, i64 4)
  %t71 = call i64 @"k.Parser.accept_keyword"(i64 %t69, i64 %t70)
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %then.73, label %else.74
then.73:
  %t76 = load i64, ptr %slot1
  %t77 = call i64 @"k.Parser.expect_newline"(i64 %t76)
  %t78 = call i64 @kern_allocate(i64 8)
  %t79 = inttoptr i64 %t78 to ptr
  store i64 10, ptr %t79
  %t80 = load i64, ptr %slot4
  %t81 = call i64 @"k.statement"(i64 %t78, i64 %t80)
  ret i64 %t81
else.74:
  br label %end.75
end.75:
  %t82 = load i64, ptr %slot1
  %t83 = call i64 @kern_string_literal(ptr @.string.1291, i64 2)
  %t84 = call i64 @"k.Parser.is_keyword"(i64 %t82, i64 %t83)
  %t85 = icmp ne i64 %t84, 0
  br i1 %t85, label %then.86, label %else.87
then.86:
  %t89 = load i64, ptr %slot1
  %t90 = call i64 @"k.Parser.parse_if"(i64 %t89)
  ret i64 %t90
else.87:
  br label %end.88
end.88:
  %t91 = load i64, ptr %slot1
  %t92 = call i64 @kern_string_literal(ptr @.string.1292, i64 5)
  %t93 = call i64 @"k.Parser.accept_keyword"(i64 %t91, i64 %t92)
  %t94 = icmp ne i64 %t93, 0
  br i1 %t94, label %then.95, label %else.96
then.95:
  %t98 = load i64, ptr %slot1
  %t99 = call i64 @"k.Parser.parse_expr"(i64 %t98)
  store i64 %t99, ptr %slot100
  %t101 = load i64, ptr %slot1
  %t102 = call i64 @kern_string_literal(ptr @.string.1293, i64 1)
  %t103 = call i64 @"k.Parser.expect_op"(i64 %t101, i64 %t102)
  %t104 = load i64, ptr %slot100
  %t105 = load i64, ptr %slot1
  %t106 = call i64 @"k.Parser.parse_block"(i64 %t105)
  %t107 = call i64 @kern_allocate(i64 24)
  %t108 = inttoptr i64 %t107 to ptr
  store i64 5, ptr %t108
  %t109 = getelementptr { i64, i64, i64 }, ptr %t108, i32 0, i32 1
  store i64 %t104, ptr %t109
  %t110 = getelementptr { i64, i64, i64 }, ptr %t108, i32 0, i32 2
  store i64 %t106, ptr %t110
  %t111 = load i64, ptr %slot4
  %t112 = call i64 @"k.statement"(i64 %t107, i64 %t111)
  ret i64 %t112
else.96:
  br label %end.97
end.97:
  %t113 = load i64, ptr %slot1
  %t114 = call i64 @kern_string_literal(ptr @.string.1294, i64 3)
  %t115 = call i64 @"k.Parser.accept_keyword"(i64 %t113, i64 %t114)
  %t116 = icmp ne i64 %t115, 0
  br i1 %t116, label %then.117, label %else.118
then.117:
  %t120 = load i64, ptr %slot1
  %t121 = call i64 @"k.Parser.expect_ident"(i64 %t120)
  store i64 %t121, ptr %slot122
  %t123 = load i64, ptr %slot1
  %t124 = call i64 @kern_string_literal(ptr @.string.1295, i64 2)
  %t125 = call i64 @"k.Parser.expect_keyword"(i64 %t123, i64 %t124)
  %t126 = load i64, ptr %slot1
  %t127 = call i64 @"k.Parser.parse_expr"(i64 %t126)
  store i64 %t127, ptr %slot128
  %t129 = load i64, ptr %slot1
  %t130 = call i64 @kern_string_literal(ptr @.string.1296, i64 1)
  %t131 = call i64 @"k.Parser.expect_op"(i64 %t129, i64 %t130)
  %t132 = load i64, ptr %slot122
  %t133 = load i64, ptr %slot128
  %t134 = load i64, ptr %slot1
  %t135 = call i64 @"k.Parser.parse_block"(i64 %t134)
  %t136 = call i64 @kern_allocate(i64 32)
  %t137 = inttoptr i64 %t136 to ptr
  store i64 6, ptr %t137
  %t138 = getelementptr { i64, i64, i64, i64 }, ptr %t137, i32 0, i32 1
  store i64 %t132, ptr %t138
  %t139 = getelementptr { i64, i64, i64, i64 }, ptr %t137, i32 0, i32 2
  store i64 %t133, ptr %t139
  %t140 = getelementptr { i64, i64, i64, i64 }, ptr %t137, i32 0, i32 3
  store i64 %t135, ptr %t140
  %t141 = load i64, ptr %slot4
  %t142 = call i64 @"k.statement"(i64 %t136, i64 %t141)
  ret i64 %t142
else.118:
  br label %end.119
end.119:
  %t143 = load i64, ptr %slot1
  %t144 = call i64 @kern_string_literal(ptr @.string.1297, i64 5)
  %t145 = call i64 @"k.Parser.accept_keyword"(i64 %t143, i64 %t144)
  %t146 = icmp ne i64 %t145, 0
  br i1 %t146, label %then.147, label %else.148
then.147:
  %t150 = load i64, ptr %slot1
  %t151 = load i64, ptr %slot4
  %t152 = call i64 @"k.Parser.parse_match"(i64 %t150, i64 %t151)
  ret i64 %t152
else.148:
  br label %end.149
end.149:
  %t153 = load i64, ptr %slot1
  %t154 = call i64 @kern_string_literal(ptr @.string.1298, i64 7)
  %t155 = call i64 @"k.Parser.accept_keyword"(i64 %t153, i64 %t154)
  %t156 = icmp ne i64 %t155, 0
  br i1 %t156, label %then.157, label %else.158
then.157:
  %t160 = load i64, ptr %slot1
  %t161 = call i64 @"k.Parser.expect_ident"(i64 %t160)
  store i64 %t161, ptr %slot162
  %t163 = call i64 @kern_allocate(i64 8)
  %t164 = inttoptr i64 %t163 to ptr
  store i64 0, ptr %t164
  store i64 %t163, ptr %slot165
  %t166 = load i64, ptr %slot1
  %t167 = call i64 @kern_string_literal(ptr @.string.1299, i64 1)
  %t168 = call i64 @"k.Parser.accept_op"(i64 %t166, i64 %t167)
  %t169 = icmp ne i64 %t168, 0
  br i1 %t169, label %then.170, label %else.171
then.170:
  %t173 = load i64, ptr %slot1
  %t174 = call i64 @"k.Parser.parse_type"(i64 %t173)
  %t175 = call i64 @kern_allocate(i64 16)
  %t176 = inttoptr i64 %t175 to ptr
  store i64 1, ptr %t176
  %t177 = getelementptr { i64, i64 }, ptr %t176, i32 0, i32 1
  store i64 %t174, ptr %t177
  store i64 %t175, ptr %slot165
  br label %end.172
else.171:
  br label %end.172
end.172:
  %t178 = load i64, ptr %slot1
  %t179 = call i64 @kern_string_literal(ptr @.string.1300, i64 1)
  %t180 = call i64 @"k.Parser.expect_op"(i64 %t178, i64 %t179)
  %t181 = load i64, ptr %slot1
  %t182 = load i64, ptr %slot162
  %t183 = load i64, ptr %slot165
  %t184 = load i64, ptr %slot4
  %t185 = call i64 @"k.Parser.finish_binding"(i64 %t181, i64 %t182, i64 1, i64 %t183, i64 %t184)
  ret i64 %t185
else.158:
  br label %end.159
end.159:
  %t188 = load i64, ptr %slot1
  %t189 = call i64 @kern_string_literal(ptr @.string.1301, i64 10)
  %t190 = call i64 @"k.Parser.is_kind"(i64 %t188, i64 %t189)
  store i64 %t190, ptr %slot187
  %t191 = icmp ne i64 %t190, 0
  br i1 %t191, label %right.192, label %logic.193
right.192:
  %t194 = load i64, ptr %slot1
  %t195 = call i64 @"k.Parser.peek_at"(i64 %t194, i64 1)
  %t196 = inttoptr i64 %t195 to ptr
  %t197 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t196, i32 0, i32 0
  %t198 = load i64, ptr %t197
  %t199 = call i64 @kern_string_literal(ptr @.string.1302, i64 8)
  %t200 = call i64 @kern_string_compare(i64 %t198, i64 %t199)
  %t201 = icmp eq i64 %t200, 0
  %t202 = zext i1 %t201 to i64
  store i64 %t202, ptr %slot187
  br label %logic.193
logic.193:
  %t203 = load i64, ptr %slot187
  store i64 %t203, ptr %slot186
  %t204 = icmp ne i64 %t203, 0
  br i1 %t204, label %right.205, label %logic.206
right.205:
  %t207 = load i64, ptr %slot1
  %t208 = call i64 @"k.Parser.peek_at"(i64 %t207, i64 1)
  %t209 = inttoptr i64 %t208 to ptr
  %t210 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t209, i32 0, i32 1
  %t211 = load i64, ptr %t210
  %t212 = call i64 @kern_string_literal(ptr @.string.1303, i64 1)
  %t213 = call i64 @kern_string_compare(i64 %t211, i64 %t212)
  %t214 = icmp eq i64 %t213, 0
  %t215 = zext i1 %t214 to i64
  store i64 %t215, ptr %slot186
  br label %logic.206
logic.206:
  %t216 = load i64, ptr %slot186
  %t217 = icmp ne i64 %t216, 0
  br i1 %t217, label %then.218, label %else.219
then.218:
  %t221 = load i64, ptr %slot1
  %t222 = call i64 @"k.Parser.advance"(i64 %t221)
  %t223 = inttoptr i64 %t222 to ptr
  %t224 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t223, i32 0, i32 1
  %t225 = load i64, ptr %t224
  store i64 %t225, ptr %slot226
  %t227 = load i64, ptr %slot1
  %t228 = call i64 @"k.Parser.advance"(i64 %t227)
  %t229 = load i64, ptr %slot1
  %t230 = call i64 @"k.Parser.parse_type"(i64 %t229)
  store i64 %t230, ptr %slot231
  %t232 = load i64, ptr %slot1
  %t233 = call i64 @kern_string_literal(ptr @.string.1304, i64 1)
  %t234 = call i64 @"k.Parser.expect_op"(i64 %t232, i64 %t233)
  %t235 = load i64, ptr %slot1
  %t236 = load i64, ptr %slot226
  %t237 = load i64, ptr %slot231
  %t238 = call i64 @kern_allocate(i64 16)
  %t239 = inttoptr i64 %t238 to ptr
  store i64 1, ptr %t239
  %t240 = getelementptr { i64, i64 }, ptr %t239, i32 0, i32 1
  store i64 %t237, ptr %t240
  %t241 = load i64, ptr %slot4
  %t242 = call i64 @"k.Parser.finish_binding"(i64 %t235, i64 %t236, i64 0, i64 %t238, i64 %t241)
  ret i64 %t242
else.219:
  br label %end.220
end.220:
  %t243 = load i64, ptr %slot1
  %t244 = call i64 @"k.Parser.parse_expr"(i64 %t243)
  store i64 %t244, ptr %slot245
  %t246 = load i64, ptr %slot1
  %t247 = call i64 @"k.Parser.peek"(i64 %t246)
  store i64 %t247, ptr %slot248
  %t250 = load i64, ptr %slot248
  %t251 = inttoptr i64 %t250 to ptr
  %t252 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t251, i32 0, i32 0
  %t253 = load i64, ptr %t252
  %t254 = call i64 @kern_string_literal(ptr @.string.1305, i64 8)
  %t255 = call i64 @kern_string_compare(i64 %t253, i64 %t254)
  %t256 = icmp eq i64 %t255, 0
  %t257 = zext i1 %t256 to i64
  store i64 %t257, ptr %slot249
  %t258 = icmp ne i64 %t257, 0
  br i1 %t258, label %right.259, label %logic.260
right.259:
  %t265 = load i64, ptr %slot248
  %t266 = inttoptr i64 %t265 to ptr
  %t267 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t266, i32 0, i32 1
  %t268 = load i64, ptr %t267
  %t269 = call i64 @kern_string_literal(ptr @.string.1306, i64 1)
  %t270 = call i64 @kern_string_compare(i64 %t268, i64 %t269)
  %t271 = icmp eq i64 %t270, 0
  %t272 = zext i1 %t271 to i64
  store i64 %t272, ptr %slot264
  %t273 = icmp ne i64 %t272, 0
  br i1 %t273, label %logic.275, label %right.274
right.274:
  %t276 = load i64, ptr %slot248
  %t277 = inttoptr i64 %t276 to ptr
  %t278 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t277, i32 0, i32 1
  %t279 = load i64, ptr %t278
  %t280 = call i64 @kern_string_literal(ptr @.string.1307, i64 2)
  %t281 = call i64 @kern_string_compare(i64 %t279, i64 %t280)
  %t282 = icmp eq i64 %t281, 0
  %t283 = zext i1 %t282 to i64
  store i64 %t283, ptr %slot264
  br label %logic.275
logic.275:
  %t284 = load i64, ptr %slot264
  store i64 %t284, ptr %slot263
  %t285 = icmp ne i64 %t284, 0
  br i1 %t285, label %logic.287, label %right.286
right.286:
  %t288 = load i64, ptr %slot248
  %t289 = inttoptr i64 %t288 to ptr
  %t290 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t289, i32 0, i32 1
  %t291 = load i64, ptr %t290
  %t292 = call i64 @kern_string_literal(ptr @.string.1308, i64 2)
  %t293 = call i64 @kern_string_compare(i64 %t291, i64 %t292)
  %t294 = icmp eq i64 %t293, 0
  %t295 = zext i1 %t294 to i64
  store i64 %t295, ptr %slot263
  br label %logic.287
logic.287:
  %t296 = load i64, ptr %slot263
  store i64 %t296, ptr %slot262
  %t297 = icmp ne i64 %t296, 0
  br i1 %t297, label %logic.299, label %right.298
right.298:
  %t300 = load i64, ptr %slot248
  %t301 = inttoptr i64 %t300 to ptr
  %t302 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t301, i32 0, i32 1
  %t303 = load i64, ptr %t302
  %t304 = call i64 @kern_string_literal(ptr @.string.1309, i64 2)
  %t305 = call i64 @kern_string_compare(i64 %t303, i64 %t304)
  %t306 = icmp eq i64 %t305, 0
  %t307 = zext i1 %t306 to i64
  store i64 %t307, ptr %slot262
  br label %logic.299
logic.299:
  %t308 = load i64, ptr %slot262
  store i64 %t308, ptr %slot261
  %t309 = icmp ne i64 %t308, 0
  br i1 %t309, label %logic.311, label %right.310
right.310:
  %t312 = load i64, ptr %slot248
  %t313 = inttoptr i64 %t312 to ptr
  %t314 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t313, i32 0, i32 1
  %t315 = load i64, ptr %t314
  %t316 = call i64 @kern_string_literal(ptr @.string.1310, i64 2)
  %t317 = call i64 @kern_string_compare(i64 %t315, i64 %t316)
  %t318 = icmp eq i64 %t317, 0
  %t319 = zext i1 %t318 to i64
  store i64 %t319, ptr %slot261
  br label %logic.311
logic.311:
  %t320 = load i64, ptr %slot261
  store i64 %t320, ptr %slot249
  br label %logic.260
logic.260:
  %t321 = load i64, ptr %slot249
  %t322 = icmp ne i64 %t321, 0
  br i1 %t322, label %then.323, label %else.324
then.323:
  %t326 = load i64, ptr %slot1
  %t327 = call i64 @"k.Parser.advance"(i64 %t326)
  %t328 = load i64, ptr %slot245
  %t329 = inttoptr i64 %t328 to ptr
  %t330 = getelementptr { i64, i64 }, ptr %t329, i32 0, i32 0
  %t331 = load i64, ptr %t330
  %t333 = inttoptr i64 %t331 to ptr
  %t334 = load i64, ptr %t333
  %t337 = icmp eq i64 %t334, 4
  br i1 %t337, label %case.335, label %next.336
case.335:
  %t338 = inttoptr i64 %t331 to ptr
  %t339 = getelementptr { i64, i64 }, ptr %t338, i32 0, i32 1
  %t340 = load i64, ptr %t339
  store i64 %t340, ptr %slot341
  %t342 = load i64, ptr %slot248
  %t343 = inttoptr i64 %t342 to ptr
  %t344 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t343, i32 0, i32 1
  %t345 = load i64, ptr %t344
  %t346 = call i64 @kern_string_literal(ptr @.string.1311, i64 1)
  %t347 = call i64 @kern_string_compare(i64 %t345, i64 %t346)
  %t348 = icmp eq i64 %t347, 0
  %t349 = zext i1 %t348 to i64
  %t350 = icmp ne i64 %t349, 0
  br i1 %t350, label %then.351, label %else.352
then.351:
  %t354 = load i64, ptr %slot1
  %t355 = load i64, ptr %slot341
  %t356 = call i64 @kern_allocate(i64 8)
  %t357 = inttoptr i64 %t356 to ptr
  store i64 0, ptr %t357
  %t358 = load i64, ptr %slot4
  %t359 = call i64 @"k.Parser.finish_binding"(i64 %t354, i64 %t355, i64 0, i64 %t356, i64 %t358)
  ret i64 %t359
else.352:
  br label %end.353
end.353:
  br label %matched.332
next.336:
  br i1 true, label %case.360, label %next.361
case.360:
  br label %matched.332
next.361:
  %t362 = call i64 @kern_string_literal(ptr @.string.1312, i64 15)
  call void @kern_panic(i64 %t362)
  unreachable
matched.332:
  %t363 = load i64, ptr %slot1
  %t364 = call i64 @"k.Parser.parse_expr"(i64 %t363)
  store i64 %t364, ptr %slot365
  %t366 = load i64, ptr %slot1
  %t367 = call i64 @"k.Parser.expect_newline"(i64 %t366)
  %t368 = load i64, ptr %slot245
  %t369 = load i64, ptr %slot248
  %t370 = inttoptr i64 %t369 to ptr
  %t371 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t370, i32 0, i32 1
  %t372 = load i64, ptr %t371
  %t373 = load i64, ptr %slot365
  %t374 = call i64 @kern_allocate(i64 32)
  %t375 = inttoptr i64 %t374 to ptr
  store i64 1, ptr %t375
  %t376 = getelementptr { i64, i64, i64, i64 }, ptr %t375, i32 0, i32 1
  store i64 %t368, ptr %t376
  %t377 = getelementptr { i64, i64, i64, i64 }, ptr %t375, i32 0, i32 2
  store i64 %t372, ptr %t377
  %t378 = getelementptr { i64, i64, i64, i64 }, ptr %t375, i32 0, i32 3
  store i64 %t373, ptr %t378
  %t379 = load i64, ptr %slot4
  %t380 = call i64 @"k.statement"(i64 %t374, i64 %t379)
  ret i64 %t380
else.324:
  br label %end.325
end.325:
  %t381 = load i64, ptr %slot1
  %t382 = call i64 @"k.Parser.parse_fallback"(i64 %t381)
  store i64 %t382, ptr %slot383
  %t384 = load i64, ptr %slot383
  %t385 = inttoptr i64 %t384 to ptr
  %t386 = load i64, ptr %t385
  %t387 = xor i64 %t386, 1
  %t388 = icmp ne i64 %t387, 0
  br i1 %t388, label %then.389, label %else.390
then.389:
  %t392 = load i64, ptr %slot1
  %t393 = call i64 @"k.Parser.expect_newline"(i64 %t392)
  br label %end.391
else.390:
  br label %end.391
end.391:
  %t394 = load i64, ptr %slot245
  %t395 = load i64, ptr %slot383
  %t396 = call i64 @kern_allocate(i64 24)
  %t397 = inttoptr i64 %t396 to ptr
  store i64 2, ptr %t397
  %t398 = getelementptr { i64, i64, i64 }, ptr %t397, i32 0, i32 1
  store i64 %t394, ptr %t398
  %t399 = getelementptr { i64, i64, i64 }, ptr %t397, i32 0, i32 2
  store i64 %t395, ptr %t399
  %t400 = load i64, ptr %slot4
  %t401 = call i64 @"k.statement"(i64 %t396, i64 %t400)
  ret i64 %t401
}

define internal i64 @"k.Parser.parse_match"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot5 = alloca i64
  %slot15 = alloca i64
  %slot36 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @"k.Parser.parse_expr"(i64 %t3)
  store i64 %t4, ptr %slot5
  %t6 = load i64, ptr %slot1
  %t7 = call i64 @kern_string_literal(ptr @.string.1313, i64 1)
  %t8 = call i64 @"k.Parser.expect_op"(i64 %t6, i64 %t7)
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.expect_newline"(i64 %t9)
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1314, i64 14)
  %t13 = call i64 @"k.Parser.expect_indent"(i64 %t11, i64 %t12)
  %t14 = call i64 @kern_list_new()
  store i64 %t14, ptr %slot15
  br label %while.16
while.16:
  %t19 = icmp ne i64 1, 0
  br i1 %t19, label %body.17, label %done.18
body.17:
  %t20 = load i64, ptr %slot1
  %t21 = call i64 @"k.Parser.skip_newlines"(i64 %t20)
  %t22 = load i64, ptr %slot1
  %t23 = call i64 @"k.Parser.at_block_end"(i64 %t22)
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %then.25, label %else.26
then.25:
  %t28 = load i64, ptr %slot1
  %t29 = call i64 @"k.Parser.advance"(i64 %t28)
  br label %done.18
else.26:
  br label %end.27
end.27:
  %t30 = load i64, ptr %slot1
  %t31 = call i64 @kern_string_literal(ptr @.string.1315, i64 4)
  %t32 = call i64 @"k.Parser.expect_keyword"(i64 %t30, i64 %t31)
  %t33 = call i64 @kern_list_new()
  %t34 = load i64, ptr %slot1
  %t35 = call i64 @"k.Parser.parse_pattern"(i64 %t34)
  call void @kern_list_append(i64 %t33, i64 %t35)
  store i64 %t33, ptr %slot36
  br label %while.37
while.37:
  %t40 = load i64, ptr %slot1
  %t41 = call i64 @kern_string_literal(ptr @.string.1316, i64 1)
  %t42 = call i64 @"k.Parser.accept_op"(i64 %t40, i64 %t41)
  %t43 = icmp ne i64 %t42, 0
  br i1 %t43, label %body.38, label %done.39
body.38:
  %t44 = load i64, ptr %slot36
  %t45 = load i64, ptr %slot1
  %t46 = call i64 @"k.Parser.parse_pattern"(i64 %t45)
  call void @kern_list_append(i64 %t44, i64 %t46)
  br label %while.37
done.39:
  %t47 = load i64, ptr %slot1
  %t48 = call i64 @kern_string_literal(ptr @.string.1317, i64 1)
  %t49 = call i64 @"k.Parser.expect_op"(i64 %t47, i64 %t48)
  %t50 = load i64, ptr %slot15
  %t51 = load i64, ptr %slot36
  %t52 = load i64, ptr %slot1
  %t53 = call i64 @"k.Parser.parse_block"(i64 %t52)
  %t54 = call i64 @kern_allocate(i64 16)
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr { i64, i64 }, ptr %t55, i32 0, i32 0
  store i64 %t51, ptr %t56
  %t57 = getelementptr { i64, i64 }, ptr %t55, i32 0, i32 1
  store i64 %t53, ptr %t57
  call void @kern_list_append(i64 %t50, i64 %t54)
  br label %while.16
done.18:
  %t58 = load i64, ptr %slot5
  %t59 = load i64, ptr %slot15
  %t60 = call i64 @kern_allocate(i64 24)
  %t61 = inttoptr i64 %t60 to ptr
  store i64 7, ptr %t61
  %t62 = getelementptr { i64, i64, i64 }, ptr %t61, i32 0, i32 1
  store i64 %t58, ptr %t62
  %t63 = getelementptr { i64, i64, i64 }, ptr %t61, i32 0, i32 2
  store i64 %t59, ptr %t63
  %t64 = load i64, ptr %slot2
  %t65 = call i64 @"k.statement"(i64 %t60, i64 %t64)
  ret i64 %t65
}

define internal i64 @"k.Parser.parse_if"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot16 = alloca i64
  %slot17 = alloca i64
  %slot37 = alloca i64
  %slot38 = alloca i64
  %slot70 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.1318, i64 2)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.parse_expr"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.1319, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.parse_block"(i64 %t14)
  store i64 %t15, ptr %slot16
  store i64 0, ptr %slot17
  br label %while.18
while.18:
  %t21 = load i64, ptr %slot1
  %t22 = load i64, ptr %slot17
  %t23 = call i64 @"k.Parser.peek_at"(i64 %t21, i64 %t22)
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t24, i32 0, i32 0
  %t26 = load i64, ptr %t25
  %t27 = call i64 @kern_string_literal(ptr @.string.1320, i64 7)
  %t28 = call i64 @kern_string_compare(i64 %t26, i64 %t27)
  %t29 = icmp eq i64 %t28, 0
  %t30 = zext i1 %t29 to i64
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %body.19, label %done.20
body.19:
  %t32 = load i64, ptr %slot17
  %t33 = add i64 %t32, 1
  store i64 %t33, ptr %slot17
  br label %while.18
done.20:
  %t34 = load i64, ptr %slot1
  %t35 = load i64, ptr %slot17
  %t36 = call i64 @"k.Parser.peek_at"(i64 %t34, i64 %t35)
  store i64 %t36, ptr %slot37
  %t39 = load i64, ptr %slot37
  %t40 = inttoptr i64 %t39 to ptr
  %t41 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t40, i32 0, i32 0
  %t42 = load i64, ptr %t41
  %t43 = call i64 @kern_string_literal(ptr @.string.1321, i64 7)
  %t44 = call i64 @kern_string_compare(i64 %t42, i64 %t43)
  %t45 = icmp eq i64 %t44, 0
  %t46 = zext i1 %t45 to i64
  store i64 %t46, ptr %slot38
  %t47 = icmp ne i64 %t46, 0
  br i1 %t47, label %right.48, label %logic.49
right.48:
  %t50 = load i64, ptr %slot37
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t51, i32 0, i32 1
  %t53 = load i64, ptr %t52
  %t54 = call i64 @kern_string_literal(ptr @.string.1322, i64 4)
  %t55 = call i64 @kern_string_compare(i64 %t53, i64 %t54)
  %t56 = icmp eq i64 %t55, 0
  %t57 = zext i1 %t56 to i64
  store i64 %t57, ptr %slot38
  br label %logic.49
logic.49:
  %t58 = load i64, ptr %slot38
  %t59 = icmp ne i64 %t58, 0
  br i1 %t59, label %then.60, label %else.61
then.60:
  %t63 = load i64, ptr %slot17
  %t64 = load i64, ptr %slot1
  %t65 = inttoptr i64 %t64 to ptr
  %t66 = getelementptr { i64, i64, i64 }, ptr %t65, i32 0, i32 2
  %t67 = load i64, ptr %t66
  %t68 = add i64 %t67, %t63
  store i64 %t68, ptr %t66
  br label %end.62
else.61:
  br label %end.62
end.62:
  %t69 = call i64 @kern_list_new()
  store i64 %t69, ptr %slot70
  %t71 = load i64, ptr %slot1
  %t72 = call i64 @kern_string_literal(ptr @.string.1323, i64 4)
  %t73 = call i64 @"k.Parser.accept_keyword"(i64 %t71, i64 %t72)
  %t74 = icmp ne i64 %t73, 0
  br i1 %t74, label %then.75, label %else.76
then.75:
  %t78 = load i64, ptr %slot1
  %t79 = call i64 @kern_string_literal(ptr @.string.1324, i64 2)
  %t80 = call i64 @"k.Parser.is_keyword"(i64 %t78, i64 %t79)
  %t81 = icmp ne i64 %t80, 0
  br i1 %t81, label %then.82, label %else.83
then.82:
  %t85 = load i64, ptr %slot70
  %t86 = load i64, ptr %slot1
  %t87 = call i64 @"k.Parser.parse_if"(i64 %t86)
  call void @kern_list_append(i64 %t85, i64 %t87)
  br label %end.84
else.83:
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @kern_string_literal(ptr @.string.1325, i64 1)
  %t90 = call i64 @"k.Parser.expect_op"(i64 %t88, i64 %t89)
  %t91 = load i64, ptr %slot1
  %t92 = call i64 @"k.Parser.parse_block"(i64 %t91)
  store i64 %t92, ptr %slot70
  br label %end.84
end.84:
  br label %end.77
else.76:
  br label %end.77
end.77:
  %t93 = load i64, ptr %slot10
  %t94 = load i64, ptr %slot16
  %t95 = load i64, ptr %slot70
  %t96 = call i64 @kern_allocate(i64 32)
  %t97 = inttoptr i64 %t96 to ptr
  store i64 4, ptr %t97
  %t98 = getelementptr { i64, i64, i64, i64 }, ptr %t97, i32 0, i32 1
  store i64 %t93, ptr %t98
  %t99 = getelementptr { i64, i64, i64, i64 }, ptr %t97, i32 0, i32 2
  store i64 %t94, ptr %t99
  %t100 = getelementptr { i64, i64, i64, i64 }, ptr %t97, i32 0, i32 3
  store i64 %t95, ptr %t100
  %t101 = load i64, ptr %slot4
  %t102 = call i64 @"k.statement"(i64 %t96, i64 %t101)
  ret i64 %t102
}

define internal i64 @"k.Parser.parse_pattern"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot49 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.peek"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t6 = load i64, ptr %slot4
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t7, i32 0, i32 0
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_string_literal(ptr @.string.1326, i64 10)
  %t11 = call i64 @kern_string_compare(i64 %t9, i64 %t10)
  %t12 = icmp eq i64 %t11, 0
  %t13 = zext i1 %t12 to i64
  store i64 %t13, ptr %slot5
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %right.15, label %logic.16
right.15:
  %t17 = load i64, ptr %slot4
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t18, i32 0, i32 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_string_literal(ptr @.string.1327, i64 1)
  %t22 = call i64 @kern_string_compare(i64 %t20, i64 %t21)
  %t23 = icmp eq i64 %t22, 0
  %t24 = zext i1 %t23 to i64
  store i64 %t24, ptr %slot5
  br label %logic.16
logic.16:
  %t25 = load i64, ptr %slot5
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %then.27, label %else.28
then.27:
  %t30 = load i64, ptr %slot1
  %t31 = call i64 @"k.Parser.advance"(i64 %t30)
  %t32 = call i64 @kern_allocate(i64 8)
  %t33 = inttoptr i64 %t32 to ptr
  store i64 0, ptr %t33
  ret i64 %t32
else.28:
  br label %end.29
end.29:
  %t34 = load i64, ptr %slot4
  %t35 = inttoptr i64 %t34 to ptr
  %t36 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t35, i32 0, i32 0
  %t37 = load i64, ptr %t36
  %t38 = call i64 @kern_string_literal(ptr @.string.1328, i64 10)
  %t39 = call i64 @kern_string_compare(i64 %t37, i64 %t38)
  %t40 = icmp eq i64 %t39, 0
  %t41 = zext i1 %t40 to i64
  %t42 = icmp ne i64 %t41, 0
  br i1 %t42, label %then.43, label %else.44
then.43:
  %t46 = load i64, ptr %slot1
  %t47 = call i64 @"k.Parser.advance"(i64 %t46)
  %t48 = call i64 @kern_list_new()
  store i64 %t48, ptr %slot49
  %t50 = load i64, ptr %slot1
  %t51 = call i64 @kern_string_literal(ptr @.string.1329, i64 1)
  %t52 = call i64 @"k.Parser.accept_op"(i64 %t50, i64 %t51)
  %t53 = icmp ne i64 %t52, 0
  br i1 %t53, label %then.54, label %else.55
then.54:
  %t57 = load i64, ptr %slot1
  %t58 = call i64 @kern_string_literal(ptr @.string.1330, i64 1)
  %t59 = call i64 @"k.Parser.is_op"(i64 %t57, i64 %t58)
  %t60 = xor i64 %t59, 1
  %t61 = icmp ne i64 %t60, 0
  br i1 %t61, label %then.62, label %else.63
then.62:
  br label %while.65
while.65:
  %t68 = icmp ne i64 1, 0
  br i1 %t68, label %body.66, label %done.67
body.66:
  %t69 = load i64, ptr %slot49
  %t70 = load i64, ptr %slot1
  %t71 = call i64 @"k.Parser.expect_ident"(i64 %t70)
  call void @kern_list_append(i64 %t69, i64 %t71)
  %t72 = load i64, ptr %slot1
  %t73 = call i64 @kern_string_literal(ptr @.string.1331, i64 1)
  %t74 = call i64 @"k.Parser.accept_op"(i64 %t72, i64 %t73)
  %t75 = xor i64 %t74, 1
  %t76 = icmp ne i64 %t75, 0
  br i1 %t76, label %then.77, label %else.78
then.77:
  br label %done.67
else.78:
  br label %end.79
end.79:
  br label %while.65
done.67:
  br label %end.64
else.63:
  br label %end.64
end.64:
  %t80 = load i64, ptr %slot1
  %t81 = call i64 @kern_string_literal(ptr @.string.1332, i64 1)
  %t82 = call i64 @"k.Parser.expect_op"(i64 %t80, i64 %t81)
  br label %end.56
else.55:
  br label %end.56
end.56:
  %t83 = load i64, ptr %slot4
  %t84 = inttoptr i64 %t83 to ptr
  %t85 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t84, i32 0, i32 1
  %t86 = load i64, ptr %t85
  %t87 = load i64, ptr %slot49
  %t88 = call i64 @kern_allocate(i64 24)
  %t89 = inttoptr i64 %t88 to ptr
  store i64 1, ptr %t89
  %t90 = getelementptr { i64, i64, i64 }, ptr %t89, i32 0, i32 1
  store i64 %t86, ptr %t90
  %t91 = getelementptr { i64, i64, i64 }, ptr %t89, i32 0, i32 2
  store i64 %t87, ptr %t91
  ret i64 %t88
else.44:
  br label %end.45
end.45:
  %t92 = load i64, ptr %slot1
  %t93 = call i64 @"k.Parser.parse_unary"(i64 %t92)
  %t94 = call i64 @kern_allocate(i64 16)
  %t95 = inttoptr i64 %t94 to ptr
  store i64 2, ptr %t95
  %t96 = getelementptr { i64, i64 }, ptr %t95, i32 0, i32 1
  store i64 %t93, ptr %t96
  ret i64 %t94
}

define internal i64 @"k.Parser.parse_expr"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_or"(i64 %t2)
  ret i64 %t3
}

define internal i64 @"k.Parser.parse_or"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot14 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_and"(i64 %t2)
  store i64 %t3, ptr %slot4
  br label %while.5
while.5:
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @kern_string_literal(ptr @.string.1333, i64 2)
  %t10 = call i64 @"k.Parser.is_keyword"(i64 %t8, i64 %t9)
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %body.6, label %done.7
body.6:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.line"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.advance"(i64 %t15)
  %t17 = call i64 @kern_string_literal(ptr @.string.1334, i64 2)
  %t18 = load i64, ptr %slot4
  %t19 = load i64, ptr %slot1
  %t20 = call i64 @"k.Parser.parse_and"(i64 %t19)
  %t21 = call i64 @kern_allocate(i64 32)
  %t22 = inttoptr i64 %t21 to ptr
  store i64 8, ptr %t22
  %t23 = getelementptr { i64, i64, i64, i64 }, ptr %t22, i32 0, i32 1
  store i64 %t17, ptr %t23
  %t24 = getelementptr { i64, i64, i64, i64 }, ptr %t22, i32 0, i32 2
  store i64 %t18, ptr %t24
  %t25 = getelementptr { i64, i64, i64, i64 }, ptr %t22, i32 0, i32 3
  store i64 %t20, ptr %t25
  %t26 = load i64, ptr %slot14
  %t27 = call i64 @"k.expression"(i64 %t21, i64 %t26)
  store i64 %t27, ptr %slot4
  br label %while.5
done.7:
  %t28 = load i64, ptr %slot4
  ret i64 %t28
}

define internal i64 @"k.Parser.parse_and"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot14 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_not"(i64 %t2)
  store i64 %t3, ptr %slot4
  br label %while.5
while.5:
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @kern_string_literal(ptr @.string.1335, i64 3)
  %t10 = call i64 @"k.Parser.is_keyword"(i64 %t8, i64 %t9)
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %body.6, label %done.7
body.6:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.line"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.advance"(i64 %t15)
  %t17 = call i64 @kern_string_literal(ptr @.string.1336, i64 3)
  %t18 = load i64, ptr %slot4
  %t19 = load i64, ptr %slot1
  %t20 = call i64 @"k.Parser.parse_not"(i64 %t19)
  %t21 = call i64 @kern_allocate(i64 32)
  %t22 = inttoptr i64 %t21 to ptr
  store i64 8, ptr %t22
  %t23 = getelementptr { i64, i64, i64, i64 }, ptr %t22, i32 0, i32 1
  store i64 %t17, ptr %t23
  %t24 = getelementptr { i64, i64, i64, i64 }, ptr %t22, i32 0, i32 2
  store i64 %t18, ptr %t24
  %t25 = getelementptr { i64, i64, i64, i64 }, ptr %t22, i32 0, i32 3
  store i64 %t20, ptr %t25
  %t26 = load i64, ptr %slot14
  %t27 = call i64 @"k.expression"(i64 %t21, i64 %t26)
  store i64 %t27, ptr %slot4
  br label %while.5
done.7:
  %t28 = load i64, ptr %slot4
  ret i64 %t28
}

define internal i64 @"k.Parser.parse_not"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.1337, i64 3)
  %t4 = call i64 @"k.Parser.is_keyword"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.line"(i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.advance"(i64 %t12)
  %t14 = call i64 @kern_string_literal(ptr @.string.1338, i64 3)
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.parse_not"(i64 %t15)
  %t17 = call i64 @kern_allocate(i64 24)
  %t18 = inttoptr i64 %t17 to ptr
  store i64 9, ptr %t18
  %t19 = getelementptr { i64, i64, i64 }, ptr %t18, i32 0, i32 1
  store i64 %t14, ptr %t19
  %t20 = getelementptr { i64, i64, i64 }, ptr %t18, i32 0, i32 2
  store i64 %t16, ptr %t20
  %t21 = load i64, ptr %slot11
  %t22 = call i64 @"k.expression"(i64 %t17, i64 %t21)
  ret i64 %t22
else.7:
  br label %end.8
end.8:
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @"k.Parser.parse_comparison"(i64 %t23)
  ret i64 %t24
}

define internal i64 @"k.Parser.parse_comparison"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot7 = alloca i64
  %slot25 = alloca i64
  %slot26 = alloca i64
  %slot27 = alloca i64
  %slot28 = alloca i64
  %slot29 = alloca i64
  %slot30 = alloca i64
  %slot87 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_range"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @"k.Parser.peek"(i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot7
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t9, i32 0, i32 0
  %t11 = load i64, ptr %t10
  %t12 = call i64 @kern_string_literal(ptr @.string.1339, i64 8)
  %t13 = call i64 @kern_string_compare(i64 %t11, i64 %t12)
  %t14 = icmp ne i64 %t13, 0
  %t15 = zext i1 %t14 to i64
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %then.17, label %else.18
then.17:
  %t20 = load i64, ptr %slot4
  ret i64 %t20
else.18:
  br label %end.19
end.19:
  %t21 = load i64, ptr %slot7
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t22, i32 0, i32 1
  %t24 = load i64, ptr %t23
  store i64 %t24, ptr %slot25
  %t31 = load i64, ptr %slot25
  %t32 = call i64 @kern_string_literal(ptr @.string.1340, i64 2)
  %t33 = call i64 @kern_string_compare(i64 %t31, i64 %t32)
  %t34 = icmp eq i64 %t33, 0
  %t35 = zext i1 %t34 to i64
  store i64 %t35, ptr %slot30
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %logic.38, label %right.37
right.37:
  %t39 = load i64, ptr %slot25
  %t40 = call i64 @kern_string_literal(ptr @.string.1341, i64 2)
  %t41 = call i64 @kern_string_compare(i64 %t39, i64 %t40)
  %t42 = icmp eq i64 %t41, 0
  %t43 = zext i1 %t42 to i64
  store i64 %t43, ptr %slot30
  br label %logic.38
logic.38:
  %t44 = load i64, ptr %slot30
  store i64 %t44, ptr %slot29
  %t45 = icmp ne i64 %t44, 0
  br i1 %t45, label %logic.47, label %right.46
right.46:
  %t48 = load i64, ptr %slot25
  %t49 = call i64 @kern_string_literal(ptr @.string.1342, i64 1)
  %t50 = call i64 @kern_string_compare(i64 %t48, i64 %t49)
  %t51 = icmp eq i64 %t50, 0
  %t52 = zext i1 %t51 to i64
  store i64 %t52, ptr %slot29
  br label %logic.47
logic.47:
  %t53 = load i64, ptr %slot29
  store i64 %t53, ptr %slot28
  %t54 = icmp ne i64 %t53, 0
  br i1 %t54, label %logic.56, label %right.55
right.55:
  %t57 = load i64, ptr %slot25
  %t58 = call i64 @kern_string_literal(ptr @.string.1343, i64 2)
  %t59 = call i64 @kern_string_compare(i64 %t57, i64 %t58)
  %t60 = icmp eq i64 %t59, 0
  %t61 = zext i1 %t60 to i64
  store i64 %t61, ptr %slot28
  br label %logic.56
logic.56:
  %t62 = load i64, ptr %slot28
  store i64 %t62, ptr %slot27
  %t63 = icmp ne i64 %t62, 0
  br i1 %t63, label %logic.65, label %right.64
right.64:
  %t66 = load i64, ptr %slot25
  %t67 = call i64 @kern_string_literal(ptr @.string.1344, i64 1)
  %t68 = call i64 @kern_string_compare(i64 %t66, i64 %t67)
  %t69 = icmp eq i64 %t68, 0
  %t70 = zext i1 %t69 to i64
  store i64 %t70, ptr %slot27
  br label %logic.65
logic.65:
  %t71 = load i64, ptr %slot27
  store i64 %t71, ptr %slot26
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %logic.74, label %right.73
right.73:
  %t75 = load i64, ptr %slot25
  %t76 = call i64 @kern_string_literal(ptr @.string.1345, i64 2)
  %t77 = call i64 @kern_string_compare(i64 %t75, i64 %t76)
  %t78 = icmp eq i64 %t77, 0
  %t79 = zext i1 %t78 to i64
  store i64 %t79, ptr %slot26
  br label %logic.74
logic.74:
  %t80 = load i64, ptr %slot26
  %t81 = icmp ne i64 %t80, 0
  br i1 %t81, label %then.82, label %else.83
then.82:
  %t85 = load i64, ptr %slot1
  %t86 = call i64 @"k.Parser.line"(i64 %t85)
  store i64 %t86, ptr %slot87
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @"k.Parser.advance"(i64 %t88)
  %t90 = load i64, ptr %slot25
  %t91 = load i64, ptr %slot4
  %t92 = load i64, ptr %slot1
  %t93 = call i64 @"k.Parser.parse_range"(i64 %t92)
  %t94 = call i64 @kern_allocate(i64 32)
  %t95 = inttoptr i64 %t94 to ptr
  store i64 8, ptr %t95
  %t96 = getelementptr { i64, i64, i64, i64 }, ptr %t95, i32 0, i32 1
  store i64 %t90, ptr %t96
  %t97 = getelementptr { i64, i64, i64, i64 }, ptr %t95, i32 0, i32 2
  store i64 %t91, ptr %t97
  %t98 = getelementptr { i64, i64, i64, i64 }, ptr %t95, i32 0, i32 3
  store i64 %t93, ptr %t98
  %t99 = load i64, ptr %slot87
  %t100 = call i64 @"k.expression"(i64 %t94, i64 %t99)
  ret i64 %t100
else.83:
  br label %end.84
end.84:
  %t101 = load i64, ptr %slot4
  ret i64 %t101
}

define internal i64 @"k.Parser.parse_range"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot24 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_additive"(i64 %t2)
  store i64 %t3, ptr %slot4
  store i64 0, ptr %slot5
  %t6 = load i64, ptr %slot1
  %t7 = call i64 @kern_string_literal(ptr @.string.1346, i64 7)
  %t8 = call i64 @"k.Parser.is_keyword"(i64 %t6, i64 %t7)
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  store i64 1, ptr %slot5
  br label %end.12
else.11:
  %t13 = load i64, ptr %slot1
  %t14 = call i64 @kern_string_literal(ptr @.string.1347, i64 5)
  %t15 = call i64 @"k.Parser.is_keyword"(i64 %t13, i64 %t14)
  %t16 = xor i64 %t15, 1
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %then.18, label %else.19
then.18:
  %t21 = load i64, ptr %slot4
  ret i64 %t21
else.19:
  br label %end.20
end.20:
  br label %end.12
end.12:
  %t22 = load i64, ptr %slot1
  %t23 = call i64 @"k.Parser.line"(i64 %t22)
  store i64 %t23, ptr %slot24
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @"k.Parser.advance"(i64 %t25)
  %t27 = load i64, ptr %slot4
  %t28 = load i64, ptr %slot1
  %t29 = call i64 @"k.Parser.parse_additive"(i64 %t28)
  %t30 = load i64, ptr %slot5
  %t31 = call i64 @kern_allocate(i64 32)
  %t32 = inttoptr i64 %t31 to ptr
  store i64 10, ptr %t32
  %t33 = getelementptr { i64, i64, i64, i64 }, ptr %t32, i32 0, i32 1
  store i64 %t27, ptr %t33
  %t34 = getelementptr { i64, i64, i64, i64 }, ptr %t32, i32 0, i32 2
  store i64 %t29, ptr %t34
  %t35 = getelementptr { i64, i64, i64, i64 }, ptr %t32, i32 0, i32 3
  store i64 %t30, ptr %t35
  %t36 = load i64, ptr %slot24
  %t37 = call i64 @"k.expression"(i64 %t31, i64 %t36)
  ret i64 %t37
}

define internal i64 @"k.Parser.parse_additive"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot22 = alloca i64
  %slot28 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_multiplicative"(i64 %t2)
  store i64 %t3, ptr %slot4
  br label %while.5
while.5:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.1348, i64 1)
  %t11 = call i64 @"k.Parser.is_op"(i64 %t9, i64 %t10)
  store i64 %t11, ptr %slot8
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %logic.14, label %right.13
right.13:
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.1349, i64 1)
  %t17 = call i64 @"k.Parser.is_op"(i64 %t15, i64 %t16)
  store i64 %t17, ptr %slot8
  br label %logic.14
logic.14:
  %t18 = load i64, ptr %slot8
  %t19 = icmp ne i64 %t18, 0
  br i1 %t19, label %body.6, label %done.7
body.6:
  %t20 = load i64, ptr %slot1
  %t21 = call i64 @"k.Parser.line"(i64 %t20)
  store i64 %t21, ptr %slot22
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @"k.Parser.advance"(i64 %t23)
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 1
  %t27 = load i64, ptr %t26
  store i64 %t27, ptr %slot28
  %t29 = load i64, ptr %slot28
  %t30 = load i64, ptr %slot4
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @"k.Parser.parse_multiplicative"(i64 %t31)
  %t33 = call i64 @kern_allocate(i64 32)
  %t34 = inttoptr i64 %t33 to ptr
  store i64 8, ptr %t34
  %t35 = getelementptr { i64, i64, i64, i64 }, ptr %t34, i32 0, i32 1
  store i64 %t29, ptr %t35
  %t36 = getelementptr { i64, i64, i64, i64 }, ptr %t34, i32 0, i32 2
  store i64 %t30, ptr %t36
  %t37 = getelementptr { i64, i64, i64, i64 }, ptr %t34, i32 0, i32 3
  store i64 %t32, ptr %t37
  %t38 = load i64, ptr %slot22
  %t39 = call i64 @"k.expression"(i64 %t33, i64 %t38)
  store i64 %t39, ptr %slot4
  br label %while.5
done.7:
  %t40 = load i64, ptr %slot4
  ret i64 %t40
}

define internal i64 @"k.Parser.parse_multiplicative"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot9 = alloca i64
  %slot30 = alloca i64
  %slot36 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_unary"(i64 %t2)
  store i64 %t3, ptr %slot4
  br label %while.5
while.5:
  %t10 = load i64, ptr %slot1
  %t11 = call i64 @kern_string_literal(ptr @.string.1350, i64 1)
  %t12 = call i64 @"k.Parser.is_op"(i64 %t10, i64 %t11)
  store i64 %t12, ptr %slot9
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %logic.15, label %right.14
right.14:
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.1351, i64 1)
  %t18 = call i64 @"k.Parser.is_op"(i64 %t16, i64 %t17)
  store i64 %t18, ptr %slot9
  br label %logic.15
logic.15:
  %t19 = load i64, ptr %slot9
  store i64 %t19, ptr %slot8
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %logic.22, label %right.21
right.21:
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @kern_string_literal(ptr @.string.1352, i64 1)
  %t25 = call i64 @"k.Parser.is_op"(i64 %t23, i64 %t24)
  store i64 %t25, ptr %slot8
  br label %logic.22
logic.22:
  %t26 = load i64, ptr %slot8
  %t27 = icmp ne i64 %t26, 0
  br i1 %t27, label %body.6, label %done.7
body.6:
  %t28 = load i64, ptr %slot1
  %t29 = call i64 @"k.Parser.line"(i64 %t28)
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @"k.Parser.advance"(i64 %t31)
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t33, i32 0, i32 1
  %t35 = load i64, ptr %t34
  store i64 %t35, ptr %slot36
  %t37 = load i64, ptr %slot36
  %t38 = load i64, ptr %slot4
  %t39 = load i64, ptr %slot1
  %t40 = call i64 @"k.Parser.parse_unary"(i64 %t39)
  %t41 = call i64 @kern_allocate(i64 32)
  %t42 = inttoptr i64 %t41 to ptr
  store i64 8, ptr %t42
  %t43 = getelementptr { i64, i64, i64, i64 }, ptr %t42, i32 0, i32 1
  store i64 %t37, ptr %t43
  %t44 = getelementptr { i64, i64, i64, i64 }, ptr %t42, i32 0, i32 2
  store i64 %t38, ptr %t44
  %t45 = getelementptr { i64, i64, i64, i64 }, ptr %t42, i32 0, i32 3
  store i64 %t40, ptr %t45
  %t46 = load i64, ptr %slot30
  %t47 = call i64 @"k.expression"(i64 %t41, i64 %t46)
  store i64 %t47, ptr %slot4
  br label %while.5
done.7:
  %t48 = load i64, ptr %slot4
  ret i64 %t48
}

define internal i64 @"k.Parser.parse_unary"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.1353, i64 1)
  %t4 = call i64 @"k.Parser.is_op"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.line"(i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.advance"(i64 %t12)
  %t14 = call i64 @kern_string_literal(ptr @.string.1354, i64 1)
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.parse_unary"(i64 %t15)
  %t17 = call i64 @kern_allocate(i64 24)
  %t18 = inttoptr i64 %t17 to ptr
  store i64 9, ptr %t18
  %t19 = getelementptr { i64, i64, i64 }, ptr %t18, i32 0, i32 1
  store i64 %t14, ptr %t19
  %t20 = getelementptr { i64, i64, i64 }, ptr %t18, i32 0, i32 2
  store i64 %t16, ptr %t20
  %t21 = load i64, ptr %slot11
  %t22 = call i64 @"k.expression"(i64 %t17, i64 %t21)
  ret i64 %t22
else.7:
  br label %end.8
end.8:
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @"k.Parser.parse_postfix"(i64 %t23)
  ret i64 %t24
}

define internal i64 @"k.Parser.parse_arguments"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot3 = alloca i64
  %slot18 = alloca i64
  %slot21 = alloca i64
  %slot22 = alloca i64
  %slot23 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_list_new()
  store i64 %t2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_string_literal(ptr @.string.1355, i64 1)
  %t6 = call i64 @"k.Parser.is_op"(i64 %t4, i64 %t5)
  %t7 = xor i64 %t6, 1
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  br label %while.12
while.12:
  %t15 = icmp ne i64 1, 0
  br i1 %t15, label %body.13, label %done.14
body.13:
  %t16 = call i64 @kern_allocate(i64 8)
  %t17 = inttoptr i64 %t16 to ptr
  store i64 0, ptr %t17
  store i64 %t16, ptr %slot18
  %t19 = load i64, ptr %slot1
  %t20 = call i64 @"k.Parser.peek_at"(i64 %t19, i64 1)
  store i64 %t20, ptr %slot21
  %t24 = load i64, ptr %slot1
  %t25 = call i64 @kern_string_literal(ptr @.string.1356, i64 10)
  %t26 = call i64 @"k.Parser.is_kind"(i64 %t24, i64 %t25)
  store i64 %t26, ptr %slot23
  %t27 = icmp ne i64 %t26, 0
  br i1 %t27, label %right.28, label %logic.29
right.28:
  %t30 = load i64, ptr %slot21
  %t31 = inttoptr i64 %t30 to ptr
  %t32 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t31, i32 0, i32 0
  %t33 = load i64, ptr %t32
  %t34 = call i64 @kern_string_literal(ptr @.string.1357, i64 8)
  %t35 = call i64 @kern_string_compare(i64 %t33, i64 %t34)
  %t36 = icmp eq i64 %t35, 0
  %t37 = zext i1 %t36 to i64
  store i64 %t37, ptr %slot23
  br label %logic.29
logic.29:
  %t38 = load i64, ptr %slot23
  store i64 %t38, ptr %slot22
  %t39 = icmp ne i64 %t38, 0
  br i1 %t39, label %right.40, label %logic.41
right.40:
  %t42 = load i64, ptr %slot21
  %t43 = inttoptr i64 %t42 to ptr
  %t44 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t43, i32 0, i32 1
  %t45 = load i64, ptr %t44
  %t46 = call i64 @kern_string_literal(ptr @.string.1358, i64 1)
  %t47 = call i64 @kern_string_compare(i64 %t45, i64 %t46)
  %t48 = icmp eq i64 %t47, 0
  %t49 = zext i1 %t48 to i64
  store i64 %t49, ptr %slot22
  br label %logic.41
logic.41:
  %t50 = load i64, ptr %slot22
  %t51 = icmp ne i64 %t50, 0
  br i1 %t51, label %then.52, label %else.53
then.52:
  %t55 = load i64, ptr %slot1
  %t56 = call i64 @"k.Parser.advance"(i64 %t55)
  %t57 = inttoptr i64 %t56 to ptr
  %t58 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t57, i32 0, i32 1
  %t59 = load i64, ptr %t58
  %t60 = call i64 @kern_allocate(i64 16)
  %t61 = inttoptr i64 %t60 to ptr
  store i64 1, ptr %t61
  %t62 = getelementptr { i64, i64 }, ptr %t61, i32 0, i32 1
  store i64 %t59, ptr %t62
  store i64 %t60, ptr %slot18
  %t63 = load i64, ptr %slot1
  %t64 = call i64 @"k.Parser.advance"(i64 %t63)
  br label %end.54
else.53:
  br label %end.54
end.54:
  %t65 = load i64, ptr %slot1
  %t66 = call i64 @kern_string_literal(ptr @.string.1359, i64 7)
  %t67 = call i64 @"k.Parser.accept_keyword"(i64 %t65, i64 %t66)
  %t68 = load i64, ptr %slot3
  %t69 = load i64, ptr %slot18
  %t70 = load i64, ptr %slot1
  %t71 = call i64 @"k.Parser.parse_expr"(i64 %t70)
  %t72 = call i64 @kern_allocate(i64 16)
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr { i64, i64 }, ptr %t73, i32 0, i32 0
  store i64 %t69, ptr %t74
  %t75 = getelementptr { i64, i64 }, ptr %t73, i32 0, i32 1
  store i64 %t71, ptr %t75
  call void @kern_list_append(i64 %t68, i64 %t72)
  %t76 = load i64, ptr %slot1
  %t77 = call i64 @kern_string_literal(ptr @.string.1360, i64 1)
  %t78 = call i64 @"k.Parser.accept_op"(i64 %t76, i64 %t77)
  %t79 = xor i64 %t78, 1
  %t80 = icmp ne i64 %t79, 0
  br i1 %t80, label %then.81, label %else.82
then.81:
  br label %done.14
else.82:
  br label %end.83
end.83:
  br label %while.12
done.14:
  br label %end.11
else.10:
  br label %end.11
end.11:
  %t84 = load i64, ptr %slot1
  %t85 = call i64 @kern_string_literal(ptr @.string.1361, i64 1)
  %t86 = call i64 @"k.Parser.expect_op"(i64 %t84, i64 %t85)
  %t87 = load i64, ptr %slot3
  ret i64 %t87
}

define internal i64 @"k.Parser.parse_postfix"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot11 = alloca i64
  %slot51 = alloca i64
  %slot65 = alloca i64
  %slot68 = alloca i64
  %slot69 = alloca i64
  %slot93 = alloca i64
  %slot117 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_primary"(i64 %t2)
  store i64 %t3, ptr %slot4
  br label %while.5
while.5:
  %t8 = icmp ne i64 1, 0
  br i1 %t8, label %body.6, label %done.7
body.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.line"(i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.1362, i64 1)
  %t14 = call i64 @"k.Parser.accept_op"(i64 %t12, i64 %t13)
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %then.16, label %else.17
then.16:
  %t19 = load i64, ptr %slot4
  %t20 = load i64, ptr %slot1
  %t21 = call i64 @"k.Parser.parse_arguments"(i64 %t20)
  %t22 = call i64 @kern_allocate(i64 24)
  %t23 = inttoptr i64 %t22 to ptr
  store i64 7, ptr %t23
  %t24 = getelementptr { i64, i64, i64 }, ptr %t23, i32 0, i32 1
  store i64 %t19, ptr %t24
  %t25 = getelementptr { i64, i64, i64 }, ptr %t23, i32 0, i32 2
  store i64 %t21, ptr %t25
  %t26 = load i64, ptr %slot11
  %t27 = call i64 @"k.expression"(i64 %t22, i64 %t26)
  store i64 %t27, ptr %slot4
  br label %end.18
else.17:
  %t28 = load i64, ptr %slot1
  %t29 = call i64 @kern_string_literal(ptr @.string.1363, i64 1)
  %t30 = call i64 @"k.Parser.accept_op"(i64 %t28, i64 %t29)
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %then.32, label %else.33
then.32:
  %t35 = load i64, ptr %slot4
  %t36 = load i64, ptr %slot1
  %t37 = call i64 @"k.Parser.expect_ident"(i64 %t36)
  %t38 = call i64 @kern_allocate(i64 24)
  %t39 = inttoptr i64 %t38 to ptr
  store i64 5, ptr %t39
  %t40 = getelementptr { i64, i64, i64 }, ptr %t39, i32 0, i32 1
  store i64 %t35, ptr %t40
  %t41 = getelementptr { i64, i64, i64 }, ptr %t39, i32 0, i32 2
  store i64 %t37, ptr %t41
  %t42 = load i64, ptr %slot11
  %t43 = call i64 @"k.expression"(i64 %t38, i64 %t42)
  store i64 %t43, ptr %slot4
  br label %end.34
else.33:
  %t44 = load i64, ptr %slot1
  %t45 = call i64 @kern_string_literal(ptr @.string.1364, i64 1)
  %t46 = call i64 @"k.Parser.is_op"(i64 %t44, i64 %t45)
  %t47 = icmp ne i64 %t46, 0
  br i1 %t47, label %then.48, label %else.49
then.48:
  store i64 0, ptr %slot51
  %t52 = load i64, ptr %slot4
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr { i64, i64 }, ptr %t53, i32 0, i32 0
  %t55 = load i64, ptr %t54
  %t57 = inttoptr i64 %t55 to ptr
  %t58 = load i64, ptr %t57
  %t61 = icmp eq i64 %t58, 4
  br i1 %t61, label %case.59, label %next.60
case.59:
  %t62 = inttoptr i64 %t55 to ptr
  %t63 = getelementptr { i64, i64 }, ptr %t62, i32 0, i32 1
  %t64 = load i64, ptr %t63
  store i64 %t64, ptr %slot65
  %t66 = load i64, ptr %slot65
  %t67 = call i64 @kern_string_byte(i64 %t66, i64 0)
  store i64 %t67, ptr %slot68
  %t70 = load i64, ptr %slot68
  %t71 = icmp sge i64 %t70, 65
  %t72 = zext i1 %t71 to i64
  store i64 %t72, ptr %slot69
  %t73 = icmp ne i64 %t72, 0
  br i1 %t73, label %right.74, label %logic.75
right.74:
  %t76 = load i64, ptr %slot68
  %t77 = icmp sle i64 %t76, 90
  %t78 = zext i1 %t77 to i64
  store i64 %t78, ptr %slot69
  br label %logic.75
logic.75:
  %t79 = load i64, ptr %slot69
  store i64 %t79, ptr %slot51
  br label %matched.56
next.60:
  br i1 true, label %case.80, label %next.81
case.80:
  br label %matched.56
next.81:
  %t82 = call i64 @kern_string_literal(ptr @.string.1365, i64 15)
  call void @kern_panic(i64 %t82)
  unreachable
matched.56:
  %t83 = load i64, ptr %slot1
  %t84 = call i64 @"k.Parser.advance"(i64 %t83)
  %t85 = load i64, ptr %slot51
  %t86 = icmp ne i64 %t85, 0
  br i1 %t86, label %then.87, label %else.88
then.87:
  %t90 = call i64 @kern_list_new()
  %t91 = load i64, ptr %slot1
  %t92 = call i64 @"k.Parser.parse_type"(i64 %t91)
  call void @kern_list_append(i64 %t90, i64 %t92)
  store i64 %t90, ptr %slot93
  br label %while.94
while.94:
  %t97 = load i64, ptr %slot1
  %t98 = call i64 @kern_string_literal(ptr @.string.1366, i64 1)
  %t99 = call i64 @"k.Parser.accept_op"(i64 %t97, i64 %t98)
  %t100 = icmp ne i64 %t99, 0
  br i1 %t100, label %body.95, label %done.96
body.95:
  %t101 = load i64, ptr %slot93
  %t102 = load i64, ptr %slot1
  %t103 = call i64 @"k.Parser.parse_type"(i64 %t102)
  call void @kern_list_append(i64 %t101, i64 %t103)
  br label %while.94
done.96:
  %t104 = load i64, ptr %slot1
  %t105 = call i64 @kern_string_literal(ptr @.string.1367, i64 1)
  %t106 = call i64 @"k.Parser.expect_op"(i64 %t104, i64 %t105)
  %t107 = load i64, ptr %slot4
  %t108 = load i64, ptr %slot93
  %t109 = call i64 @kern_allocate(i64 24)
  %t110 = inttoptr i64 %t109 to ptr
  store i64 11, ptr %t110
  %t111 = getelementptr { i64, i64, i64 }, ptr %t110, i32 0, i32 1
  store i64 %t107, ptr %t111
  %t112 = getelementptr { i64, i64, i64 }, ptr %t110, i32 0, i32 2
  store i64 %t108, ptr %t112
  %t113 = load i64, ptr %slot11
  %t114 = call i64 @"k.expression"(i64 %t109, i64 %t113)
  store i64 %t114, ptr %slot4
  br label %end.89
else.88:
  %t115 = load i64, ptr %slot1
  %t116 = call i64 @"k.Parser.parse_expr"(i64 %t115)
  store i64 %t116, ptr %slot117
  %t118 = load i64, ptr %slot1
  %t119 = call i64 @kern_string_literal(ptr @.string.1368, i64 1)
  %t120 = call i64 @"k.Parser.expect_op"(i64 %t118, i64 %t119)
  %t121 = load i64, ptr %slot4
  %t122 = load i64, ptr %slot117
  %t123 = call i64 @kern_allocate(i64 24)
  %t124 = inttoptr i64 %t123 to ptr
  store i64 6, ptr %t124
  %t125 = getelementptr { i64, i64, i64 }, ptr %t124, i32 0, i32 1
  store i64 %t121, ptr %t125
  %t126 = getelementptr { i64, i64, i64 }, ptr %t124, i32 0, i32 2
  store i64 %t122, ptr %t126
  %t127 = load i64, ptr %slot11
  %t128 = call i64 @"k.expression"(i64 %t123, i64 %t127)
  store i64 %t128, ptr %slot4
  br label %end.89
end.89:
  br label %end.50
else.49:
  %t129 = load i64, ptr %slot4
  ret i64 %t129
end.50:
  br label %end.34
end.34:
  br label %end.18
end.18:
  br label %while.5
done.7:
  %t130 = load i64, ptr %slot4
  ret i64 %t130
}

define internal i64 @"k.Parser.parse_primary"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot7 = alloca i64
  %slot71 = alloca i64
  %slot72 = alloca i64
  %slot73 = alloca i64
  %slot122 = alloca i64
  %slot182 = alloca i64
  %slot212 = alloca i64
  %slot242 = alloca i64
  %slot269 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @"k.Parser.advance"(i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot7
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t9, i32 0, i32 0
  %t11 = load i64, ptr %t10
  %t12 = call i64 @kern_string_literal(ptr @.string.1369, i64 7)
  %t13 = call i64 @kern_string_compare(i64 %t11, i64 %t12)
  %t14 = icmp eq i64 %t13, 0
  %t15 = zext i1 %t14 to i64
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %then.17, label %else.18
then.17:
  %t20 = load i64, ptr %slot7
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t21, i32 0, i32 2
  %t23 = load i64, ptr %t22
  %t24 = call i64 @kern_allocate(i64 16)
  %t25 = inttoptr i64 %t24 to ptr
  store i64 0, ptr %t25
  %t26 = getelementptr { i64, i64 }, ptr %t25, i32 0, i32 1
  store i64 %t23, ptr %t26
  %t27 = load i64, ptr %slot4
  %t28 = call i64 @"k.expression"(i64 %t24, i64 %t27)
  ret i64 %t28
else.18:
  br label %end.19
end.19:
  %t29 = load i64, ptr %slot7
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t30, i32 0, i32 0
  %t32 = load i64, ptr %t31
  %t33 = call i64 @kern_string_literal(ptr @.string.1370, i64 5)
  %t34 = call i64 @kern_string_compare(i64 %t32, i64 %t33)
  %t35 = icmp eq i64 %t34, 0
  %t36 = zext i1 %t35 to i64
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %then.38, label %else.39
then.38:
  %t41 = load i64, ptr %slot7
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t42, i32 0, i32 3
  %t44 = load i64, ptr %t43
  %t45 = call i64 @kern_allocate(i64 16)
  %t46 = inttoptr i64 %t45 to ptr
  store i64 1, ptr %t46
  %t47 = getelementptr { i64, i64 }, ptr %t46, i32 0, i32 1
  store i64 %t44, ptr %t47
  %t48 = load i64, ptr %slot4
  %t49 = call i64 @"k.expression"(i64 %t45, i64 %t48)
  ret i64 %t49
else.39:
  br label %end.40
end.40:
  %t50 = load i64, ptr %slot7
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t51, i32 0, i32 0
  %t53 = load i64, ptr %t52
  %t54 = call i64 @kern_string_literal(ptr @.string.1371, i64 4)
  %t55 = call i64 @kern_string_compare(i64 %t53, i64 %t54)
  %t56 = icmp eq i64 %t55, 0
  %t57 = zext i1 %t56 to i64
  %t58 = icmp ne i64 %t57, 0
  br i1 %t58, label %then.59, label %else.60
then.59:
  %t62 = load i64, ptr %slot7
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t63, i32 0, i32 1
  %t65 = load i64, ptr %t64
  %t66 = call i64 @kern_allocate(i64 16)
  %t67 = inttoptr i64 %t66 to ptr
  store i64 2, ptr %t67
  %t68 = getelementptr { i64, i64 }, ptr %t67, i32 0, i32 1
  store i64 %t65, ptr %t68
  %t69 = load i64, ptr %slot4
  %t70 = call i64 @"k.expression"(i64 %t66, i64 %t69)
  ret i64 %t70
else.60:
  br label %end.61
end.61:
  %t74 = load i64, ptr %slot7
  %t75 = inttoptr i64 %t74 to ptr
  %t76 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t75, i32 0, i32 0
  %t77 = load i64, ptr %t76
  %t78 = call i64 @kern_string_literal(ptr @.string.1372, i64 10)
  %t79 = call i64 @kern_string_compare(i64 %t77, i64 %t78)
  %t80 = icmp eq i64 %t79, 0
  %t81 = zext i1 %t80 to i64
  store i64 %t81, ptr %slot73
  %t82 = icmp ne i64 %t81, 0
  br i1 %t82, label %right.83, label %logic.84
right.83:
  %t85 = load i64, ptr %slot7
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t86, i32 0, i32 1
  %t88 = load i64, ptr %t87
  %t89 = call i64 @kern_string_literal(ptr @.string.1373, i64 8)
  %t90 = call i64 @kern_string_compare(i64 %t88, i64 %t89)
  %t91 = icmp eq i64 %t90, 0
  %t92 = zext i1 %t91 to i64
  store i64 %t92, ptr %slot73
  br label %logic.84
logic.84:
  %t93 = load i64, ptr %slot73
  store i64 %t93, ptr %slot72
  %t94 = icmp ne i64 %t93, 0
  br i1 %t94, label %right.95, label %logic.96
right.95:
  %t97 = load i64, ptr %slot1
  %t98 = call i64 @kern_string_literal(ptr @.string.1374, i64 10)
  %t99 = call i64 @"k.Parser.is_kind"(i64 %t97, i64 %t98)
  store i64 %t99, ptr %slot72
  br label %logic.96
logic.96:
  %t100 = load i64, ptr %slot72
  store i64 %t100, ptr %slot71
  %t101 = icmp ne i64 %t100, 0
  br i1 %t101, label %right.102, label %logic.103
right.102:
  %t104 = load i64, ptr %slot1
  %t105 = call i64 @"k.Parser.peek"(i64 %t104)
  %t106 = inttoptr i64 %t105 to ptr
  %t107 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t106, i32 0, i32 1
  %t108 = load i64, ptr %t107
  %t109 = call i64 @kern_string_literal(ptr @.string.1375, i64 2)
  %t110 = call i64 @kern_string_compare(i64 %t108, i64 %t109)
  %t111 = icmp eq i64 %t110, 0
  %t112 = zext i1 %t111 to i64
  store i64 %t112, ptr %slot71
  br label %logic.103
logic.103:
  %t113 = load i64, ptr %slot71
  %t114 = icmp ne i64 %t113, 0
  br i1 %t114, label %then.115, label %else.116
then.115:
  %t118 = load i64, ptr %slot1
  %t119 = call i64 @"k.Parser.advance"(i64 %t118)
  %t120 = load i64, ptr %slot1
  %t121 = call i64 @"k.Parser.parse_postfix"(i64 %t120)
  store i64 %t121, ptr %slot122
  %t123 = load i64, ptr %slot1
  %t124 = call i64 @kern_string_literal(ptr @.string.1376, i64 4)
  %t125 = call i64 @"k.Parser.expect_keyword"(i64 %t123, i64 %t124)
  %t126 = load i64, ptr %slot1
  %t127 = call i64 @"k.Parser.expect_ident"(i64 %t126)
  %t128 = call i64 @kern_string_literal(ptr @.string.1377, i64 7)
  %t129 = call i64 @kern_string_compare(i64 %t127, i64 %t128)
  %t130 = icmp ne i64 %t129, 0
  %t131 = zext i1 %t130 to i64
  %t132 = icmp ne i64 %t131, 0
  br i1 %t132, label %then.133, label %else.134
then.133:
  %t136 = load i64, ptr %slot1
  %t137 = call i64 @kern_string_literal(ptr @.string.1378, i64 26)
  %t138 = call i64 @"k.Parser.fail"(i64 %t136, i64 %t137)
  br label %end.135
else.134:
  br label %end.135
end.135:
  %t139 = load i64, ptr %slot1
  %t140 = call i64 @"k.Parser.expect_ident"(i64 %t139)
  %t141 = call i64 @kern_string_literal(ptr @.string.1379, i64 2)
  %t142 = call i64 @kern_string_compare(i64 %t140, i64 %t141)
  %t143 = icmp ne i64 %t142, 0
  %t144 = zext i1 %t143 to i64
  %t145 = icmp ne i64 %t144, 0
  br i1 %t145, label %then.146, label %else.147
then.146:
  %t149 = load i64, ptr %slot1
  %t150 = call i64 @kern_string_literal(ptr @.string.1380, i64 26)
  %t151 = call i64 @"k.Parser.fail"(i64 %t149, i64 %t150)
  br label %end.148
else.147:
  br label %end.148
end.148:
  %t152 = load i64, ptr %slot122
  %t153 = load i64, ptr %slot1
  %t154 = call i64 @"k.Parser.expect_ident"(i64 %t153)
  %t155 = call i64 @kern_allocate(i64 24)
  %t156 = inttoptr i64 %t155 to ptr
  store i64 12, ptr %t156
  %t157 = getelementptr { i64, i64, i64 }, ptr %t156, i32 0, i32 1
  store i64 %t152, ptr %t157
  %t158 = getelementptr { i64, i64, i64 }, ptr %t156, i32 0, i32 2
  store i64 %t154, ptr %t158
  %t159 = load i64, ptr %slot4
  %t160 = call i64 @"k.expression"(i64 %t155, i64 %t159)
  ret i64 %t160
else.116:
  br label %end.117
end.117:
  %t161 = load i64, ptr %slot7
  %t162 = inttoptr i64 %t161 to ptr
  %t163 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t162, i32 0, i32 0
  %t164 = load i64, ptr %t163
  %t165 = call i64 @kern_string_literal(ptr @.string.1381, i64 10)
  %t166 = call i64 @kern_string_compare(i64 %t164, i64 %t165)
  %t167 = icmp eq i64 %t166, 0
  %t168 = zext i1 %t167 to i64
  %t169 = icmp ne i64 %t168, 0
  br i1 %t169, label %then.170, label %else.171
then.170:
  %t173 = load i64, ptr %slot7
  %t174 = inttoptr i64 %t173 to ptr
  %t175 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t174, i32 0, i32 1
  %t176 = load i64, ptr %t175
  %t177 = call i64 @kern_allocate(i64 16)
  %t178 = inttoptr i64 %t177 to ptr
  store i64 4, ptr %t178
  %t179 = getelementptr { i64, i64 }, ptr %t178, i32 0, i32 1
  store i64 %t176, ptr %t179
  %t180 = load i64, ptr %slot4
  %t181 = call i64 @"k.expression"(i64 %t177, i64 %t180)
  ret i64 %t181
else.171:
  br label %end.172
end.172:
  %t183 = load i64, ptr %slot7
  %t184 = inttoptr i64 %t183 to ptr
  %t185 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t184, i32 0, i32 0
  %t186 = load i64, ptr %t185
  %t187 = call i64 @kern_string_literal(ptr @.string.1382, i64 7)
  %t188 = call i64 @kern_string_compare(i64 %t186, i64 %t187)
  %t189 = icmp eq i64 %t188, 0
  %t190 = zext i1 %t189 to i64
  store i64 %t190, ptr %slot182
  %t191 = icmp ne i64 %t190, 0
  br i1 %t191, label %right.192, label %logic.193
right.192:
  %t194 = load i64, ptr %slot7
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t195, i32 0, i32 1
  %t197 = load i64, ptr %t196
  %t198 = call i64 @kern_string_literal(ptr @.string.1383, i64 4)
  %t199 = call i64 @kern_string_compare(i64 %t197, i64 %t198)
  %t200 = icmp eq i64 %t199, 0
  %t201 = zext i1 %t200 to i64
  store i64 %t201, ptr %slot182
  br label %logic.193
logic.193:
  %t202 = load i64, ptr %slot182
  %t203 = icmp ne i64 %t202, 0
  br i1 %t203, label %then.204, label %else.205
then.204:
  %t207 = call i64 @kern_allocate(i64 16)
  %t208 = inttoptr i64 %t207 to ptr
  store i64 3, ptr %t208
  %t209 = getelementptr { i64, i64 }, ptr %t208, i32 0, i32 1
  store i64 1, ptr %t209
  %t210 = load i64, ptr %slot4
  %t211 = call i64 @"k.expression"(i64 %t207, i64 %t210)
  ret i64 %t211
else.205:
  br label %end.206
end.206:
  %t213 = load i64, ptr %slot7
  %t214 = inttoptr i64 %t213 to ptr
  %t215 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t214, i32 0, i32 0
  %t216 = load i64, ptr %t215
  %t217 = call i64 @kern_string_literal(ptr @.string.1384, i64 7)
  %t218 = call i64 @kern_string_compare(i64 %t216, i64 %t217)
  %t219 = icmp eq i64 %t218, 0
  %t220 = zext i1 %t219 to i64
  store i64 %t220, ptr %slot212
  %t221 = icmp ne i64 %t220, 0
  br i1 %t221, label %right.222, label %logic.223
right.222:
  %t224 = load i64, ptr %slot7
  %t225 = inttoptr i64 %t224 to ptr
  %t226 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t225, i32 0, i32 1
  %t227 = load i64, ptr %t226
  %t228 = call i64 @kern_string_literal(ptr @.string.1385, i64 5)
  %t229 = call i64 @kern_string_compare(i64 %t227, i64 %t228)
  %t230 = icmp eq i64 %t229, 0
  %t231 = zext i1 %t230 to i64
  store i64 %t231, ptr %slot212
  br label %logic.223
logic.223:
  %t232 = load i64, ptr %slot212
  %t233 = icmp ne i64 %t232, 0
  br i1 %t233, label %then.234, label %else.235
then.234:
  %t237 = call i64 @kern_allocate(i64 16)
  %t238 = inttoptr i64 %t237 to ptr
  store i64 3, ptr %t238
  %t239 = getelementptr { i64, i64 }, ptr %t238, i32 0, i32 1
  store i64 0, ptr %t239
  %t240 = load i64, ptr %slot4
  %t241 = call i64 @"k.expression"(i64 %t237, i64 %t240)
  ret i64 %t241
else.235:
  br label %end.236
end.236:
  %t243 = load i64, ptr %slot7
  %t244 = inttoptr i64 %t243 to ptr
  %t245 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t244, i32 0, i32 0
  %t246 = load i64, ptr %t245
  %t247 = call i64 @kern_string_literal(ptr @.string.1386, i64 8)
  %t248 = call i64 @kern_string_compare(i64 %t246, i64 %t247)
  %t249 = icmp eq i64 %t248, 0
  %t250 = zext i1 %t249 to i64
  store i64 %t250, ptr %slot242
  %t251 = icmp ne i64 %t250, 0
  br i1 %t251, label %right.252, label %logic.253
right.252:
  %t254 = load i64, ptr %slot7
  %t255 = inttoptr i64 %t254 to ptr
  %t256 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t255, i32 0, i32 1
  %t257 = load i64, ptr %t256
  %t258 = call i64 @kern_string_literal(ptr @.string.1387, i64 1)
  %t259 = call i64 @kern_string_compare(i64 %t257, i64 %t258)
  %t260 = icmp eq i64 %t259, 0
  %t261 = zext i1 %t260 to i64
  store i64 %t261, ptr %slot242
  br label %logic.253
logic.253:
  %t262 = load i64, ptr %slot242
  %t263 = icmp ne i64 %t262, 0
  br i1 %t263, label %then.264, label %else.265
then.264:
  %t267 = load i64, ptr %slot1
  %t268 = call i64 @"k.Parser.parse_expr"(i64 %t267)
  store i64 %t268, ptr %slot269
  %t270 = load i64, ptr %slot1
  %t271 = call i64 @kern_string_literal(ptr @.string.1388, i64 1)
  %t272 = call i64 @"k.Parser.expect_op"(i64 %t270, i64 %t271)
  %t273 = load i64, ptr %slot269
  ret i64 %t273
else.265:
  br label %end.266
end.266:
  %t274 = load i64, ptr %slot1
  %t275 = inttoptr i64 %t274 to ptr
  %t276 = getelementptr { i64, i64, i64 }, ptr %t275, i32 0, i32 2
  %t277 = load i64, ptr %t276
  %t278 = sub i64 %t277, 1
  store i64 %t278, ptr %t276
  %t279 = load i64, ptr %slot1
  %t280 = call i64 @kern_string_literal(ptr @.string.1389, i64 22)
  %t281 = call i64 @"k.Parser.fail"(i64 %t279, i64 %t280)
  %t282 = call i64 @kern_allocate(i64 16)
  %t283 = inttoptr i64 %t282 to ptr
  store i64 0, ptr %t283
  %t284 = getelementptr { i64, i64 }, ptr %t283, i32 0, i32 1
  store i64 0, ptr %t284
  %t285 = load i64, ptr %slot4
  %t286 = call i64 @"k.expression"(i64 %t282, i64 %t285)
  ret i64 %t286
}

define internal i64 @"k.parse"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot10 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_allocate(i64 24)
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64 }, ptr %t6, i32 0, i32 0
  store i64 %t3, ptr %t7
  %t8 = getelementptr { i64, i64, i64 }, ptr %t6, i32 0, i32 1
  store i64 %t4, ptr %t8
  %t9 = getelementptr { i64, i64, i64 }, ptr %t6, i32 0, i32 2
  store i64 0, ptr %t9
  store i64 %t5, ptr %slot10
  %t11 = load i64, ptr %slot10
  %t12 = call i64 @"k.Parser.parse_file"(i64 %t11)
  ret i64 %t12
}

define internal i64 @"k.code"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_byte(i64 %t2, i64 0)
  ret i64 %t3
}

define internal i64 @"k.is_digit"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  %t3 = load i64, ptr %slot1
  %t4 = icmp sge i64 %t3, 48
  %t5 = zext i1 %t4 to i64
  store i64 %t5, ptr %slot2
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %right.7, label %logic.8
right.7:
  %t9 = load i64, ptr %slot1
  %t10 = icmp sle i64 %t9, 57
  %t11 = zext i1 %t10 to i64
  store i64 %t11, ptr %slot2
  br label %logic.8
logic.8:
  %t12 = load i64, ptr %slot2
  ret i64 %t12
}

define internal i64 @"k.is_letter"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot18 = alloca i64
  store i64 %p0, ptr %slot1
  %t5 = load i64, ptr %slot1
  %t6 = icmp sge i64 %t5, 97
  %t7 = zext i1 %t6 to i64
  store i64 %t7, ptr %slot4
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %right.9, label %logic.10
right.9:
  %t11 = load i64, ptr %slot1
  %t12 = icmp sle i64 %t11, 122
  %t13 = zext i1 %t12 to i64
  store i64 %t13, ptr %slot4
  br label %logic.10
logic.10:
  %t14 = load i64, ptr %slot4
  store i64 %t14, ptr %slot3
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %logic.17, label %right.16
right.16:
  %t19 = load i64, ptr %slot1
  %t20 = icmp sge i64 %t19, 65
  %t21 = zext i1 %t20 to i64
  store i64 %t21, ptr %slot18
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %right.23, label %logic.24
right.23:
  %t25 = load i64, ptr %slot1
  %t26 = icmp sle i64 %t25, 90
  %t27 = zext i1 %t26 to i64
  store i64 %t27, ptr %slot18
  br label %logic.24
logic.24:
  %t28 = load i64, ptr %slot18
  store i64 %t28, ptr %slot3
  br label %logic.17
logic.17:
  %t29 = load i64, ptr %slot3
  store i64 %t29, ptr %slot2
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %logic.32, label %right.31
right.31:
  %t33 = load i64, ptr %slot1
  %t34 = icmp eq i64 %t33, 95
  %t35 = zext i1 %t34 to i64
  store i64 %t35, ptr %slot2
  br label %logic.32
logic.32:
  %t36 = load i64, ptr %slot2
  ret i64 %t36
}

define internal i64 @"k.digit_value"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot10 = alloca i64
  %slot27 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.is_digit"(i64 %t2)
  %t4 = icmp ne i64 %t3, 0
  br i1 %t4, label %then.5, label %else.6
then.5:
  %t8 = load i64, ptr %slot1
  %t9 = sub i64 %t8, 48
  ret i64 %t9
else.6:
  br label %end.7
end.7:
  %t11 = load i64, ptr %slot1
  %t12 = icmp sge i64 %t11, 97
  %t13 = zext i1 %t12 to i64
  store i64 %t13, ptr %slot10
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %right.15, label %logic.16
right.15:
  %t17 = load i64, ptr %slot1
  %t18 = icmp sle i64 %t17, 102
  %t19 = zext i1 %t18 to i64
  store i64 %t19, ptr %slot10
  br label %logic.16
logic.16:
  %t20 = load i64, ptr %slot10
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot1
  %t26 = sub i64 %t25, 87
  ret i64 %t26
else.23:
  br label %end.24
end.24:
  %t28 = load i64, ptr %slot1
  %t29 = icmp sge i64 %t28, 65
  %t30 = zext i1 %t29 to i64
  store i64 %t30, ptr %slot27
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %right.32, label %logic.33
right.32:
  %t34 = load i64, ptr %slot1
  %t35 = icmp sle i64 %t34, 70
  %t36 = zext i1 %t35 to i64
  store i64 %t36, ptr %slot27
  br label %logic.33
logic.33:
  %t37 = load i64, ptr %slot27
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = load i64, ptr %slot1
  %t43 = sub i64 %t42, 55
  ret i64 %t43
else.40:
  br label %end.41
end.41:
  ret i64 99
}

define internal i64 @"k.Lexer.fail"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 1
  %t7 = load i64, ptr %t6
  %t8 = call i64 @kern_string_literal(ptr @.string.1390, i64 1)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = load i64, ptr %slot1
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t11, i32 0, i32 6
  %t13 = load i64, ptr %t12
  %t14 = call i64 @kern_string_from_int(i64 %t13)
  %t15 = call i64 @kern_string_concat(i64 %t9, i64 %t14)
  %t16 = call i64 @kern_string_literal(ptr @.string.1391, i64 1)
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = load i64, ptr %slot2
  %t19 = call i64 @kern_string_from_int(i64 %t18)
  %t20 = call i64 @kern_string_concat(i64 %t17, i64 %t19)
  %t21 = call i64 @kern_string_literal(ptr @.string.1392, i64 2)
  %t22 = call i64 @kern_string_concat(i64 %t20, i64 %t21)
  %t23 = load i64, ptr %slot3
  %t24 = call i64 @kern_string_concat(i64 %t22, i64 %t23)
  call void @kern_print_error(i64 %t24)
  call void @kern_exit(i64 1)
  ret i64 0
}

define internal i64 @"k.Lexer.add"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 2
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_string_literal(ptr @.string.1393, i64 0)
  %t10 = load i64, ptr %slot1
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t11, i32 0, i32 6
  %t13 = load i64, ptr %t12
  %t14 = load i64, ptr %slot3
  %t15 = call i64 @kern_allocate(i64 48)
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 0
  store i64 %t8, ptr %t17
  %t18 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 1
  store i64 %t9, ptr %t18
  %t19 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 2
  store i64 0, ptr %t19
  %t20 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 3
  store i64 0, ptr %t20
  %t21 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 4
  store i64 %t13, ptr %t21
  %t22 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 5
  store i64 %t14, ptr %t22
  call void @kern_list_append(i64 %t7, i64 %t15)
  ret i64 0
}

define internal i64 @"k.Lexer.last_kind"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t3, i32 0, i32 2
  %t5 = load i64, ptr %t4
  %t6 = call i64 @kern_list_length(i64 %t5)
  %t7 = icmp eq i64 %t6, 0
  %t8 = zext i1 %t7 to i64
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  %t13 = call i64 @kern_string_literal(ptr @.string.1394, i64 0)
  ret i64 %t13
else.11:
  br label %end.12
end.12:
  %t14 = load i64, ptr %slot1
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t15, i32 0, i32 2
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot1
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t19, i32 0, i32 2
  %t21 = load i64, ptr %t20
  %t22 = call i64 @kern_list_length(i64 %t21)
  %t23 = sub i64 %t22, 1
  %t24 = call i64 @kern_list_get(i64 %t17, i64 %t23)
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 0
  %t27 = load i64, ptr %t26
  ret i64 %t27
}

define internal i64 @"k.Lexer.last_is_colon"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot24 = alloca i64
  %slot25 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t3, i32 0, i32 2
  %t5 = load i64, ptr %t4
  %t6 = call i64 @kern_list_length(i64 %t5)
  %t7 = icmp eq i64 %t6, 0
  %t8 = zext i1 %t7 to i64
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  ret i64 0
else.11:
  br label %end.12
end.12:
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t14, i32 0, i32 2
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t18, i32 0, i32 2
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_list_length(i64 %t20)
  %t22 = sub i64 %t21, 1
  %t23 = call i64 @kern_list_get(i64 %t16, i64 %t22)
  store i64 %t23, ptr %slot24
  %t26 = load i64, ptr %slot24
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t27, i32 0, i32 0
  %t29 = load i64, ptr %t28
  %t30 = call i64 @kern_string_literal(ptr @.string.1395, i64 8)
  %t31 = call i64 @kern_string_compare(i64 %t29, i64 %t30)
  %t32 = icmp eq i64 %t31, 0
  %t33 = zext i1 %t32 to i64
  store i64 %t33, ptr %slot25
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %right.35, label %logic.36
right.35:
  %t37 = load i64, ptr %slot24
  %t38 = inttoptr i64 %t37 to ptr
  %t39 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t38, i32 0, i32 1
  %t40 = load i64, ptr %t39
  %t41 = call i64 @kern_string_literal(ptr @.string.1396, i64 1)
  %t42 = call i64 @kern_string_compare(i64 %t40, i64 %t41)
  %t43 = icmp eq i64 %t42, 0
  %t44 = zext i1 %t43 to i64
  store i64 %t44, ptr %slot25
  br label %logic.36
logic.36:
  %t45 = load i64, ptr %slot25
  ret i64 %t45
}

define internal i64 @"k.Lexer.byte_at"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t5, i32 0, i32 0
  %t7 = load i64, ptr %t6
  %t8 = call i64 @kern_string_length(i64 %t7)
  %t9 = icmp sge i64 %t3, %t8
  %t10 = zext i1 %t9 to i64
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %then.12, label %else.13
then.12:
  ret i64 0
else.13:
  br label %end.14
end.14:
  %t15 = load i64, ptr %slot1
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 0
  %t18 = load i64, ptr %t17
  %t19 = load i64, ptr %slot2
  %t20 = call i64 @kern_string_byte(i64 %t18, i64 %t19)
  ret i64 %t20
}

define internal i64 @"k.Lexer.line_start_tokens"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot6 = alloca i64
  %slot12 = alloca i64
  %slot16 = alloca i64
  %slot36 = alloca i64
  %slot67 = alloca i64
  %slot68 = alloca i64
  %slot97 = alloca i64
  %slot98 = alloca i64
  %slot115 = alloca i64
  %slot160 = alloca i64
  %slot186 = alloca i64
  %slot189 = alloca i64
  %slot233 = alloca i64
  %slot234 = alloca i64
  %slot235 = alloca i64
  %slot236 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t3, i32 0, i32 5
  %t5 = load i64, ptr %t4
  store i64 %t5, ptr %slot6
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 0
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_string_length(i64 %t10)
  store i64 %t11, ptr %slot12
  br label %while.13
while.13:
  %t17 = load i64, ptr %slot6
  %t18 = load i64, ptr %slot12
  %t19 = icmp slt i64 %t17, %t18
  %t20 = zext i1 %t19 to i64
  store i64 %t20, ptr %slot16
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %right.22, label %logic.23
right.22:
  %t24 = load i64, ptr %slot1
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 0
  %t27 = load i64, ptr %t26
  %t28 = load i64, ptr %slot6
  %t29 = call i64 @kern_string_byte(i64 %t27, i64 %t28)
  %t30 = icmp eq i64 %t29, 32
  %t31 = zext i1 %t30 to i64
  store i64 %t31, ptr %slot16
  br label %logic.23
logic.23:
  %t32 = load i64, ptr %slot16
  %t33 = icmp ne i64 %t32, 0
  br i1 %t33, label %body.14, label %done.15
body.14:
  %t34 = load i64, ptr %slot6
  %t35 = add i64 %t34, 1
  store i64 %t35, ptr %slot6
  br label %while.13
done.15:
  %t37 = load i64, ptr %slot6
  %t38 = load i64, ptr %slot12
  %t39 = icmp slt i64 %t37, %t38
  %t40 = zext i1 %t39 to i64
  store i64 %t40, ptr %slot36
  %t41 = icmp ne i64 %t40, 0
  br i1 %t41, label %right.42, label %logic.43
right.42:
  %t44 = load i64, ptr %slot1
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t45, i32 0, i32 0
  %t47 = load i64, ptr %t46
  %t48 = load i64, ptr %slot6
  %t49 = call i64 @kern_string_byte(i64 %t47, i64 %t48)
  %t50 = icmp eq i64 %t49, 9
  %t51 = zext i1 %t50 to i64
  store i64 %t51, ptr %slot36
  br label %logic.43
logic.43:
  %t52 = load i64, ptr %slot36
  %t53 = icmp ne i64 %t52, 0
  br i1 %t53, label %then.54, label %else.55
then.54:
  %t57 = load i64, ptr %slot1
  %t58 = load i64, ptr %slot6
  %t59 = load i64, ptr %slot1
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t60, i32 0, i32 7
  %t62 = load i64, ptr %t61
  %t63 = sub i64 %t58, %t62
  %t64 = add i64 %t63, 1
  %t65 = call i64 @kern_string_literal(ptr @.string.1397, i64 36)
  %t66 = call i64 @"k.Lexer.fail"(i64 %t57, i64 %t64, i64 %t65)
  br label %end.56
else.55:
  br label %end.56
end.56:
  %t69 = load i64, ptr %slot6
  %t70 = load i64, ptr %slot12
  %t71 = icmp sge i64 %t69, %t70
  %t72 = zext i1 %t71 to i64
  store i64 %t72, ptr %slot68
  %t73 = icmp ne i64 %t72, 0
  br i1 %t73, label %logic.75, label %right.74
right.74:
  %t76 = load i64, ptr %slot1
  %t77 = inttoptr i64 %t76 to ptr
  %t78 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t77, i32 0, i32 0
  %t79 = load i64, ptr %t78
  %t80 = load i64, ptr %slot6
  %t81 = call i64 @kern_string_byte(i64 %t79, i64 %t80)
  %t82 = icmp eq i64 %t81, 10
  %t83 = zext i1 %t82 to i64
  store i64 %t83, ptr %slot68
  br label %logic.75
logic.75:
  %t84 = load i64, ptr %slot68
  store i64 %t84, ptr %slot67
  %t85 = icmp ne i64 %t84, 0
  br i1 %t85, label %logic.87, label %right.86
right.86:
  %t88 = load i64, ptr %slot1
  %t89 = inttoptr i64 %t88 to ptr
  %t90 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t89, i32 0, i32 0
  %t91 = load i64, ptr %t90
  %t92 = load i64, ptr %slot6
  %t93 = call i64 @kern_string_byte(i64 %t91, i64 %t92)
  %t94 = icmp eq i64 %t93, 35
  %t95 = zext i1 %t94 to i64
  store i64 %t95, ptr %slot67
  br label %logic.87
logic.87:
  %t96 = load i64, ptr %slot67
  store i64 %t96, ptr %slot97
  %t99 = load i64, ptr %slot97
  store i64 %t99, ptr %slot98
  %t100 = icmp ne i64 %t99, 0
  br i1 %t100, label %right.101, label %logic.102
right.101:
  %t103 = load i64, ptr %slot6
  %t104 = load i64, ptr %slot12
  %t105 = icmp slt i64 %t103, %t104
  %t106 = zext i1 %t105 to i64
  store i64 %t106, ptr %slot98
  br label %logic.102
logic.102:
  %t107 = load i64, ptr %slot98
  %t108 = icmp ne i64 %t107, 0
  br i1 %t108, label %then.109, label %else.110
then.109:
  br label %while.112
while.112:
  %t116 = load i64, ptr %slot6
  %t117 = load i64, ptr %slot12
  %t118 = icmp slt i64 %t116, %t117
  %t119 = zext i1 %t118 to i64
  store i64 %t119, ptr %slot115
  %t120 = icmp ne i64 %t119, 0
  br i1 %t120, label %right.121, label %logic.122
right.121:
  %t123 = load i64, ptr %slot1
  %t124 = inttoptr i64 %t123 to ptr
  %t125 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 0
  %t126 = load i64, ptr %t125
  %t127 = load i64, ptr %slot6
  %t128 = call i64 @kern_string_byte(i64 %t126, i64 %t127)
  %t129 = icmp ne i64 %t128, 10
  %t130 = zext i1 %t129 to i64
  store i64 %t130, ptr %slot115
  br label %logic.122
logic.122:
  %t131 = load i64, ptr %slot115
  %t132 = icmp ne i64 %t131, 0
  br i1 %t132, label %body.113, label %done.114
body.113:
  %t133 = load i64, ptr %slot6
  %t134 = add i64 %t133, 1
  store i64 %t134, ptr %slot6
  br label %while.112
done.114:
  %t135 = load i64, ptr %slot6
  %t136 = load i64, ptr %slot12
  %t137 = icmp slt i64 %t135, %t136
  %t138 = zext i1 %t137 to i64
  %t139 = icmp ne i64 %t138, 0
  br i1 %t139, label %then.140, label %else.141
then.140:
  %t143 = load i64, ptr %slot6
  %t144 = add i64 %t143, 1
  store i64 %t144, ptr %slot6
  %t145 = load i64, ptr %slot1
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t146, i32 0, i32 6
  %t148 = load i64, ptr %t147
  %t149 = add i64 %t148, 1
  store i64 %t149, ptr %t147
  %t150 = load i64, ptr %slot6
  %t151 = load i64, ptr %slot1
  %t152 = inttoptr i64 %t151 to ptr
  %t153 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t152, i32 0, i32 7
  %t154 = load i64, ptr %t153
  store i64 %t150, ptr %t153
  br label %end.142
else.141:
  br label %end.142
end.142:
  %t155 = load i64, ptr %slot6
  %t156 = load i64, ptr %slot1
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t157, i32 0, i32 5
  %t159 = load i64, ptr %t158
  store i64 %t155, ptr %t158
  ret i64 1
else.110:
  br label %end.111
end.111:
  store i64 0, ptr %slot160
  %t161 = load i64, ptr %slot6
  %t162 = load i64, ptr %slot12
  %t163 = icmp slt i64 %t161, %t162
  %t164 = zext i1 %t163 to i64
  %t165 = icmp ne i64 %t164, 0
  br i1 %t165, label %then.166, label %else.167
then.166:
  %t169 = load i64, ptr %slot6
  %t170 = load i64, ptr %slot1
  %t171 = inttoptr i64 %t170 to ptr
  %t172 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t171, i32 0, i32 7
  %t173 = load i64, ptr %t172
  %t174 = sub i64 %t169, %t173
  store i64 %t174, ptr %slot160
  br label %end.168
else.167:
  br label %end.168
end.168:
  %t175 = load i64, ptr %slot1
  %t176 = inttoptr i64 %t175 to ptr
  %t177 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t176, i32 0, i32 3
  %t178 = load i64, ptr %t177
  %t179 = load i64, ptr %slot1
  %t180 = inttoptr i64 %t179 to ptr
  %t181 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t180, i32 0, i32 3
  %t182 = load i64, ptr %t181
  %t183 = call i64 @kern_list_length(i64 %t182)
  %t184 = sub i64 %t183, 1
  %t185 = call i64 @kern_list_get(i64 %t178, i64 %t184)
  store i64 %t185, ptr %slot186
  %t187 = load i64, ptr %slot160
  %t188 = add i64 %t187, 1
  store i64 %t188, ptr %slot189
  %t190 = load i64, ptr %slot160
  %t191 = load i64, ptr %slot186
  %t192 = icmp sgt i64 %t190, %t191
  %t193 = zext i1 %t192 to i64
  %t194 = icmp ne i64 %t193, 0
  br i1 %t194, label %then.195, label %else.196
then.195:
  %t198 = load i64, ptr %slot1
  %t199 = call i64 @"k.Lexer.last_is_colon"(i64 %t198)
  %t200 = icmp ne i64 %t199, 0
  br i1 %t200, label %then.201, label %else.202
then.201:
  %t204 = load i64, ptr %slot1
  %t205 = inttoptr i64 %t204 to ptr
  %t206 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t205, i32 0, i32 3
  %t207 = load i64, ptr %t206
  %t208 = load i64, ptr %slot160
  call void @kern_list_append(i64 %t207, i64 %t208)
  %t209 = load i64, ptr %slot1
  %t210 = inttoptr i64 %t209 to ptr
  %t211 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t210, i32 0, i32 2
  %t212 = load i64, ptr %t211
  %t213 = call i64 @kern_string_literal(ptr @.string.1398, i64 7)
  %t214 = call i64 @kern_string_literal(ptr @.string.1399, i64 0)
  %t215 = load i64, ptr %slot1
  %t216 = inttoptr i64 %t215 to ptr
  %t217 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t216, i32 0, i32 6
  %t218 = load i64, ptr %t217
  %t219 = call i64 @kern_allocate(i64 48)
  %t220 = inttoptr i64 %t219 to ptr
  %t221 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t220, i32 0, i32 0
  store i64 %t213, ptr %t221
  %t222 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t220, i32 0, i32 1
  store i64 %t214, ptr %t222
  %t223 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t220, i32 0, i32 2
  store i64 0, ptr %t223
  %t224 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t220, i32 0, i32 3
  store i64 0, ptr %t224
  %t225 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t220, i32 0, i32 4
  store i64 %t218, ptr %t225
  %t226 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t220, i32 0, i32 5
  store i64 1, ptr %t226
  call void @kern_list_append(i64 %t212, i64 %t219)
  %t227 = load i64, ptr %slot1
  %t228 = call i64 @kern_string_literal(ptr @.string.1400, i64 6)
  %t229 = load i64, ptr %slot189
  %t230 = call i64 @"k.Lexer.add"(i64 %t227, i64 %t228, i64 %t229)
  br label %end.203
else.202:
  br label %end.203
end.203:
  br label %end.197
else.196:
  %t231 = load i64, ptr %slot1
  %t232 = call i64 @"k.Lexer.last_kind"(i64 %t231)
  store i64 %t232, ptr %slot233
  %t237 = load i64, ptr %slot1
  %t238 = inttoptr i64 %t237 to ptr
  %t239 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t238, i32 0, i32 2
  %t240 = load i64, ptr %t239
  %t241 = call i64 @kern_list_length(i64 %t240)
  %t242 = icmp sgt i64 %t241, 0
  %t243 = zext i1 %t242 to i64
  store i64 %t243, ptr %slot236
  %t244 = icmp ne i64 %t243, 0
  br i1 %t244, label %right.245, label %logic.246
right.245:
  %t247 = load i64, ptr %slot233
  %t248 = call i64 @kern_string_literal(ptr @.string.1401, i64 7)
  %t249 = call i64 @kern_string_compare(i64 %t247, i64 %t248)
  %t250 = icmp ne i64 %t249, 0
  %t251 = zext i1 %t250 to i64
  store i64 %t251, ptr %slot236
  br label %logic.246
logic.246:
  %t252 = load i64, ptr %slot236
  store i64 %t252, ptr %slot235
  %t253 = icmp ne i64 %t252, 0
  br i1 %t253, label %right.254, label %logic.255
right.254:
  %t256 = load i64, ptr %slot233
  %t257 = call i64 @kern_string_literal(ptr @.string.1402, i64 6)
  %t258 = call i64 @kern_string_compare(i64 %t256, i64 %t257)
  %t259 = icmp ne i64 %t258, 0
  %t260 = zext i1 %t259 to i64
  store i64 %t260, ptr %slot235
  br label %logic.255
logic.255:
  %t261 = load i64, ptr %slot235
  store i64 %t261, ptr %slot234
  %t262 = icmp ne i64 %t261, 0
  br i1 %t262, label %right.263, label %logic.264
right.263:
  %t265 = load i64, ptr %slot233
  %t266 = call i64 @kern_string_literal(ptr @.string.1403, i64 6)
  %t267 = call i64 @kern_string_compare(i64 %t265, i64 %t266)
  %t268 = icmp ne i64 %t267, 0
  %t269 = zext i1 %t268 to i64
  store i64 %t269, ptr %slot234
  br label %logic.264
logic.264:
  %t270 = load i64, ptr %slot234
  %t271 = icmp ne i64 %t270, 0
  br i1 %t271, label %then.272, label %else.273
then.272:
  %t275 = load i64, ptr %slot1
  %t276 = inttoptr i64 %t275 to ptr
  %t277 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t276, i32 0, i32 2
  %t278 = load i64, ptr %t277
  %t279 = call i64 @kern_string_literal(ptr @.string.1404, i64 7)
  %t280 = call i64 @kern_string_literal(ptr @.string.1405, i64 0)
  %t281 = load i64, ptr %slot1
  %t282 = inttoptr i64 %t281 to ptr
  %t283 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t282, i32 0, i32 6
  %t284 = load i64, ptr %t283
  %t285 = call i64 @kern_allocate(i64 48)
  %t286 = inttoptr i64 %t285 to ptr
  %t287 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t286, i32 0, i32 0
  store i64 %t279, ptr %t287
  %t288 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t286, i32 0, i32 1
  store i64 %t280, ptr %t288
  %t289 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t286, i32 0, i32 2
  store i64 0, ptr %t289
  %t290 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t286, i32 0, i32 3
  store i64 0, ptr %t290
  %t291 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t286, i32 0, i32 4
  store i64 %t284, ptr %t291
  %t292 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t286, i32 0, i32 5
  store i64 1, ptr %t292
  call void @kern_list_append(i64 %t278, i64 %t285)
  br label %end.274
else.273:
  br label %end.274
end.274:
  br label %while.293
while.293:
  %t296 = load i64, ptr %slot160
  %t297 = load i64, ptr %slot1
  %t298 = inttoptr i64 %t297 to ptr
  %t299 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t298, i32 0, i32 3
  %t300 = load i64, ptr %t299
  %t301 = load i64, ptr %slot1
  %t302 = inttoptr i64 %t301 to ptr
  %t303 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t302, i32 0, i32 3
  %t304 = load i64, ptr %t303
  %t305 = call i64 @kern_list_length(i64 %t304)
  %t306 = sub i64 %t305, 1
  %t307 = call i64 @kern_list_get(i64 %t300, i64 %t306)
  %t308 = icmp slt i64 %t296, %t307
  %t309 = zext i1 %t308 to i64
  %t310 = icmp ne i64 %t309, 0
  br i1 %t310, label %body.294, label %done.295
body.294:
  %t311 = load i64, ptr %slot1
  %t312 = inttoptr i64 %t311 to ptr
  %t313 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t312, i32 0, i32 3
  %t314 = load i64, ptr %t313
  %t315 = call i64 @kern_list_pop(i64 %t314)
  %t316 = load i64, ptr %slot1
  %t317 = call i64 @kern_string_literal(ptr @.string.1406, i64 6)
  %t318 = load i64, ptr %slot189
  %t319 = call i64 @"k.Lexer.add"(i64 %t316, i64 %t317, i64 %t318)
  br label %while.293
done.295:
  %t320 = load i64, ptr %slot160
  %t321 = load i64, ptr %slot1
  %t322 = inttoptr i64 %t321 to ptr
  %t323 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t322, i32 0, i32 3
  %t324 = load i64, ptr %t323
  %t325 = load i64, ptr %slot1
  %t326 = inttoptr i64 %t325 to ptr
  %t327 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t326, i32 0, i32 3
  %t328 = load i64, ptr %t327
  %t329 = call i64 @kern_list_length(i64 %t328)
  %t330 = sub i64 %t329, 1
  %t331 = call i64 @kern_list_get(i64 %t324, i64 %t330)
  %t332 = icmp ne i64 %t320, %t331
  %t333 = zext i1 %t332 to i64
  %t334 = icmp ne i64 %t333, 0
  br i1 %t334, label %then.335, label %else.336
then.335:
  %t338 = load i64, ptr %slot1
  %t339 = load i64, ptr %slot189
  %t340 = call i64 @kern_string_literal(ptr @.string.1407, i64 46)
  %t341 = call i64 @"k.Lexer.fail"(i64 %t338, i64 %t339, i64 %t340)
  br label %end.337
else.336:
  br label %end.337
end.337:
  br label %end.197
end.197:
  %t342 = load i64, ptr %slot1
  %t343 = inttoptr i64 %t342 to ptr
  %t344 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t343, i32 0, i32 8
  %t345 = load i64, ptr %t344
  store i64 0, ptr %t344
  %t346 = load i64, ptr %slot6
  %t347 = load i64, ptr %slot1
  %t348 = inttoptr i64 %t347 to ptr
  %t349 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t348, i32 0, i32 5
  %t350 = load i64, ptr %t349
  store i64 %t346, ptr %t349
  %t351 = load i64, ptr %slot6
  %t352 = load i64, ptr %slot12
  %t353 = icmp slt i64 %t351, %t352
  %t354 = zext i1 %t353 to i64
  ret i64 %t354
}

define internal i64 @"k.Lexer.string_literal"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot4 = alloca i64
  %slot14 = alloca i64
  %slot58 = alloca i64
  %slot89 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_list_new()
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t6, i32 0, i32 5
  %t8 = load i64, ptr %t7
  %t9 = add i64 %t8, 1
  store i64 %t9, ptr %t7
  br label %while.10
while.10:
  %t13 = icmp ne i64 1, 0
  br i1 %t13, label %body.11, label %done.12
body.11:
  %t15 = load i64, ptr %slot1
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 5
  %t18 = load i64, ptr %t17
  %t19 = load i64, ptr %slot1
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t20, i32 0, i32 0
  %t22 = load i64, ptr %t21
  %t23 = call i64 @kern_string_length(i64 %t22)
  %t24 = icmp sge i64 %t18, %t23
  %t25 = zext i1 %t24 to i64
  store i64 %t25, ptr %slot14
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %logic.28, label %right.27
right.27:
  %t29 = load i64, ptr %slot1
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t30, i32 0, i32 0
  %t32 = load i64, ptr %t31
  %t33 = load i64, ptr %slot1
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t34, i32 0, i32 5
  %t36 = load i64, ptr %t35
  %t37 = call i64 @kern_string_byte(i64 %t32, i64 %t36)
  %t38 = icmp eq i64 %t37, 10
  %t39 = zext i1 %t38 to i64
  store i64 %t39, ptr %slot14
  br label %logic.28
logic.28:
  %t40 = load i64, ptr %slot14
  %t41 = icmp ne i64 %t40, 0
  br i1 %t41, label %then.42, label %else.43
then.42:
  %t45 = load i64, ptr %slot1
  %t46 = load i64, ptr %slot2
  %t47 = call i64 @kern_string_literal(ptr @.string.1408, i64 19)
  %t48 = call i64 @"k.Lexer.fail"(i64 %t45, i64 %t46, i64 %t47)
  br label %end.44
else.43:
  br label %end.44
end.44:
  %t49 = load i64, ptr %slot1
  %t50 = inttoptr i64 %t49 to ptr
  %t51 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t50, i32 0, i32 0
  %t52 = load i64, ptr %t51
  %t53 = load i64, ptr %slot1
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t54, i32 0, i32 5
  %t56 = load i64, ptr %t55
  %t57 = call i64 @kern_string_byte(i64 %t52, i64 %t56)
  store i64 %t57, ptr %slot58
  %t59 = load i64, ptr %slot58
  %t60 = icmp eq i64 %t59, 34
  %t61 = zext i1 %t60 to i64
  %t62 = icmp ne i64 %t61, 0
  br i1 %t62, label %then.63, label %else.64
then.63:
  %t66 = load i64, ptr %slot1
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t67, i32 0, i32 5
  %t69 = load i64, ptr %t68
  %t70 = add i64 %t69, 1
  store i64 %t70, ptr %t68
  br label %done.12
else.64:
  br label %end.65
end.65:
  %t71 = load i64, ptr %slot58
  %t72 = icmp eq i64 %t71, 92
  %t73 = zext i1 %t72 to i64
  %t74 = icmp ne i64 %t73, 0
  br i1 %t74, label %then.75, label %else.76
then.75:
  %t78 = load i64, ptr %slot1
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t79, i32 0, i32 5
  %t81 = load i64, ptr %t80
  %t82 = add i64 %t81, 1
  store i64 %t82, ptr %t80
  %t83 = load i64, ptr %slot1
  %t84 = load i64, ptr %slot1
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t85, i32 0, i32 5
  %t87 = load i64, ptr %t86
  %t88 = call i64 @"k.Lexer.byte_at"(i64 %t83, i64 %t87)
  store i64 %t88, ptr %slot89
  %t90 = load i64, ptr %slot89
  %t91 = icmp eq i64 %t90, 110
  %t92 = zext i1 %t91 to i64
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %then.94, label %else.95
then.94:
  %t97 = load i64, ptr %slot4
  %t98 = call i64 @kern_character(i64 10)
  call void @kern_list_append(i64 %t97, i64 %t98)
  br label %end.96
else.95:
  %t99 = load i64, ptr %slot89
  %t100 = icmp eq i64 %t99, 116
  %t101 = zext i1 %t100 to i64
  %t102 = icmp ne i64 %t101, 0
  br i1 %t102, label %then.103, label %else.104
then.103:
  %t106 = load i64, ptr %slot4
  %t107 = call i64 @kern_character(i64 9)
  call void @kern_list_append(i64 %t106, i64 %t107)
  br label %end.105
else.104:
  %t108 = load i64, ptr %slot89
  %t109 = icmp eq i64 %t108, 92
  %t110 = zext i1 %t109 to i64
  %t111 = icmp ne i64 %t110, 0
  br i1 %t111, label %then.112, label %else.113
then.112:
  %t115 = load i64, ptr %slot4
  %t116 = call i64 @kern_string_literal(ptr @.string.1409, i64 1)
  call void @kern_list_append(i64 %t115, i64 %t116)
  br label %end.114
else.113:
  %t117 = load i64, ptr %slot89
  %t118 = icmp eq i64 %t117, 34
  %t119 = zext i1 %t118 to i64
  %t120 = icmp ne i64 %t119, 0
  br i1 %t120, label %then.121, label %else.122
then.121:
  %t124 = load i64, ptr %slot4
  %t125 = call i64 @kern_string_literal(ptr @.string.1410, i64 1)
  call void @kern_list_append(i64 %t124, i64 %t125)
  br label %end.123
else.122:
  %t126 = load i64, ptr %slot89
  %t127 = icmp eq i64 %t126, 48
  %t128 = zext i1 %t127 to i64
  %t129 = icmp ne i64 %t128, 0
  br i1 %t129, label %then.130, label %else.131
then.130:
  %t133 = load i64, ptr %slot4
  %t134 = call i64 @kern_character(i64 0)
  call void @kern_list_append(i64 %t133, i64 %t134)
  br label %end.132
else.131:
  %t135 = load i64, ptr %slot1
  %t136 = load i64, ptr %slot1
  %t137 = inttoptr i64 %t136 to ptr
  %t138 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t137, i32 0, i32 5
  %t139 = load i64, ptr %t138
  %t140 = load i64, ptr %slot1
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t141, i32 0, i32 7
  %t143 = load i64, ptr %t142
  %t144 = sub i64 %t139, %t143
  %t145 = add i64 %t144, 1
  %t146 = call i64 @kern_string_literal(ptr @.string.1411, i64 14)
  %t147 = call i64 @"k.Lexer.fail"(i64 %t135, i64 %t145, i64 %t146)
  br label %end.132
end.132:
  br label %end.123
end.123:
  br label %end.114
end.114:
  br label %end.105
end.105:
  br label %end.96
end.96:
  br label %end.77
else.76:
  %t148 = load i64, ptr %slot4
  %t149 = load i64, ptr %slot58
  %t150 = call i64 @kern_character(i64 %t149)
  call void @kern_list_append(i64 %t148, i64 %t150)
  br label %end.77
end.77:
  %t151 = load i64, ptr %slot1
  %t152 = inttoptr i64 %t151 to ptr
  %t153 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t152, i32 0, i32 5
  %t154 = load i64, ptr %t153
  %t155 = add i64 %t154, 1
  store i64 %t155, ptr %t153
  br label %while.10
done.12:
  %t156 = load i64, ptr %slot1
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t157, i32 0, i32 2
  %t159 = load i64, ptr %t158
  %t160 = call i64 @kern_string_literal(ptr @.string.1412, i64 4)
  %t161 = load i64, ptr %slot4
  %t162 = call i64 @kern_string_literal(ptr @.string.1413, i64 0)
  %t163 = call i64 @kern_string_join(i64 %t161, i64 %t162)
  %t164 = load i64, ptr %slot1
  %t165 = inttoptr i64 %t164 to ptr
  %t166 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t165, i32 0, i32 6
  %t167 = load i64, ptr %t166
  %t168 = load i64, ptr %slot2
  %t169 = call i64 @kern_allocate(i64 48)
  %t170 = inttoptr i64 %t169 to ptr
  %t171 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t170, i32 0, i32 0
  store i64 %t160, ptr %t171
  %t172 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t170, i32 0, i32 1
  store i64 %t163, ptr %t172
  %t173 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t170, i32 0, i32 2
  store i64 0, ptr %t173
  %t174 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t170, i32 0, i32 3
  store i64 0, ptr %t174
  %t175 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t170, i32 0, i32 4
  store i64 %t167, ptr %t175
  %t176 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t170, i32 0, i32 5
  store i64 %t168, ptr %t176
  call void @kern_list_append(i64 %t159, i64 %t169)
  ret i64 0
}

define internal i64 @"k.Lexer.number"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot12 = alloca i64
  %slot13 = alloca i64
  %slot21 = alloca i64
  %slot22 = alloca i64
  %slot29 = alloca i64
  %slot61 = alloca i64
  %slot62 = alloca i64
  %slot64 = alloca i64
  %slot89 = alloca i64
  %slot97 = alloca i64
  %slot127 = alloca i64
  %slot128 = alloca i64
  %slot129 = alloca i64
  %slot163 = alloca i64
  %slot164 = alloca i64
  %slot171 = alloca i64
  %slot186 = alloca i64
  %slot187 = alloca i64
  %slot222 = alloca i64
  %slot249 = alloca i64
  %slot250 = alloca i64
  %slot259 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 0
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 5
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_string_byte(i64 %t6, i64 %t10)
  store i64 %t11, ptr %slot12
  store i64 10, ptr %slot13
  %t14 = load i64, ptr %slot1
  %t15 = load i64, ptr %slot1
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 5
  %t18 = load i64, ptr %t17
  %t19 = add i64 %t18, 1
  %t20 = call i64 @"k.Lexer.byte_at"(i64 %t14, i64 %t19)
  store i64 %t20, ptr %slot21
  %t23 = load i64, ptr %slot12
  %t24 = icmp eq i64 %t23, 48
  %t25 = zext i1 %t24 to i64
  store i64 %t25, ptr %slot22
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %right.27, label %logic.28
right.27:
  %t30 = load i64, ptr %slot21
  %t31 = icmp eq i64 %t30, 120
  %t32 = zext i1 %t31 to i64
  store i64 %t32, ptr %slot29
  %t33 = icmp ne i64 %t32, 0
  br i1 %t33, label %logic.35, label %right.34
right.34:
  %t36 = load i64, ptr %slot21
  %t37 = icmp eq i64 %t36, 98
  %t38 = zext i1 %t37 to i64
  store i64 %t38, ptr %slot29
  br label %logic.35
logic.35:
  %t39 = load i64, ptr %slot29
  store i64 %t39, ptr %slot22
  br label %logic.28
logic.28:
  %t40 = load i64, ptr %slot22
  %t41 = icmp ne i64 %t40, 0
  br i1 %t41, label %then.42, label %else.43
then.42:
  %t45 = load i64, ptr %slot21
  %t46 = icmp eq i64 %t45, 120
  %t47 = zext i1 %t46 to i64
  %t48 = icmp ne i64 %t47, 0
  br i1 %t48, label %then.49, label %else.50
then.49:
  store i64 16, ptr %slot13
  br label %end.51
else.50:
  store i64 2, ptr %slot13
  br label %end.51
end.51:
  %t52 = load i64, ptr %slot1
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t53, i32 0, i32 5
  %t55 = load i64, ptr %t54
  %t56 = add i64 %t55, 2
  store i64 %t56, ptr %t54
  br label %end.44
else.43:
  br label %end.44
end.44:
  %t57 = load i64, ptr %slot1
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t58, i32 0, i32 5
  %t60 = load i64, ptr %t59
  store i64 %t60, ptr %slot61
  store i64 0, ptr %slot62
  %t63 = call i64 @kern_list_new()
  store i64 %t63, ptr %slot64
  br label %while.65
while.65:
  %t68 = load i64, ptr %slot1
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t69, i32 0, i32 5
  %t71 = load i64, ptr %t70
  %t72 = load i64, ptr %slot1
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t73, i32 0, i32 0
  %t75 = load i64, ptr %t74
  %t76 = call i64 @kern_string_length(i64 %t75)
  %t77 = icmp slt i64 %t71, %t76
  %t78 = zext i1 %t77 to i64
  %t79 = icmp ne i64 %t78, 0
  br i1 %t79, label %body.66, label %done.67
body.66:
  %t80 = load i64, ptr %slot1
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t81, i32 0, i32 0
  %t83 = load i64, ptr %t82
  %t84 = load i64, ptr %slot1
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t85, i32 0, i32 5
  %t87 = load i64, ptr %t86
  %t88 = call i64 @kern_string_byte(i64 %t83, i64 %t87)
  store i64 %t88, ptr %slot89
  %t90 = load i64, ptr %slot1
  %t91 = load i64, ptr %slot1
  %t92 = inttoptr i64 %t91 to ptr
  %t93 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t92, i32 0, i32 5
  %t94 = load i64, ptr %t93
  %t95 = add i64 %t94, 1
  %t96 = call i64 @"k.Lexer.byte_at"(i64 %t90, i64 %t95)
  store i64 %t96, ptr %slot97
  %t98 = load i64, ptr %slot89
  %t99 = icmp eq i64 %t98, 95
  %t100 = zext i1 %t99 to i64
  %t101 = icmp ne i64 %t100, 0
  br i1 %t101, label %then.102, label %else.103
then.102:
  %t105 = load i64, ptr %slot1
  %t106 = inttoptr i64 %t105 to ptr
  %t107 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t106, i32 0, i32 5
  %t108 = load i64, ptr %t107
  %t109 = add i64 %t108, 1
  store i64 %t109, ptr %t107
  br label %end.104
else.103:
  %t110 = load i64, ptr %slot89
  %t111 = call i64 @"k.digit_value"(i64 %t110)
  %t112 = load i64, ptr %slot13
  %t113 = icmp slt i64 %t111, %t112
  %t114 = zext i1 %t113 to i64
  %t115 = icmp ne i64 %t114, 0
  br i1 %t115, label %then.116, label %else.117
then.116:
  %t119 = load i64, ptr %slot64
  %t120 = load i64, ptr %slot89
  %t121 = call i64 @kern_character(i64 %t120)
  call void @kern_list_append(i64 %t119, i64 %t121)
  %t122 = load i64, ptr %slot1
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t123, i32 0, i32 5
  %t125 = load i64, ptr %t124
  %t126 = add i64 %t125, 1
  store i64 %t126, ptr %t124
  br label %end.118
else.117:
  %t130 = load i64, ptr %slot13
  %t131 = icmp eq i64 %t130, 10
  %t132 = zext i1 %t131 to i64
  store i64 %t132, ptr %slot129
  %t133 = icmp ne i64 %t132, 0
  br i1 %t133, label %right.134, label %logic.135
right.134:
  %t136 = load i64, ptr %slot89
  %t137 = icmp eq i64 %t136, 46
  %t138 = zext i1 %t137 to i64
  store i64 %t138, ptr %slot129
  br label %logic.135
logic.135:
  %t139 = load i64, ptr %slot129
  store i64 %t139, ptr %slot128
  %t140 = icmp ne i64 %t139, 0
  br i1 %t140, label %right.141, label %logic.142
right.141:
  %t143 = load i64, ptr %slot62
  %t144 = xor i64 %t143, 1
  store i64 %t144, ptr %slot128
  br label %logic.142
logic.142:
  %t145 = load i64, ptr %slot128
  store i64 %t145, ptr %slot127
  %t146 = icmp ne i64 %t145, 0
  br i1 %t146, label %right.147, label %logic.148
right.147:
  %t149 = load i64, ptr %slot97
  %t150 = call i64 @"k.is_digit"(i64 %t149)
  store i64 %t150, ptr %slot127
  br label %logic.148
logic.148:
  %t151 = load i64, ptr %slot127
  %t152 = icmp ne i64 %t151, 0
  br i1 %t152, label %then.153, label %else.154
then.153:
  store i64 1, ptr %slot62
  %t156 = load i64, ptr %slot64
  %t157 = call i64 @kern_string_literal(ptr @.string.1414, i64 1)
  call void @kern_list_append(i64 %t156, i64 %t157)
  %t158 = load i64, ptr %slot1
  %t159 = inttoptr i64 %t158 to ptr
  %t160 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t159, i32 0, i32 5
  %t161 = load i64, ptr %t160
  %t162 = add i64 %t161, 1
  store i64 %t162, ptr %t160
  br label %end.155
else.154:
  %t165 = load i64, ptr %slot13
  %t166 = icmp eq i64 %t165, 10
  %t167 = zext i1 %t166 to i64
  store i64 %t167, ptr %slot164
  %t168 = icmp ne i64 %t167, 0
  br i1 %t168, label %right.169, label %logic.170
right.169:
  %t172 = load i64, ptr %slot89
  %t173 = icmp eq i64 %t172, 101
  %t174 = zext i1 %t173 to i64
  store i64 %t174, ptr %slot171
  %t175 = icmp ne i64 %t174, 0
  br i1 %t175, label %logic.177, label %right.176
right.176:
  %t178 = load i64, ptr %slot89
  %t179 = icmp eq i64 %t178, 69
  %t180 = zext i1 %t179 to i64
  store i64 %t180, ptr %slot171
  br label %logic.177
logic.177:
  %t181 = load i64, ptr %slot171
  store i64 %t181, ptr %slot164
  br label %logic.170
logic.170:
  %t182 = load i64, ptr %slot164
  store i64 %t182, ptr %slot163
  %t183 = icmp ne i64 %t182, 0
  br i1 %t183, label %right.184, label %logic.185
right.184:
  %t188 = load i64, ptr %slot97
  %t189 = call i64 @"k.is_digit"(i64 %t188)
  store i64 %t189, ptr %slot187
  %t190 = icmp ne i64 %t189, 0
  br i1 %t190, label %logic.192, label %right.191
right.191:
  %t193 = load i64, ptr %slot97
  %t194 = icmp eq i64 %t193, 45
  %t195 = zext i1 %t194 to i64
  store i64 %t195, ptr %slot187
  br label %logic.192
logic.192:
  %t196 = load i64, ptr %slot187
  store i64 %t196, ptr %slot186
  %t197 = icmp ne i64 %t196, 0
  br i1 %t197, label %logic.199, label %right.198
right.198:
  %t200 = load i64, ptr %slot97
  %t201 = icmp eq i64 %t200, 43
  %t202 = zext i1 %t201 to i64
  store i64 %t202, ptr %slot186
  br label %logic.199
logic.199:
  %t203 = load i64, ptr %slot186
  store i64 %t203, ptr %slot163
  br label %logic.185
logic.185:
  %t204 = load i64, ptr %slot163
  %t205 = icmp ne i64 %t204, 0
  br i1 %t205, label %then.206, label %else.207
then.206:
  store i64 1, ptr %slot62
  %t209 = load i64, ptr %slot64
  %t210 = call i64 @kern_string_literal(ptr @.string.1415, i64 1)
  call void @kern_list_append(i64 %t209, i64 %t210)
  %t211 = load i64, ptr %slot64
  %t212 = load i64, ptr %slot97
  %t213 = call i64 @kern_character(i64 %t212)
  call void @kern_list_append(i64 %t211, i64 %t213)
  %t214 = load i64, ptr %slot1
  %t215 = inttoptr i64 %t214 to ptr
  %t216 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t215, i32 0, i32 5
  %t217 = load i64, ptr %t216
  %t218 = add i64 %t217, 2
  store i64 %t218, ptr %t216
  br label %end.208
else.207:
  br label %done.67
end.208:
  br label %end.155
end.155:
  br label %end.118
end.118:
  br label %end.104
end.104:
  br label %while.65
done.67:
  %t219 = load i64, ptr %slot64
  %t220 = call i64 @kern_string_literal(ptr @.string.1416, i64 0)
  %t221 = call i64 @kern_string_join(i64 %t219, i64 %t220)
  store i64 %t221, ptr %slot222
  %t223 = load i64, ptr %slot62
  %t224 = icmp ne i64 %t223, 0
  br i1 %t224, label %then.225, label %else.226
then.225:
  %t228 = load i64, ptr %slot1
  %t229 = inttoptr i64 %t228 to ptr
  %t230 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t229, i32 0, i32 2
  %t231 = load i64, ptr %t230
  %t232 = call i64 @kern_string_literal(ptr @.string.1417, i64 5)
  %t233 = call i64 @kern_string_literal(ptr @.string.1418, i64 0)
  %t234 = load i64, ptr %slot222
  %t235 = call i64 @kern_parse_float(i64 %t234)
  %t236 = load i64, ptr %slot1
  %t237 = inttoptr i64 %t236 to ptr
  %t238 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t237, i32 0, i32 6
  %t239 = load i64, ptr %t238
  %t240 = load i64, ptr %slot2
  %t241 = call i64 @kern_allocate(i64 48)
  %t242 = inttoptr i64 %t241 to ptr
  %t243 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t242, i32 0, i32 0
  store i64 %t232, ptr %t243
  %t244 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t242, i32 0, i32 1
  store i64 %t233, ptr %t244
  %t245 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t242, i32 0, i32 2
  store i64 0, ptr %t245
  %t246 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t242, i32 0, i32 3
  store i64 %t235, ptr %t246
  %t247 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t242, i32 0, i32 4
  store i64 %t239, ptr %t247
  %t248 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t242, i32 0, i32 5
  store i64 %t240, ptr %t248
  call void @kern_list_append(i64 %t231, i64 %t241)
  ret i64 0
else.226:
  br label %end.227
end.227:
  store i64 0, ptr %slot249
  %t251 = load i64, ptr %slot222
  %t252 = call i64 @kern_string_length(i64 %t251)
  store i64 0, ptr %slot250
  br label %for.253
for.253:
  %t257 = load i64, ptr %slot250
  %t258 = icmp slt i64 %t257, %t252
  br i1 %t258, label %body.254, label %done.256
body.254:
  store i64 %t257, ptr %slot259
  %t260 = load i64, ptr %slot249
  %t261 = load i64, ptr %slot13
  %t262 = mul i64 %t260, %t261
  %t263 = load i64, ptr %slot222
  %t264 = load i64, ptr %slot259
  %t265 = call i64 @kern_string_byte(i64 %t263, i64 %t264)
  %t266 = call i64 @"k.digit_value"(i64 %t265)
  %t267 = add i64 %t262, %t266
  store i64 %t267, ptr %slot249
  br label %step.255
step.255:
  %t268 = load i64, ptr %slot250
  %t269 = add i64 %t268, 1
  store i64 %t269, ptr %slot250
  br label %for.253
done.256:
  %t270 = load i64, ptr %slot1
  %t271 = inttoptr i64 %t270 to ptr
  %t272 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t271, i32 0, i32 2
  %t273 = load i64, ptr %t272
  %t274 = call i64 @kern_string_literal(ptr @.string.1419, i64 7)
  %t275 = call i64 @kern_string_literal(ptr @.string.1420, i64 0)
  %t276 = load i64, ptr %slot249
  %t277 = load i64, ptr %slot1
  %t278 = inttoptr i64 %t277 to ptr
  %t279 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t278, i32 0, i32 6
  %t280 = load i64, ptr %t279
  %t281 = load i64, ptr %slot2
  %t282 = call i64 @kern_allocate(i64 48)
  %t283 = inttoptr i64 %t282 to ptr
  %t284 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t283, i32 0, i32 0
  store i64 %t274, ptr %t284
  %t285 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t283, i32 0, i32 1
  store i64 %t275, ptr %t285
  %t286 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t283, i32 0, i32 2
  store i64 %t276, ptr %t286
  %t287 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t283, i32 0, i32 3
  store i64 0, ptr %t287
  %t288 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t283, i32 0, i32 4
  store i64 %t280, ptr %t288
  %t289 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t283, i32 0, i32 5
  store i64 %t281, ptr %t289
  call void @kern_list_append(i64 %t273, i64 %t282)
  ret i64 0
}

define internal i64 @"k.Lexer.word"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot7 = alloca i64
  %slot32 = alloca i64
  %slot33 = alloca i64
  %slot62 = alloca i64
  %slot64 = alloca i64
  %slot65 = alloca i64
  %slot75 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t4, i32 0, i32 5
  %t6 = load i64, ptr %t5
  store i64 %t6, ptr %slot7
  br label %while.8
while.8:
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t12, i32 0, i32 5
  %t14 = load i64, ptr %t13
  %t15 = load i64, ptr %slot1
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t16, i32 0, i32 0
  %t18 = load i64, ptr %t17
  %t19 = call i64 @kern_string_length(i64 %t18)
  %t20 = icmp slt i64 %t14, %t19
  %t21 = zext i1 %t20 to i64
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %body.9, label %done.10
body.9:
  %t23 = load i64, ptr %slot1
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t24, i32 0, i32 0
  %t26 = load i64, ptr %t25
  %t27 = load i64, ptr %slot1
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t28, i32 0, i32 5
  %t30 = load i64, ptr %t29
  %t31 = call i64 @kern_string_byte(i64 %t26, i64 %t30)
  store i64 %t31, ptr %slot32
  %t34 = load i64, ptr %slot32
  %t35 = call i64 @"k.is_letter"(i64 %t34)
  store i64 %t35, ptr %slot33
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %logic.38, label %right.37
right.37:
  %t39 = load i64, ptr %slot32
  %t40 = call i64 @"k.is_digit"(i64 %t39)
  store i64 %t40, ptr %slot33
  br label %logic.38
logic.38:
  %t41 = load i64, ptr %slot33
  %t42 = xor i64 %t41, 1
  %t43 = icmp ne i64 %t42, 0
  br i1 %t43, label %then.44, label %else.45
then.44:
  br label %done.10
else.45:
  br label %end.46
end.46:
  %t47 = load i64, ptr %slot1
  %t48 = inttoptr i64 %t47 to ptr
  %t49 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t48, i32 0, i32 5
  %t50 = load i64, ptr %t49
  %t51 = add i64 %t50, 1
  store i64 %t51, ptr %t49
  br label %while.8
done.10:
  %t52 = load i64, ptr %slot1
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t53, i32 0, i32 0
  %t55 = load i64, ptr %t54
  %t56 = load i64, ptr %slot7
  %t57 = load i64, ptr %slot1
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t58, i32 0, i32 5
  %t60 = load i64, ptr %t59
  %t61 = call i64 @kern_string_slice(i64 %t55, i64 %t56, i64 %t60)
  store i64 %t61, ptr %slot62
  %t63 = call i64 @kern_string_literal(ptr @.string.1421, i64 10)
  store i64 %t63, ptr %slot64
  %t66 = load i64, ptr @"constant.keywords"
  store i64 0, ptr %slot65
  %t67 = call i64 @kern_list_length(i64 %t66)
  br label %for.68
for.68:
  %t72 = load i64, ptr %slot65
  %t73 = icmp slt i64 %t72, %t67
  br i1 %t73, label %body.69, label %done.71
body.69:
  %t74 = call i64 @kern_list_get(i64 %t66, i64 %t72)
  store i64 %t74, ptr %slot75
  %t76 = load i64, ptr %slot75
  %t77 = load i64, ptr %slot62
  %t78 = call i64 @kern_string_compare(i64 %t76, i64 %t77)
  %t79 = icmp eq i64 %t78, 0
  %t80 = zext i1 %t79 to i64
  %t81 = icmp ne i64 %t80, 0
  br i1 %t81, label %then.82, label %else.83
then.82:
  %t85 = call i64 @kern_string_literal(ptr @.string.1422, i64 7)
  store i64 %t85, ptr %slot64
  br label %end.84
else.83:
  br label %end.84
end.84:
  br label %step.70
step.70:
  %t86 = load i64, ptr %slot65
  %t87 = add i64 %t86, 1
  store i64 %t87, ptr %slot65
  br label %for.68
done.71:
  %t88 = load i64, ptr %slot1
  %t89 = inttoptr i64 %t88 to ptr
  %t90 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t89, i32 0, i32 2
  %t91 = load i64, ptr %t90
  %t92 = load i64, ptr %slot64
  %t93 = load i64, ptr %slot62
  %t94 = load i64, ptr %slot1
  %t95 = inttoptr i64 %t94 to ptr
  %t96 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t95, i32 0, i32 6
  %t97 = load i64, ptr %t96
  %t98 = load i64, ptr %slot2
  %t99 = call i64 @kern_allocate(i64 48)
  %t100 = inttoptr i64 %t99 to ptr
  %t101 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t100, i32 0, i32 0
  store i64 %t92, ptr %t101
  %t102 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t100, i32 0, i32 1
  store i64 %t93, ptr %t102
  %t103 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t100, i32 0, i32 2
  store i64 0, ptr %t103
  %t104 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t100, i32 0, i32 3
  store i64 0, ptr %t104
  %t105 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t100, i32 0, i32 4
  store i64 %t97, ptr %t105
  %t106 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t100, i32 0, i32 5
  store i64 %t98, ptr %t106
  call void @kern_list_append(i64 %t91, i64 %t99)
  ret i64 0
}

define internal i64 @"k.Lexer.operator"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot13 = alloca i64
  %slot21 = alloca i64
  %slot22 = alloca i64
  %slot53 = alloca i64
  %slot77 = alloca i64
  %slot78 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t4 = load i64, ptr @"constant.operators"
  store i64 0, ptr %slot3
  %t5 = call i64 @kern_list_length(i64 %t4)
  br label %for.6
for.6:
  %t10 = load i64, ptr %slot3
  %t11 = icmp slt i64 %t10, %t5
  br i1 %t11, label %body.7, label %done.9
body.7:
  %t12 = call i64 @kern_list_get(i64 %t4, i64 %t10)
  store i64 %t12, ptr %slot13
  %t14 = load i64, ptr %slot1
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t15, i32 0, i32 5
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot13
  %t19 = call i64 @kern_string_length(i64 %t18)
  %t20 = add i64 %t17, %t19
  store i64 %t20, ptr %slot21
  %t23 = load i64, ptr %slot21
  %t24 = load i64, ptr %slot1
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t25, i32 0, i32 0
  %t27 = load i64, ptr %t26
  %t28 = call i64 @kern_string_length(i64 %t27)
  %t29 = icmp sle i64 %t23, %t28
  %t30 = zext i1 %t29 to i64
  store i64 %t30, ptr %slot22
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %right.32, label %logic.33
right.32:
  %t34 = load i64, ptr %slot1
  %t35 = inttoptr i64 %t34 to ptr
  %t36 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t35, i32 0, i32 0
  %t37 = load i64, ptr %t36
  %t38 = load i64, ptr %slot1
  %t39 = inttoptr i64 %t38 to ptr
  %t40 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t39, i32 0, i32 5
  %t41 = load i64, ptr %t40
  %t42 = load i64, ptr %slot21
  %t43 = call i64 @kern_string_slice(i64 %t37, i64 %t41, i64 %t42)
  %t44 = load i64, ptr %slot13
  %t45 = call i64 @kern_string_compare(i64 %t43, i64 %t44)
  %t46 = icmp eq i64 %t45, 0
  %t47 = zext i1 %t46 to i64
  store i64 %t47, ptr %slot22
  br label %logic.33
logic.33:
  %t48 = load i64, ptr %slot22
  %t49 = icmp ne i64 %t48, 0
  br i1 %t49, label %then.50, label %else.51
then.50:
  %t54 = load i64, ptr %slot13
  %t55 = call i64 @kern_string_literal(ptr @.string.1423, i64 1)
  %t56 = call i64 @kern_string_compare(i64 %t54, i64 %t55)
  %t57 = icmp eq i64 %t56, 0
  %t58 = zext i1 %t57 to i64
  store i64 %t58, ptr %slot53
  %t59 = icmp ne i64 %t58, 0
  br i1 %t59, label %logic.61, label %right.60
right.60:
  %t62 = load i64, ptr %slot13
  %t63 = call i64 @kern_string_literal(ptr @.string.1424, i64 1)
  %t64 = call i64 @kern_string_compare(i64 %t62, i64 %t63)
  %t65 = icmp eq i64 %t64, 0
  %t66 = zext i1 %t65 to i64
  store i64 %t66, ptr %slot53
  br label %logic.61
logic.61:
  %t67 = load i64, ptr %slot53
  %t68 = icmp ne i64 %t67, 0
  br i1 %t68, label %then.69, label %else.70
then.69:
  %t72 = load i64, ptr %slot1
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t73, i32 0, i32 4
  %t75 = load i64, ptr %t74
  %t76 = add i64 %t75, 1
  store i64 %t76, ptr %t74
  br label %end.71
else.70:
  br label %end.71
end.71:
  %t79 = load i64, ptr %slot13
  %t80 = call i64 @kern_string_literal(ptr @.string.1425, i64 1)
  %t81 = call i64 @kern_string_compare(i64 %t79, i64 %t80)
  %t82 = icmp eq i64 %t81, 0
  %t83 = zext i1 %t82 to i64
  store i64 %t83, ptr %slot78
  %t84 = icmp ne i64 %t83, 0
  br i1 %t84, label %logic.86, label %right.85
right.85:
  %t87 = load i64, ptr %slot13
  %t88 = call i64 @kern_string_literal(ptr @.string.1426, i64 1)
  %t89 = call i64 @kern_string_compare(i64 %t87, i64 %t88)
  %t90 = icmp eq i64 %t89, 0
  %t91 = zext i1 %t90 to i64
  store i64 %t91, ptr %slot78
  br label %logic.86
logic.86:
  %t92 = load i64, ptr %slot78
  store i64 %t92, ptr %slot77
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %right.94, label %logic.95
right.94:
  %t96 = load i64, ptr %slot1
  %t97 = inttoptr i64 %t96 to ptr
  %t98 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t97, i32 0, i32 4
  %t99 = load i64, ptr %t98
  %t100 = icmp sgt i64 %t99, 0
  %t101 = zext i1 %t100 to i64
  store i64 %t101, ptr %slot77
  br label %logic.95
logic.95:
  %t102 = load i64, ptr %slot77
  %t103 = icmp ne i64 %t102, 0
  br i1 %t103, label %then.104, label %else.105
then.104:
  %t107 = load i64, ptr %slot1
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t108, i32 0, i32 4
  %t110 = load i64, ptr %t109
  %t111 = sub i64 %t110, 1
  store i64 %t111, ptr %t109
  br label %end.106
else.105:
  br label %end.106
end.106:
  %t112 = load i64, ptr %slot1
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t113, i32 0, i32 2
  %t115 = load i64, ptr %t114
  %t116 = call i64 @kern_string_literal(ptr @.string.1427, i64 8)
  %t117 = load i64, ptr %slot13
  %t118 = load i64, ptr %slot1
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t119, i32 0, i32 6
  %t121 = load i64, ptr %t120
  %t122 = load i64, ptr %slot2
  %t123 = call i64 @kern_allocate(i64 48)
  %t124 = inttoptr i64 %t123 to ptr
  %t125 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 0
  store i64 %t116, ptr %t125
  %t126 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 1
  store i64 %t117, ptr %t126
  %t127 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 2
  store i64 0, ptr %t127
  %t128 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 3
  store i64 0, ptr %t128
  %t129 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 4
  store i64 %t121, ptr %t129
  %t130 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 5
  store i64 %t122, ptr %t130
  call void @kern_list_append(i64 %t115, i64 %t123)
  %t131 = load i64, ptr %slot21
  %t132 = load i64, ptr %slot1
  %t133 = inttoptr i64 %t132 to ptr
  %t134 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t133, i32 0, i32 5
  %t135 = load i64, ptr %t134
  store i64 %t131, ptr %t134
  ret i64 0
else.51:
  br label %end.52
end.52:
  br label %step.8
step.8:
  %t136 = load i64, ptr %slot3
  %t137 = add i64 %t136, 1
  store i64 %t137, ptr %slot3
  br label %for.6
done.9:
  %t138 = load i64, ptr %slot1
  %t139 = load i64, ptr %slot2
  %t140 = call i64 @kern_string_literal(ptr @.string.1428, i64 22)
  %t141 = load i64, ptr %slot1
  %t142 = inttoptr i64 %t141 to ptr
  %t143 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t142, i32 0, i32 0
  %t144 = load i64, ptr %t143
  %t145 = load i64, ptr %slot1
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t146, i32 0, i32 5
  %t148 = load i64, ptr %t147
  %t149 = call i64 @kern_string_byte(i64 %t144, i64 %t148)
  %t150 = call i64 @kern_character(i64 %t149)
  %t151 = call i64 @kern_string_concat(i64 %t140, i64 %t150)
  %t152 = call i64 @kern_string_literal(ptr @.string.1429, i64 1)
  %t153 = call i64 @kern_string_concat(i64 %t151, i64 %t152)
  %t154 = call i64 @"k.Lexer.fail"(i64 %t138, i64 %t139, i64 %t153)
  ret i64 0
}

define internal i64 @"k.Lexer.run"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot17 = alloca i64
  %slot67 = alloca i64
  %slot78 = alloca i64
  %slot108 = alloca i64
  %slot138 = alloca i64
  %slot204 = alloca i64
  %slot205 = alloca i64
  %slot206 = alloca i64
  store i64 %p0, ptr %slot1
  br label %while.2
while.2:
  %t5 = load i64, ptr %slot1
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t6, i32 0, i32 5
  %t8 = load i64, ptr %t7
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t10, i32 0, i32 0
  %t12 = load i64, ptr %t11
  %t13 = call i64 @kern_string_length(i64 %t12)
  %t14 = icmp sle i64 %t8, %t13
  %t15 = zext i1 %t14 to i64
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %body.3, label %done.4
body.3:
  %t18 = load i64, ptr %slot1
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t19, i32 0, i32 8
  %t21 = load i64, ptr %t20
  store i64 %t21, ptr %slot17
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %right.23, label %logic.24
right.23:
  %t25 = load i64, ptr %slot1
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t26, i32 0, i32 4
  %t28 = load i64, ptr %t27
  %t29 = icmp eq i64 %t28, 0
  %t30 = zext i1 %t29 to i64
  store i64 %t30, ptr %slot17
  br label %logic.24
logic.24:
  %t31 = load i64, ptr %slot17
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %then.33, label %else.34
then.33:
  %t36 = load i64, ptr %slot1
  %t37 = call i64 @"k.Lexer.line_start_tokens"(i64 %t36)
  %t38 = xor i64 %t37, 1
  %t39 = icmp ne i64 %t38, 0
  br i1 %t39, label %then.40, label %else.41
then.40:
  br label %done.4
else.41:
  br label %end.42
end.42:
  br label %while.2
else.34:
  br label %end.35
end.35:
  %t43 = load i64, ptr %slot1
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t44, i32 0, i32 5
  %t46 = load i64, ptr %t45
  %t47 = load i64, ptr %slot1
  %t48 = inttoptr i64 %t47 to ptr
  %t49 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t48, i32 0, i32 0
  %t50 = load i64, ptr %t49
  %t51 = call i64 @kern_string_length(i64 %t50)
  %t52 = icmp sge i64 %t46, %t51
  %t53 = zext i1 %t52 to i64
  %t54 = icmp ne i64 %t53, 0
  br i1 %t54, label %then.55, label %else.56
then.55:
  br label %done.4
else.56:
  br label %end.57
end.57:
  %t58 = load i64, ptr %slot1
  %t59 = inttoptr i64 %t58 to ptr
  %t60 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t59, i32 0, i32 0
  %t61 = load i64, ptr %t60
  %t62 = load i64, ptr %slot1
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t63, i32 0, i32 5
  %t65 = load i64, ptr %t64
  %t66 = call i64 @kern_string_byte(i64 %t61, i64 %t65)
  store i64 %t66, ptr %slot67
  %t68 = load i64, ptr %slot1
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t69, i32 0, i32 5
  %t71 = load i64, ptr %t70
  %t72 = load i64, ptr %slot1
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t73, i32 0, i32 7
  %t75 = load i64, ptr %t74
  %t76 = sub i64 %t71, %t75
  %t77 = add i64 %t76, 1
  store i64 %t77, ptr %slot78
  %t79 = load i64, ptr %slot67
  %t80 = icmp eq i64 %t79, 10
  %t81 = zext i1 %t80 to i64
  %t82 = icmp ne i64 %t81, 0
  br i1 %t82, label %then.83, label %else.84
then.83:
  %t86 = load i64, ptr %slot1
  %t87 = inttoptr i64 %t86 to ptr
  %t88 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t87, i32 0, i32 5
  %t89 = load i64, ptr %t88
  %t90 = add i64 %t89, 1
  store i64 %t90, ptr %t88
  %t91 = load i64, ptr %slot1
  %t92 = inttoptr i64 %t91 to ptr
  %t93 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t92, i32 0, i32 6
  %t94 = load i64, ptr %t93
  %t95 = add i64 %t94, 1
  store i64 %t95, ptr %t93
  %t96 = load i64, ptr %slot1
  %t97 = inttoptr i64 %t96 to ptr
  %t98 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t97, i32 0, i32 5
  %t99 = load i64, ptr %t98
  %t100 = load i64, ptr %slot1
  %t101 = inttoptr i64 %t100 to ptr
  %t102 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t101, i32 0, i32 7
  %t103 = load i64, ptr %t102
  store i64 %t99, ptr %t102
  %t104 = load i64, ptr %slot1
  %t105 = inttoptr i64 %t104 to ptr
  %t106 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t105, i32 0, i32 8
  %t107 = load i64, ptr %t106
  store i64 1, ptr %t106
  br label %end.85
else.84:
  %t109 = load i64, ptr %slot67
  %t110 = icmp eq i64 %t109, 32
  %t111 = zext i1 %t110 to i64
  store i64 %t111, ptr %slot108
  %t112 = icmp ne i64 %t111, 0
  br i1 %t112, label %logic.114, label %right.113
right.113:
  %t115 = load i64, ptr %slot67
  %t116 = icmp eq i64 %t115, 13
  %t117 = zext i1 %t116 to i64
  store i64 %t117, ptr %slot108
  br label %logic.114
logic.114:
  %t118 = load i64, ptr %slot108
  %t119 = icmp ne i64 %t118, 0
  br i1 %t119, label %then.120, label %else.121
then.120:
  %t123 = load i64, ptr %slot1
  %t124 = inttoptr i64 %t123 to ptr
  %t125 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t124, i32 0, i32 5
  %t126 = load i64, ptr %t125
  %t127 = add i64 %t126, 1
  store i64 %t127, ptr %t125
  br label %end.122
else.121:
  %t128 = load i64, ptr %slot67
  %t129 = icmp eq i64 %t128, 35
  %t130 = zext i1 %t129 to i64
  %t131 = icmp ne i64 %t130, 0
  br i1 %t131, label %then.132, label %else.133
then.132:
  br label %while.135
while.135:
  %t139 = load i64, ptr %slot1
  %t140 = inttoptr i64 %t139 to ptr
  %t141 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t140, i32 0, i32 5
  %t142 = load i64, ptr %t141
  %t143 = load i64, ptr %slot1
  %t144 = inttoptr i64 %t143 to ptr
  %t145 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t144, i32 0, i32 0
  %t146 = load i64, ptr %t145
  %t147 = call i64 @kern_string_length(i64 %t146)
  %t148 = icmp slt i64 %t142, %t147
  %t149 = zext i1 %t148 to i64
  store i64 %t149, ptr %slot138
  %t150 = icmp ne i64 %t149, 0
  br i1 %t150, label %right.151, label %logic.152
right.151:
  %t153 = load i64, ptr %slot1
  %t154 = inttoptr i64 %t153 to ptr
  %t155 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t154, i32 0, i32 0
  %t156 = load i64, ptr %t155
  %t157 = load i64, ptr %slot1
  %t158 = inttoptr i64 %t157 to ptr
  %t159 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t158, i32 0, i32 5
  %t160 = load i64, ptr %t159
  %t161 = call i64 @kern_string_byte(i64 %t156, i64 %t160)
  %t162 = icmp ne i64 %t161, 10
  %t163 = zext i1 %t162 to i64
  store i64 %t163, ptr %slot138
  br label %logic.152
logic.152:
  %t164 = load i64, ptr %slot138
  %t165 = icmp ne i64 %t164, 0
  br i1 %t165, label %body.136, label %done.137
body.136:
  %t166 = load i64, ptr %slot1
  %t167 = inttoptr i64 %t166 to ptr
  %t168 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t167, i32 0, i32 5
  %t169 = load i64, ptr %t168
  %t170 = add i64 %t169, 1
  store i64 %t170, ptr %t168
  br label %while.135
done.137:
  br label %end.134
else.133:
  %t171 = load i64, ptr %slot67
  %t172 = icmp eq i64 %t171, 34
  %t173 = zext i1 %t172 to i64
  %t174 = icmp ne i64 %t173, 0
  br i1 %t174, label %then.175, label %else.176
then.175:
  %t178 = load i64, ptr %slot1
  %t179 = load i64, ptr %slot78
  %t180 = call i64 @"k.Lexer.string_literal"(i64 %t178, i64 %t179)
  br label %end.177
else.176:
  %t181 = load i64, ptr %slot67
  %t182 = call i64 @"k.is_digit"(i64 %t181)
  %t183 = icmp ne i64 %t182, 0
  br i1 %t183, label %then.184, label %else.185
then.184:
  %t187 = load i64, ptr %slot1
  %t188 = load i64, ptr %slot78
  %t189 = call i64 @"k.Lexer.number"(i64 %t187, i64 %t188)
  br label %end.186
else.185:
  %t190 = load i64, ptr %slot67
  %t191 = call i64 @"k.is_letter"(i64 %t190)
  %t192 = icmp ne i64 %t191, 0
  br i1 %t192, label %then.193, label %else.194
then.193:
  %t196 = load i64, ptr %slot1
  %t197 = load i64, ptr %slot78
  %t198 = call i64 @"k.Lexer.word"(i64 %t196, i64 %t197)
  br label %end.195
else.194:
  %t199 = load i64, ptr %slot1
  %t200 = load i64, ptr %slot78
  %t201 = call i64 @"k.Lexer.operator"(i64 %t199, i64 %t200)
  br label %end.195
end.195:
  br label %end.186
end.186:
  br label %end.177
end.177:
  br label %end.134
end.134:
  br label %end.122
end.122:
  br label %end.85
end.85:
  br label %while.2
done.4:
  %t202 = load i64, ptr %slot1
  %t203 = call i64 @"k.Lexer.last_kind"(i64 %t202)
  store i64 %t203, ptr %slot204
  %t207 = load i64, ptr %slot1
  %t208 = inttoptr i64 %t207 to ptr
  %t209 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t208, i32 0, i32 2
  %t210 = load i64, ptr %t209
  %t211 = call i64 @kern_list_length(i64 %t210)
  %t212 = icmp sgt i64 %t211, 0
  %t213 = zext i1 %t212 to i64
  store i64 %t213, ptr %slot206
  %t214 = icmp ne i64 %t213, 0
  br i1 %t214, label %right.215, label %logic.216
right.215:
  %t217 = load i64, ptr %slot204
  %t218 = call i64 @kern_string_literal(ptr @.string.1430, i64 7)
  %t219 = call i64 @kern_string_compare(i64 %t217, i64 %t218)
  %t220 = icmp ne i64 %t219, 0
  %t221 = zext i1 %t220 to i64
  store i64 %t221, ptr %slot206
  br label %logic.216
logic.216:
  %t222 = load i64, ptr %slot206
  store i64 %t222, ptr %slot205
  %t223 = icmp ne i64 %t222, 0
  br i1 %t223, label %right.224, label %logic.225
right.224:
  %t226 = load i64, ptr %slot204
  %t227 = call i64 @kern_string_literal(ptr @.string.1431, i64 6)
  %t228 = call i64 @kern_string_compare(i64 %t226, i64 %t227)
  %t229 = icmp ne i64 %t228, 0
  %t230 = zext i1 %t229 to i64
  store i64 %t230, ptr %slot205
  br label %logic.225
logic.225:
  %t231 = load i64, ptr %slot205
  %t232 = icmp ne i64 %t231, 0
  br i1 %t232, label %then.233, label %else.234
then.233:
  %t236 = load i64, ptr %slot1
  %t237 = inttoptr i64 %t236 to ptr
  %t238 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t237, i32 0, i32 2
  %t239 = load i64, ptr %t238
  %t240 = call i64 @kern_string_literal(ptr @.string.1432, i64 7)
  %t241 = call i64 @kern_string_literal(ptr @.string.1433, i64 0)
  %t242 = load i64, ptr %slot1
  %t243 = inttoptr i64 %t242 to ptr
  %t244 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t243, i32 0, i32 6
  %t245 = load i64, ptr %t244
  %t246 = call i64 @kern_allocate(i64 48)
  %t247 = inttoptr i64 %t246 to ptr
  %t248 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t247, i32 0, i32 0
  store i64 %t240, ptr %t248
  %t249 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t247, i32 0, i32 1
  store i64 %t241, ptr %t249
  %t250 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t247, i32 0, i32 2
  store i64 0, ptr %t250
  %t251 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t247, i32 0, i32 3
  store i64 0, ptr %t251
  %t252 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t247, i32 0, i32 4
  store i64 %t245, ptr %t252
  %t253 = getelementptr { i64, i64, i64, i64, i64, i64 }, ptr %t247, i32 0, i32 5
  store i64 1, ptr %t253
  call void @kern_list_append(i64 %t239, i64 %t246)
  br label %end.235
else.234:
  br label %end.235
end.235:
  br label %while.254
while.254:
  %t257 = load i64, ptr %slot1
  %t258 = inttoptr i64 %t257 to ptr
  %t259 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t258, i32 0, i32 3
  %t260 = load i64, ptr %t259
  %t261 = call i64 @kern_list_length(i64 %t260)
  %t262 = icmp sgt i64 %t261, 1
  %t263 = zext i1 %t262 to i64
  %t264 = icmp ne i64 %t263, 0
  br i1 %t264, label %body.255, label %done.256
body.255:
  %t265 = load i64, ptr %slot1
  %t266 = inttoptr i64 %t265 to ptr
  %t267 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t266, i32 0, i32 3
  %t268 = load i64, ptr %t267
  %t269 = call i64 @kern_list_pop(i64 %t268)
  %t270 = load i64, ptr %slot1
  %t271 = call i64 @kern_string_literal(ptr @.string.1434, i64 6)
  %t272 = call i64 @"k.Lexer.add"(i64 %t270, i64 %t271, i64 1)
  br label %while.254
done.256:
  %t273 = load i64, ptr %slot1
  %t274 = call i64 @kern_string_literal(ptr @.string.1435, i64 3)
  %t275 = call i64 @"k.Lexer.add"(i64 %t273, i64 %t274, i64 1)
  ret i64 0
}

define internal i64 @"k.tokenize"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot18 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_list_new()
  %t6 = call i64 @kern_list_new()
  call void @kern_list_append(i64 %t6, i64 0)
  %t7 = call i64 @kern_allocate(i64 72)
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 0
  store i64 %t3, ptr %t9
  %t10 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 1
  store i64 %t4, ptr %t10
  %t11 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 2
  store i64 %t5, ptr %t11
  %t12 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 3
  store i64 %t6, ptr %t12
  %t13 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 4
  store i64 0, ptr %t13
  %t14 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 5
  store i64 0, ptr %t14
  %t15 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 6
  store i64 1, ptr %t15
  %t16 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 7
  store i64 0, ptr %t16
  %t17 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t8, i32 0, i32 8
  store i64 1, ptr %t17
  store i64 %t7, ptr %slot18
  %t19 = load i64, ptr %slot18
  %t20 = call i64 @"k.Lexer.run"(i64 %t19)
  %t21 = load i64, ptr %slot18
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %t22, i32 0, i32 2
  %t24 = load i64, ptr %t23
  ret i64 %t24
}

define i64 @kern_main(i64 %arguments) {
entry:
  call void @kern_initialise()
  %code = call i64 @"k.main"(i64 %arguments)
  ret i64 %code
}
