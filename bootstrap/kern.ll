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
@"constant.lean_toolchain" = internal global i64 0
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
@"constant.runtime_functions" = internal global i64 0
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
@.string.98 = private constant [5 x i8] c"float"
@.string.99 = private constant [3 x i8] c"Int"
@.string.100 = private constant [5 x i8] c"Float"
@.string.101 = private constant [19 x i8] c"kern_float_from_int"
@.string.102 = private constant [3 x i8] c"int"
@.string.103 = private constant [5 x i8] c"Float"
@.string.104 = private constant [3 x i8] c"Int"
@.string.105 = private constant [19 x i8] c"kern_int_from_float"
@.string.106 = private constant [4 x i8] c"join"
@.string.107 = private constant [12 x i8] c"List[String]"
@.string.108 = private constant [6 x i8] c"String"
@.string.109 = private constant [6 x i8] c"String"
@.string.110 = private constant [16 x i8] c"kern_string_join"
@.string.111 = private constant [11 x i8] c"parse_float"
@.string.112 = private constant [6 x i8] c"String"
@.string.113 = private constant [5 x i8] c"Float"
@.string.114 = private constant [16 x i8] c"kern_parse_float"
@"constant.builtins" = internal global i64 0
@.string.115 = private constant [3 x i8] c"and"
@.string.116 = private constant [2 x i8] c"as"
@.string.117 = private constant [5 x i8] c"break"
@.string.118 = private constant [4 x i8] c"case"
@.string.119 = private constant [8 x i8] c"continue"
@.string.120 = private constant [2 x i8] c"do"
@.string.121 = private constant [4 x i8] c"else"
@.string.122 = private constant [4 x i8] c"enum"
@.string.123 = private constant [8 x i8] c"external"
@.string.124 = private constant [5 x i8] c"false"
@.string.125 = private constant [3 x i8] c"for"
@.string.126 = private constant [4 x i8] c"from"
@.string.127 = private constant [8 x i8] c"function"
@.string.128 = private constant [2 x i8] c"if"
@.string.129 = private constant [6 x i8] c"import"
@.string.130 = private constant [2 x i8] c"in"
@.string.131 = private constant [5 x i8] c"match"
@.string.132 = private constant [7 x i8] c"mutable"
@.string.133 = private constant [3 x i8] c"not"
@.string.134 = private constant [2 x i8] c"or"
@.string.135 = private constant [9 x i8] c"otherwise"
@.string.136 = private constant [5 x i8] c"owned"
@.string.137 = private constant [4 x i8] c"pass"
@.string.138 = private constant [5 x i8] c"proof"
@.string.139 = private constant [6 x i8] c"return"
@.string.140 = private constant [6 x i8] c"struct"
@.string.141 = private constant [7 x i8] c"theorem"
@.string.142 = private constant [7 x i8] c"through"
@.string.143 = private constant [4 x i8] c"true"
@.string.144 = private constant [5 x i8] c"until"
@.string.145 = private constant [5 x i8] c"while"
@.string.146 = private constant [4 x i8] c"with"
@"constant.keywords" = internal global i64 0
@.string.147 = private constant [2 x i8] c"=="
@.string.148 = private constant [2 x i8] c"!="
@.string.149 = private constant [2 x i8] c"<="
@.string.150 = private constant [2 x i8] c">="
@.string.151 = private constant [2 x i8] c"->"
@.string.152 = private constant [2 x i8] c"+="
@.string.153 = private constant [2 x i8] c"-="
@.string.154 = private constant [2 x i8] c"*="
@.string.155 = private constant [2 x i8] c"/="
@.string.156 = private constant [1 x i8] c"("
@.string.157 = private constant [1 x i8] c")"
@.string.158 = private constant [1 x i8] c"["
@.string.159 = private constant [1 x i8] c"]"
@.string.160 = private constant [1 x i8] c","
@.string.161 = private constant [1 x i8] c":"
@.string.162 = private constant [1 x i8] c"."
@.string.163 = private constant [1 x i8] c"+"
@.string.164 = private constant [1 x i8] c"-"
@.string.165 = private constant [1 x i8] c"*"
@.string.166 = private constant [1 x i8] c"/"
@.string.167 = private constant [1 x i8] c"%"
@.string.168 = private constant [1 x i8] c"<"
@.string.169 = private constant [1 x i8] c">"
@.string.170 = private constant [1 x i8] c"="
@"constant.operators" = internal global i64 0
@.string.171 = private constant [22 x i8] c": cannot read the file"
@.string.172 = private constant [1 x i8] c"/"
@.string.173 = private constant [1 x i8] c"/"
@.string.174 = private constant [5 x i8] c".kern"
@.string.175 = private constant [15 x i8] c"no case matched"
@.string.176 = private constant [1 x i8] c"."
@.string.177 = private constant [5 x i8] c".kern"
@.string.178 = private constant [3 x i8] c".ll"
@.string.179 = private constant [23 x i8] c": cannot write the file"
@.string.180 = private constant [17 x i8] c"clang -O1 -w -o '"
@.string.181 = private constant [3 x i8] c"' '"
@.string.182 = private constant [3 x i8] c"' '"
@.string.183 = private constant [1 x i8] c"'"
@.string.184 = private constant [16 x i8] c"clang failed on "
@.string.185 = private constant [109 x i8] c"usage: kern parse FILE\E2\80\A6 | kern build FILE [-o OUTPUT] [--root DIRECTORY] [--runtime FILE] | kern prove FILE"
@.string.186 = private constant [5 x i8] c"parse"
@.string.187 = private constant [2 x i8] c": "
@.string.188 = private constant [6 x i8] c" items"
@.string.189 = private constant [17 x i8] c"runtime/runtime.c"
@.string.190 = private constant [2 x i8] c"-o"
@.string.191 = private constant [6 x i8] c"--root"
@.string.192 = private constant [9 x i8] c"--runtime"
@.string.193 = private constant [5 x i8] c"build"
@.string.194 = private constant [5 x i8] c"prove"
@.string.195 = private constant [2 x i8] c": "
@.string.196 = private constant [3 x i8] c"Int"
@.string.197 = private constant [4 x i8] c"Bool"
@.string.198 = private constant [33 x i8] c"proofs support Int and Bool, not "
@.string.199 = private constant [12 x i8] c"missing type"
@.string.200 = private constant [15 x i8] c"no case matched"
@.string.201 = private constant [0 x i8] c""
@.string.202 = private constant [1 x i8] c"("
@.string.203 = private constant [1 x i8] c")"
@.string.204 = private constant [1 x i8] c"-"
@.string.205 = private constant [2 x i8] c"(-"
@.string.206 = private constant [1 x i8] c")"
@.string.207 = private constant [2 x i8] c"(!"
@.string.208 = private constant [1 x i8] c")"
@.string.209 = private constant [1 x i8] c"+"
@.string.210 = private constant [1 x i8] c"-"
@.string.211 = private constant [1 x i8] c"*"
@.string.212 = private constant [1 x i8] c"("
@.string.213 = private constant [1 x i8] c" "
@.string.214 = private constant [1 x i8] c" "
@.string.215 = private constant [1 x i8] c")"
@.string.216 = private constant [1 x i8] c"/"
@.string.217 = private constant [10 x i8] c"(Int.tdiv "
@.string.218 = private constant [1 x i8] c" "
@.string.219 = private constant [1 x i8] c")"
@.string.220 = private constant [1 x i8] c"%"
@.string.221 = private constant [10 x i8] c"(Int.tmod "
@.string.222 = private constant [1 x i8] c" "
@.string.223 = private constant [1 x i8] c")"
@.string.224 = private constant [2 x i8] c"=="
@.string.225 = private constant [2 x i8] c"!="
@.string.226 = private constant [1 x i8] c"("
@.string.227 = private constant [1 x i8] c" "
@.string.228 = private constant [1 x i8] c" "
@.string.229 = private constant [1 x i8] c")"
@.string.230 = private constant [1 x i8] c"<"
@.string.231 = private constant [2 x i8] c"<="
@.string.232 = private constant [1 x i8] c">"
@.string.233 = private constant [2 x i8] c">="
@.string.234 = private constant [9 x i8] c"(decide ("
@.string.235 = private constant [1 x i8] c" "
@.string.236 = private constant [1 x i8] c" "
@.string.237 = private constant [2 x i8] c"))"
@.string.238 = private constant [3 x i8] c"and"
@.string.239 = private constant [1 x i8] c"("
@.string.240 = private constant [4 x i8] c" && "
@.string.241 = private constant [1 x i8] c")"
@.string.242 = private constant [2 x i8] c"or"
@.string.243 = private constant [1 x i8] c"("
@.string.244 = private constant [4 x i8] c" || "
@.string.245 = private constant [1 x i8] c")"
@.string.246 = private constant [1 x i8] c"="
@.string.247 = private constant [1 x i8] c"("
@.string.248 = private constant [3 x i8] c" = "
@.string.249 = private constant [1 x i8] c")"
@.string.250 = private constant [27 x i8] c" is not supported in proofs"
@.string.251 = private constant [42 x i8] c"this expression is not supported in proofs"
@.string.252 = private constant [15 x i8] c"no case matched"
@.string.253 = private constant [0 x i8] c""
@.string.254 = private constant [0 x i8] c""
@.string.255 = private constant [49 x i8] c"only plain function calls are supported in proofs"
@.string.256 = private constant [15 x i8] c"no case matched"
@.string.257 = private constant [17 x i8] c"unknown function "
@.string.258 = private constant [0 x i8] c""
@.string.259 = private constant [18 x i8] c" has no parameter "
@.string.260 = private constant [15 x i8] c"no case matched"
@.string.261 = private constant [0 x i8] c""
@.string.262 = private constant [1 x i8] c"("
@.string.263 = private constant [1 x i8] c" "
@.string.264 = private constant [1 x i8] c")"
@.string.265 = private constant [7 x i8] c" needs "
@.string.266 = private constant [0 x i8] c""
@.string.267 = private constant [55 x i8] c"a function in a proof must return a value on every path"
@.string.268 = private constant [5 x i8] c"(let "
@.string.269 = private constant [4 x i8] c" := "
@.string.270 = private constant [2 x i8] c"; "
@.string.271 = private constant [1 x i8] c")"
@.string.272 = private constant [4 x i8] c"(if "
@.string.273 = private constant [6 x i8] c" then "
@.string.274 = private constant [6 x i8] c" else "
@.string.275 = private constant [1 x i8] c")"
@.string.276 = private constant [15 x i8] c"no case matched"
@.string.277 = private constant [5 x i8] c"line "
@.string.278 = private constant [54 x i8] c": only bindings, if and return are supported in proofs"
@.string.279 = private constant [0 x i8] c""
@.string.280 = private constant [4 x i8] c"def "
@.string.281 = private constant [2 x i8] c" ("
@.string.282 = private constant [3 x i8] c" : "
@.string.283 = private constant [1 x i8] c")"
@.string.284 = private constant [61 x i8] c" is recursive; recursion in proofs needs a decreasing measure"
@.string.285 = private constant [3 x i8] c" : "
@.string.286 = private constant [6 x i8] c" :=\0A  "
@.string.287 = private constant [1 x i8] c"\0A"
@.string.288 = private constant [1 x i8] c"="
@.string.289 = private constant [15 x i8] c"no case matched"
@.string.290 = private constant [1 x i8] c"("
@.string.291 = private constant [8 x i8] c" = true)"
@.string.292 = private constant [15 x i8] c"no case matched"
@.string.293 = private constant [0 x i8] c""
@.string.294 = private constant [2 x i8] c" ("
@.string.295 = private constant [3 x i8] c" : "
@.string.296 = private constant [1 x i8] c")"
@.string.297 = private constant [5 x i8] c" \E2\86\92 "
@.string.298 = private constant [15 x i8] c"no case matched"
@.string.299 = private constant [8 x i8] c"theorem "
@.string.300 = private constant [39 x i8] c": equation chains are not supported yet"
@.string.301 = private constant [2 x i8] c", "
@.string.302 = private constant [20 x i8] c"intros\0A  simp only ["
@.string.303 = private constant [153 x i8] c"] at *\0A  first\0A    | omega\0A    | decide\0A    | (simp at *; done)\0A    | (simp at *; omega)\0A    | (simp at *; (repeat' split) <;> (try simp at *) <;> omega)"
@.string.304 = private constant [0 x i8] c""
@.string.305 = private constant [3 x i8] c"\E2\88\80"
@.string.306 = private constant [2 x i8] c", "
@.string.307 = private constant [8 x i8] c"theorem "
@.string.308 = private constant [3 x i8] c" : "
@.string.309 = private constant [9 x i8] c" := by\0A  "
@.string.310 = private constant [1 x i8] c"\0A"
@.string.311 = private constant [15 x i8] c"no case matched"
@.string.312 = private constant [1 x i8] c"\0A"
@.string.313 = private constant [1 x i8] c"\0A"
@.string.314 = private constant [1 x i8] c"\0A"
@.string.315 = private constant [13 x i8] c": no theorems"
@.string.316 = private constant [20 x i8] c"/tmp/kern-proof.lean"
@.string.317 = private constant [19 x i8] c"/tmp/kern-proof.out"
@.string.318 = private constant [23 x i8] c": cannot write the file"
@.string.319 = private constant [6 x i8] c"lean +"
@.string.320 = private constant [1 x i8] c" "
@.string.321 = private constant [3 x i8] c" > "
@.string.322 = private constant [5 x i8] c" 2>&1"
@.string.323 = private constant [7 x i8] c"proved "
@.string.324 = private constant [25 x i8] c": Lean rejected a proof:\0A"
@.string.325 = private constant [24 x i8] c"\0A--- generated Lean ---\0A"
@.string.326 = private constant [5 x i8] c"List["
@.string.327 = private constant [5 x i8] c"List["
@.string.328 = private constant [4 x i8] c"Map["
@.string.329 = private constant [4 x i8] c"Map["
@.string.330 = private constant [9 x i8] c"Optional["
@.string.331 = private constant [9 x i8] c"Optional["
@.string.332 = private constant [0 x i8] c""
@.string.333 = private constant [1 x i8] c"?"
@.string.334 = private constant [1 x i8] c"?"
@.string.335 = private constant [0 x i8] c""
@.string.336 = private constant [1 x i8] c"]"
@.string.337 = private constant [16 x i8] c"0123456789ABCDEF"
@.string.338 = private constant [1 x i8] c"\5C"
@.string.339 = private constant [0 x i8] c""
@.string.340 = private constant [1 x i8] c":"
@.string.341 = private constant [2 x i8] c": "
@.string.342 = private constant [3 x i8] c"Int"
@.string.343 = private constant [5 x i8] c"Float"
@.string.344 = private constant [4 x i8] c"Bool"
@.string.345 = private constant [6 x i8] c"String"
@.string.346 = private constant [4 x i8] c"Unit"
@.string.347 = private constant [4 x i8] c"List"
@.string.348 = private constant [3 x i8] c"Map"
@.string.349 = private constant [8 x i8] c"Optional"
@.string.350 = private constant [24 x i8] c" needs one type argument"
@.string.351 = private constant [1 x i8] c"["
@.string.352 = private constant [1 x i8] c"]"
@.string.353 = private constant [13 x i8] c"unknown type "
@.string.354 = private constant [0 x i8] c""
@.string.355 = private constant [15 x i8] c"no case matched"
@.string.356 = private constant [9 x i8] c"expected "
@.string.357 = private constant [8 x i8] c", found "
@.string.358 = private constant [0 x i8] c""
@.string.359 = private constant [15 x i8] c"no case matched"
@.string.360 = private constant [1 x i8] c"."
@.string.361 = private constant [0 x i8] c""
@.string.362 = private constant [0 x i8] c""
@.string.363 = private constant [15 x i8] c"no case matched"
@.string.364 = private constant [4 x i8] c"Unit"
@.string.365 = private constant [15 x i8] c"no case matched"
@.string.366 = private constant [11 x i8] c"@\22constant."
@.string.367 = private constant [1 x i8] c"\22"
@.string.368 = private constant [24 x i8] c" = internal global i64 0"
@.string.369 = private constant [12 x i8] c"  store i64 "
@.string.370 = private constant [6 x i8] c", ptr "
@.string.371 = private constant [15 x i8] c"no case matched"
@.string.372 = private constant [10 x i8] c"  ret void"
@.string.373 = private constant [49 x i8] c"define internal void @kern_initialise() {\0Aentry:\0A"
@.string.374 = private constant [1 x i8] c"\0A"
@.string.375 = private constant [1 x i8] c"\0A"
@.string.376 = private constant [1 x i8] c"\0A"
@.string.377 = private constant [3 x i8] c"\0A}\0A"
@.string.378 = private constant [0 x i8] c""
@.string.379 = private constant [15 x i8] c"no case matched"
@.string.380 = private constant [4 x i8] c"main"
@.string.381 = private constant [18 x i8] c": no main function"
@.string.382 = private constant [4 x i8] c"void"
@.string.383 = private constant [3 x i8] c"i64"
@.string.384 = private constant [8 x i8] c"declare "
@.string.385 = private constant [2 x i8] c" @"
@.string.386 = private constant [1 x i8] c"("
@.string.387 = private constant [1 x i8] c")"
@.string.388 = private constant [3 x i8] c"i64"
@.string.389 = private constant [13 x i8] c"declare i64 @"
@.string.390 = private constant [1 x i8] c"("
@.string.391 = private constant [2 x i8] c", "
@.string.392 = private constant [1 x i8] c")"
@.string.393 = private constant [0 x i8] c""
@.string.394 = private constant [1 x i8] c"\0A"
@.string.395 = private constant [0 x i8] c""
@.string.396 = private constant [1 x i8] c"\0A"
@.string.397 = private constant [97 x i8] c"define i64 @kern_main(i64 %arguments) {\0Aentry:\0A  call void @kern_initialise()\0A  %code = call i64 "
@.string.398 = private constant [4 x i8] c"main"
@.string.399 = private constant [35 x i8] c"(i64 %arguments)\0A  ret i64 %code\0A}\0A"
@.string.400 = private constant [1 x i8] c"\0A"
@.string.401 = private constant [0 x i8] c""
@.string.402 = private constant [0 x i8] c""
@.string.403 = private constant [4 x i8] c"self"
@.string.404 = private constant [10 x i8] c"parameter "
@.string.405 = private constant [13 x i8] c" needs a type"
@.string.406 = private constant [15 x i8] c"no case matched"
@.string.407 = private constant [4 x i8] c"Unit"
@.string.408 = private constant [4 x i8] c"@\22k."
@.string.409 = private constant [1 x i8] c"\22"
@.string.410 = private constant [6 x i8] c"i64 %p"
@.string.411 = private constant [14 x i8] c"  store i64 %p"
@.string.412 = private constant [6 x i8] c", ptr "
@.string.413 = private constant [4 x i8] c"Unit"
@.string.414 = private constant [11 x i8] c"  ret i64 0"
@.string.415 = private constant [31 x i8] c" ends without returning a value"
@.string.416 = private constant [28 x i8] c"  call void @kern_panic(i64 "
@.string.417 = private constant [1 x i8] c")"
@.string.418 = private constant [13 x i8] c"  unreachable"
@.string.419 = private constant [20 x i8] c"define internal i64 "
@.string.420 = private constant [1 x i8] c"("
@.string.421 = private constant [2 x i8] c", "
@.string.422 = private constant [11 x i8] c") {\0Aentry:\0A"
@.string.423 = private constant [1 x i8] c"\0A"
@.string.424 = private constant [1 x i8] c"\0A"
@.string.425 = private constant [1 x i8] c"\0A"
@.string.426 = private constant [3 x i8] c"\0A}\0A"
@.string.427 = private constant [2 x i8] c"%t"
@.string.428 = private constant [1 x i8] c"."
@.string.429 = private constant [5 x i8] c"%slot"
@.string.430 = private constant [2 x i8] c"  "
@.string.431 = private constant [13 x i8] c" = alloca i64"
@.string.432 = private constant [2 x i8] c"  "
@.string.433 = private constant [3 x i8] c" = "
@.string.434 = private constant [1 x i8] c":"
@.string.435 = private constant [12 x i8] c"  br label %"
@.string.436 = private constant [8 x i8] c"  br i1 "
@.string.437 = private constant [9 x i8] c", label %"
@.string.438 = private constant [9 x i8] c", label %"
@.string.439 = private constant [4 x i8] c"i64 "
@.string.440 = private constant [10 x i8] c"call i64 @"
@.string.441 = private constant [1 x i8] c"("
@.string.442 = private constant [2 x i8] c", "
@.string.443 = private constant [1 x i8] c")"
@.string.444 = private constant [13 x i8] c"  call void @"
@.string.445 = private constant [1 x i8] c"("
@.string.446 = private constant [2 x i8] c", "
@.string.447 = private constant [1 x i8] c")"
@.string.448 = private constant [1 x i8] c"0"
@.string.449 = private constant [9 x i8] c"@.string."
@.string.450 = private constant [21 x i8] c" = private constant ["
@.string.451 = private constant [9 x i8] c" x i8] c\22"
@.string.452 = private constant [1 x i8] c"\22"
@.string.453 = private constant [34 x i8] c"call i64 @kern_string_literal(ptr "
@.string.454 = private constant [6 x i8] c", i64 "
@.string.455 = private constant [1 x i8] c")"
@.string.456 = private constant [12 x i8] c"icmp ne i64 "
@.string.457 = private constant [3 x i8] c", 0"
@.string.458 = private constant [4 x i8] c"dead"
@.string.459 = private constant [13 x i8] c"inttoptr i64 "
@.string.460 = private constant [7 x i8] c" to ptr"
@.string.461 = private constant [23 x i8] c"getelementptr i64, ptr "
@.string.462 = private constant [6 x i8] c", i64 "
@.string.463 = private constant [14 x i8] c"load i64, ptr "
@.string.464 = private constant [12 x i8] c"  store i64 "
@.string.465 = private constant [6 x i8] c", ptr "
@.string.466 = private constant [13 x i8] c"kern_allocate"
@.string.467 = private constant [12 x i8] c"  store i64 "
@.string.468 = private constant [6 x i8] c", ptr "
@.string.469 = private constant [9 x i8] c"Optional["
@.string.470 = private constant [41 x i8] c"otherwise needs an Optional value, found "
@.string.471 = private constant [9 x i8] c"Optional["
@.string.472 = private constant [7 x i8] c"missing"
@.string.473 = private constant [7 x i8] c"present"
@.string.474 = private constant [66 x i8] c"the statement after otherwise must leave (return, break, continue)"
@.string.475 = private constant [15 x i8] c"no case matched"
@.string.476 = private constant [1 x i8] c"0"
@.string.477 = private constant [4 x i8] c"Unit"
@.string.478 = private constant [15 x i8] c"return needs a "
@.string.479 = private constant [15 x i8] c"no case matched"
@.string.480 = private constant [10 x i8] c"  ret i64 "
@.string.481 = private constant [5 x i8] c"while"
@.string.482 = private constant [4 x i8] c"body"
@.string.483 = private constant [4 x i8] c"done"
@.string.484 = private constant [4 x i8] c"Bool"
@.string.485 = private constant [20 x i8] c"break outside a loop"
@.string.486 = private constant [23 x i8] c"continue outside a loop"
@.string.487 = private constant [15 x i8] c"no case matched"
@.string.488 = private constant [15 x i8] c"no case matched"
@.string.489 = private constant [15 x i8] c"no case matched"
@.string.490 = private constant [15 x i8] c" is not mutable"
@.string.491 = private constant [15 x i8] c"no case matched"
@.string.492 = private constant [4 x i8] c"Unit"
@.string.493 = private constant [20 x i8] c" would have no value"
@.string.494 = private constant [1 x i8] c"="
@.string.495 = private constant [13 x i8] c"unknown name "
@.string.496 = private constant [15 x i8] c" is not mutable"
@.string.497 = private constant [14 x i8] c"load i64, ptr "
@.string.498 = private constant [5 x i8] c"List["
@.string.499 = private constant [3 x i8] c"Int"
@.string.500 = private constant [1 x i8] c"0"
@.string.501 = private constant [1 x i8] c"="
@.string.502 = private constant [13 x i8] c"kern_list_get"
@.string.503 = private constant [5 x i8] c"List["
@.string.504 = private constant [13 x i8] c"kern_list_set"
@.string.505 = private constant [4 x i8] c"Map["
@.string.506 = private constant [6 x i8] c"String"
@.string.507 = private constant [1 x i8] c"0"
@.string.508 = private constant [1 x i8] c"="
@.string.509 = private constant [12 x i8] c"kern_map_get"
@.string.510 = private constant [4 x i8] c"Map["
@.string.511 = private constant [12 x i8] c"kern_map_set"
@.string.512 = private constant [13 x i8] c"cannot index "
@.string.513 = private constant [32 x i8] c"cannot assign to this expression"
@.string.514 = private constant [15 x i8] c"no case matched"
@.string.515 = private constant [4 x i8] c"Bool"
@.string.516 = private constant [4 x i8] c"then"
@.string.517 = private constant [4 x i8] c"else"
@.string.518 = private constant [3 x i8] c"end"
@.string.519 = private constant [13 x i8] c"  unreachable"
@.string.520 = private constant [0 x i8] c""
@.string.521 = private constant [3 x i8] c"Int"
@.string.522 = private constant [0 x i8] c""
@.string.523 = private constant [3 x i8] c"Int"
@.string.524 = private constant [3 x i8] c"Int"
@.string.525 = private constant [5 x i8] c"List["
@.string.526 = private constant [17 x i8] c"cannot loop over "
@.string.527 = private constant [5 x i8] c"List["
@.string.528 = private constant [1 x i8] c"0"
@.string.529 = private constant [16 x i8] c"kern_list_length"
@.string.530 = private constant [15 x i8] c"no case matched"
@.string.531 = private constant [3 x i8] c"for"
@.string.532 = private constant [4 x i8] c"body"
@.string.533 = private constant [4 x i8] c"step"
@.string.534 = private constant [4 x i8] c"done"
@.string.535 = private constant [14 x i8] c"load i64, ptr "
@.string.536 = private constant [3 x i8] c"slt"
@.string.537 = private constant [3 x i8] c"sle"
@.string.538 = private constant [5 x i8] c"icmp "
@.string.539 = private constant [5 x i8] c" i64 "
@.string.540 = private constant [2 x i8] c", "
@.string.541 = private constant [0 x i8] c""
@.string.542 = private constant [13 x i8] c"kern_list_get"
@.string.543 = private constant [14 x i8] c"load i64, ptr "
@.string.544 = private constant [8 x i8] c"add i64 "
@.string.545 = private constant [3 x i8] c", 1"
@.string.546 = private constant [9 x i8] c"Optional["
@.string.547 = private constant [5 x i8] c"value"
@.string.548 = private constant [9 x i8] c"Optional["
@.string.549 = private constant [7 x i8] c"missing"
@.string.550 = private constant [7 x i8] c"present"
@.string.551 = private constant [13 x i8] c" has no cases"
@.string.552 = private constant [13 x i8] c" has no case "
@.string.553 = private constant [7 x i8] c"matched"
@.string.554 = private constant [9 x i8] c"Optional["
@.string.555 = private constant [0 x i8] c""
@.string.556 = private constant [4 x i8] c"case"
@.string.557 = private constant [4 x i8] c"next"
@.string.558 = private constant [4 x i8] c"true"
@.string.559 = private constant [18 x i8] c" is not a case of "
@.string.560 = private constant [5 x i8] c"case "
@.string.561 = private constant [5 x i8] c" has "
@.string.562 = private constant [7 x i8] c" fields"
@.string.563 = private constant [38 x i8] c"cases with bindings cannot be combined"
@.string.564 = private constant [12 x i8] c"icmp eq i64 "
@.string.565 = private constant [2 x i8] c", "
@.string.566 = private constant [2 x i8] c"=="
@.string.567 = private constant [15 x i8] c"no case matched"
@.string.568 = private constant [6 x i8] c"or i1 "
@.string.569 = private constant [2 x i8] c", "
@.string.570 = private constant [21 x i8] c"match does not cover "
@.string.571 = private constant [2 x i8] c", "
@.string.572 = private constant [15 x i8] c"no case matched"
@.string.573 = private constant [28 x i8] c"  call void @kern_panic(i64 "
@.string.574 = private constant [1 x i8] c")"
@.string.575 = private constant [13 x i8] c"  unreachable"
@.string.576 = private constant [13 x i8] c"  unreachable"
@.string.577 = private constant [14 x i8] c" has no field "
@.string.578 = private constant [12 x i8] c"bitcast i64 "
@.string.579 = private constant [10 x i8] c" to double"
@.string.580 = private constant [3 x i8] c"Int"
@.string.581 = private constant [3 x i8] c"add"
@.string.582 = private constant [1 x i8] c"-"
@.string.583 = private constant [3 x i8] c"sub"
@.string.584 = private constant [1 x i8] c"*"
@.string.585 = private constant [3 x i8] c"mul"
@.string.586 = private constant [1 x i8] c"/"
@.string.587 = private constant [4 x i8] c"sdiv"
@.string.588 = private constant [1 x i8] c"%"
@.string.589 = private constant [4 x i8] c"srem"
@.string.590 = private constant [5 x i8] c" i64 "
@.string.591 = private constant [2 x i8] c", "
@.string.592 = private constant [3 x i8] c"Int"
@.string.593 = private constant [5 x i8] c"Float"
@.string.594 = private constant [4 x i8] c"fadd"
@.string.595 = private constant [1 x i8] c"-"
@.string.596 = private constant [4 x i8] c"fsub"
@.string.597 = private constant [1 x i8] c"*"
@.string.598 = private constant [4 x i8] c"fmul"
@.string.599 = private constant [1 x i8] c"/"
@.string.600 = private constant [4 x i8] c"fdiv"
@.string.601 = private constant [1 x i8] c"%"
@.string.602 = private constant [4 x i8] c"frem"
@.string.603 = private constant [8 x i8] c" double "
@.string.604 = private constant [2 x i8] c", "
@.string.605 = private constant [15 x i8] c"bitcast double "
@.string.606 = private constant [7 x i8] c" to i64"
@.string.607 = private constant [5 x i8] c"Float"
@.string.608 = private constant [6 x i8] c"String"
@.string.609 = private constant [1 x i8] c"+"
@.string.610 = private constant [18 x i8] c"kern_string_concat"
@.string.611 = private constant [6 x i8] c"String"
@.string.612 = private constant [13 x i8] c"cannot apply "
@.string.613 = private constant [4 x i8] c" to "
@.string.614 = private constant [2 x i8] c"=="
@.string.615 = private constant [2 x i8] c"eq"
@.string.616 = private constant [2 x i8] c"!="
@.string.617 = private constant [2 x i8] c"ne"
@.string.618 = private constant [1 x i8] c"<"
@.string.619 = private constant [3 x i8] c"slt"
@.string.620 = private constant [2 x i8] c"<="
@.string.621 = private constant [3 x i8] c"sle"
@.string.622 = private constant [1 x i8] c">"
@.string.623 = private constant [3 x i8] c"sgt"
@.string.624 = private constant [3 x i8] c"sge"
@.string.625 = private constant [0 x i8] c""
@.string.626 = private constant [3 x i8] c"Int"
@.string.627 = private constant [4 x i8] c"Bool"
@.string.628 = private constant [5 x i8] c"icmp "
@.string.629 = private constant [5 x i8] c" i64 "
@.string.630 = private constant [2 x i8] c", "
@.string.631 = private constant [5 x i8] c"Float"
@.string.632 = private constant [3 x i8] c"oge"
@.string.633 = private constant [2 x i8] c"=="
@.string.634 = private constant [3 x i8] c"oeq"
@.string.635 = private constant [2 x i8] c"!="
@.string.636 = private constant [3 x i8] c"une"
@.string.637 = private constant [1 x i8] c"<"
@.string.638 = private constant [3 x i8] c"olt"
@.string.639 = private constant [2 x i8] c"<="
@.string.640 = private constant [3 x i8] c"ole"
@.string.641 = private constant [1 x i8] c">"
@.string.642 = private constant [3 x i8] c"ogt"
@.string.643 = private constant [5 x i8] c"fcmp "
@.string.644 = private constant [8 x i8] c" double "
@.string.645 = private constant [2 x i8] c", "
@.string.646 = private constant [6 x i8] c"String"
@.string.647 = private constant [19 x i8] c"kern_string_compare"
@.string.648 = private constant [5 x i8] c"icmp "
@.string.649 = private constant [5 x i8] c" i64 "
@.string.650 = private constant [3 x i8] c", 0"
@.string.651 = private constant [15 x i8] c"cannot compare "
@.string.652 = private constant [8 x i8] c"zext i1 "
@.string.653 = private constant [7 x i8] c" to i64"
@.string.654 = private constant [4 x i8] c"Bool"
@.string.655 = private constant [3 x i8] c"Int"
@.string.656 = private constant [5 x i8] c"Float"
@.string.657 = private constant [1 x i8] c"1"
@.string.658 = private constant [4 x i8] c"Bool"
@.string.659 = private constant [1 x i8] c"0"
@.string.660 = private constant [4 x i8] c"Bool"
@.string.661 = private constant [6 x i8] c"String"
@.string.662 = private constant [14 x i8] c"load i64, ptr "
@.string.663 = private constant [15 x i8] c"no case matched"
@.string.664 = private constant [14 x i8] c"load i64, ptr "
@.string.665 = private constant [13 x i8] c"unknown name "
@.string.666 = private constant [5 x i8] c"List["
@.string.667 = private constant [3 x i8] c"Int"
@.string.668 = private constant [13 x i8] c"kern_list_get"
@.string.669 = private constant [5 x i8] c"List["
@.string.670 = private constant [4 x i8] c"Map["
@.string.671 = private constant [6 x i8] c"String"
@.string.672 = private constant [12 x i8] c"kern_map_get"
@.string.673 = private constant [4 x i8] c"Map["
@.string.674 = private constant [13 x i8] c"cannot index "
@.string.675 = private constant [3 x i8] c"and"
@.string.676 = private constant [2 x i8] c"or"
@.string.677 = private constant [1 x i8] c"+"
@.string.678 = private constant [1 x i8] c"-"
@.string.679 = private constant [1 x i8] c"*"
@.string.680 = private constant [1 x i8] c"/"
@.string.681 = private constant [1 x i8] c"%"
@.string.682 = private constant [1 x i8] c"="
@.string.683 = private constant [43 x i8] c"'=' compares only inside theorems; use '=='"
@.string.684 = private constant [1 x i8] c"-"
@.string.685 = private constant [3 x i8] c"Int"
@.string.686 = private constant [11 x i8] c"sub i64 0, "
@.string.687 = private constant [3 x i8] c"Int"
@.string.688 = private constant [1 x i8] c"-"
@.string.689 = private constant [5 x i8] c"Float"
@.string.690 = private constant [12 x i8] c"fneg double "
@.string.691 = private constant [15 x i8] c"bitcast double "
@.string.692 = private constant [7 x i8] c" to i64"
@.string.693 = private constant [5 x i8] c"Float"
@.string.694 = private constant [3 x i8] c"not"
@.string.695 = private constant [4 x i8] c"Bool"
@.string.696 = private constant [8 x i8] c"xor i64 "
@.string.697 = private constant [3 x i8] c", 1"
@.string.698 = private constant [4 x i8] c"Bool"
@.string.699 = private constant [13 x i8] c"cannot apply "
@.string.700 = private constant [4 x i8] c" to "
@.string.701 = private constant [31 x i8] c"a range can only be looped over"
@.string.702 = private constant [48 x i8] c"a generic type must be called, as in List[Int]()"
@.string.703 = private constant [15 x i8] c"no case matched"
@.string.704 = private constant [1 x i8] c"0"
@.string.705 = private constant [4 x i8] c"Unit"
@.string.706 = private constant [4 x i8] c"Bool"
@.string.707 = private constant [5 x i8] c"right"
@.string.708 = private constant [5 x i8] c"logic"
@.string.709 = private constant [3 x i8] c"and"
@.string.710 = private constant [4 x i8] c"Bool"
@.string.711 = private constant [14 x i8] c"load i64, ptr "
@.string.712 = private constant [4 x i8] c"Bool"
@.string.713 = private constant [9 x i8] c"Optional["
@.string.714 = private constant [7 x i8] c"present"
@.string.715 = private constant [9 x i8] c"Optional["
@.string.716 = private constant [1 x i8] c"]"
@.string.717 = private constant [18 x i8] c" has no parameter "
@.string.718 = private constant [15 x i8] c"no case matched"
@.string.719 = private constant [23 x i8] c"too many arguments for "
@.string.720 = private constant [16 x i8] c" given twice to "
@.string.721 = private constant [7 x i8] c" needs "
@.string.722 = private constant [15 x i8] c"no case matched"
@.string.723 = private constant [15 x i8] c"no case matched"
@.string.724 = private constant [0 x i8] c""
@.string.725 = private constant [8 x i8] c"Optional"
@.string.726 = private constant [7 x i8] c"missing"
@.string.727 = private constant [11 x i8] c"Optional[?]"
@.string.728 = private constant [7 x i8] c"missing"
@.string.729 = private constant [6 x i8] c"String"
@.string.730 = private constant [6 x i8] c"length"
@.string.731 = private constant [18 x i8] c"kern_string_length"
@.string.732 = private constant [3 x i8] c"Int"
@.string.733 = private constant [5 x i8] c"List["
@.string.734 = private constant [6 x i8] c"length"
@.string.735 = private constant [16 x i8] c"kern_list_length"
@.string.736 = private constant [3 x i8] c"Int"
@.string.737 = private constant [4 x i8] c"Map["
@.string.738 = private constant [5 x i8] c"count"
@.string.739 = private constant [14 x i8] c"kern_map_count"
@.string.740 = private constant [3 x i8] c"Int"
@.string.741 = private constant [9 x i8] c"Optional["
@.string.742 = private constant [10 x i8] c"is_present"
@.string.743 = private constant [4 x i8] c"Bool"
@.string.744 = private constant [26 x i8] c"[\E2\80\A6]() takes no arguments"
@.string.745 = private constant [4 x i8] c"List"
@.string.746 = private constant [13 x i8] c"kern_list_new"
@.string.747 = private constant [5 x i8] c"List["
@.string.748 = private constant [1 x i8] c"]"
@.string.749 = private constant [3 x i8] c"Map"
@.string.750 = private constant [12 x i8] c"kern_map_new"
@.string.751 = private constant [4 x i8] c"Map["
@.string.752 = private constant [1 x i8] c"]"
@.string.753 = private constant [16 x i8] c"unknown generic "
@.string.754 = private constant [8 x i8] c"Optional"
@.string.755 = private constant [11 x i8] c"Optional[?]"
@.string.756 = private constant [15 x i8] c"no case matched"
@.string.757 = private constant [27 x i8] c"cannot call this expression"
@.string.758 = private constant [1 x i8] c"0"
@.string.759 = private constant [4 x i8] c"Unit"
@.string.760 = private constant [4 x i8] c"i64 "
@.string.761 = private constant [9 x i8] c"call i64 "
@.string.762 = private constant [1 x i8] c"("
@.string.763 = private constant [2 x i8] c", "
@.string.764 = private constant [1 x i8] c")"
@.string.765 = private constant [7 x i8] c" takes "
@.string.766 = private constant [10 x i8] c" arguments"
@.string.767 = private constant [6 x i8] c"string"
@.string.768 = private constant [23 x i8] c"string takes 1 argument"
@.string.769 = private constant [3 x i8] c"Int"
@.string.770 = private constant [20 x i8] c"kern_string_from_int"
@.string.771 = private constant [6 x i8] c"String"
@.string.772 = private constant [5 x i8] c"Float"
@.string.773 = private constant [22 x i8] c"kern_string_from_float"
@.string.774 = private constant [6 x i8] c"String"
@.string.775 = private constant [4 x i8] c"Bool"
@.string.776 = private constant [21 x i8] c"kern_string_from_bool"
@.string.777 = private constant [6 x i8] c"String"
@.string.778 = private constant [6 x i8] c"String"
@.string.779 = private constant [26 x i8] c"cannot make a string from "
@.string.780 = private constant [4 x i8] c"bits"
@.string.781 = private constant [21 x i8] c"bits takes 1 argument"
@.string.782 = private constant [5 x i8] c"Float"
@.string.783 = private constant [3 x i8] c"Int"
@.string.784 = private constant [9 x i8] c"read_file"
@.string.785 = private constant [26 x i8] c"read_file takes 1 argument"
@.string.786 = private constant [6 x i8] c"String"
@.string.787 = private constant [14 x i8] c"kern_read_file"
@.string.788 = private constant [12 x i8] c"icmp ne i64 "
@.string.789 = private constant [3 x i8] c", 0"
@.string.790 = private constant [8 x i8] c"zext i1 "
@.string.791 = private constant [7 x i8] c" to i64"
@.string.792 = private constant [16 x i8] c"Optional[String]"
@.string.793 = private constant [4 x i8] c"List"
@.string.794 = private constant [13 x i8] c"kern_list_new"
@.string.795 = private constant [1 x i8] c"?"
@.string.796 = private constant [16 x i8] c"kern_list_append"
@.string.797 = private constant [5 x i8] c"List["
@.string.798 = private constant [1 x i8] c"]"
@.string.799 = private constant [17 x i8] c"unknown function "
@.string.800 = private constant [1 x i8] c"0"
@.string.801 = private constant [4 x i8] c"Unit"
@.string.802 = private constant [15 x i8] c" has no method "
@.string.803 = private constant [6 x i8] c"String"
@.string.804 = private constant [4 x i8] c"byte"
@.string.805 = private constant [3 x i8] c"Int"
@.string.806 = private constant [16 x i8] c"kern_string_byte"
@.string.807 = private constant [3 x i8] c"Int"
@.string.808 = private constant [6 x i8] c"String"
@.string.809 = private constant [5 x i8] c"slice"
@.string.810 = private constant [3 x i8] c"Int"
@.string.811 = private constant [3 x i8] c"Int"
@.string.812 = private constant [17 x i8] c"kern_string_slice"
@.string.813 = private constant [6 x i8] c"String"
@.string.814 = private constant [5 x i8] c"List["
@.string.815 = private constant [6 x i8] c"append"
@.string.816 = private constant [5 x i8] c"List["
@.string.817 = private constant [16 x i8] c"kern_list_append"
@.string.818 = private constant [1 x i8] c"0"
@.string.819 = private constant [4 x i8] c"Unit"
@.string.820 = private constant [5 x i8] c"List["
@.string.821 = private constant [3 x i8] c"pop"
@.string.822 = private constant [13 x i8] c"kern_list_pop"
@.string.823 = private constant [5 x i8] c"List["
@.string.824 = private constant [4 x i8] c"Map["
@.string.825 = private constant [8 x i8] c"contains"
@.string.826 = private constant [6 x i8] c"String"
@.string.827 = private constant [17 x i8] c"kern_map_contains"
@.string.828 = private constant [4 x i8] c"Bool"
@.string.829 = private constant [4 x i8] c"Map["
@.string.830 = private constant [4 x i8] c"keys"
@.string.831 = private constant [13 x i8] c"kern_map_keys"
@.string.832 = private constant [12 x i8] c"List[String]"
@.string.833 = private constant [15 x i8] c" has no method "
@.string.834 = private constant [7 x i8] c" takes "
@.string.835 = private constant [10 x i8] c" arguments"
@.string.836 = private constant [4 x i8] c"Unit"
@.string.837 = private constant [0 x i8] c""
@.string.838 = private constant [2 x i8] c" '"
@.string.839 = private constant [1 x i8] c"'"
@.string.840 = private constant [1 x i8] c":"
@.string.841 = private constant [1 x i8] c":"
@.string.842 = private constant [2 x i8] c": "
@.string.843 = private constant [8 x i8] c" (found "
@.string.844 = private constant [1 x i8] c")"
@.string.845 = private constant [8 x i8] c"operator"
@.string.846 = private constant [7 x i8] c"keyword"
@.string.847 = private constant [10 x i8] c"expected '"
@.string.848 = private constant [1 x i8] c"'"
@.string.849 = private constant [10 x i8] c"expected '"
@.string.850 = private constant [1 x i8] c"'"
@.string.851 = private constant [10 x i8] c"identifier"
@.string.852 = private constant [15 x i8] c"expected a name"
@.string.853 = private constant [0 x i8] c""
@.string.854 = private constant [7 x i8] c"newline"
@.string.855 = private constant [6 x i8] c"dedent"
@.string.856 = private constant [3 x i8] c"end"
@.string.857 = private constant [28 x i8] c"expected the end of the line"
@.string.858 = private constant [6 x i8] c"indent"
@.string.859 = private constant [9 x i8] c"expected "
@.string.860 = private constant [7 x i8] c"newline"
@.string.861 = private constant [6 x i8] c"dedent"
@.string.862 = private constant [3 x i8] c"end"
@.string.863 = private constant [3 x i8] c"end"
@.string.864 = private constant [1 x i8] c"."
@.string.865 = private constant [4 x i8] c"from"
@.string.866 = private constant [6 x i8] c"import"
@.string.867 = private constant [1 x i8] c","
@.string.868 = private constant [6 x i8] c"import"
@.string.869 = private constant [6 x i8] c"struct"
@.string.870 = private constant [4 x i8] c"enum"
@.string.871 = private constant [8 x i8] c"external"
@.string.872 = private constant [8 x i8] c"function"
@.string.873 = private constant [7 x i8] c"theorem"
@.string.874 = private constant [1 x i8] c":"
@.string.875 = private constant [1 x i8] c"="
@.string.876 = private constant [7 x i8] c"theorem"
@.string.877 = private constant [1 x i8] c":"
@.string.878 = private constant [21 x i8] c"an indented statement"
@.string.879 = private constant [3 x i8] c"for"
@.string.880 = private constant [3 x i8] c"all"
@.string.881 = private constant [18 x i8] c"expected 'for all'"
@.string.882 = private constant [1 x i8] c":"
@.string.883 = private constant [1 x i8] c","
@.string.884 = private constant [4 x i8] c"with"
@.string.885 = private constant [1 x i8] c":"
@.string.886 = private constant [17 x i8] c"an indented claim"
@.string.887 = private constant [6 x i8] c"dedent"
@.string.888 = private constant [41 x i8] c"expected the end of the theorem statement"
@.string.889 = private constant [5 x i8] c"proof"
@.string.890 = private constant [1 x i8] c":"
@.string.891 = private constant [20 x i8] c"indented proof steps"
@.string.892 = private constant [2 x i8] c"by"
@.string.893 = private constant [42 x i8] c"expected 'proof by automation' or 'proof:'"
@.string.894 = private constant [10 x i8] c"automation"
@.string.895 = private constant [42 x i8] c"expected 'proof by automation' or 'proof:'"
@.string.896 = private constant [1 x i8] c"="
@.string.897 = private constant [1 x i8] c"="
@.string.898 = private constant [1 x i8] c"."
@.string.899 = private constant [1 x i8] c"["
@.string.900 = private constant [1 x i8] c","
@.string.901 = private constant [1 x i8] c"]"
@.string.902 = private constant [7 x i8] c"mutable"
@.string.903 = private constant [1 x i8] c":"
@.string.904 = private constant [1 x i8] c"="
@.string.905 = private constant [6 x i8] c"struct"
@.string.906 = private constant [1 x i8] c":"
@.string.907 = private constant [23 x i8] c"an indented struct body"
@.string.908 = private constant [8 x i8] c"function"
@.string.909 = private constant [4 x i8] c"pass"
@.string.910 = private constant [4 x i8] c"enum"
@.string.911 = private constant [1 x i8] c":"
@.string.912 = private constant [21 x i8] c"an indented enum body"
@.string.913 = private constant [4 x i8] c"case"
@.string.914 = private constant [1 x i8] c"("
@.string.915 = private constant [1 x i8] c")"
@.string.916 = private constant [1 x i8] c","
@.string.917 = private constant [1 x i8] c")"
@.string.918 = private constant [1 x i8] c","
@.string.919 = private constant [8 x i8] c"function"
@.string.920 = private constant [1 x i8] c"("
@.string.921 = private constant [1 x i8] c")"
@.string.922 = private constant [7 x i8] c"mutable"
@.string.923 = private constant [5 x i8] c"owned"
@.string.924 = private constant [1 x i8] c":"
@.string.925 = private constant [1 x i8] c"="
@.string.926 = private constant [1 x i8] c","
@.string.927 = private constant [1 x i8] c")"
@.string.928 = private constant [2 x i8] c"->"
@.string.929 = private constant [1 x i8] c":"
@.string.930 = private constant [7 x i8] c"newline"
@.string.931 = private constant [6 x i8] c"indent"
@.string.932 = private constant [9 x i8] c"otherwise"
@.string.933 = private constant [6 x i8] c"return"
@.string.934 = private constant [7 x i8] c"newline"
@.string.935 = private constant [5 x i8] c"break"
@.string.936 = private constant [8 x i8] c"continue"
@.string.937 = private constant [4 x i8] c"pass"
@.string.938 = private constant [2 x i8] c"if"
@.string.939 = private constant [5 x i8] c"while"
@.string.940 = private constant [1 x i8] c":"
@.string.941 = private constant [3 x i8] c"for"
@.string.942 = private constant [2 x i8] c"in"
@.string.943 = private constant [1 x i8] c":"
@.string.944 = private constant [5 x i8] c"match"
@.string.945 = private constant [7 x i8] c"mutable"
@.string.946 = private constant [1 x i8] c":"
@.string.947 = private constant [1 x i8] c"="
@.string.948 = private constant [10 x i8] c"identifier"
@.string.949 = private constant [8 x i8] c"operator"
@.string.950 = private constant [1 x i8] c":"
@.string.951 = private constant [1 x i8] c"="
@.string.952 = private constant [8 x i8] c"operator"
@.string.953 = private constant [1 x i8] c"="
@.string.954 = private constant [2 x i8] c"+="
@.string.955 = private constant [2 x i8] c"-="
@.string.956 = private constant [2 x i8] c"*="
@.string.957 = private constant [2 x i8] c"/="
@.string.958 = private constant [1 x i8] c"="
@.string.959 = private constant [15 x i8] c"no case matched"
@.string.960 = private constant [1 x i8] c":"
@.string.961 = private constant [14 x i8] c"indented cases"
@.string.962 = private constant [4 x i8] c"case"
@.string.963 = private constant [1 x i8] c","
@.string.964 = private constant [1 x i8] c":"
@.string.965 = private constant [2 x i8] c"if"
@.string.966 = private constant [1 x i8] c":"
@.string.967 = private constant [7 x i8] c"newline"
@.string.968 = private constant [7 x i8] c"keyword"
@.string.969 = private constant [4 x i8] c"else"
@.string.970 = private constant [4 x i8] c"else"
@.string.971 = private constant [2 x i8] c"if"
@.string.972 = private constant [1 x i8] c":"
@.string.973 = private constant [10 x i8] c"identifier"
@.string.974 = private constant [1 x i8] c"_"
@.string.975 = private constant [10 x i8] c"identifier"
@.string.976 = private constant [1 x i8] c"("
@.string.977 = private constant [1 x i8] c")"
@.string.978 = private constant [1 x i8] c","
@.string.979 = private constant [1 x i8] c")"
@.string.980 = private constant [2 x i8] c"or"
@.string.981 = private constant [2 x i8] c"or"
@.string.982 = private constant [3 x i8] c"and"
@.string.983 = private constant [3 x i8] c"and"
@.string.984 = private constant [3 x i8] c"not"
@.string.985 = private constant [3 x i8] c"not"
@.string.986 = private constant [8 x i8] c"operator"
@.string.987 = private constant [2 x i8] c"=="
@.string.988 = private constant [2 x i8] c"!="
@.string.989 = private constant [1 x i8] c"<"
@.string.990 = private constant [2 x i8] c"<="
@.string.991 = private constant [1 x i8] c">"
@.string.992 = private constant [2 x i8] c">="
@.string.993 = private constant [7 x i8] c"through"
@.string.994 = private constant [5 x i8] c"until"
@.string.995 = private constant [1 x i8] c"+"
@.string.996 = private constant [1 x i8] c"-"
@.string.997 = private constant [1 x i8] c"*"
@.string.998 = private constant [1 x i8] c"/"
@.string.999 = private constant [1 x i8] c"%"
@.string.1000 = private constant [1 x i8] c"-"
@.string.1001 = private constant [1 x i8] c"-"
@.string.1002 = private constant [1 x i8] c")"
@.string.1003 = private constant [10 x i8] c"identifier"
@.string.1004 = private constant [8 x i8] c"operator"
@.string.1005 = private constant [1 x i8] c":"
@.string.1006 = private constant [7 x i8] c"mutable"
@.string.1007 = private constant [1 x i8] c","
@.string.1008 = private constant [1 x i8] c")"
@.string.1009 = private constant [1 x i8] c"("
@.string.1010 = private constant [1 x i8] c"."
@.string.1011 = private constant [1 x i8] c"["
@.string.1012 = private constant [15 x i8] c"no case matched"
@.string.1013 = private constant [1 x i8] c","
@.string.1014 = private constant [1 x i8] c"]"
@.string.1015 = private constant [1 x i8] c"]"
@.string.1016 = private constant [7 x i8] c"integer"
@.string.1017 = private constant [5 x i8] c"float"
@.string.1018 = private constant [4 x i8] c"text"
@.string.1019 = private constant [10 x i8] c"identifier"
@.string.1020 = private constant [7 x i8] c"keyword"
@.string.1021 = private constant [4 x i8] c"true"
@.string.1022 = private constant [7 x i8] c"keyword"
@.string.1023 = private constant [5 x i8] c"false"
@.string.1024 = private constant [8 x i8] c"operator"
@.string.1025 = private constant [1 x i8] c"("
@.string.1026 = private constant [1 x i8] c")"
@.string.1027 = private constant [22 x i8] c"expected an expression"
@.string.1028 = private constant [1 x i8] c":"
@.string.1029 = private constant [1 x i8] c":"
@.string.1030 = private constant [2 x i8] c": "
@.string.1031 = private constant [0 x i8] c""
@.string.1032 = private constant [0 x i8] c""
@.string.1033 = private constant [8 x i8] c"operator"
@.string.1034 = private constant [1 x i8] c":"
@.string.1035 = private constant [36 x i8] c"tabs are not allowed for indentation"
@.string.1036 = private constant [7 x i8] c"newline"
@.string.1037 = private constant [0 x i8] c""
@.string.1038 = private constant [6 x i8] c"indent"
@.string.1039 = private constant [7 x i8] c"newline"
@.string.1040 = private constant [6 x i8] c"indent"
@.string.1041 = private constant [6 x i8] c"dedent"
@.string.1042 = private constant [7 x i8] c"newline"
@.string.1043 = private constant [0 x i8] c""
@.string.1044 = private constant [6 x i8] c"dedent"
@.string.1045 = private constant [46 x i8] c"indentation does not match any enclosing block"
@.string.1046 = private constant [19 x i8] c"unterminated string"
@.string.1047 = private constant [1 x i8] c"\5C"
@.string.1048 = private constant [1 x i8] c"\22"
@.string.1049 = private constant [14 x i8] c"unknown escape"
@.string.1050 = private constant [4 x i8] c"text"
@.string.1051 = private constant [0 x i8] c""
@.string.1052 = private constant [1 x i8] c"."
@.string.1053 = private constant [1 x i8] c"e"
@.string.1054 = private constant [0 x i8] c""
@.string.1055 = private constant [5 x i8] c"float"
@.string.1056 = private constant [0 x i8] c""
@.string.1057 = private constant [7 x i8] c"integer"
@.string.1058 = private constant [0 x i8] c""
@.string.1059 = private constant [10 x i8] c"identifier"
@.string.1060 = private constant [7 x i8] c"keyword"
@.string.1061 = private constant [1 x i8] c"("
@.string.1062 = private constant [1 x i8] c"["
@.string.1063 = private constant [1 x i8] c")"
@.string.1064 = private constant [1 x i8] c"]"
@.string.1065 = private constant [8 x i8] c"operator"
@.string.1066 = private constant [22 x i8] c"unexpected character '"
@.string.1067 = private constant [1 x i8] c"'"
@.string.1068 = private constant [7 x i8] c"newline"
@.string.1069 = private constant [6 x i8] c"dedent"
@.string.1070 = private constant [7 x i8] c"newline"
@.string.1071 = private constant [0 x i8] c""
@.string.1072 = private constant [6 x i8] c"dedent"
@.string.1073 = private constant [3 x i8] c"end"

define internal void @kern_initialise() {
entry:

  %t1 = call i64 @kern_string_literal(ptr @.string.0, i64 24)
  store i64 %t1, ptr @"constant.lean_toolchain"
  %t2 = call i64 @kern_list_new()
  %t3 = call i64 @kern_string_literal(ptr @.string.1, i64 13)
  %t4 = call i64 @kern_string_literal(ptr @.string.2, i64 3)
  %t5 = call i64 @kern_allocate(i64 24)
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr i64, ptr %t6, i64 0
  store i64 %t3, ptr %t7
  %t8 = inttoptr i64 %t5 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 1
  store i64 %t4, ptr %t9
  %t10 = inttoptr i64 %t5 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 2
  store i64 1, ptr %t11
  call void @kern_list_append(i64 %t2, i64 %t5)
  %t12 = call i64 @kern_string_literal(ptr @.string.3, i64 10)
  %t13 = call i64 @kern_string_literal(ptr @.string.4, i64 3)
  %t14 = call i64 @kern_allocate(i64 24)
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 0
  store i64 %t12, ptr %t16
  %t17 = inttoptr i64 %t14 to ptr
  %t18 = getelementptr i64, ptr %t17, i64 1
  store i64 %t13, ptr %t18
  %t19 = inttoptr i64 %t14 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 2
  store i64 0, ptr %t20
  call void @kern_list_append(i64 %t2, i64 %t14)
  %t21 = call i64 @kern_string_literal(ptr @.string.5, i64 19)
  %t22 = call i64 @kern_string_literal(ptr @.string.6, i64 8)
  %t23 = call i64 @kern_allocate(i64 24)
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 0
  store i64 %t21, ptr %t25
  %t26 = inttoptr i64 %t23 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 1
  store i64 %t22, ptr %t27
  %t28 = inttoptr i64 %t23 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 2
  store i64 1, ptr %t29
  call void @kern_list_append(i64 %t2, i64 %t23)
  %t30 = call i64 @kern_string_literal(ptr @.string.7, i64 18)
  %t31 = call i64 @kern_string_literal(ptr @.string.8, i64 8)
  %t32 = call i64 @kern_allocate(i64 24)
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr i64, ptr %t33, i64 0
  store i64 %t30, ptr %t34
  %t35 = inttoptr i64 %t32 to ptr
  %t36 = getelementptr i64, ptr %t35, i64 1
  store i64 %t31, ptr %t36
  %t37 = inttoptr i64 %t32 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 2
  store i64 1, ptr %t38
  call void @kern_list_append(i64 %t2, i64 %t32)
  %t39 = call i64 @kern_string_literal(ptr @.string.9, i64 19)
  %t40 = call i64 @kern_string_literal(ptr @.string.10, i64 8)
  %t41 = call i64 @kern_allocate(i64 24)
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr i64, ptr %t42, i64 0
  store i64 %t39, ptr %t43
  %t44 = inttoptr i64 %t41 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  store i64 %t40, ptr %t45
  %t46 = inttoptr i64 %t41 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 2
  store i64 1, ptr %t47
  call void @kern_list_append(i64 %t2, i64 %t41)
  %t48 = call i64 @kern_string_literal(ptr @.string.11, i64 18)
  %t49 = call i64 @kern_string_literal(ptr @.string.12, i64 3)
  %t50 = call i64 @kern_allocate(i64 24)
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr i64, ptr %t51, i64 0
  store i64 %t48, ptr %t52
  %t53 = inttoptr i64 %t50 to ptr
  %t54 = getelementptr i64, ptr %t53, i64 1
  store i64 %t49, ptr %t54
  %t55 = inttoptr i64 %t50 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 2
  store i64 1, ptr %t56
  call void @kern_list_append(i64 %t2, i64 %t50)
  %t57 = call i64 @kern_string_literal(ptr @.string.13, i64 16)
  %t58 = call i64 @kern_string_literal(ptr @.string.14, i64 8)
  %t59 = call i64 @kern_allocate(i64 24)
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr i64, ptr %t60, i64 0
  store i64 %t57, ptr %t61
  %t62 = inttoptr i64 %t59 to ptr
  %t63 = getelementptr i64, ptr %t62, i64 1
  store i64 %t58, ptr %t63
  %t64 = inttoptr i64 %t59 to ptr
  %t65 = getelementptr i64, ptr %t64, i64 2
  store i64 1, ptr %t65
  call void @kern_list_append(i64 %t2, i64 %t59)
  %t66 = call i64 @kern_string_literal(ptr @.string.15, i64 17)
  %t67 = call i64 @kern_string_literal(ptr @.string.16, i64 13)
  %t68 = call i64 @kern_allocate(i64 24)
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 0
  store i64 %t66, ptr %t70
  %t71 = inttoptr i64 %t68 to ptr
  %t72 = getelementptr i64, ptr %t71, i64 1
  store i64 %t67, ptr %t72
  %t73 = inttoptr i64 %t68 to ptr
  %t74 = getelementptr i64, ptr %t73, i64 2
  store i64 1, ptr %t74
  call void @kern_list_append(i64 %t2, i64 %t68)
  %t75 = call i64 @kern_string_literal(ptr @.string.17, i64 20)
  %t76 = call i64 @kern_string_literal(ptr @.string.18, i64 3)
  %t77 = call i64 @kern_allocate(i64 24)
  %t78 = inttoptr i64 %t77 to ptr
  %t79 = getelementptr i64, ptr %t78, i64 0
  store i64 %t75, ptr %t79
  %t80 = inttoptr i64 %t77 to ptr
  %t81 = getelementptr i64, ptr %t80, i64 1
  store i64 %t76, ptr %t81
  %t82 = inttoptr i64 %t77 to ptr
  %t83 = getelementptr i64, ptr %t82, i64 2
  store i64 1, ptr %t83
  call void @kern_list_append(i64 %t2, i64 %t77)
  %t84 = call i64 @kern_string_literal(ptr @.string.19, i64 22)
  %t85 = call i64 @kern_string_literal(ptr @.string.20, i64 3)
  %t86 = call i64 @kern_allocate(i64 24)
  %t87 = inttoptr i64 %t86 to ptr
  %t88 = getelementptr i64, ptr %t87, i64 0
  store i64 %t84, ptr %t88
  %t89 = inttoptr i64 %t86 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 1
  store i64 %t85, ptr %t90
  %t91 = inttoptr i64 %t86 to ptr
  %t92 = getelementptr i64, ptr %t91, i64 2
  store i64 1, ptr %t92
  call void @kern_list_append(i64 %t2, i64 %t86)
  %t93 = call i64 @kern_string_literal(ptr @.string.21, i64 21)
  %t94 = call i64 @kern_string_literal(ptr @.string.22, i64 3)
  %t95 = call i64 @kern_allocate(i64 24)
  %t96 = inttoptr i64 %t95 to ptr
  %t97 = getelementptr i64, ptr %t96, i64 0
  store i64 %t93, ptr %t97
  %t98 = inttoptr i64 %t95 to ptr
  %t99 = getelementptr i64, ptr %t98, i64 1
  store i64 %t94, ptr %t99
  %t100 = inttoptr i64 %t95 to ptr
  %t101 = getelementptr i64, ptr %t100, i64 2
  store i64 1, ptr %t101
  call void @kern_list_append(i64 %t2, i64 %t95)
  %t102 = call i64 @kern_string_literal(ptr @.string.23, i64 14)
  %t103 = call i64 @kern_string_literal(ptr @.string.24, i64 3)
  %t104 = call i64 @kern_allocate(i64 24)
  %t105 = inttoptr i64 %t104 to ptr
  %t106 = getelementptr i64, ptr %t105, i64 0
  store i64 %t102, ptr %t106
  %t107 = inttoptr i64 %t104 to ptr
  %t108 = getelementptr i64, ptr %t107, i64 1
  store i64 %t103, ptr %t108
  %t109 = inttoptr i64 %t104 to ptr
  %t110 = getelementptr i64, ptr %t109, i64 2
  store i64 1, ptr %t110
  call void @kern_list_append(i64 %t2, i64 %t104)
  %t111 = call i64 @kern_string_literal(ptr @.string.25, i64 16)
  %t112 = call i64 @kern_string_literal(ptr @.string.26, i64 8)
  %t113 = call i64 @kern_allocate(i64 24)
  %t114 = inttoptr i64 %t113 to ptr
  %t115 = getelementptr i64, ptr %t114, i64 0
  store i64 %t111, ptr %t115
  %t116 = inttoptr i64 %t113 to ptr
  %t117 = getelementptr i64, ptr %t116, i64 1
  store i64 %t112, ptr %t117
  %t118 = inttoptr i64 %t113 to ptr
  %t119 = getelementptr i64, ptr %t118, i64 2
  store i64 1, ptr %t119
  call void @kern_list_append(i64 %t2, i64 %t113)
  %t120 = call i64 @kern_string_literal(ptr @.string.27, i64 16)
  %t121 = call i64 @kern_string_literal(ptr @.string.28, i64 3)
  %t122 = call i64 @kern_allocate(i64 24)
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr i64, ptr %t123, i64 0
  store i64 %t120, ptr %t124
  %t125 = inttoptr i64 %t122 to ptr
  %t126 = getelementptr i64, ptr %t125, i64 1
  store i64 %t121, ptr %t126
  %t127 = inttoptr i64 %t122 to ptr
  %t128 = getelementptr i64, ptr %t127, i64 2
  store i64 1, ptr %t128
  call void @kern_list_append(i64 %t2, i64 %t122)
  %t129 = call i64 @kern_string_literal(ptr @.string.29, i64 10)
  %t130 = call i64 @kern_string_literal(ptr @.string.30, i64 3)
  %t131 = call i64 @kern_allocate(i64 24)
  %t132 = inttoptr i64 %t131 to ptr
  %t133 = getelementptr i64, ptr %t132, i64 0
  store i64 %t129, ptr %t133
  %t134 = inttoptr i64 %t131 to ptr
  %t135 = getelementptr i64, ptr %t134, i64 1
  store i64 %t130, ptr %t135
  %t136 = inttoptr i64 %t131 to ptr
  %t137 = getelementptr i64, ptr %t136, i64 2
  store i64 0, ptr %t137
  call void @kern_list_append(i64 %t2, i64 %t131)
  %t138 = call i64 @kern_string_literal(ptr @.string.31, i64 16)
  %t139 = call i64 @kern_string_literal(ptr @.string.32, i64 3)
  %t140 = call i64 @kern_allocate(i64 24)
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = getelementptr i64, ptr %t141, i64 0
  store i64 %t138, ptr %t142
  %t143 = inttoptr i64 %t140 to ptr
  %t144 = getelementptr i64, ptr %t143, i64 1
  store i64 %t139, ptr %t144
  %t145 = inttoptr i64 %t140 to ptr
  %t146 = getelementptr i64, ptr %t145, i64 2
  store i64 0, ptr %t146
  call void @kern_list_append(i64 %t2, i64 %t140)
  %t147 = call i64 @kern_string_literal(ptr @.string.33, i64 13)
  %t148 = call i64 @kern_string_literal(ptr @.string.34, i64 0)
  %t149 = call i64 @kern_allocate(i64 24)
  %t150 = inttoptr i64 %t149 to ptr
  %t151 = getelementptr i64, ptr %t150, i64 0
  store i64 %t147, ptr %t151
  %t152 = inttoptr i64 %t149 to ptr
  %t153 = getelementptr i64, ptr %t152, i64 1
  store i64 %t148, ptr %t153
  %t154 = inttoptr i64 %t149 to ptr
  %t155 = getelementptr i64, ptr %t154, i64 2
  store i64 1, ptr %t155
  call void @kern_list_append(i64 %t2, i64 %t149)
  %t156 = call i64 @kern_string_literal(ptr @.string.35, i64 16)
  %t157 = call i64 @kern_string_literal(ptr @.string.36, i64 8)
  %t158 = call i64 @kern_allocate(i64 24)
  %t159 = inttoptr i64 %t158 to ptr
  %t160 = getelementptr i64, ptr %t159, i64 0
  store i64 %t156, ptr %t160
  %t161 = inttoptr i64 %t158 to ptr
  %t162 = getelementptr i64, ptr %t161, i64 1
  store i64 %t157, ptr %t162
  %t163 = inttoptr i64 %t158 to ptr
  %t164 = getelementptr i64, ptr %t163, i64 2
  store i64 0, ptr %t164
  call void @kern_list_append(i64 %t2, i64 %t158)
  %t165 = call i64 @kern_string_literal(ptr @.string.37, i64 16)
  %t166 = call i64 @kern_string_literal(ptr @.string.38, i64 3)
  %t167 = call i64 @kern_allocate(i64 24)
  %t168 = inttoptr i64 %t167 to ptr
  %t169 = getelementptr i64, ptr %t168, i64 0
  store i64 %t165, ptr %t169
  %t170 = inttoptr i64 %t167 to ptr
  %t171 = getelementptr i64, ptr %t170, i64 1
  store i64 %t166, ptr %t171
  %t172 = inttoptr i64 %t167 to ptr
  %t173 = getelementptr i64, ptr %t172, i64 2
  store i64 1, ptr %t173
  call void @kern_list_append(i64 %t2, i64 %t167)
  %t174 = call i64 @kern_string_literal(ptr @.string.39, i64 13)
  %t175 = call i64 @kern_string_literal(ptr @.string.40, i64 8)
  %t176 = call i64 @kern_allocate(i64 24)
  %t177 = inttoptr i64 %t176 to ptr
  %t178 = getelementptr i64, ptr %t177, i64 0
  store i64 %t174, ptr %t178
  %t179 = inttoptr i64 %t176 to ptr
  %t180 = getelementptr i64, ptr %t179, i64 1
  store i64 %t175, ptr %t180
  %t181 = inttoptr i64 %t176 to ptr
  %t182 = getelementptr i64, ptr %t181, i64 2
  store i64 1, ptr %t182
  call void @kern_list_append(i64 %t2, i64 %t176)
  %t183 = call i64 @kern_string_literal(ptr @.string.41, i64 13)
  %t184 = call i64 @kern_string_literal(ptr @.string.42, i64 13)
  %t185 = call i64 @kern_allocate(i64 24)
  %t186 = inttoptr i64 %t185 to ptr
  %t187 = getelementptr i64, ptr %t186, i64 0
  store i64 %t183, ptr %t187
  %t188 = inttoptr i64 %t185 to ptr
  %t189 = getelementptr i64, ptr %t188, i64 1
  store i64 %t184, ptr %t189
  %t190 = inttoptr i64 %t185 to ptr
  %t191 = getelementptr i64, ptr %t190, i64 2
  store i64 0, ptr %t191
  call void @kern_list_append(i64 %t2, i64 %t185)
  %t192 = call i64 @kern_string_literal(ptr @.string.43, i64 13)
  %t193 = call i64 @kern_string_literal(ptr @.string.44, i64 3)
  %t194 = call i64 @kern_allocate(i64 24)
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr i64, ptr %t195, i64 0
  store i64 %t192, ptr %t196
  %t197 = inttoptr i64 %t194 to ptr
  %t198 = getelementptr i64, ptr %t197, i64 1
  store i64 %t193, ptr %t198
  %t199 = inttoptr i64 %t194 to ptr
  %t200 = getelementptr i64, ptr %t199, i64 2
  store i64 1, ptr %t200
  call void @kern_list_append(i64 %t2, i64 %t194)
  %t201 = call i64 @kern_string_literal(ptr @.string.45, i64 12)
  %t202 = call i64 @kern_string_literal(ptr @.string.46, i64 0)
  %t203 = call i64 @kern_allocate(i64 24)
  %t204 = inttoptr i64 %t203 to ptr
  %t205 = getelementptr i64, ptr %t204, i64 0
  store i64 %t201, ptr %t205
  %t206 = inttoptr i64 %t203 to ptr
  %t207 = getelementptr i64, ptr %t206, i64 1
  store i64 %t202, ptr %t207
  %t208 = inttoptr i64 %t203 to ptr
  %t209 = getelementptr i64, ptr %t208, i64 2
  store i64 1, ptr %t209
  call void @kern_list_append(i64 %t2, i64 %t203)
  %t210 = call i64 @kern_string_literal(ptr @.string.47, i64 12)
  %t211 = call i64 @kern_string_literal(ptr @.string.48, i64 13)
  %t212 = call i64 @kern_allocate(i64 24)
  %t213 = inttoptr i64 %t212 to ptr
  %t214 = getelementptr i64, ptr %t213, i64 0
  store i64 %t210, ptr %t214
  %t215 = inttoptr i64 %t212 to ptr
  %t216 = getelementptr i64, ptr %t215, i64 1
  store i64 %t211, ptr %t216
  %t217 = inttoptr i64 %t212 to ptr
  %t218 = getelementptr i64, ptr %t217, i64 2
  store i64 0, ptr %t218
  call void @kern_list_append(i64 %t2, i64 %t212)
  %t219 = call i64 @kern_string_literal(ptr @.string.49, i64 17)
  %t220 = call i64 @kern_string_literal(ptr @.string.50, i64 8)
  %t221 = call i64 @kern_allocate(i64 24)
  %t222 = inttoptr i64 %t221 to ptr
  %t223 = getelementptr i64, ptr %t222, i64 0
  store i64 %t219, ptr %t223
  %t224 = inttoptr i64 %t221 to ptr
  %t225 = getelementptr i64, ptr %t224, i64 1
  store i64 %t220, ptr %t225
  %t226 = inttoptr i64 %t221 to ptr
  %t227 = getelementptr i64, ptr %t226, i64 2
  store i64 1, ptr %t227
  call void @kern_list_append(i64 %t2, i64 %t221)
  %t228 = call i64 @kern_string_literal(ptr @.string.51, i64 12)
  %t229 = call i64 @kern_string_literal(ptr @.string.52, i64 8)
  %t230 = call i64 @kern_allocate(i64 24)
  %t231 = inttoptr i64 %t230 to ptr
  %t232 = getelementptr i64, ptr %t231, i64 0
  store i64 %t228, ptr %t232
  %t233 = inttoptr i64 %t230 to ptr
  %t234 = getelementptr i64, ptr %t233, i64 1
  store i64 %t229, ptr %t234
  %t235 = inttoptr i64 %t230 to ptr
  %t236 = getelementptr i64, ptr %t235, i64 2
  store i64 1, ptr %t236
  call void @kern_list_append(i64 %t2, i64 %t230)
  %t237 = call i64 @kern_string_literal(ptr @.string.53, i64 13)
  %t238 = call i64 @kern_string_literal(ptr @.string.54, i64 3)
  %t239 = call i64 @kern_allocate(i64 24)
  %t240 = inttoptr i64 %t239 to ptr
  %t241 = getelementptr i64, ptr %t240, i64 0
  store i64 %t237, ptr %t241
  %t242 = inttoptr i64 %t239 to ptr
  %t243 = getelementptr i64, ptr %t242, i64 1
  store i64 %t238, ptr %t243
  %t244 = inttoptr i64 %t239 to ptr
  %t245 = getelementptr i64, ptr %t244, i64 2
  store i64 1, ptr %t245
  call void @kern_list_append(i64 %t2, i64 %t239)
  %t246 = call i64 @kern_string_literal(ptr @.string.55, i64 14)
  %t247 = call i64 @kern_string_literal(ptr @.string.56, i64 3)
  %t248 = call i64 @kern_allocate(i64 24)
  %t249 = inttoptr i64 %t248 to ptr
  %t250 = getelementptr i64, ptr %t249, i64 0
  store i64 %t246, ptr %t250
  %t251 = inttoptr i64 %t248 to ptr
  %t252 = getelementptr i64, ptr %t251, i64 1
  store i64 %t247, ptr %t252
  %t253 = inttoptr i64 %t248 to ptr
  %t254 = getelementptr i64, ptr %t253, i64 2
  store i64 1, ptr %t254
  call void @kern_list_append(i64 %t2, i64 %t248)
  %t255 = call i64 @kern_string_literal(ptr @.string.57, i64 14)
  %t256 = call i64 @kern_string_literal(ptr @.string.58, i64 3)
  %t257 = call i64 @kern_allocate(i64 24)
  %t258 = inttoptr i64 %t257 to ptr
  %t259 = getelementptr i64, ptr %t258, i64 0
  store i64 %t255, ptr %t259
  %t260 = inttoptr i64 %t257 to ptr
  %t261 = getelementptr i64, ptr %t260, i64 1
  store i64 %t256, ptr %t261
  %t262 = inttoptr i64 %t257 to ptr
  %t263 = getelementptr i64, ptr %t262, i64 2
  store i64 1, ptr %t263
  call void @kern_list_append(i64 %t2, i64 %t257)
  %t264 = call i64 @kern_string_literal(ptr @.string.59, i64 15)
  %t265 = call i64 @kern_string_literal(ptr @.string.60, i64 8)
  %t266 = call i64 @kern_allocate(i64 24)
  %t267 = inttoptr i64 %t266 to ptr
  %t268 = getelementptr i64, ptr %t267, i64 0
  store i64 %t264, ptr %t268
  %t269 = inttoptr i64 %t266 to ptr
  %t270 = getelementptr i64, ptr %t269, i64 1
  store i64 %t265, ptr %t270
  %t271 = inttoptr i64 %t266 to ptr
  %t272 = getelementptr i64, ptr %t271, i64 2
  store i64 1, ptr %t272
  call void @kern_list_append(i64 %t2, i64 %t266)
  %t273 = call i64 @kern_string_literal(ptr @.string.61, i64 8)
  %t274 = call i64 @kern_string_literal(ptr @.string.62, i64 3)
  %t275 = call i64 @kern_allocate(i64 24)
  %t276 = inttoptr i64 %t275 to ptr
  %t277 = getelementptr i64, ptr %t276, i64 0
  store i64 %t273, ptr %t277
  %t278 = inttoptr i64 %t275 to ptr
  %t279 = getelementptr i64, ptr %t278, i64 1
  store i64 %t274, ptr %t279
  %t280 = inttoptr i64 %t275 to ptr
  %t281 = getelementptr i64, ptr %t280, i64 2
  store i64 1, ptr %t281
  call void @kern_list_append(i64 %t2, i64 %t275)
  %t282 = call i64 @kern_string_literal(ptr @.string.63, i64 9)
  %t283 = call i64 @kern_string_literal(ptr @.string.64, i64 3)
  %t284 = call i64 @kern_allocate(i64 24)
  %t285 = inttoptr i64 %t284 to ptr
  %t286 = getelementptr i64, ptr %t285, i64 0
  store i64 %t282, ptr %t286
  %t287 = inttoptr i64 %t284 to ptr
  %t288 = getelementptr i64, ptr %t287, i64 1
  store i64 %t283, ptr %t288
  %t289 = inttoptr i64 %t284 to ptr
  %t290 = getelementptr i64, ptr %t289, i64 2
  store i64 0, ptr %t290
  call void @kern_list_append(i64 %t2, i64 %t284)
  %t291 = call i64 @kern_string_literal(ptr @.string.65, i64 19)
  %t292 = call i64 @kern_string_literal(ptr @.string.66, i64 3)
  %t293 = call i64 @kern_allocate(i64 24)
  %t294 = inttoptr i64 %t293 to ptr
  %t295 = getelementptr i64, ptr %t294, i64 0
  store i64 %t291, ptr %t295
  %t296 = inttoptr i64 %t293 to ptr
  %t297 = getelementptr i64, ptr %t296, i64 1
  store i64 %t292, ptr %t297
  %t298 = inttoptr i64 %t293 to ptr
  %t299 = getelementptr i64, ptr %t298, i64 2
  store i64 1, ptr %t299
  call void @kern_list_append(i64 %t2, i64 %t293)
  %t300 = call i64 @kern_string_literal(ptr @.string.67, i64 19)
  %t301 = call i64 @kern_string_literal(ptr @.string.68, i64 3)
  %t302 = call i64 @kern_allocate(i64 24)
  %t303 = inttoptr i64 %t302 to ptr
  %t304 = getelementptr i64, ptr %t303, i64 0
  store i64 %t300, ptr %t304
  %t305 = inttoptr i64 %t302 to ptr
  %t306 = getelementptr i64, ptr %t305, i64 1
  store i64 %t301, ptr %t306
  %t307 = inttoptr i64 %t302 to ptr
  %t308 = getelementptr i64, ptr %t307, i64 2
  store i64 1, ptr %t308
  call void @kern_list_append(i64 %t2, i64 %t302)
  store i64 %t2, ptr @"constant.runtime_functions"
  %t309 = call i64 @kern_list_new()
  %t310 = call i64 @kern_string_literal(ptr @.string.69, i64 5)
  %t311 = call i64 @kern_list_new()
  %t312 = call i64 @kern_string_literal(ptr @.string.70, i64 6)
  call void @kern_list_append(i64 %t311, i64 %t312)
  %t313 = call i64 @kern_string_literal(ptr @.string.71, i64 4)
  %t314 = call i64 @kern_string_literal(ptr @.string.72, i64 10)
  %t315 = call i64 @kern_allocate(i64 32)
  %t316 = inttoptr i64 %t315 to ptr
  %t317 = getelementptr i64, ptr %t316, i64 0
  store i64 %t310, ptr %t317
  %t318 = inttoptr i64 %t315 to ptr
  %t319 = getelementptr i64, ptr %t318, i64 1
  store i64 %t311, ptr %t319
  %t320 = inttoptr i64 %t315 to ptr
  %t321 = getelementptr i64, ptr %t320, i64 2
  store i64 %t313, ptr %t321
  %t322 = inttoptr i64 %t315 to ptr
  %t323 = getelementptr i64, ptr %t322, i64 3
  store i64 %t314, ptr %t323
  call void @kern_list_append(i64 %t309, i64 %t315)
  %t324 = call i64 @kern_string_literal(ptr @.string.73, i64 11)
  %t325 = call i64 @kern_list_new()
  %t326 = call i64 @kern_string_literal(ptr @.string.74, i64 6)
  call void @kern_list_append(i64 %t325, i64 %t326)
  %t327 = call i64 @kern_string_literal(ptr @.string.75, i64 4)
  %t328 = call i64 @kern_string_literal(ptr @.string.76, i64 16)
  %t329 = call i64 @kern_allocate(i64 32)
  %t330 = inttoptr i64 %t329 to ptr
  %t331 = getelementptr i64, ptr %t330, i64 0
  store i64 %t324, ptr %t331
  %t332 = inttoptr i64 %t329 to ptr
  %t333 = getelementptr i64, ptr %t332, i64 1
  store i64 %t325, ptr %t333
  %t334 = inttoptr i64 %t329 to ptr
  %t335 = getelementptr i64, ptr %t334, i64 2
  store i64 %t327, ptr %t335
  %t336 = inttoptr i64 %t329 to ptr
  %t337 = getelementptr i64, ptr %t336, i64 3
  store i64 %t328, ptr %t337
  call void @kern_list_append(i64 %t309, i64 %t329)
  %t338 = call i64 @kern_string_literal(ptr @.string.77, i64 9)
  %t339 = call i64 @kern_list_new()
  %t340 = call i64 @kern_string_literal(ptr @.string.78, i64 3)
  call void @kern_list_append(i64 %t339, i64 %t340)
  %t341 = call i64 @kern_string_literal(ptr @.string.79, i64 6)
  %t342 = call i64 @kern_string_literal(ptr @.string.80, i64 14)
  %t343 = call i64 @kern_allocate(i64 32)
  %t344 = inttoptr i64 %t343 to ptr
  %t345 = getelementptr i64, ptr %t344, i64 0
  store i64 %t338, ptr %t345
  %t346 = inttoptr i64 %t343 to ptr
  %t347 = getelementptr i64, ptr %t346, i64 1
  store i64 %t339, ptr %t347
  %t348 = inttoptr i64 %t343 to ptr
  %t349 = getelementptr i64, ptr %t348, i64 2
  store i64 %t341, ptr %t349
  %t350 = inttoptr i64 %t343 to ptr
  %t351 = getelementptr i64, ptr %t350, i64 3
  store i64 %t342, ptr %t351
  call void @kern_list_append(i64 %t309, i64 %t343)
  %t352 = call i64 @kern_string_literal(ptr @.string.81, i64 10)
  %t353 = call i64 @kern_list_new()
  %t354 = call i64 @kern_string_literal(ptr @.string.82, i64 6)
  call void @kern_list_append(i64 %t353, i64 %t354)
  %t355 = call i64 @kern_string_literal(ptr @.string.83, i64 6)
  call void @kern_list_append(i64 %t353, i64 %t355)
  %t356 = call i64 @kern_string_literal(ptr @.string.84, i64 4)
  %t357 = call i64 @kern_string_literal(ptr @.string.85, i64 15)
  %t358 = call i64 @kern_allocate(i64 32)
  %t359 = inttoptr i64 %t358 to ptr
  %t360 = getelementptr i64, ptr %t359, i64 0
  store i64 %t352, ptr %t360
  %t361 = inttoptr i64 %t358 to ptr
  %t362 = getelementptr i64, ptr %t361, i64 1
  store i64 %t353, ptr %t362
  %t363 = inttoptr i64 %t358 to ptr
  %t364 = getelementptr i64, ptr %t363, i64 2
  store i64 %t356, ptr %t364
  %t365 = inttoptr i64 %t358 to ptr
  %t366 = getelementptr i64, ptr %t365, i64 3
  store i64 %t357, ptr %t366
  call void @kern_list_append(i64 %t309, i64 %t358)
  %t367 = call i64 @kern_string_literal(ptr @.string.86, i64 3)
  %t368 = call i64 @kern_list_new()
  %t369 = call i64 @kern_string_literal(ptr @.string.87, i64 6)
  call void @kern_list_append(i64 %t368, i64 %t369)
  %t370 = call i64 @kern_string_literal(ptr @.string.88, i64 3)
  %t371 = call i64 @kern_string_literal(ptr @.string.89, i64 8)
  %t372 = call i64 @kern_allocate(i64 32)
  %t373 = inttoptr i64 %t372 to ptr
  %t374 = getelementptr i64, ptr %t373, i64 0
  store i64 %t367, ptr %t374
  %t375 = inttoptr i64 %t372 to ptr
  %t376 = getelementptr i64, ptr %t375, i64 1
  store i64 %t368, ptr %t376
  %t377 = inttoptr i64 %t372 to ptr
  %t378 = getelementptr i64, ptr %t377, i64 2
  store i64 %t370, ptr %t378
  %t379 = inttoptr i64 %t372 to ptr
  %t380 = getelementptr i64, ptr %t379, i64 3
  store i64 %t371, ptr %t380
  call void @kern_list_append(i64 %t309, i64 %t372)
  %t381 = call i64 @kern_string_literal(ptr @.string.90, i64 4)
  %t382 = call i64 @kern_list_new()
  %t383 = call i64 @kern_string_literal(ptr @.string.91, i64 3)
  call void @kern_list_append(i64 %t382, i64 %t383)
  %t384 = call i64 @kern_string_literal(ptr @.string.92, i64 4)
  %t385 = call i64 @kern_string_literal(ptr @.string.93, i64 9)
  %t386 = call i64 @kern_allocate(i64 32)
  %t387 = inttoptr i64 %t386 to ptr
  %t388 = getelementptr i64, ptr %t387, i64 0
  store i64 %t381, ptr %t388
  %t389 = inttoptr i64 %t386 to ptr
  %t390 = getelementptr i64, ptr %t389, i64 1
  store i64 %t382, ptr %t390
  %t391 = inttoptr i64 %t386 to ptr
  %t392 = getelementptr i64, ptr %t391, i64 2
  store i64 %t384, ptr %t392
  %t393 = inttoptr i64 %t386 to ptr
  %t394 = getelementptr i64, ptr %t393, i64 3
  store i64 %t385, ptr %t394
  call void @kern_list_append(i64 %t309, i64 %t386)
  %t395 = call i64 @kern_string_literal(ptr @.string.94, i64 5)
  %t396 = call i64 @kern_list_new()
  %t397 = call i64 @kern_string_literal(ptr @.string.95, i64 6)
  call void @kern_list_append(i64 %t396, i64 %t397)
  %t398 = call i64 @kern_string_literal(ptr @.string.96, i64 4)
  %t399 = call i64 @kern_string_literal(ptr @.string.97, i64 10)
  %t400 = call i64 @kern_allocate(i64 32)
  %t401 = inttoptr i64 %t400 to ptr
  %t402 = getelementptr i64, ptr %t401, i64 0
  store i64 %t395, ptr %t402
  %t403 = inttoptr i64 %t400 to ptr
  %t404 = getelementptr i64, ptr %t403, i64 1
  store i64 %t396, ptr %t404
  %t405 = inttoptr i64 %t400 to ptr
  %t406 = getelementptr i64, ptr %t405, i64 2
  store i64 %t398, ptr %t406
  %t407 = inttoptr i64 %t400 to ptr
  %t408 = getelementptr i64, ptr %t407, i64 3
  store i64 %t399, ptr %t408
  call void @kern_list_append(i64 %t309, i64 %t400)
  %t409 = call i64 @kern_string_literal(ptr @.string.98, i64 5)
  %t410 = call i64 @kern_list_new()
  %t411 = call i64 @kern_string_literal(ptr @.string.99, i64 3)
  call void @kern_list_append(i64 %t410, i64 %t411)
  %t412 = call i64 @kern_string_literal(ptr @.string.100, i64 5)
  %t413 = call i64 @kern_string_literal(ptr @.string.101, i64 19)
  %t414 = call i64 @kern_allocate(i64 32)
  %t415 = inttoptr i64 %t414 to ptr
  %t416 = getelementptr i64, ptr %t415, i64 0
  store i64 %t409, ptr %t416
  %t417 = inttoptr i64 %t414 to ptr
  %t418 = getelementptr i64, ptr %t417, i64 1
  store i64 %t410, ptr %t418
  %t419 = inttoptr i64 %t414 to ptr
  %t420 = getelementptr i64, ptr %t419, i64 2
  store i64 %t412, ptr %t420
  %t421 = inttoptr i64 %t414 to ptr
  %t422 = getelementptr i64, ptr %t421, i64 3
  store i64 %t413, ptr %t422
  call void @kern_list_append(i64 %t309, i64 %t414)
  %t423 = call i64 @kern_string_literal(ptr @.string.102, i64 3)
  %t424 = call i64 @kern_list_new()
  %t425 = call i64 @kern_string_literal(ptr @.string.103, i64 5)
  call void @kern_list_append(i64 %t424, i64 %t425)
  %t426 = call i64 @kern_string_literal(ptr @.string.104, i64 3)
  %t427 = call i64 @kern_string_literal(ptr @.string.105, i64 19)
  %t428 = call i64 @kern_allocate(i64 32)
  %t429 = inttoptr i64 %t428 to ptr
  %t430 = getelementptr i64, ptr %t429, i64 0
  store i64 %t423, ptr %t430
  %t431 = inttoptr i64 %t428 to ptr
  %t432 = getelementptr i64, ptr %t431, i64 1
  store i64 %t424, ptr %t432
  %t433 = inttoptr i64 %t428 to ptr
  %t434 = getelementptr i64, ptr %t433, i64 2
  store i64 %t426, ptr %t434
  %t435 = inttoptr i64 %t428 to ptr
  %t436 = getelementptr i64, ptr %t435, i64 3
  store i64 %t427, ptr %t436
  call void @kern_list_append(i64 %t309, i64 %t428)
  %t437 = call i64 @kern_string_literal(ptr @.string.106, i64 4)
  %t438 = call i64 @kern_list_new()
  %t439 = call i64 @kern_string_literal(ptr @.string.107, i64 12)
  call void @kern_list_append(i64 %t438, i64 %t439)
  %t440 = call i64 @kern_string_literal(ptr @.string.108, i64 6)
  call void @kern_list_append(i64 %t438, i64 %t440)
  %t441 = call i64 @kern_string_literal(ptr @.string.109, i64 6)
  %t442 = call i64 @kern_string_literal(ptr @.string.110, i64 16)
  %t443 = call i64 @kern_allocate(i64 32)
  %t444 = inttoptr i64 %t443 to ptr
  %t445 = getelementptr i64, ptr %t444, i64 0
  store i64 %t437, ptr %t445
  %t446 = inttoptr i64 %t443 to ptr
  %t447 = getelementptr i64, ptr %t446, i64 1
  store i64 %t438, ptr %t447
  %t448 = inttoptr i64 %t443 to ptr
  %t449 = getelementptr i64, ptr %t448, i64 2
  store i64 %t441, ptr %t449
  %t450 = inttoptr i64 %t443 to ptr
  %t451 = getelementptr i64, ptr %t450, i64 3
  store i64 %t442, ptr %t451
  call void @kern_list_append(i64 %t309, i64 %t443)
  %t452 = call i64 @kern_string_literal(ptr @.string.111, i64 11)
  %t453 = call i64 @kern_list_new()
  %t454 = call i64 @kern_string_literal(ptr @.string.112, i64 6)
  call void @kern_list_append(i64 %t453, i64 %t454)
  %t455 = call i64 @kern_string_literal(ptr @.string.113, i64 5)
  %t456 = call i64 @kern_string_literal(ptr @.string.114, i64 16)
  %t457 = call i64 @kern_allocate(i64 32)
  %t458 = inttoptr i64 %t457 to ptr
  %t459 = getelementptr i64, ptr %t458, i64 0
  store i64 %t452, ptr %t459
  %t460 = inttoptr i64 %t457 to ptr
  %t461 = getelementptr i64, ptr %t460, i64 1
  store i64 %t453, ptr %t461
  %t462 = inttoptr i64 %t457 to ptr
  %t463 = getelementptr i64, ptr %t462, i64 2
  store i64 %t455, ptr %t463
  %t464 = inttoptr i64 %t457 to ptr
  %t465 = getelementptr i64, ptr %t464, i64 3
  store i64 %t456, ptr %t465
  call void @kern_list_append(i64 %t309, i64 %t457)
  store i64 %t309, ptr @"constant.builtins"
  %t466 = call i64 @kern_list_new()
  %t467 = call i64 @kern_string_literal(ptr @.string.115, i64 3)
  call void @kern_list_append(i64 %t466, i64 %t467)
  %t468 = call i64 @kern_string_literal(ptr @.string.116, i64 2)
  call void @kern_list_append(i64 %t466, i64 %t468)
  %t469 = call i64 @kern_string_literal(ptr @.string.117, i64 5)
  call void @kern_list_append(i64 %t466, i64 %t469)
  %t470 = call i64 @kern_string_literal(ptr @.string.118, i64 4)
  call void @kern_list_append(i64 %t466, i64 %t470)
  %t471 = call i64 @kern_string_literal(ptr @.string.119, i64 8)
  call void @kern_list_append(i64 %t466, i64 %t471)
  %t472 = call i64 @kern_string_literal(ptr @.string.120, i64 2)
  call void @kern_list_append(i64 %t466, i64 %t472)
  %t473 = call i64 @kern_string_literal(ptr @.string.121, i64 4)
  call void @kern_list_append(i64 %t466, i64 %t473)
  %t474 = call i64 @kern_string_literal(ptr @.string.122, i64 4)
  call void @kern_list_append(i64 %t466, i64 %t474)
  %t475 = call i64 @kern_string_literal(ptr @.string.123, i64 8)
  call void @kern_list_append(i64 %t466, i64 %t475)
  %t476 = call i64 @kern_string_literal(ptr @.string.124, i64 5)
  call void @kern_list_append(i64 %t466, i64 %t476)
  %t477 = call i64 @kern_string_literal(ptr @.string.125, i64 3)
  call void @kern_list_append(i64 %t466, i64 %t477)
  %t478 = call i64 @kern_string_literal(ptr @.string.126, i64 4)
  call void @kern_list_append(i64 %t466, i64 %t478)
  %t479 = call i64 @kern_string_literal(ptr @.string.127, i64 8)
  call void @kern_list_append(i64 %t466, i64 %t479)
  %t480 = call i64 @kern_string_literal(ptr @.string.128, i64 2)
  call void @kern_list_append(i64 %t466, i64 %t480)
  %t481 = call i64 @kern_string_literal(ptr @.string.129, i64 6)
  call void @kern_list_append(i64 %t466, i64 %t481)
  %t482 = call i64 @kern_string_literal(ptr @.string.130, i64 2)
  call void @kern_list_append(i64 %t466, i64 %t482)
  %t483 = call i64 @kern_string_literal(ptr @.string.131, i64 5)
  call void @kern_list_append(i64 %t466, i64 %t483)
  %t484 = call i64 @kern_string_literal(ptr @.string.132, i64 7)
  call void @kern_list_append(i64 %t466, i64 %t484)
  %t485 = call i64 @kern_string_literal(ptr @.string.133, i64 3)
  call void @kern_list_append(i64 %t466, i64 %t485)
  %t486 = call i64 @kern_string_literal(ptr @.string.134, i64 2)
  call void @kern_list_append(i64 %t466, i64 %t486)
  %t487 = call i64 @kern_string_literal(ptr @.string.135, i64 9)
  call void @kern_list_append(i64 %t466, i64 %t487)
  %t488 = call i64 @kern_string_literal(ptr @.string.136, i64 5)
  call void @kern_list_append(i64 %t466, i64 %t488)
  %t489 = call i64 @kern_string_literal(ptr @.string.137, i64 4)
  call void @kern_list_append(i64 %t466, i64 %t489)
  %t490 = call i64 @kern_string_literal(ptr @.string.138, i64 5)
  call void @kern_list_append(i64 %t466, i64 %t490)
  %t491 = call i64 @kern_string_literal(ptr @.string.139, i64 6)
  call void @kern_list_append(i64 %t466, i64 %t491)
  %t492 = call i64 @kern_string_literal(ptr @.string.140, i64 6)
  call void @kern_list_append(i64 %t466, i64 %t492)
  %t493 = call i64 @kern_string_literal(ptr @.string.141, i64 7)
  call void @kern_list_append(i64 %t466, i64 %t493)
  %t494 = call i64 @kern_string_literal(ptr @.string.142, i64 7)
  call void @kern_list_append(i64 %t466, i64 %t494)
  %t495 = call i64 @kern_string_literal(ptr @.string.143, i64 4)
  call void @kern_list_append(i64 %t466, i64 %t495)
  %t496 = call i64 @kern_string_literal(ptr @.string.144, i64 5)
  call void @kern_list_append(i64 %t466, i64 %t496)
  %t497 = call i64 @kern_string_literal(ptr @.string.145, i64 5)
  call void @kern_list_append(i64 %t466, i64 %t497)
  %t498 = call i64 @kern_string_literal(ptr @.string.146, i64 4)
  call void @kern_list_append(i64 %t466, i64 %t498)
  store i64 %t466, ptr @"constant.keywords"
  %t499 = call i64 @kern_list_new()
  %t500 = call i64 @kern_string_literal(ptr @.string.147, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t500)
  %t501 = call i64 @kern_string_literal(ptr @.string.148, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t501)
  %t502 = call i64 @kern_string_literal(ptr @.string.149, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t502)
  %t503 = call i64 @kern_string_literal(ptr @.string.150, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t503)
  %t504 = call i64 @kern_string_literal(ptr @.string.151, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t504)
  %t505 = call i64 @kern_string_literal(ptr @.string.152, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t505)
  %t506 = call i64 @kern_string_literal(ptr @.string.153, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t506)
  %t507 = call i64 @kern_string_literal(ptr @.string.154, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t507)
  %t508 = call i64 @kern_string_literal(ptr @.string.155, i64 2)
  call void @kern_list_append(i64 %t499, i64 %t508)
  %t509 = call i64 @kern_string_literal(ptr @.string.156, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t509)
  %t510 = call i64 @kern_string_literal(ptr @.string.157, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t510)
  %t511 = call i64 @kern_string_literal(ptr @.string.158, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t511)
  %t512 = call i64 @kern_string_literal(ptr @.string.159, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t512)
  %t513 = call i64 @kern_string_literal(ptr @.string.160, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t513)
  %t514 = call i64 @kern_string_literal(ptr @.string.161, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t514)
  %t515 = call i64 @kern_string_literal(ptr @.string.162, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t515)
  %t516 = call i64 @kern_string_literal(ptr @.string.163, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t516)
  %t517 = call i64 @kern_string_literal(ptr @.string.164, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t517)
  %t518 = call i64 @kern_string_literal(ptr @.string.165, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t518)
  %t519 = call i64 @kern_string_literal(ptr @.string.166, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t519)
  %t520 = call i64 @kern_string_literal(ptr @.string.167, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t520)
  %t521 = call i64 @kern_string_literal(ptr @.string.168, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t521)
  %t522 = call i64 @kern_string_literal(ptr @.string.169, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t522)
  %t523 = call i64 @kern_string_literal(ptr @.string.170, i64 1)
  call void @kern_list_append(i64 %t499, i64 %t523)
  store i64 %t499, ptr @"constant.operators"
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
  %slot24 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_read_file(i64 %t2)
  %t4 = icmp ne i64 %t3, 0
  %t5 = zext i1 %t4 to i64
  %t6 = call i64 @kern_allocate(i64 16)
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 0
  store i64 %t5, ptr %t8
  %t9 = inttoptr i64 %t6 to ptr
  %t10 = getelementptr i64, ptr %t9, i64 1
  store i64 %t3, ptr %t10
  %t11 = inttoptr i64 %t6 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 0
  %t13 = load i64, ptr %t12
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %present.16, label %missing.15
missing.15:
  %t17 = load i64, ptr %slot1
  %t18 = call i64 @kern_string_literal(ptr @.string.171, i64 22)
  %t19 = call i64 @kern_string_concat(i64 %t17, i64 %t18)
  %t20 = call i64 @"k.fail_with_items"(i64 %t19)
  ret i64 %t20
present.16:
  %t21 = inttoptr i64 %t6 to ptr
  %t22 = getelementptr i64, ptr %t21, i64 1
  %t23 = load i64, ptr %t22
  store i64 %t23, ptr %slot24
  %t25 = load i64, ptr %slot24
  %t26 = load i64, ptr %slot1
  %t27 = call i64 @"k.tokenize"(i64 %t25, i64 %t26)
  %t28 = load i64, ptr %slot1
  %t29 = call i64 @"k.parse"(i64 %t27, i64 %t28)
  ret i64 %t29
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
  %slot53 = alloca i64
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
  %t45 = getelementptr i64, ptr %t44, i64 0
  %t46 = load i64, ptr %t45
  %t49 = icmp eq i64 %t46, 0
  br i1 %t49, label %case.47, label %next.48
case.47:
  %t50 = inttoptr i64 %t42 to ptr
  %t51 = getelementptr i64, ptr %t50, i64 1
  %t52 = load i64, ptr %t51
  store i64 %t52, ptr %slot53
  %t54 = load i64, ptr %slot9
  %t55 = load i64, ptr %slot2
  %t56 = call i64 @kern_string_literal(ptr @.string.172, i64 1)
  %t57 = call i64 @kern_string_concat(i64 %t55, i64 %t56)
  %t58 = load i64, ptr %slot53
  %t59 = call i64 @kern_string_literal(ptr @.string.173, i64 1)
  %t60 = call i64 @kern_string_join(i64 %t58, i64 %t59)
  %t61 = call i64 @kern_string_concat(i64 %t57, i64 %t60)
  %t62 = call i64 @kern_string_literal(ptr @.string.174, i64 5)
  %t63 = call i64 @kern_string_concat(i64 %t61, i64 %t62)
  call void @kern_list_append(i64 %t54, i64 %t63)
  br label %matched.43
next.48:
  br i1 true, label %case.64, label %next.65
case.64:
  %t66 = load i64, ptr %slot4
  %t67 = load i64, ptr %slot41
  call void @kern_list_append(i64 %t66, i64 %t67)
  br label %matched.43
next.65:
  %t68 = call i64 @kern_string_literal(ptr @.string.175, i64 15)
  call void @kern_panic(i64 %t68)
  unreachable
matched.43:
  br label %step.36
step.36:
  %t69 = load i64, ptr %slot30
  %t70 = add i64 %t69, 1
  store i64 %t70, ptr %slot30
  br label %for.34
done.37:
  br label %while.10
done.12:
  %t71 = load i64, ptr %slot4
  ret i64 %t71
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
  %t27 = call i64 @kern_string_literal(ptr @.string.176, i64 1)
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
  %t17 = call i64 @kern_string_literal(ptr @.string.177, i64 5)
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

define internal i64 @"k.build"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot12 = alloca i64
  %slot16 = alloca i64
  %slot42 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @"k.load_program"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot8
  %t10 = load i64, ptr %slot1
  %t11 = call i64 @"k.generate"(i64 %t9, i64 %t10)
  store i64 %t11, ptr %slot12
  %t13 = load i64, ptr %slot3
  %t14 = call i64 @kern_string_literal(ptr @.string.178, i64 3)
  %t15 = call i64 @kern_string_concat(i64 %t13, i64 %t14)
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot16
  %t18 = load i64, ptr %slot12
  %t19 = call i64 @kern_write_file(i64 %t17, i64 %t18)
  %t20 = xor i64 %t19, 1
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot16
  %t26 = call i64 @kern_string_literal(ptr @.string.179, i64 23)
  %t27 = call i64 @kern_string_concat(i64 %t25, i64 %t26)
  call void @kern_print_error(i64 %t27)
  ret i64 1
else.23:
  br label %end.24
end.24:
  %t28 = call i64 @kern_string_literal(ptr @.string.180, i64 17)
  %t29 = load i64, ptr %slot3
  %t30 = call i64 @kern_string_concat(i64 %t28, i64 %t29)
  %t31 = call i64 @kern_string_literal(ptr @.string.181, i64 3)
  %t32 = call i64 @kern_string_concat(i64 %t30, i64 %t31)
  %t33 = load i64, ptr %slot16
  %t34 = call i64 @kern_string_concat(i64 %t32, i64 %t33)
  %t35 = call i64 @kern_string_literal(ptr @.string.182, i64 3)
  %t36 = call i64 @kern_string_concat(i64 %t34, i64 %t35)
  %t37 = load i64, ptr %slot4
  %t38 = call i64 @kern_string_concat(i64 %t36, i64 %t37)
  %t39 = call i64 @kern_string_literal(ptr @.string.183, i64 1)
  %t40 = call i64 @kern_string_concat(i64 %t38, i64 %t39)
  %t41 = call i64 @kern_run(i64 %t40)
  store i64 %t41, ptr %slot42
  %t43 = load i64, ptr %slot42
  %t44 = icmp ne i64 %t43, 0
  %t45 = zext i1 %t44 to i64
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %then.47, label %else.48
then.47:
  %t50 = call i64 @kern_string_literal(ptr @.string.184, i64 16)
  %t51 = load i64, ptr %slot16
  %t52 = call i64 @kern_string_concat(i64 %t50, i64 %t51)
  call void @kern_print_error(i64 %t52)
  ret i64 1
else.48:
  br label %end.49
end.49:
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
  %slot64 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_string_literal(ptr @.string.185, i64 109)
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
  %t17 = call i64 @kern_string_literal(ptr @.string.186, i64 5)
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
  %t43 = call i64 @kern_string_literal(ptr @.string.187, i64 2)
  %t44 = call i64 @kern_string_concat(i64 %t42, i64 %t43)
  %t45 = load i64, ptr %slot39
  %t46 = call i64 @kern_list_length(i64 %t45)
  %t47 = call i64 @kern_string_from_int(i64 %t46)
  %t48 = call i64 @kern_string_concat(i64 %t44, i64 %t47)
  %t49 = call i64 @kern_string_literal(ptr @.string.188, i64 6)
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
  %t62 = call i64 @kern_string_literal(ptr @.string.189, i64 17)
  store i64 %t62, ptr %slot63
  store i64 2, ptr %slot64
  br label %while.65
while.65:
  %t68 = load i64, ptr %slot64
  %t69 = add i64 %t68, 1
  %t70 = load i64, ptr %slot1
  %t71 = call i64 @kern_list_length(i64 %t70)
  %t72 = icmp slt i64 %t69, %t71
  %t73 = zext i1 %t72 to i64
  %t74 = icmp ne i64 %t73, 0
  br i1 %t74, label %body.66, label %done.67
body.66:
  %t75 = load i64, ptr %slot1
  %t76 = load i64, ptr %slot64
  %t77 = call i64 @kern_list_get(i64 %t75, i64 %t76)
  %t78 = call i64 @kern_string_literal(ptr @.string.190, i64 2)
  %t79 = call i64 @kern_string_compare(i64 %t77, i64 %t78)
  %t80 = icmp eq i64 %t79, 0
  %t81 = zext i1 %t80 to i64
  %t82 = icmp ne i64 %t81, 0
  br i1 %t82, label %then.83, label %else.84
then.83:
  %t86 = load i64, ptr %slot1
  %t87 = load i64, ptr %slot64
  %t88 = add i64 %t87, 1
  %t89 = call i64 @kern_list_get(i64 %t86, i64 %t88)
  store i64 %t89, ptr %slot61
  br label %end.85
else.84:
  %t90 = load i64, ptr %slot1
  %t91 = load i64, ptr %slot64
  %t92 = call i64 @kern_list_get(i64 %t90, i64 %t91)
  %t93 = call i64 @kern_string_literal(ptr @.string.191, i64 6)
  %t94 = call i64 @kern_string_compare(i64 %t92, i64 %t93)
  %t95 = icmp eq i64 %t94, 0
  %t96 = zext i1 %t95 to i64
  %t97 = icmp ne i64 %t96, 0
  br i1 %t97, label %then.98, label %else.99
then.98:
  %t101 = load i64, ptr %slot1
  %t102 = load i64, ptr %slot64
  %t103 = add i64 %t102, 1
  %t104 = call i64 @kern_list_get(i64 %t101, i64 %t103)
  store i64 %t104, ptr %slot58
  br label %end.100
else.99:
  %t105 = load i64, ptr %slot1
  %t106 = load i64, ptr %slot64
  %t107 = call i64 @kern_list_get(i64 %t105, i64 %t106)
  %t108 = call i64 @kern_string_literal(ptr @.string.192, i64 9)
  %t109 = call i64 @kern_string_compare(i64 %t107, i64 %t108)
  %t110 = icmp eq i64 %t109, 0
  %t111 = zext i1 %t110 to i64
  %t112 = icmp ne i64 %t111, 0
  br i1 %t112, label %then.113, label %else.114
then.113:
  %t116 = load i64, ptr %slot1
  %t117 = load i64, ptr %slot64
  %t118 = add i64 %t117, 1
  %t119 = call i64 @kern_list_get(i64 %t116, i64 %t118)
  store i64 %t119, ptr %slot63
  br label %end.115
else.114:
  br label %end.115
end.115:
  br label %end.100
end.100:
  br label %end.85
end.85:
  %t120 = load i64, ptr %slot64
  %t121 = add i64 %t120, 2
  store i64 %t121, ptr %slot64
  br label %while.65
done.67:
  %t122 = load i64, ptr %slot15
  %t123 = call i64 @kern_string_literal(ptr @.string.193, i64 5)
  %t124 = call i64 @kern_string_compare(i64 %t122, i64 %t123)
  %t125 = icmp eq i64 %t124, 0
  %t126 = zext i1 %t125 to i64
  %t127 = icmp ne i64 %t126, 0
  br i1 %t127, label %then.128, label %else.129
then.128:
  %t131 = load i64, ptr %slot55
  %t132 = load i64, ptr %slot58
  %t133 = load i64, ptr %slot61
  %t134 = load i64, ptr %slot63
  %t135 = call i64 @"k.build"(i64 %t131, i64 %t132, i64 %t133, i64 %t134)
  ret i64 %t135
else.129:
  br label %end.130
end.130:
  %t136 = load i64, ptr %slot15
  %t137 = call i64 @kern_string_literal(ptr @.string.194, i64 5)
  %t138 = call i64 @kern_string_compare(i64 %t136, i64 %t137)
  %t139 = icmp eq i64 %t138, 0
  %t140 = zext i1 %t139 to i64
  %t141 = icmp ne i64 %t140, 0
  br i1 %t141, label %then.142, label %else.143
then.142:
  %t145 = load i64, ptr %slot55
  %t146 = load i64, ptr %slot55
  %t147 = load i64, ptr %slot58
  %t148 = call i64 @"k.load_program"(i64 %t146, i64 %t147)
  %t149 = call i64 @"k.prove"(i64 %t145, i64 %t148)
  ret i64 %t149
else.143:
  br label %end.144
end.144:
  %t150 = load i64, ptr %slot3
  call void @kern_print_error(i64 %t150)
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
  %t5 = getelementptr i64, ptr %t4, i64 0
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_string_literal(ptr @.string.195, i64 2)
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
  %slot14 = alloca i64
  %slot15 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t3 to ptr
  %t6 = getelementptr i64, ptr %t5, i64 0
  %t7 = load i64, ptr %t6
  %t10 = icmp eq i64 %t7, 1
  br i1 %t10, label %case.8, label %next.9
case.8:
  %t11 = inttoptr i64 %t3 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 1
  %t13 = load i64, ptr %t12
  store i64 %t13, ptr %slot14
  %t16 = load i64, ptr %slot14
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr i64, ptr %t17, i64 0
  %t19 = load i64, ptr %t18
  %t20 = call i64 @kern_string_literal(ptr @.string.196, i64 3)
  %t21 = call i64 @kern_string_compare(i64 %t19, i64 %t20)
  %t22 = icmp eq i64 %t21, 0
  %t23 = zext i1 %t22 to i64
  store i64 %t23, ptr %slot15
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %logic.26, label %right.25
right.25:
  %t27 = load i64, ptr %slot14
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 0
  %t30 = load i64, ptr %t29
  %t31 = call i64 @kern_string_literal(ptr @.string.197, i64 4)
  %t32 = call i64 @kern_string_compare(i64 %t30, i64 %t31)
  %t33 = icmp eq i64 %t32, 0
  %t34 = zext i1 %t33 to i64
  store i64 %t34, ptr %slot15
  br label %logic.26
logic.26:
  %t35 = load i64, ptr %slot15
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %then.37, label %else.38
then.37:
  %t40 = load i64, ptr %slot14
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr i64, ptr %t41, i64 0
  %t43 = load i64, ptr %t42
  ret i64 %t43
else.38:
  br label %end.39
end.39:
  %t44 = load i64, ptr %slot1
  %t45 = call i64 @kern_string_literal(ptr @.string.198, i64 33)
  %t46 = load i64, ptr %slot14
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr i64, ptr %t47, i64 0
  %t49 = load i64, ptr %t48
  %t50 = call i64 @kern_string_concat(i64 %t45, i64 %t49)
  %t51 = call i64 @"k.Prover.fail"(i64 %t44, i64 %t50)
  br label %matched.4
next.9:
  %t54 = icmp eq i64 %t7, 0
  br i1 %t54, label %case.52, label %next.53
case.52:
  %t55 = load i64, ptr %slot1
  %t56 = call i64 @kern_string_literal(ptr @.string.199, i64 12)
  %t57 = call i64 @"k.Prover.fail"(i64 %t55, i64 %t56)
  br label %matched.4
next.53:
  %t58 = call i64 @kern_string_literal(ptr @.string.200, i64 15)
  call void @kern_panic(i64 %t58)
  unreachable
matched.4:
  %t59 = call i64 @kern_string_literal(ptr @.string.201, i64 0)
  ret i64 %t59
}

define internal i64 @"k.Prover.expression"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot18 = alloca i64
  %slot40 = alloca i64
  %slot49 = alloca i64
  %slot57 = alloca i64
  %slot61 = alloca i64
  %slot66 = alloca i64
  %slot92 = alloca i64
  %slot96 = alloca i64
  %slot100 = alloca i64
  %slot105 = alloca i64
  %slot110 = alloca i64
  %slot111 = alloca i64
  %slot112 = alloca i64
  %slot189 = alloca i64
  %slot221 = alloca i64
  %slot222 = alloca i64
  %slot223 = alloca i64
  %slot338 = alloca i64
  %slot342 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr i64, ptr %t5, i64 0
  %t7 = load i64, ptr %t6
  %t9 = inttoptr i64 %t7 to ptr
  %t10 = getelementptr i64, ptr %t9, i64 0
  %t11 = load i64, ptr %t10
  %t14 = icmp eq i64 %t11, 0
  br i1 %t14, label %case.12, label %next.13
case.12:
  %t15 = inttoptr i64 %t7 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 1
  %t17 = load i64, ptr %t16
  store i64 %t17, ptr %slot18
  %t19 = load i64, ptr %slot18
  %t20 = icmp slt i64 %t19, 0
  %t21 = zext i1 %t20 to i64
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %then.23, label %else.24
then.23:
  %t26 = call i64 @kern_string_literal(ptr @.string.202, i64 1)
  %t27 = load i64, ptr %slot18
  %t28 = call i64 @kern_string_from_int(i64 %t27)
  %t29 = call i64 @kern_string_concat(i64 %t26, i64 %t28)
  %t30 = call i64 @kern_string_literal(ptr @.string.203, i64 1)
  %t31 = call i64 @kern_string_concat(i64 %t29, i64 %t30)
  ret i64 %t31
else.24:
  br label %end.25
end.25:
  %t32 = load i64, ptr %slot18
  %t33 = call i64 @kern_string_from_int(i64 %t32)
  ret i64 %t33
next.13:
  %t36 = icmp eq i64 %t11, 3
  br i1 %t36, label %case.34, label %next.35
case.34:
  %t37 = inttoptr i64 %t7 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 1
  %t39 = load i64, ptr %t38
  store i64 %t39, ptr %slot40
  %t41 = load i64, ptr %slot40
  %t42 = call i64 @kern_string_from_bool(i64 %t41)
  ret i64 %t42
next.35:
  %t45 = icmp eq i64 %t11, 4
  br i1 %t45, label %case.43, label %next.44
case.43:
  %t46 = inttoptr i64 %t7 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 1
  %t48 = load i64, ptr %t47
  store i64 %t48, ptr %slot49
  %t50 = load i64, ptr %slot49
  ret i64 %t50
next.44:
  %t53 = icmp eq i64 %t11, 9
  br i1 %t53, label %case.51, label %next.52
case.51:
  %t54 = inttoptr i64 %t7 to ptr
  %t55 = getelementptr i64, ptr %t54, i64 1
  %t56 = load i64, ptr %t55
  store i64 %t56, ptr %slot57
  %t58 = inttoptr i64 %t7 to ptr
  %t59 = getelementptr i64, ptr %t58, i64 2
  %t60 = load i64, ptr %t59
  store i64 %t60, ptr %slot61
  %t62 = load i64, ptr %slot1
  %t63 = load i64, ptr %slot61
  %t64 = load i64, ptr %slot3
  %t65 = call i64 @"k.Prover.expression"(i64 %t62, i64 %t63, i64 %t64)
  store i64 %t65, ptr %slot66
  %t67 = load i64, ptr %slot57
  %t68 = call i64 @kern_string_literal(ptr @.string.204, i64 1)
  %t69 = call i64 @kern_string_compare(i64 %t67, i64 %t68)
  %t70 = icmp eq i64 %t69, 0
  %t71 = zext i1 %t70 to i64
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %then.73, label %else.74
then.73:
  %t76 = call i64 @kern_string_literal(ptr @.string.205, i64 2)
  %t77 = load i64, ptr %slot66
  %t78 = call i64 @kern_string_concat(i64 %t76, i64 %t77)
  %t79 = call i64 @kern_string_literal(ptr @.string.206, i64 1)
  %t80 = call i64 @kern_string_concat(i64 %t78, i64 %t79)
  ret i64 %t80
else.74:
  br label %end.75
end.75:
  %t81 = call i64 @kern_string_literal(ptr @.string.207, i64 2)
  %t82 = load i64, ptr %slot66
  %t83 = call i64 @kern_string_concat(i64 %t81, i64 %t82)
  %t84 = call i64 @kern_string_literal(ptr @.string.208, i64 1)
  %t85 = call i64 @kern_string_concat(i64 %t83, i64 %t84)
  ret i64 %t85
next.52:
  %t88 = icmp eq i64 %t11, 8
  br i1 %t88, label %case.86, label %next.87
case.86:
  %t89 = inttoptr i64 %t7 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 1
  %t91 = load i64, ptr %t90
  store i64 %t91, ptr %slot92
  %t93 = inttoptr i64 %t7 to ptr
  %t94 = getelementptr i64, ptr %t93, i64 2
  %t95 = load i64, ptr %t94
  store i64 %t95, ptr %slot96
  %t97 = inttoptr i64 %t7 to ptr
  %t98 = getelementptr i64, ptr %t97, i64 3
  %t99 = load i64, ptr %t98
  store i64 %t99, ptr %slot100
  %t101 = load i64, ptr %slot1
  %t102 = load i64, ptr %slot96
  %t103 = load i64, ptr %slot3
  %t104 = call i64 @"k.Prover.expression"(i64 %t101, i64 %t102, i64 %t103)
  store i64 %t104, ptr %slot105
  %t106 = load i64, ptr %slot1
  %t107 = load i64, ptr %slot100
  %t108 = load i64, ptr %slot3
  %t109 = call i64 @"k.Prover.expression"(i64 %t106, i64 %t107, i64 %t108)
  store i64 %t109, ptr %slot110
  %t113 = load i64, ptr %slot92
  %t114 = call i64 @kern_string_literal(ptr @.string.209, i64 1)
  %t115 = call i64 @kern_string_compare(i64 %t113, i64 %t114)
  %t116 = icmp eq i64 %t115, 0
  %t117 = zext i1 %t116 to i64
  store i64 %t117, ptr %slot112
  %t118 = icmp ne i64 %t117, 0
  br i1 %t118, label %logic.120, label %right.119
right.119:
  %t121 = load i64, ptr %slot92
  %t122 = call i64 @kern_string_literal(ptr @.string.210, i64 1)
  %t123 = call i64 @kern_string_compare(i64 %t121, i64 %t122)
  %t124 = icmp eq i64 %t123, 0
  %t125 = zext i1 %t124 to i64
  store i64 %t125, ptr %slot112
  br label %logic.120
logic.120:
  %t126 = load i64, ptr %slot112
  store i64 %t126, ptr %slot111
  %t127 = icmp ne i64 %t126, 0
  br i1 %t127, label %logic.129, label %right.128
right.128:
  %t130 = load i64, ptr %slot92
  %t131 = call i64 @kern_string_literal(ptr @.string.211, i64 1)
  %t132 = call i64 @kern_string_compare(i64 %t130, i64 %t131)
  %t133 = icmp eq i64 %t132, 0
  %t134 = zext i1 %t133 to i64
  store i64 %t134, ptr %slot111
  br label %logic.129
logic.129:
  %t135 = load i64, ptr %slot111
  %t136 = icmp ne i64 %t135, 0
  br i1 %t136, label %then.137, label %else.138
then.137:
  %t140 = call i64 @kern_string_literal(ptr @.string.212, i64 1)
  %t141 = load i64, ptr %slot105
  %t142 = call i64 @kern_string_concat(i64 %t140, i64 %t141)
  %t143 = call i64 @kern_string_literal(ptr @.string.213, i64 1)
  %t144 = call i64 @kern_string_concat(i64 %t142, i64 %t143)
  %t145 = load i64, ptr %slot92
  %t146 = call i64 @kern_string_concat(i64 %t144, i64 %t145)
  %t147 = call i64 @kern_string_literal(ptr @.string.214, i64 1)
  %t148 = call i64 @kern_string_concat(i64 %t146, i64 %t147)
  %t149 = load i64, ptr %slot110
  %t150 = call i64 @kern_string_concat(i64 %t148, i64 %t149)
  %t151 = call i64 @kern_string_literal(ptr @.string.215, i64 1)
  %t152 = call i64 @kern_string_concat(i64 %t150, i64 %t151)
  ret i64 %t152
else.138:
  br label %end.139
end.139:
  %t153 = load i64, ptr %slot92
  %t154 = call i64 @kern_string_literal(ptr @.string.216, i64 1)
  %t155 = call i64 @kern_string_compare(i64 %t153, i64 %t154)
  %t156 = icmp eq i64 %t155, 0
  %t157 = zext i1 %t156 to i64
  %t158 = icmp ne i64 %t157, 0
  br i1 %t158, label %then.159, label %else.160
then.159:
  %t162 = call i64 @kern_string_literal(ptr @.string.217, i64 10)
  %t163 = load i64, ptr %slot105
  %t164 = call i64 @kern_string_concat(i64 %t162, i64 %t163)
  %t165 = call i64 @kern_string_literal(ptr @.string.218, i64 1)
  %t166 = call i64 @kern_string_concat(i64 %t164, i64 %t165)
  %t167 = load i64, ptr %slot110
  %t168 = call i64 @kern_string_concat(i64 %t166, i64 %t167)
  %t169 = call i64 @kern_string_literal(ptr @.string.219, i64 1)
  %t170 = call i64 @kern_string_concat(i64 %t168, i64 %t169)
  ret i64 %t170
else.160:
  br label %end.161
end.161:
  %t171 = load i64, ptr %slot92
  %t172 = call i64 @kern_string_literal(ptr @.string.220, i64 1)
  %t173 = call i64 @kern_string_compare(i64 %t171, i64 %t172)
  %t174 = icmp eq i64 %t173, 0
  %t175 = zext i1 %t174 to i64
  %t176 = icmp ne i64 %t175, 0
  br i1 %t176, label %then.177, label %else.178
then.177:
  %t180 = call i64 @kern_string_literal(ptr @.string.221, i64 10)
  %t181 = load i64, ptr %slot105
  %t182 = call i64 @kern_string_concat(i64 %t180, i64 %t181)
  %t183 = call i64 @kern_string_literal(ptr @.string.222, i64 1)
  %t184 = call i64 @kern_string_concat(i64 %t182, i64 %t183)
  %t185 = load i64, ptr %slot110
  %t186 = call i64 @kern_string_concat(i64 %t184, i64 %t185)
  %t187 = call i64 @kern_string_literal(ptr @.string.223, i64 1)
  %t188 = call i64 @kern_string_concat(i64 %t186, i64 %t187)
  ret i64 %t188
else.178:
  br label %end.179
end.179:
  %t190 = load i64, ptr %slot92
  %t191 = call i64 @kern_string_literal(ptr @.string.224, i64 2)
  %t192 = call i64 @kern_string_compare(i64 %t190, i64 %t191)
  %t193 = icmp eq i64 %t192, 0
  %t194 = zext i1 %t193 to i64
  store i64 %t194, ptr %slot189
  %t195 = icmp ne i64 %t194, 0
  br i1 %t195, label %logic.197, label %right.196
right.196:
  %t198 = load i64, ptr %slot92
  %t199 = call i64 @kern_string_literal(ptr @.string.225, i64 2)
  %t200 = call i64 @kern_string_compare(i64 %t198, i64 %t199)
  %t201 = icmp eq i64 %t200, 0
  %t202 = zext i1 %t201 to i64
  store i64 %t202, ptr %slot189
  br label %logic.197
logic.197:
  %t203 = load i64, ptr %slot189
  %t204 = icmp ne i64 %t203, 0
  br i1 %t204, label %then.205, label %else.206
then.205:
  %t208 = call i64 @kern_string_literal(ptr @.string.226, i64 1)
  %t209 = load i64, ptr %slot105
  %t210 = call i64 @kern_string_concat(i64 %t208, i64 %t209)
  %t211 = call i64 @kern_string_literal(ptr @.string.227, i64 1)
  %t212 = call i64 @kern_string_concat(i64 %t210, i64 %t211)
  %t213 = load i64, ptr %slot92
  %t214 = call i64 @kern_string_concat(i64 %t212, i64 %t213)
  %t215 = call i64 @kern_string_literal(ptr @.string.228, i64 1)
  %t216 = call i64 @kern_string_concat(i64 %t214, i64 %t215)
  %t217 = load i64, ptr %slot110
  %t218 = call i64 @kern_string_concat(i64 %t216, i64 %t217)
  %t219 = call i64 @kern_string_literal(ptr @.string.229, i64 1)
  %t220 = call i64 @kern_string_concat(i64 %t218, i64 %t219)
  ret i64 %t220
else.206:
  br label %end.207
end.207:
  %t224 = load i64, ptr %slot92
  %t225 = call i64 @kern_string_literal(ptr @.string.230, i64 1)
  %t226 = call i64 @kern_string_compare(i64 %t224, i64 %t225)
  %t227 = icmp eq i64 %t226, 0
  %t228 = zext i1 %t227 to i64
  store i64 %t228, ptr %slot223
  %t229 = icmp ne i64 %t228, 0
  br i1 %t229, label %logic.231, label %right.230
right.230:
  %t232 = load i64, ptr %slot92
  %t233 = call i64 @kern_string_literal(ptr @.string.231, i64 2)
  %t234 = call i64 @kern_string_compare(i64 %t232, i64 %t233)
  %t235 = icmp eq i64 %t234, 0
  %t236 = zext i1 %t235 to i64
  store i64 %t236, ptr %slot223
  br label %logic.231
logic.231:
  %t237 = load i64, ptr %slot223
  store i64 %t237, ptr %slot222
  %t238 = icmp ne i64 %t237, 0
  br i1 %t238, label %logic.240, label %right.239
right.239:
  %t241 = load i64, ptr %slot92
  %t242 = call i64 @kern_string_literal(ptr @.string.232, i64 1)
  %t243 = call i64 @kern_string_compare(i64 %t241, i64 %t242)
  %t244 = icmp eq i64 %t243, 0
  %t245 = zext i1 %t244 to i64
  store i64 %t245, ptr %slot222
  br label %logic.240
logic.240:
  %t246 = load i64, ptr %slot222
  store i64 %t246, ptr %slot221
  %t247 = icmp ne i64 %t246, 0
  br i1 %t247, label %logic.249, label %right.248
right.248:
  %t250 = load i64, ptr %slot92
  %t251 = call i64 @kern_string_literal(ptr @.string.233, i64 2)
  %t252 = call i64 @kern_string_compare(i64 %t250, i64 %t251)
  %t253 = icmp eq i64 %t252, 0
  %t254 = zext i1 %t253 to i64
  store i64 %t254, ptr %slot221
  br label %logic.249
logic.249:
  %t255 = load i64, ptr %slot221
  %t256 = icmp ne i64 %t255, 0
  br i1 %t256, label %then.257, label %else.258
then.257:
  %t260 = call i64 @kern_string_literal(ptr @.string.234, i64 9)
  %t261 = load i64, ptr %slot105
  %t262 = call i64 @kern_string_concat(i64 %t260, i64 %t261)
  %t263 = call i64 @kern_string_literal(ptr @.string.235, i64 1)
  %t264 = call i64 @kern_string_concat(i64 %t262, i64 %t263)
  %t265 = load i64, ptr %slot92
  %t266 = call i64 @kern_string_concat(i64 %t264, i64 %t265)
  %t267 = call i64 @kern_string_literal(ptr @.string.236, i64 1)
  %t268 = call i64 @kern_string_concat(i64 %t266, i64 %t267)
  %t269 = load i64, ptr %slot110
  %t270 = call i64 @kern_string_concat(i64 %t268, i64 %t269)
  %t271 = call i64 @kern_string_literal(ptr @.string.237, i64 2)
  %t272 = call i64 @kern_string_concat(i64 %t270, i64 %t271)
  ret i64 %t272
else.258:
  br label %end.259
end.259:
  %t273 = load i64, ptr %slot92
  %t274 = call i64 @kern_string_literal(ptr @.string.238, i64 3)
  %t275 = call i64 @kern_string_compare(i64 %t273, i64 %t274)
  %t276 = icmp eq i64 %t275, 0
  %t277 = zext i1 %t276 to i64
  %t278 = icmp ne i64 %t277, 0
  br i1 %t278, label %then.279, label %else.280
then.279:
  %t282 = call i64 @kern_string_literal(ptr @.string.239, i64 1)
  %t283 = load i64, ptr %slot105
  %t284 = call i64 @kern_string_concat(i64 %t282, i64 %t283)
  %t285 = call i64 @kern_string_literal(ptr @.string.240, i64 4)
  %t286 = call i64 @kern_string_concat(i64 %t284, i64 %t285)
  %t287 = load i64, ptr %slot110
  %t288 = call i64 @kern_string_concat(i64 %t286, i64 %t287)
  %t289 = call i64 @kern_string_literal(ptr @.string.241, i64 1)
  %t290 = call i64 @kern_string_concat(i64 %t288, i64 %t289)
  ret i64 %t290
else.280:
  br label %end.281
end.281:
  %t291 = load i64, ptr %slot92
  %t292 = call i64 @kern_string_literal(ptr @.string.242, i64 2)
  %t293 = call i64 @kern_string_compare(i64 %t291, i64 %t292)
  %t294 = icmp eq i64 %t293, 0
  %t295 = zext i1 %t294 to i64
  %t296 = icmp ne i64 %t295, 0
  br i1 %t296, label %then.297, label %else.298
then.297:
  %t300 = call i64 @kern_string_literal(ptr @.string.243, i64 1)
  %t301 = load i64, ptr %slot105
  %t302 = call i64 @kern_string_concat(i64 %t300, i64 %t301)
  %t303 = call i64 @kern_string_literal(ptr @.string.244, i64 4)
  %t304 = call i64 @kern_string_concat(i64 %t302, i64 %t303)
  %t305 = load i64, ptr %slot110
  %t306 = call i64 @kern_string_concat(i64 %t304, i64 %t305)
  %t307 = call i64 @kern_string_literal(ptr @.string.245, i64 1)
  %t308 = call i64 @kern_string_concat(i64 %t306, i64 %t307)
  ret i64 %t308
else.298:
  br label %end.299
end.299:
  %t309 = load i64, ptr %slot92
  %t310 = call i64 @kern_string_literal(ptr @.string.246, i64 1)
  %t311 = call i64 @kern_string_compare(i64 %t309, i64 %t310)
  %t312 = icmp eq i64 %t311, 0
  %t313 = zext i1 %t312 to i64
  %t314 = icmp ne i64 %t313, 0
  br i1 %t314, label %then.315, label %else.316
then.315:
  %t318 = call i64 @kern_string_literal(ptr @.string.247, i64 1)
  %t319 = load i64, ptr %slot105
  %t320 = call i64 @kern_string_concat(i64 %t318, i64 %t319)
  %t321 = call i64 @kern_string_literal(ptr @.string.248, i64 3)
  %t322 = call i64 @kern_string_concat(i64 %t320, i64 %t321)
  %t323 = load i64, ptr %slot110
  %t324 = call i64 @kern_string_concat(i64 %t322, i64 %t323)
  %t325 = call i64 @kern_string_literal(ptr @.string.249, i64 1)
  %t326 = call i64 @kern_string_concat(i64 %t324, i64 %t325)
  ret i64 %t326
else.316:
  br label %end.317
end.317:
  %t327 = load i64, ptr %slot1
  %t328 = load i64, ptr %slot92
  %t329 = call i64 @kern_string_literal(ptr @.string.250, i64 27)
  %t330 = call i64 @kern_string_concat(i64 %t328, i64 %t329)
  %t331 = call i64 @"k.Prover.fail"(i64 %t327, i64 %t330)
  br label %matched.8
next.87:
  %t334 = icmp eq i64 %t11, 7
  br i1 %t334, label %case.332, label %next.333
case.332:
  %t335 = inttoptr i64 %t7 to ptr
  %t336 = getelementptr i64, ptr %t335, i64 1
  %t337 = load i64, ptr %t336
  store i64 %t337, ptr %slot338
  %t339 = inttoptr i64 %t7 to ptr
  %t340 = getelementptr i64, ptr %t339, i64 2
  %t341 = load i64, ptr %t340
  store i64 %t341, ptr %slot342
  %t343 = load i64, ptr %slot1
  %t344 = load i64, ptr %slot338
  %t345 = load i64, ptr %slot342
  %t346 = load i64, ptr %slot3
  %t347 = call i64 @"k.Prover.call"(i64 %t343, i64 %t344, i64 %t345, i64 %t346)
  ret i64 %t347
next.333:
  br i1 true, label %case.348, label %next.349
case.348:
  %t350 = load i64, ptr %slot1
  %t351 = call i64 @kern_string_literal(ptr @.string.251, i64 42)
  %t352 = call i64 @"k.Prover.fail"(i64 %t350, i64 %t351)
  br label %matched.8
next.349:
  %t353 = call i64 @kern_string_literal(ptr @.string.252, i64 15)
  call void @kern_panic(i64 %t353)
  unreachable
matched.8:
  %t354 = call i64 @kern_string_literal(ptr @.string.253, i64 0)
  ret i64 %t354
}

define internal i64 @"k.Prover.call"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot6 = alloca i64
  %slot21 = alloca i64
  %slot51 = alloca i64
  %slot56 = alloca i64
  %slot57 = alloca i64
  %slot70 = alloca i64
  %slot75 = alloca i64
  %slot84 = alloca i64
  %slot88 = alloca i64
  %slot90 = alloca i64
  %slot105 = alloca i64
  %slot107 = alloca i64
  %slot119 = alloca i64
  %slot171 = alloca i64
  %slot172 = alloca i64
  %slot181 = alloca i64
  %slot227 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = call i64 @kern_string_literal(ptr @.string.254, i64 0)
  store i64 %t5, ptr %slot6
  %t7 = load i64, ptr %slot2
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 0
  %t10 = load i64, ptr %t9
  %t12 = inttoptr i64 %t10 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 0
  %t14 = load i64, ptr %t13
  %t17 = icmp eq i64 %t14, 4
  br i1 %t17, label %case.15, label %next.16
case.15:
  %t18 = inttoptr i64 %t10 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 1
  %t20 = load i64, ptr %t19
  store i64 %t20, ptr %slot21
  %t22 = load i64, ptr %slot21
  store i64 %t22, ptr %slot6
  br label %matched.11
next.16:
  br i1 true, label %case.23, label %next.24
case.23:
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @kern_string_literal(ptr @.string.255, i64 49)
  %t27 = call i64 @"k.Prover.fail"(i64 %t25, i64 %t26)
  br label %matched.11
next.24:
  %t28 = call i64 @kern_string_literal(ptr @.string.256, i64 15)
  call void @kern_panic(i64 %t28)
  unreachable
matched.11:
  %t29 = load i64, ptr %slot1
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr i64, ptr %t30, i64 1
  %t32 = load i64, ptr %t31
  %t33 = load i64, ptr %slot6
  %t34 = call i64 @kern_map_contains(i64 %t32, i64 %t33)
  %t35 = xor i64 %t34, 1
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %then.37, label %else.38
then.37:
  %t40 = load i64, ptr %slot1
  %t41 = call i64 @kern_string_literal(ptr @.string.257, i64 17)
  %t42 = load i64, ptr %slot6
  %t43 = call i64 @kern_string_concat(i64 %t41, i64 %t42)
  %t44 = call i64 @"k.Prover.fail"(i64 %t40, i64 %t43)
  br label %end.39
else.38:
  br label %end.39
end.39:
  %t45 = load i64, ptr %slot1
  %t46 = inttoptr i64 %t45 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 1
  %t48 = load i64, ptr %t47
  %t49 = load i64, ptr %slot6
  %t50 = call i64 @kern_map_get(i64 %t48, i64 %t49)
  store i64 %t50, ptr %slot51
  %t52 = load i64, ptr %slot4
  %t53 = load i64, ptr %slot6
  %t54 = call i64 @"k.add_unique"(i64 %t52, i64 %t53)
  %t55 = call i64 @kern_list_new()
  store i64 %t55, ptr %slot56
  %t58 = load i64, ptr %slot51
  %t59 = inttoptr i64 %t58 to ptr
  %t60 = getelementptr i64, ptr %t59, i64 1
  %t61 = load i64, ptr %t60
  store i64 0, ptr %slot57
  %t62 = call i64 @kern_list_length(i64 %t61)
  br label %for.63
for.63:
  %t67 = load i64, ptr %slot57
  %t68 = icmp slt i64 %t67, %t62
  br i1 %t68, label %body.64, label %done.66
body.64:
  %t69 = call i64 @kern_list_get(i64 %t61, i64 %t67)
  store i64 %t69, ptr %slot70
  %t71 = load i64, ptr %slot56
  %t72 = call i64 @kern_string_literal(ptr @.string.258, i64 0)
  call void @kern_list_append(i64 %t71, i64 %t72)
  br label %step.65
step.65:
  %t73 = load i64, ptr %slot57
  %t74 = add i64 %t73, 1
  store i64 %t74, ptr %slot57
  br label %for.63
done.66:
  %t76 = load i64, ptr %slot3
  %t77 = call i64 @kern_list_length(i64 %t76)
  store i64 0, ptr %slot75
  br label %for.78
for.78:
  %t82 = load i64, ptr %slot75
  %t83 = icmp slt i64 %t82, %t77
  br i1 %t83, label %body.79, label %done.81
body.79:
  store i64 %t82, ptr %slot84
  %t85 = load i64, ptr %slot3
  %t86 = load i64, ptr %slot84
  %t87 = call i64 @kern_list_get(i64 %t85, i64 %t86)
  store i64 %t87, ptr %slot88
  %t89 = load i64, ptr %slot84
  store i64 %t89, ptr %slot90
  %t91 = load i64, ptr %slot88
  %t92 = inttoptr i64 %t91 to ptr
  %t93 = getelementptr i64, ptr %t92, i64 0
  %t94 = load i64, ptr %t93
  %t96 = inttoptr i64 %t94 to ptr
  %t97 = getelementptr i64, ptr %t96, i64 0
  %t98 = load i64, ptr %t97
  %t101 = icmp eq i64 %t98, 1
  br i1 %t101, label %case.99, label %next.100
case.99:
  %t102 = inttoptr i64 %t94 to ptr
  %t103 = getelementptr i64, ptr %t102, i64 1
  %t104 = load i64, ptr %t103
  store i64 %t104, ptr %slot105
  %t106 = sub i64 0, 1
  store i64 %t106, ptr %slot90
  %t108 = load i64, ptr %slot51
  %t109 = inttoptr i64 %t108 to ptr
  %t110 = getelementptr i64, ptr %t109, i64 1
  %t111 = load i64, ptr %t110
  %t112 = call i64 @kern_list_length(i64 %t111)
  store i64 0, ptr %slot107
  br label %for.113
for.113:
  %t117 = load i64, ptr %slot107
  %t118 = icmp slt i64 %t117, %t112
  br i1 %t118, label %body.114, label %done.116
body.114:
  store i64 %t117, ptr %slot119
  %t120 = load i64, ptr %slot51
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr i64, ptr %t121, i64 1
  %t123 = load i64, ptr %t122
  %t124 = load i64, ptr %slot119
  %t125 = call i64 @kern_list_get(i64 %t123, i64 %t124)
  %t126 = inttoptr i64 %t125 to ptr
  %t127 = getelementptr i64, ptr %t126, i64 0
  %t128 = load i64, ptr %t127
  %t129 = load i64, ptr %slot105
  %t130 = call i64 @kern_string_compare(i64 %t128, i64 %t129)
  %t131 = icmp eq i64 %t130, 0
  %t132 = zext i1 %t131 to i64
  %t133 = icmp ne i64 %t132, 0
  br i1 %t133, label %then.134, label %else.135
then.134:
  %t137 = load i64, ptr %slot119
  store i64 %t137, ptr %slot90
  br label %end.136
else.135:
  br label %end.136
end.136:
  br label %step.115
step.115:
  %t138 = load i64, ptr %slot107
  %t139 = add i64 %t138, 1
  store i64 %t139, ptr %slot107
  br label %for.113
done.116:
  %t140 = load i64, ptr %slot90
  %t141 = icmp slt i64 %t140, 0
  %t142 = zext i1 %t141 to i64
  %t143 = icmp ne i64 %t142, 0
  br i1 %t143, label %then.144, label %else.145
then.144:
  %t147 = load i64, ptr %slot1
  %t148 = load i64, ptr %slot6
  %t149 = call i64 @kern_string_literal(ptr @.string.259, i64 18)
  %t150 = call i64 @kern_string_concat(i64 %t148, i64 %t149)
  %t151 = load i64, ptr %slot105
  %t152 = call i64 @kern_string_concat(i64 %t150, i64 %t151)
  %t153 = call i64 @"k.Prover.fail"(i64 %t147, i64 %t152)
  br label %end.146
else.145:
  br label %end.146
end.146:
  br label %matched.95
next.100:
  %t156 = icmp eq i64 %t98, 0
  br i1 %t156, label %case.154, label %next.155
case.154:
  br label %matched.95
next.155:
  %t157 = call i64 @kern_string_literal(ptr @.string.260, i64 15)
  call void @kern_panic(i64 %t157)
  unreachable
matched.95:
  %t158 = load i64, ptr %slot1
  %t159 = load i64, ptr %slot88
  %t160 = inttoptr i64 %t159 to ptr
  %t161 = getelementptr i64, ptr %t160, i64 1
  %t162 = load i64, ptr %t161
  %t163 = load i64, ptr %slot4
  %t164 = call i64 @"k.Prover.expression"(i64 %t158, i64 %t162, i64 %t163)
  %t165 = load i64, ptr %slot56
  %t166 = load i64, ptr %slot90
  call void @kern_list_set(i64 %t165, i64 %t166, i64 %t164)
  br label %step.80
step.80:
  %t167 = load i64, ptr %slot75
  %t168 = add i64 %t167, 1
  store i64 %t168, ptr %slot75
  br label %for.78
done.81:
  %t169 = call i64 @kern_list_new()
  %t170 = load i64, ptr %slot6
  call void @kern_list_append(i64 %t169, i64 %t170)
  store i64 %t169, ptr %slot171
  %t173 = load i64, ptr %slot56
  %t174 = call i64 @kern_list_length(i64 %t173)
  store i64 0, ptr %slot172
  br label %for.175
for.175:
  %t179 = load i64, ptr %slot172
  %t180 = icmp slt i64 %t179, %t174
  br i1 %t180, label %body.176, label %done.178
body.176:
  store i64 %t179, ptr %slot181
  %t182 = load i64, ptr %slot56
  %t183 = load i64, ptr %slot181
  %t184 = call i64 @kern_list_get(i64 %t182, i64 %t183)
  %t185 = call i64 @kern_string_literal(ptr @.string.261, i64 0)
  %t186 = call i64 @kern_string_compare(i64 %t184, i64 %t185)
  %t187 = icmp ne i64 %t186, 0
  %t188 = zext i1 %t187 to i64
  %t189 = icmp ne i64 %t188, 0
  br i1 %t189, label %then.190, label %else.191
then.190:
  %t193 = load i64, ptr %slot171
  %t194 = load i64, ptr %slot56
  %t195 = load i64, ptr %slot181
  %t196 = call i64 @kern_list_get(i64 %t194, i64 %t195)
  call void @kern_list_append(i64 %t193, i64 %t196)
  br label %end.192
else.191:
  %t197 = load i64, ptr %slot51
  %t198 = inttoptr i64 %t197 to ptr
  %t199 = getelementptr i64, ptr %t198, i64 1
  %t200 = load i64, ptr %t199
  %t201 = load i64, ptr %slot181
  %t202 = call i64 @kern_list_get(i64 %t200, i64 %t201)
  %t203 = inttoptr i64 %t202 to ptr
  %t204 = getelementptr i64, ptr %t203, i64 3
  %t205 = load i64, ptr %t204
  %t206 = inttoptr i64 %t205 to ptr
  %t207 = getelementptr i64, ptr %t206, i64 0
  %t208 = load i64, ptr %t207
  %t209 = icmp ne i64 %t208, 0
  br i1 %t209, label %present.211, label %missing.210
missing.210:
  %t212 = load i64, ptr %slot1
  %t213 = load i64, ptr %slot6
  %t214 = load i64, ptr %slot51
  %t215 = inttoptr i64 %t214 to ptr
  %t216 = getelementptr i64, ptr %t215, i64 1
  %t217 = load i64, ptr %t216
  %t218 = load i64, ptr %slot181
  %t219 = call i64 @kern_list_get(i64 %t217, i64 %t218)
  %t220 = inttoptr i64 %t219 to ptr
  %t221 = getelementptr i64, ptr %t220, i64 0
  %t222 = load i64, ptr %t221
  %t223 = call i64 @"k.Prover.missing_parameter"(i64 %t212, i64 %t213, i64 %t222)
  ret i64 %t223
present.211:
  %t224 = inttoptr i64 %t205 to ptr
  %t225 = getelementptr i64, ptr %t224, i64 1
  %t226 = load i64, ptr %t225
  store i64 %t226, ptr %slot227
  %t228 = load i64, ptr %slot171
  %t229 = load i64, ptr %slot1
  %t230 = load i64, ptr %slot227
  %t231 = load i64, ptr %slot4
  %t232 = call i64 @"k.Prover.expression"(i64 %t229, i64 %t230, i64 %t231)
  call void @kern_list_append(i64 %t228, i64 %t232)
  br label %end.192
end.192:
  br label %step.177
step.177:
  %t233 = load i64, ptr %slot172
  %t234 = add i64 %t233, 1
  store i64 %t234, ptr %slot172
  br label %for.175
done.178:
  %t235 = call i64 @kern_string_literal(ptr @.string.262, i64 1)
  %t236 = load i64, ptr %slot171
  %t237 = call i64 @kern_string_literal(ptr @.string.263, i64 1)
  %t238 = call i64 @kern_string_join(i64 %t236, i64 %t237)
  %t239 = call i64 @kern_string_concat(i64 %t235, i64 %t238)
  %t240 = call i64 @kern_string_literal(ptr @.string.264, i64 1)
  %t241 = call i64 @kern_string_concat(i64 %t239, i64 %t240)
  ret i64 %t241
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
  %t6 = call i64 @kern_string_literal(ptr @.string.265, i64 7)
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot3
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Prover.fail"(i64 %t4, i64 %t9)
  %t11 = call i64 @kern_string_literal(ptr @.string.266, i64 0)
  ret i64 %t11
}

define internal i64 @"k.Prover.body"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot17 = alloca i64
  %slot32 = alloca i64
  %slot49 = alloca i64
  %slot60 = alloca i64
  %slot64 = alloca i64
  %slot68 = alloca i64
  %slot72 = alloca i64
  %slot76 = alloca i64
  %slot77 = alloca i64
  %slot101 = alloca i64
  %slot126 = alloca i64
  %slot130 = alloca i64
  %slot134 = alloca i64
  %slot139 = alloca i64
  %slot146 = alloca i64
  %slot153 = alloca i64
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
  %t13 = call i64 @kern_string_literal(ptr @.string.267, i64 55)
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
  %t20 = getelementptr i64, ptr %t19, i64 0
  %t21 = load i64, ptr %t20
  %t23 = inttoptr i64 %t21 to ptr
  %t24 = getelementptr i64, ptr %t23, i64 0
  %t25 = load i64, ptr %t24
  %t28 = icmp eq i64 %t25, 3
  br i1 %t28, label %case.26, label %next.27
case.26:
  %t29 = inttoptr i64 %t21 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 1
  %t31 = load i64, ptr %t30
  store i64 %t31, ptr %slot32
  %t33 = load i64, ptr %slot32
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 0
  %t36 = load i64, ptr %t35
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %present.39, label %missing.38
missing.38:
  %t40 = load i64, ptr %slot1
  %t41 = load i64, ptr %slot17
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr i64, ptr %t42, i64 1
  %t44 = load i64, ptr %t43
  %t45 = call i64 @"k.Prover.unsupported"(i64 %t40, i64 %t44)
  ret i64 %t45
present.39:
  %t46 = inttoptr i64 %t33 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 1
  %t48 = load i64, ptr %t47
  store i64 %t48, ptr %slot49
  %t50 = load i64, ptr %slot1
  %t51 = load i64, ptr %slot49
  %t52 = load i64, ptr %slot3
  %t53 = call i64 @"k.Prover.expression"(i64 %t50, i64 %t51, i64 %t52)
  ret i64 %t53
next.27:
  %t56 = icmp eq i64 %t25, 0
  br i1 %t56, label %case.54, label %next.55
case.54:
  %t57 = inttoptr i64 %t21 to ptr
  %t58 = getelementptr i64, ptr %t57, i64 1
  %t59 = load i64, ptr %t58
  store i64 %t59, ptr %slot60
  %t61 = inttoptr i64 %t21 to ptr
  %t62 = getelementptr i64, ptr %t61, i64 2
  %t63 = load i64, ptr %t62
  store i64 %t63, ptr %slot64
  %t65 = inttoptr i64 %t21 to ptr
  %t66 = getelementptr i64, ptr %t65, i64 3
  %t67 = load i64, ptr %t66
  store i64 %t67, ptr %slot68
  %t69 = inttoptr i64 %t21 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 4
  %t71 = load i64, ptr %t70
  store i64 %t71, ptr %slot72
  %t73 = inttoptr i64 %t21 to ptr
  %t74 = getelementptr i64, ptr %t73, i64 5
  %t75 = load i64, ptr %t74
  store i64 %t75, ptr %slot76
  %t78 = load i64, ptr %slot64
  store i64 %t78, ptr %slot77
  %t79 = icmp ne i64 %t78, 0
  br i1 %t79, label %logic.81, label %right.80
right.80:
  %t82 = load i64, ptr %slot76
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = getelementptr i64, ptr %t83, i64 0
  %t85 = load i64, ptr %t84
  store i64 %t85, ptr %slot77
  br label %logic.81
logic.81:
  %t86 = load i64, ptr %slot77
  %t87 = icmp ne i64 %t86, 0
  br i1 %t87, label %then.88, label %else.89
then.88:
  %t91 = load i64, ptr %slot1
  %t92 = load i64, ptr %slot17
  %t93 = inttoptr i64 %t92 to ptr
  %t94 = getelementptr i64, ptr %t93, i64 1
  %t95 = load i64, ptr %t94
  %t96 = call i64 @"k.Prover.unsupported"(i64 %t91, i64 %t95)
  ret i64 %t96
else.89:
  br label %end.90
end.90:
  %t97 = load i64, ptr %slot1
  %t98 = load i64, ptr %slot72
  %t99 = load i64, ptr %slot3
  %t100 = call i64 @"k.Prover.expression"(i64 %t97, i64 %t98, i64 %t99)
  store i64 %t100, ptr %slot101
  %t102 = call i64 @kern_string_literal(ptr @.string.268, i64 5)
  %t103 = load i64, ptr %slot60
  %t104 = call i64 @kern_string_concat(i64 %t102, i64 %t103)
  %t105 = call i64 @kern_string_literal(ptr @.string.269, i64 4)
  %t106 = call i64 @kern_string_concat(i64 %t104, i64 %t105)
  %t107 = load i64, ptr %slot101
  %t108 = call i64 @kern_string_concat(i64 %t106, i64 %t107)
  %t109 = call i64 @kern_string_literal(ptr @.string.270, i64 2)
  %t110 = call i64 @kern_string_concat(i64 %t108, i64 %t109)
  %t111 = load i64, ptr %slot1
  %t112 = call i64 @kern_list_new()
  %t113 = load i64, ptr %slot2
  %t114 = call i64 @"k.followed_by"(i64 %t112, i64 %t113, i64 1)
  %t115 = load i64, ptr %slot3
  %t116 = call i64 @"k.Prover.body"(i64 %t111, i64 %t114, i64 %t115)
  %t117 = call i64 @kern_string_concat(i64 %t110, i64 %t116)
  %t118 = call i64 @kern_string_literal(ptr @.string.271, i64 1)
  %t119 = call i64 @kern_string_concat(i64 %t117, i64 %t118)
  ret i64 %t119
next.55:
  %t122 = icmp eq i64 %t25, 4
  br i1 %t122, label %case.120, label %next.121
case.120:
  %t123 = inttoptr i64 %t21 to ptr
  %t124 = getelementptr i64, ptr %t123, i64 1
  %t125 = load i64, ptr %t124
  store i64 %t125, ptr %slot126
  %t127 = inttoptr i64 %t21 to ptr
  %t128 = getelementptr i64, ptr %t127, i64 2
  %t129 = load i64, ptr %t128
  store i64 %t129, ptr %slot130
  %t131 = inttoptr i64 %t21 to ptr
  %t132 = getelementptr i64, ptr %t131, i64 3
  %t133 = load i64, ptr %t132
  store i64 %t133, ptr %slot134
  %t135 = load i64, ptr %slot1
  %t136 = load i64, ptr %slot126
  %t137 = load i64, ptr %slot3
  %t138 = call i64 @"k.Prover.expression"(i64 %t135, i64 %t136, i64 %t137)
  store i64 %t138, ptr %slot139
  %t140 = load i64, ptr %slot1
  %t141 = load i64, ptr %slot130
  %t142 = load i64, ptr %slot2
  %t143 = call i64 @"k.followed_by"(i64 %t141, i64 %t142, i64 1)
  %t144 = load i64, ptr %slot3
  %t145 = call i64 @"k.Prover.body"(i64 %t140, i64 %t143, i64 %t144)
  store i64 %t145, ptr %slot146
  %t147 = load i64, ptr %slot1
  %t148 = load i64, ptr %slot134
  %t149 = load i64, ptr %slot2
  %t150 = call i64 @"k.followed_by"(i64 %t148, i64 %t149, i64 1)
  %t151 = load i64, ptr %slot3
  %t152 = call i64 @"k.Prover.body"(i64 %t147, i64 %t150, i64 %t151)
  store i64 %t152, ptr %slot153
  %t154 = call i64 @kern_string_literal(ptr @.string.272, i64 4)
  %t155 = load i64, ptr %slot139
  %t156 = call i64 @kern_string_concat(i64 %t154, i64 %t155)
  %t157 = call i64 @kern_string_literal(ptr @.string.273, i64 6)
  %t158 = call i64 @kern_string_concat(i64 %t156, i64 %t157)
  %t159 = load i64, ptr %slot146
  %t160 = call i64 @kern_string_concat(i64 %t158, i64 %t159)
  %t161 = call i64 @kern_string_literal(ptr @.string.274, i64 6)
  %t162 = call i64 @kern_string_concat(i64 %t160, i64 %t161)
  %t163 = load i64, ptr %slot153
  %t164 = call i64 @kern_string_concat(i64 %t162, i64 %t163)
  %t165 = call i64 @kern_string_literal(ptr @.string.275, i64 1)
  %t166 = call i64 @kern_string_concat(i64 %t164, i64 %t165)
  ret i64 %t166
next.121:
  %t169 = icmp eq i64 %t25, 10
  br i1 %t169, label %case.167, label %next.168
case.167:
  %t170 = load i64, ptr %slot1
  %t171 = call i64 @kern_list_new()
  %t172 = load i64, ptr %slot2
  %t173 = call i64 @"k.followed_by"(i64 %t171, i64 %t172, i64 1)
  %t174 = load i64, ptr %slot3
  %t175 = call i64 @"k.Prover.body"(i64 %t170, i64 %t173, i64 %t174)
  ret i64 %t175
next.168:
  br i1 true, label %case.176, label %next.177
case.176:
  %t178 = load i64, ptr %slot1
  %t179 = load i64, ptr %slot17
  %t180 = inttoptr i64 %t179 to ptr
  %t181 = getelementptr i64, ptr %t180, i64 1
  %t182 = load i64, ptr %t181
  %t183 = call i64 @"k.Prover.unsupported"(i64 %t178, i64 %t182)
  ret i64 %t183
next.177:
  %t184 = call i64 @kern_string_literal(ptr @.string.276, i64 15)
  call void @kern_panic(i64 %t184)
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
  %t4 = call i64 @kern_string_literal(ptr @.string.277, i64 5)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_from_int(i64 %t5)
  %t7 = call i64 @kern_string_concat(i64 %t4, i64 %t6)
  %t8 = call i64 @kern_string_literal(ptr @.string.278, i64 54)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Prover.fail"(i64 %t3, i64 %t9)
  %t11 = call i64 @kern_string_literal(ptr @.string.279, i64 0)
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
  %t4 = call i64 @kern_string_literal(ptr @.string.280, i64 4)
  %t5 = load i64, ptr %slot2
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr i64, ptr %t6, i64 0
  %t8 = load i64, ptr %t7
  %t9 = call i64 @kern_string_concat(i64 %t4, i64 %t8)
  store i64 %t9, ptr %slot10
  %t12 = load i64, ptr %slot2
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr i64, ptr %t13, i64 1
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
  %t26 = call i64 @kern_string_literal(ptr @.string.281, i64 2)
  %t27 = call i64 @kern_string_concat(i64 %t25, i64 %t26)
  %t28 = load i64, ptr %slot24
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 0
  %t31 = load i64, ptr %t30
  %t32 = call i64 @kern_string_concat(i64 %t27, i64 %t31)
  %t33 = call i64 @kern_string_literal(ptr @.string.282, i64 3)
  %t34 = call i64 @kern_string_concat(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot1
  %t36 = load i64, ptr %slot24
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 1
  %t39 = load i64, ptr %t38
  %t40 = call i64 @"k.Prover.lean_type"(i64 %t35, i64 %t39)
  %t41 = call i64 @kern_string_concat(i64 %t34, i64 %t40)
  %t42 = call i64 @kern_string_literal(ptr @.string.283, i64 1)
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
  %t49 = getelementptr i64, ptr %t48, i64 2
  %t50 = load i64, ptr %t49
  %t51 = call i64 @"k.Prover.lean_type"(i64 %t46, i64 %t50)
  store i64 %t51, ptr %slot52
  %t53 = load i64, ptr %slot1
  %t54 = load i64, ptr %slot2
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 3
  %t57 = load i64, ptr %t56
  %t58 = load i64, ptr %slot3
  %t59 = call i64 @"k.Prover.body"(i64 %t53, i64 %t57, i64 %t58)
  store i64 %t59, ptr %slot60
  %t61 = load i64, ptr %slot3
  %t62 = load i64, ptr %slot2
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = getelementptr i64, ptr %t63, i64 0
  %t65 = load i64, ptr %t64
  %t66 = call i64 @"k.list_contains"(i64 %t61, i64 %t65)
  %t67 = icmp ne i64 %t66, 0
  br i1 %t67, label %then.68, label %else.69
then.68:
  %t71 = load i64, ptr %slot1
  %t72 = load i64, ptr %slot2
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr i64, ptr %t73, i64 0
  %t75 = load i64, ptr %t74
  %t76 = call i64 @kern_string_literal(ptr @.string.284, i64 61)
  %t77 = call i64 @kern_string_concat(i64 %t75, i64 %t76)
  %t78 = call i64 @"k.Prover.fail"(i64 %t71, i64 %t77)
  br label %end.70
else.69:
  br label %end.70
end.70:
  %t79 = load i64, ptr %slot10
  %t80 = call i64 @kern_string_literal(ptr @.string.285, i64 3)
  %t81 = call i64 @kern_string_concat(i64 %t79, i64 %t80)
  %t82 = load i64, ptr %slot52
  %t83 = call i64 @kern_string_concat(i64 %t81, i64 %t82)
  %t84 = call i64 @kern_string_literal(ptr @.string.286, i64 6)
  %t85 = call i64 @kern_string_concat(i64 %t83, i64 %t84)
  %t86 = load i64, ptr %slot60
  %t87 = call i64 @kern_string_concat(i64 %t85, i64 %t86)
  %t88 = call i64 @kern_string_literal(ptr @.string.287, i64 1)
  %t89 = call i64 @kern_string_concat(i64 %t87, i64 %t88)
  ret i64 %t89
}

define internal i64 @"k.Prover.proposition"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot8 = alloca i64
  %slot23 = alloca i64
  %slot27 = alloca i64
  %slot31 = alloca i64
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
  %t11 = getelementptr i64, ptr %t10, i64 0
  %t12 = load i64, ptr %t11
  %t14 = inttoptr i64 %t12 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 0
  %t16 = load i64, ptr %t15
  %t19 = icmp eq i64 %t16, 8
  br i1 %t19, label %case.17, label %next.18
case.17:
  %t20 = inttoptr i64 %t12 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 1
  %t22 = load i64, ptr %t21
  store i64 %t22, ptr %slot23
  %t24 = inttoptr i64 %t12 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 2
  %t26 = load i64, ptr %t25
  store i64 %t26, ptr %slot27
  %t28 = inttoptr i64 %t12 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 3
  %t30 = load i64, ptr %t29
  store i64 %t30, ptr %slot31
  %t32 = load i64, ptr %slot23
  %t33 = call i64 @kern_string_literal(ptr @.string.288, i64 1)
  %t34 = call i64 @kern_string_compare(i64 %t32, i64 %t33)
  %t35 = icmp eq i64 %t34, 0
  %t36 = zext i1 %t35 to i64
  %t37 = icmp ne i64 %t36, 0
  br i1 %t37, label %then.38, label %else.39
then.38:
  %t41 = load i64, ptr %slot8
  ret i64 %t41
else.39:
  br label %end.40
end.40:
  br label %matched.13
next.18:
  br i1 true, label %case.42, label %next.43
case.42:
  br label %matched.13
next.43:
  %t44 = call i64 @kern_string_literal(ptr @.string.289, i64 15)
  call void @kern_panic(i64 %t44)
  unreachable
matched.13:
  %t45 = call i64 @kern_string_literal(ptr @.string.290, i64 1)
  %t46 = load i64, ptr %slot8
  %t47 = call i64 @kern_string_concat(i64 %t45, i64 %t46)
  %t48 = call i64 @kern_string_literal(ptr @.string.291, i64 8)
  %t49 = call i64 @kern_string_concat(i64 %t47, i64 %t48)
  ret i64 %t49
}

define internal i64 @"k.translate_theorems"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot15 = alloca i64
  %slot27 = alloca i64
  %slot46 = alloca i64
  %slot48 = alloca i64
  %slot50 = alloca i64
  %slot52 = alloca i64
  %slot54 = alloca i64
  %slot55 = alloca i64
  %slot65 = alloca i64
  %slot77 = alloca i64
  %slot79 = alloca i64
  %slot81 = alloca i64
  %slot82 = alloca i64
  %slot94 = alloca i64
  %slot108 = alloca i64
  %slot134 = alloca i64
  %slot149 = alloca i64
  %slot163 = alloca i64
  %slot164 = alloca i64
  %slot177 = alloca i64
  %slot179 = alloca i64
  %slot186 = alloca i64
  %slot187 = alloca i64
  %slot197 = alloca i64
  %slot220 = alloca i64
  %slot256 = alloca i64
  %slot262 = alloca i64
  %slot264 = alloca i64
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
  %t19 = getelementptr i64, ptr %t18, i64 0
  %t20 = load i64, ptr %t19
  %t23 = icmp eq i64 %t20, 3
  br i1 %t23, label %case.21, label %next.22
case.21:
  %t24 = inttoptr i64 %t16 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 1
  %t26 = load i64, ptr %t25
  store i64 %t26, ptr %slot27
  %t28 = load i64, ptr %slot27
  %t29 = load i64, ptr %slot4
  %t30 = load i64, ptr %slot27
  %t31 = inttoptr i64 %t30 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 0
  %t33 = load i64, ptr %t32
  call void @kern_map_set(i64 %t29, i64 %t33, i64 %t28)
  br label %matched.17
next.22:
  br i1 true, label %case.34, label %next.35
case.34:
  br label %matched.17
next.35:
  %t36 = call i64 @kern_string_literal(ptr @.string.292, i64 15)
  call void @kern_panic(i64 %t36)
  unreachable
matched.17:
  br label %step.10
step.10:
  %t37 = load i64, ptr %slot5
  %t38 = add i64 %t37, 1
  store i64 %t38, ptr %slot5
  br label %for.8
done.11:
  %t39 = load i64, ptr %slot2
  %t40 = load i64, ptr %slot4
  %t41 = call i64 @kern_allocate(i64 16)
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr i64, ptr %t42, i64 0
  store i64 %t39, ptr %t43
  %t44 = inttoptr i64 %t41 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  store i64 %t40, ptr %t45
  store i64 %t41, ptr %slot46
  %t47 = call i64 @kern_list_new()
  store i64 %t47, ptr %slot48
  %t49 = call i64 @kern_map_new()
  store i64 %t49, ptr %slot50
  %t51 = call i64 @kern_list_new()
  store i64 %t51, ptr %slot52
  %t53 = call i64 @kern_list_new()
  store i64 %t53, ptr %slot54
  %t56 = load i64, ptr %slot1
  store i64 0, ptr %slot55
  %t57 = call i64 @kern_list_length(i64 %t56)
  br label %for.58
for.58:
  %t62 = load i64, ptr %slot55
  %t63 = icmp slt i64 %t62, %t57
  br i1 %t63, label %body.59, label %done.61
body.59:
  %t64 = call i64 @kern_list_get(i64 %t56, i64 %t62)
  store i64 %t64, ptr %slot65
  %t66 = load i64, ptr %slot65
  %t68 = inttoptr i64 %t66 to ptr
  %t69 = getelementptr i64, ptr %t68, i64 0
  %t70 = load i64, ptr %t69
  %t73 = icmp eq i64 %t70, 6
  br i1 %t73, label %case.71, label %next.72
case.71:
  %t74 = inttoptr i64 %t66 to ptr
  %t75 = getelementptr i64, ptr %t74, i64 1
  %t76 = load i64, ptr %t75
  store i64 %t76, ptr %slot77
  %t78 = call i64 @kern_list_new()
  store i64 %t78, ptr %slot79
  %t80 = call i64 @kern_string_literal(ptr @.string.293, i64 0)
  store i64 %t80, ptr %slot81
  %t83 = load i64, ptr %slot77
  %t84 = inttoptr i64 %t83 to ptr
  %t85 = getelementptr i64, ptr %t84, i64 1
  %t86 = load i64, ptr %t85
  %t87 = call i64 @kern_list_length(i64 %t86)
  store i64 0, ptr %slot82
  br label %for.88
for.88:
  %t92 = load i64, ptr %slot82
  %t93 = icmp slt i64 %t92, %t87
  br i1 %t93, label %body.89, label %done.91
body.89:
  store i64 %t92, ptr %slot94
  %t95 = load i64, ptr %slot46
  %t96 = load i64, ptr %slot77
  %t97 = inttoptr i64 %t96 to ptr
  %t98 = getelementptr i64, ptr %t97, i64 2
  %t99 = load i64, ptr %t98
  %t100 = load i64, ptr %slot94
  %t101 = call i64 @kern_list_get(i64 %t99, i64 %t100)
  %t102 = call i64 @kern_allocate(i64 16)
  %t103 = inttoptr i64 %t102 to ptr
  %t104 = getelementptr i64, ptr %t103, i64 0
  store i64 1, ptr %t104
  %t105 = inttoptr i64 %t102 to ptr
  %t106 = getelementptr i64, ptr %t105, i64 1
  store i64 %t101, ptr %t106
  %t107 = call i64 @"k.Prover.lean_type"(i64 %t95, i64 %t102)
  store i64 %t107, ptr %slot108
  %t109 = load i64, ptr %slot81
  %t110 = call i64 @kern_string_literal(ptr @.string.294, i64 2)
  %t111 = call i64 @kern_string_concat(i64 %t109, i64 %t110)
  %t112 = load i64, ptr %slot77
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr i64, ptr %t113, i64 1
  %t115 = load i64, ptr %t114
  %t116 = load i64, ptr %slot94
  %t117 = call i64 @kern_list_get(i64 %t115, i64 %t116)
  %t118 = call i64 @kern_string_concat(i64 %t111, i64 %t117)
  %t119 = call i64 @kern_string_literal(ptr @.string.295, i64 3)
  %t120 = call i64 @kern_string_concat(i64 %t118, i64 %t119)
  %t121 = load i64, ptr %slot108
  %t122 = call i64 @kern_string_concat(i64 %t120, i64 %t121)
  %t123 = call i64 @kern_string_literal(ptr @.string.296, i64 1)
  %t124 = call i64 @kern_string_concat(i64 %t122, i64 %t123)
  store i64 %t124, ptr %slot81
  br label %step.90
step.90:
  %t125 = load i64, ptr %slot82
  %t126 = add i64 %t125, 1
  store i64 %t126, ptr %slot82
  br label %for.88
done.91:
  %t127 = load i64, ptr %slot46
  %t128 = load i64, ptr %slot77
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = getelementptr i64, ptr %t129, i64 4
  %t131 = load i64, ptr %t130
  %t132 = load i64, ptr %slot79
  %t133 = call i64 @"k.Prover.proposition"(i64 %t127, i64 %t131, i64 %t132)
  store i64 %t133, ptr %slot134
  %t135 = load i64, ptr %slot77
  %t136 = inttoptr i64 %t135 to ptr
  %t137 = getelementptr i64, ptr %t136, i64 3
  %t138 = load i64, ptr %t137
  %t140 = inttoptr i64 %t138 to ptr
  %t141 = getelementptr i64, ptr %t140, i64 0
  %t142 = load i64, ptr %t141
  %t145 = icmp eq i64 %t142, 1
  br i1 %t145, label %case.143, label %next.144
case.143:
  %t146 = inttoptr i64 %t138 to ptr
  %t147 = getelementptr i64, ptr %t146, i64 1
  %t148 = load i64, ptr %t147
  store i64 %t148, ptr %slot149
  %t150 = load i64, ptr %slot46
  %t151 = load i64, ptr %slot149
  %t152 = load i64, ptr %slot79
  %t153 = call i64 @"k.Prover.proposition"(i64 %t150, i64 %t151, i64 %t152)
  %t154 = call i64 @kern_string_literal(ptr @.string.297, i64 5)
  %t155 = call i64 @kern_string_concat(i64 %t153, i64 %t154)
  %t156 = load i64, ptr %slot134
  %t157 = call i64 @kern_string_concat(i64 %t155, i64 %t156)
  store i64 %t157, ptr %slot134
  br label %matched.139
next.144:
  %t160 = icmp eq i64 %t142, 0
  br i1 %t160, label %case.158, label %next.159
case.158:
  br label %matched.139
next.159:
  %t161 = call i64 @kern_string_literal(ptr @.string.298, i64 15)
  call void @kern_panic(i64 %t161)
  unreachable
matched.139:
  %t162 = call i64 @kern_list_new()
  store i64 %t162, ptr %slot163
  store i64 0, ptr %slot164
  br label %while.165
while.165:
  %t168 = load i64, ptr %slot164
  %t169 = load i64, ptr %slot79
  %t170 = call i64 @kern_list_length(i64 %t169)
  %t171 = icmp slt i64 %t168, %t170
  %t172 = zext i1 %t171 to i64
  %t173 = icmp ne i64 %t172, 0
  br i1 %t173, label %body.166, label %done.167
body.166:
  %t174 = load i64, ptr %slot79
  %t175 = load i64, ptr %slot164
  %t176 = call i64 @kern_list_get(i64 %t174, i64 %t175)
  store i64 %t176, ptr %slot177
  %t178 = call i64 @kern_list_new()
  store i64 %t178, ptr %slot179
  %t180 = load i64, ptr %slot46
  %t181 = load i64, ptr %slot4
  %t182 = load i64, ptr %slot177
  %t183 = call i64 @kern_map_get(i64 %t181, i64 %t182)
  %t184 = load i64, ptr %slot179
  %t185 = call i64 @"k.Prover.definition"(i64 %t180, i64 %t183, i64 %t184)
  store i64 %t185, ptr %slot186
  %t188 = load i64, ptr %slot179
  store i64 0, ptr %slot187
  %t189 = call i64 @kern_list_length(i64 %t188)
  br label %for.190
for.190:
  %t194 = load i64, ptr %slot187
  %t195 = icmp slt i64 %t194, %t189
  br i1 %t195, label %body.191, label %done.193
body.191:
  %t196 = call i64 @kern_list_get(i64 %t188, i64 %t194)
  store i64 %t196, ptr %slot197
  %t198 = load i64, ptr %slot79
  %t199 = load i64, ptr %slot197
  %t200 = call i64 @"k.add_unique"(i64 %t198, i64 %t199)
  br label %step.192
step.192:
  %t201 = load i64, ptr %slot187
  %t202 = add i64 %t201, 1
  store i64 %t202, ptr %slot187
  br label %for.190
done.193:
  %t203 = load i64, ptr %slot50
  %t204 = load i64, ptr %slot177
  %t205 = call i64 @kern_map_contains(i64 %t203, i64 %t204)
  %t206 = xor i64 %t205, 1
  %t207 = icmp ne i64 %t206, 0
  br i1 %t207, label %then.208, label %else.209
then.208:
  %t211 = load i64, ptr %slot163
  %t212 = load i64, ptr %slot186
  call void @kern_list_append(i64 %t211, i64 %t212)
  %t213 = load i64, ptr %slot50
  %t214 = load i64, ptr %slot177
  call void @kern_map_set(i64 %t213, i64 %t214, i64 1)
  br label %end.210
else.209:
  br label %end.210
end.210:
  %t215 = load i64, ptr %slot164
  %t216 = add i64 %t215, 1
  store i64 %t216, ptr %slot164
  br label %while.165
done.167:
  %t217 = load i64, ptr %slot163
  %t218 = call i64 @kern_list_length(i64 %t217)
  %t219 = sub i64 %t218, 1
  store i64 %t219, ptr %slot220
  br label %while.221
while.221:
  %t224 = load i64, ptr %slot220
  %t225 = icmp sge i64 %t224, 0
  %t226 = zext i1 %t225 to i64
  %t227 = icmp ne i64 %t226, 0
  br i1 %t227, label %body.222, label %done.223
body.222:
  %t228 = load i64, ptr %slot48
  %t229 = load i64, ptr %slot163
  %t230 = load i64, ptr %slot220
  %t231 = call i64 @kern_list_get(i64 %t229, i64 %t230)
  call void @kern_list_append(i64 %t228, i64 %t231)
  %t232 = load i64, ptr %slot220
  %t233 = sub i64 %t232, 1
  store i64 %t233, ptr %slot220
  br label %while.221
done.223:
  %t234 = load i64, ptr %slot77
  %t235 = inttoptr i64 %t234 to ptr
  %t236 = getelementptr i64, ptr %t235, i64 5
  %t237 = load i64, ptr %t236
  %t238 = xor i64 %t237, 1
  %t239 = icmp ne i64 %t238, 0
  br i1 %t239, label %then.240, label %else.241
then.240:
  %t243 = load i64, ptr %slot46
  %t244 = call i64 @kern_string_literal(ptr @.string.299, i64 8)
  %t245 = load i64, ptr %slot77
  %t246 = inttoptr i64 %t245 to ptr
  %t247 = getelementptr i64, ptr %t246, i64 0
  %t248 = load i64, ptr %t247
  %t249 = call i64 @kern_string_concat(i64 %t244, i64 %t248)
  %t250 = call i64 @kern_string_literal(ptr @.string.300, i64 39)
  %t251 = call i64 @kern_string_concat(i64 %t249, i64 %t250)
  %t252 = call i64 @"k.Prover.fail"(i64 %t243, i64 %t251)
  br label %end.242
else.241:
  br label %end.242
end.242:
  %t253 = load i64, ptr %slot79
  %t254 = call i64 @kern_string_literal(ptr @.string.301, i64 2)
  %t255 = call i64 @kern_string_join(i64 %t253, i64 %t254)
  store i64 %t255, ptr %slot256
  %t257 = call i64 @kern_string_literal(ptr @.string.302, i64 20)
  %t258 = load i64, ptr %slot256
  %t259 = call i64 @kern_string_concat(i64 %t257, i64 %t258)
  %t260 = call i64 @kern_string_literal(ptr @.string.303, i64 153)
  %t261 = call i64 @kern_string_concat(i64 %t259, i64 %t260)
  store i64 %t261, ptr %slot262
  %t263 = load i64, ptr %slot134
  store i64 %t263, ptr %slot264
  %t265 = load i64, ptr %slot81
  %t266 = call i64 @kern_string_literal(ptr @.string.304, i64 0)
  %t267 = call i64 @kern_string_compare(i64 %t265, i64 %t266)
  %t268 = icmp ne i64 %t267, 0
  %t269 = zext i1 %t268 to i64
  %t270 = icmp ne i64 %t269, 0
  br i1 %t270, label %then.271, label %else.272
then.271:
  %t274 = call i64 @kern_string_literal(ptr @.string.305, i64 3)
  %t275 = load i64, ptr %slot81
  %t276 = call i64 @kern_string_concat(i64 %t274, i64 %t275)
  %t277 = call i64 @kern_string_literal(ptr @.string.306, i64 2)
  %t278 = call i64 @kern_string_concat(i64 %t276, i64 %t277)
  %t279 = load i64, ptr %slot134
  %t280 = call i64 @kern_string_concat(i64 %t278, i64 %t279)
  store i64 %t280, ptr %slot264
  br label %end.273
else.272:
  br label %end.273
end.273:
  %t281 = load i64, ptr %slot52
  %t282 = call i64 @kern_string_literal(ptr @.string.307, i64 8)
  %t283 = load i64, ptr %slot77
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = getelementptr i64, ptr %t284, i64 0
  %t286 = load i64, ptr %t285
  %t287 = call i64 @kern_string_concat(i64 %t282, i64 %t286)
  %t288 = call i64 @kern_string_literal(ptr @.string.308, i64 3)
  %t289 = call i64 @kern_string_concat(i64 %t287, i64 %t288)
  %t290 = load i64, ptr %slot264
  %t291 = call i64 @kern_string_concat(i64 %t289, i64 %t290)
  %t292 = call i64 @kern_string_literal(ptr @.string.309, i64 9)
  %t293 = call i64 @kern_string_concat(i64 %t291, i64 %t292)
  %t294 = load i64, ptr %slot262
  %t295 = call i64 @kern_string_concat(i64 %t293, i64 %t294)
  %t296 = call i64 @kern_string_literal(ptr @.string.310, i64 1)
  %t297 = call i64 @kern_string_concat(i64 %t295, i64 %t296)
  call void @kern_list_append(i64 %t281, i64 %t297)
  %t298 = load i64, ptr %slot54
  %t299 = load i64, ptr %slot77
  %t300 = inttoptr i64 %t299 to ptr
  %t301 = getelementptr i64, ptr %t300, i64 0
  %t302 = load i64, ptr %t301
  call void @kern_list_append(i64 %t298, i64 %t302)
  br label %matched.67
next.72:
  br i1 true, label %case.303, label %next.304
case.303:
  br label %matched.67
next.304:
  %t305 = call i64 @kern_string_literal(ptr @.string.311, i64 15)
  call void @kern_panic(i64 %t305)
  unreachable
matched.67:
  br label %step.60
step.60:
  %t306 = load i64, ptr %slot55
  %t307 = add i64 %t306, 1
  store i64 %t307, ptr %slot55
  br label %for.58
done.61:
  %t308 = load i64, ptr %slot48
  %t309 = call i64 @kern_string_literal(ptr @.string.312, i64 1)
  %t310 = call i64 @kern_string_join(i64 %t308, i64 %t309)
  %t311 = call i64 @kern_string_literal(ptr @.string.313, i64 1)
  %t312 = call i64 @kern_string_concat(i64 %t310, i64 %t311)
  %t313 = load i64, ptr %slot52
  %t314 = call i64 @kern_string_literal(ptr @.string.314, i64 1)
  %t315 = call i64 @kern_string_join(i64 %t313, i64 %t314)
  %t316 = call i64 @kern_string_concat(i64 %t312, i64 %t315)
  %t317 = load i64, ptr %slot54
  %t318 = call i64 @kern_allocate(i64 16)
  %t319 = inttoptr i64 %t318 to ptr
  %t320 = getelementptr i64, ptr %t319, i64 0
  store i64 %t316, ptr %t320
  %t321 = inttoptr i64 %t318 to ptr
  %t322 = getelementptr i64, ptr %t321, i64 1
  store i64 %t317, ptr %t322
  ret i64 %t318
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
  %slot98 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @"k.translate_theorems"(i64 %t3, i64 %t4)
  store i64 %t5, ptr %slot6
  %t7 = load i64, ptr %slot6
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 1
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_list_length(i64 %t10)
  %t12 = icmp eq i64 %t11, 0
  %t13 = zext i1 %t12 to i64
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %then.15, label %else.16
then.15:
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @kern_string_literal(ptr @.string.315, i64 13)
  %t20 = call i64 @kern_string_concat(i64 %t18, i64 %t19)
  call void @kern_print(i64 %t20)
  ret i64 0
else.16:
  br label %end.17
end.17:
  %t21 = call i64 @kern_string_literal(ptr @.string.316, i64 20)
  store i64 %t21, ptr %slot22
  %t23 = call i64 @kern_string_literal(ptr @.string.317, i64 19)
  store i64 %t23, ptr %slot24
  %t25 = load i64, ptr %slot22
  %t26 = load i64, ptr %slot6
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr i64, ptr %t27, i64 0
  %t29 = load i64, ptr %t28
  %t30 = call i64 @kern_write_file(i64 %t25, i64 %t29)
  %t31 = xor i64 %t30, 1
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %then.33, label %else.34
then.33:
  %t36 = load i64, ptr %slot22
  %t37 = call i64 @kern_string_literal(ptr @.string.318, i64 23)
  %t38 = call i64 @kern_string_concat(i64 %t36, i64 %t37)
  call void @kern_print_error(i64 %t38)
  ret i64 1
else.34:
  br label %end.35
end.35:
  %t39 = call i64 @kern_string_literal(ptr @.string.319, i64 6)
  %t40 = load i64, ptr @"constant.lean_toolchain"
  %t41 = call i64 @kern_string_concat(i64 %t39, i64 %t40)
  %t42 = call i64 @kern_string_literal(ptr @.string.320, i64 1)
  %t43 = call i64 @kern_string_concat(i64 %t41, i64 %t42)
  %t44 = load i64, ptr %slot22
  %t45 = call i64 @kern_string_concat(i64 %t43, i64 %t44)
  %t46 = call i64 @kern_string_literal(ptr @.string.321, i64 3)
  %t47 = call i64 @kern_string_concat(i64 %t45, i64 %t46)
  %t48 = load i64, ptr %slot24
  %t49 = call i64 @kern_string_concat(i64 %t47, i64 %t48)
  %t50 = call i64 @kern_string_literal(ptr @.string.322, i64 5)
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
  %t64 = getelementptr i64, ptr %t63, i64 1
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
  %t75 = call i64 @kern_string_literal(ptr @.string.323, i64 7)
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
  %t86 = getelementptr i64, ptr %t85, i64 0
  store i64 %t83, ptr %t86
  %t87 = inttoptr i64 %t84 to ptr
  %t88 = getelementptr i64, ptr %t87, i64 1
  store i64 %t81, ptr %t88
  %t89 = inttoptr i64 %t84 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 0
  %t91 = load i64, ptr %t90
  %t92 = icmp ne i64 %t91, 0
  br i1 %t92, label %present.94, label %missing.93
missing.93:
  ret i64 1
present.94:
  %t95 = inttoptr i64 %t84 to ptr
  %t96 = getelementptr i64, ptr %t95, i64 1
  %t97 = load i64, ptr %t96
  store i64 %t97, ptr %slot98
  %t99 = load i64, ptr %slot1
  %t100 = call i64 @kern_string_literal(ptr @.string.324, i64 25)
  %t101 = call i64 @kern_string_concat(i64 %t99, i64 %t100)
  %t102 = load i64, ptr %slot98
  %t103 = call i64 @kern_string_concat(i64 %t101, i64 %t102)
  %t104 = call i64 @kern_string_literal(ptr @.string.325, i64 24)
  %t105 = call i64 @kern_string_concat(i64 %t103, i64 %t104)
  %t106 = load i64, ptr %slot6
  %t107 = inttoptr i64 %t106 to ptr
  %t108 = getelementptr i64, ptr %t107, i64 0
  %t109 = load i64, ptr %t108
  %t110 = call i64 @kern_string_concat(i64 %t105, i64 %t109)
  call void @kern_print_error(i64 %t110)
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
  %t3 = call i64 @kern_string_literal(ptr @.string.326, i64 5)
  %t4 = call i64 @"k.starts_with"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = call i64 @kern_string_literal(ptr @.string.327, i64 5)
  ret i64 %t9
else.7:
  br label %end.8
end.8:
  %t10 = load i64, ptr %slot1
  %t11 = call i64 @kern_string_literal(ptr @.string.328, i64 4)
  %t12 = call i64 @"k.starts_with"(i64 %t10, i64 %t11)
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %then.14, label %else.15
then.14:
  %t17 = call i64 @kern_string_literal(ptr @.string.329, i64 4)
  ret i64 %t17
else.15:
  br label %end.16
end.16:
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @kern_string_literal(ptr @.string.330, i64 9)
  %t20 = call i64 @"k.starts_with"(i64 %t18, i64 %t19)
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = call i64 @kern_string_literal(ptr @.string.331, i64 9)
  ret i64 %t25
else.23:
  br label %end.24
end.24:
  %t26 = call i64 @kern_string_literal(ptr @.string.332, i64 0)
  ret i64 %t26
}

define internal i64 @"k.unify_types"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot35 = alloca i64
  %slot36 = alloca i64
  %slot72 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.333, i64 1)
  %t5 = call i64 @kern_string_compare(i64 %t3, i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot2
  %t13 = call i64 @kern_allocate(i64 16)
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 0
  store i64 1, ptr %t15
  %t16 = inttoptr i64 %t13 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 1
  store i64 %t12, ptr %t17
  ret i64 %t13
else.10:
  br label %end.11
end.11:
  %t18 = load i64, ptr %slot2
  %t19 = call i64 @kern_string_literal(ptr @.string.334, i64 1)
  %t20 = call i64 @kern_string_compare(i64 %t18, i64 %t19)
  %t21 = icmp eq i64 %t20, 0
  %t22 = zext i1 %t21 to i64
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %then.24, label %else.25
then.24:
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @kern_allocate(i64 16)
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 0
  store i64 1, ptr %t30
  %t31 = inttoptr i64 %t28 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 1
  store i64 %t27, ptr %t32
  ret i64 %t28
else.25:
  br label %end.26
end.26:
  %t33 = load i64, ptr %slot1
  %t34 = call i64 @"k.wrapped"(i64 %t33)
  store i64 %t34, ptr %slot35
  %t37 = load i64, ptr %slot35
  %t38 = call i64 @kern_string_literal(ptr @.string.335, i64 0)
  %t39 = call i64 @kern_string_compare(i64 %t37, i64 %t38)
  %t40 = icmp ne i64 %t39, 0
  %t41 = zext i1 %t40 to i64
  store i64 %t41, ptr %slot36
  %t42 = icmp ne i64 %t41, 0
  br i1 %t42, label %right.43, label %logic.44
right.43:
  %t45 = load i64, ptr %slot2
  %t46 = load i64, ptr %slot35
  %t47 = call i64 @"k.starts_with"(i64 %t45, i64 %t46)
  store i64 %t47, ptr %slot36
  br label %logic.44
logic.44:
  %t48 = load i64, ptr %slot36
  %t49 = icmp ne i64 %t48, 0
  br i1 %t49, label %then.50, label %else.51
then.50:
  %t53 = load i64, ptr %slot1
  %t54 = load i64, ptr %slot35
  %t55 = call i64 @"k.inner_type"(i64 %t53, i64 %t54)
  %t56 = load i64, ptr %slot2
  %t57 = load i64, ptr %slot35
  %t58 = call i64 @"k.inner_type"(i64 %t56, i64 %t57)
  %t59 = call i64 @"k.unify_types"(i64 %t55, i64 %t58)
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr i64, ptr %t60, i64 0
  %t62 = load i64, ptr %t61
  %t63 = icmp ne i64 %t62, 0
  br i1 %t63, label %present.65, label %missing.64
missing.64:
  %t66 = call i64 @kern_allocate(i64 8)
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr i64, ptr %t67, i64 0
  store i64 0, ptr %t68
  ret i64 %t66
present.65:
  %t69 = inttoptr i64 %t59 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 1
  %t71 = load i64, ptr %t70
  store i64 %t71, ptr %slot72
  %t73 = load i64, ptr %slot35
  %t74 = load i64, ptr %slot72
  %t75 = call i64 @kern_string_concat(i64 %t73, i64 %t74)
  %t76 = call i64 @kern_string_literal(ptr @.string.336, i64 1)
  %t77 = call i64 @kern_string_concat(i64 %t75, i64 %t76)
  %t78 = call i64 @kern_allocate(i64 16)
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr i64, ptr %t79, i64 0
  store i64 1, ptr %t80
  %t81 = inttoptr i64 %t78 to ptr
  %t82 = getelementptr i64, ptr %t81, i64 1
  store i64 %t77, ptr %t82
  ret i64 %t78
else.51:
  br label %end.52
end.52:
  %t83 = load i64, ptr %slot1
  %t84 = load i64, ptr %slot2
  %t85 = call i64 @kern_string_compare(i64 %t83, i64 %t84)
  %t86 = icmp eq i64 %t85, 0
  %t87 = zext i1 %t86 to i64
  %t88 = icmp ne i64 %t87, 0
  br i1 %t88, label %then.89, label %else.90
then.89:
  %t92 = load i64, ptr %slot1
  %t93 = call i64 @kern_allocate(i64 16)
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 0
  store i64 1, ptr %t95
  %t96 = inttoptr i64 %t93 to ptr
  %t97 = getelementptr i64, ptr %t96, i64 1
  store i64 %t92, ptr %t97
  ret i64 %t93
else.90:
  br label %end.91
end.91:
  %t98 = call i64 @kern_allocate(i64 8)
  %t99 = inttoptr i64 %t98 to ptr
  %t100 = getelementptr i64, ptr %t99, i64 0
  store i64 0, ptr %t100
  ret i64 %t98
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
  %t15 = getelementptr i64, ptr %t14, i64 0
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
  %t27 = getelementptr i64, ptr %t26, i64 2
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
  %t2 = call i64 @kern_string_literal(ptr @.string.337, i64 16)
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot1
  %t5 = add i64 %t4, 1
  %t6 = call i64 @kern_string_slice(i64 %t2, i64 %t3, i64 %t5)
  ret i64 %t6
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
  %t61 = call i64 @kern_string_literal(ptr @.string.338, i64 1)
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
  %t73 = call i64 @kern_string_literal(ptr @.string.339, i64 0)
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
  %t5 = getelementptr i64, ptr %t4, i64 0
  %t6 = load i64, ptr %t5
  %t7 = call i64 @kern_string_literal(ptr @.string.340, i64 1)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 16
  %t12 = load i64, ptr %t11
  %t13 = call i64 @kern_string_from_int(i64 %t12)
  %t14 = call i64 @kern_string_concat(i64 %t8, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.341, i64 2)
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
  %t5 = getelementptr i64, ptr %t4, i64 8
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
  %t5 = getelementptr i64, ptr %t4, i64 0
  %t6 = load i64, ptr %t5
  store i64 %t6, ptr %slot7
  %t12 = load i64, ptr %slot7
  %t13 = call i64 @kern_string_literal(ptr @.string.342, i64 3)
  %t14 = call i64 @kern_string_compare(i64 %t12, i64 %t13)
  %t15 = icmp eq i64 %t14, 0
  %t16 = zext i1 %t15 to i64
  store i64 %t16, ptr %slot11
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %logic.19, label %right.18
right.18:
  %t20 = load i64, ptr %slot7
  %t21 = call i64 @kern_string_literal(ptr @.string.343, i64 5)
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
  %t30 = call i64 @kern_string_literal(ptr @.string.344, i64 4)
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
  %t39 = call i64 @kern_string_literal(ptr @.string.345, i64 6)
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
  %t48 = call i64 @kern_string_literal(ptr @.string.346, i64 4)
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
  %t61 = call i64 @kern_string_literal(ptr @.string.347, i64 4)
  %t62 = call i64 @kern_string_compare(i64 %t60, i64 %t61)
  %t63 = icmp eq i64 %t62, 0
  %t64 = zext i1 %t63 to i64
  store i64 %t64, ptr %slot59
  %t65 = icmp ne i64 %t64, 0
  br i1 %t65, label %logic.67, label %right.66
right.66:
  %t68 = load i64, ptr %slot7
  %t69 = call i64 @kern_string_literal(ptr @.string.348, i64 3)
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
  %t78 = call i64 @kern_string_literal(ptr @.string.349, i64 8)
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
  %t89 = getelementptr i64, ptr %t88, i64 1
  %t90 = load i64, ptr %t89
  %t91 = call i64 @kern_list_length(i64 %t90)
  %t92 = icmp ne i64 %t91, 1
  %t93 = zext i1 %t92 to i64
  %t94 = icmp ne i64 %t93, 0
  br i1 %t94, label %then.95, label %else.96
then.95:
  %t98 = load i64, ptr %slot1
  %t99 = load i64, ptr %slot7
  %t100 = call i64 @kern_string_literal(ptr @.string.350, i64 24)
  %t101 = call i64 @kern_string_concat(i64 %t99, i64 %t100)
  %t102 = call i64 @"k.Generator.fail"(i64 %t98, i64 %t101)
  br label %end.97
else.96:
  br label %end.97
end.97:
  %t103 = load i64, ptr %slot7
  %t104 = call i64 @kern_string_literal(ptr @.string.351, i64 1)
  %t105 = call i64 @kern_string_concat(i64 %t103, i64 %t104)
  %t106 = load i64, ptr %slot1
  %t107 = load i64, ptr %slot2
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = getelementptr i64, ptr %t108, i64 1
  %t110 = load i64, ptr %t109
  %t111 = call i64 @kern_list_get(i64 %t110, i64 0)
  %t112 = call i64 @"k.Generator.resolve"(i64 %t106, i64 %t111)
  %t113 = call i64 @kern_string_concat(i64 %t105, i64 %t112)
  %t114 = call i64 @kern_string_literal(ptr @.string.352, i64 1)
  %t115 = call i64 @kern_string_concat(i64 %t113, i64 %t114)
  ret i64 %t115
else.85:
  br label %end.86
end.86:
  %t117 = load i64, ptr %slot1
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = getelementptr i64, ptr %t118, i64 1
  %t120 = load i64, ptr %t119
  %t121 = load i64, ptr %slot7
  %t122 = call i64 @kern_map_contains(i64 %t120, i64 %t121)
  store i64 %t122, ptr %slot116
  %t123 = icmp ne i64 %t122, 0
  br i1 %t123, label %logic.125, label %right.124
right.124:
  %t126 = load i64, ptr %slot1
  %t127 = inttoptr i64 %t126 to ptr
  %t128 = getelementptr i64, ptr %t127, i64 2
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
  %t139 = call i64 @kern_string_literal(ptr @.string.353, i64 13)
  %t140 = load i64, ptr %slot7
  %t141 = call i64 @kern_string_concat(i64 %t139, i64 %t140)
  %t142 = call i64 @"k.Generator.fail"(i64 %t138, i64 %t141)
  %t143 = call i64 @kern_string_literal(ptr @.string.354, i64 0)
  ret i64 %t143
}

define internal i64 @"k.Generator.resolve_optional"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot15 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t6 = inttoptr i64 %t4 to ptr
  %t7 = getelementptr i64, ptr %t6, i64 0
  %t8 = load i64, ptr %t7
  %t11 = icmp eq i64 %t8, 1
  br i1 %t11, label %case.9, label %next.10
case.9:
  %t12 = inttoptr i64 %t4 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 1
  %t14 = load i64, ptr %t13
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot1
  %t17 = load i64, ptr %slot15
  %t18 = call i64 @"k.Generator.resolve"(i64 %t16, i64 %t17)
  ret i64 %t18
next.10:
  %t21 = icmp eq i64 %t8, 0
  br i1 %t21, label %case.19, label %next.20
case.19:
  %t22 = load i64, ptr %slot3
  ret i64 %t22
next.20:
  %t23 = call i64 @kern_string_literal(ptr @.string.355, i64 15)
  call void @kern_panic(i64 %t23)
  unreachable
matched.5:
  unreachable
}

define internal i64 @"k.Generator.check"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot20 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = load i64, ptr %slot3
  %t6 = call i64 @"k.unify_types"(i64 %t4, i64 %t5)
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 0
  %t9 = load i64, ptr %t8
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %present.12, label %missing.11
missing.11:
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot2
  %t15 = load i64, ptr %slot3
  %t16 = call i64 @"k.Generator.mismatch"(i64 %t13, i64 %t14, i64 %t15)
  ret i64 %t16
present.12:
  %t17 = inttoptr i64 %t6 to ptr
  %t18 = getelementptr i64, ptr %t17, i64 1
  %t19 = load i64, ptr %t18
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot20
  ret i64 %t21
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
  %t5 = call i64 @kern_string_literal(ptr @.string.356, i64 9)
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = call i64 @kern_string_literal(ptr @.string.357, i64 8)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = load i64, ptr %slot3
  %t11 = call i64 @kern_string_concat(i64 %t9, i64 %t10)
  %t12 = call i64 @"k.Generator.fail"(i64 %t4, i64 %t11)
  %t13 = call i64 @kern_string_literal(ptr @.string.358, i64 0)
  ret i64 %t13
}

define internal i64 @"k.Generator.generate"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot13 = alloca i64
  %slot25 = alloca i64
  %slot29 = alloca i64
  %slot33 = alloca i64
  %slot37 = alloca i64
  %slot56 = alloca i64
  %slot60 = alloca i64
  %slot64 = alloca i64
  %slot76 = alloca i64
  %slot86 = alloca i64
  %slot98 = alloca i64
  %slot102 = alloca i64
  %slot106 = alloca i64
  %slot110 = alloca i64
  %slot124 = alloca i64
  %slot125 = alloca i64
  %slot135 = alloca i64
  %slot163 = alloca i64
  %slot173 = alloca i64
  %slot202 = alloca i64
  %slot206 = alloca i64
  %slot210 = alloca i64
  %slot224 = alloca i64
  %slot225 = alloca i64
  %slot235 = alloca i64
  %slot237 = alloca i64
  %slot238 = alloca i64
  %slot251 = alloca i64
  %slot294 = alloca i64
  %slot325 = alloca i64
  %slot358 = alloca i64
  %slot368 = alloca i64
  %slot380 = alloca i64
  %slot384 = alloca i64
  %slot388 = alloca i64
  %slot392 = alloca i64
  %slot403 = alloca i64
  %slot408 = alloca i64
  %slot420 = alloca i64
  %slot439 = alloca i64
  %slot502 = alloca i64
  %slot512 = alloca i64
  %slot524 = alloca i64
  %slot544 = alloca i64
  %slot548 = alloca i64
  %slot552 = alloca i64
  %slot556 = alloca i64
  %slot557 = alloca i64
  %slot567 = alloca i64
  %slot611 = alloca i64
  %slot612 = alloca i64
  %slot622 = alloca i64
  %slot624 = alloca i64
  %slot656 = alloca i64
  %slot669 = alloca i64
  %slot676 = alloca i64
  %slot686 = alloca i64
  %slot687 = alloca i64
  %slot700 = alloca i64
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
  %t17 = getelementptr i64, ptr %t16, i64 0
  %t18 = load i64, ptr %t17
  %t21 = icmp eq i64 %t18, 1
  br i1 %t21, label %case.19, label %next.20
case.19:
  %t22 = inttoptr i64 %t14 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 1
  %t24 = load i64, ptr %t23
  store i64 %t24, ptr %slot25
  %t26 = inttoptr i64 %t14 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 2
  %t28 = load i64, ptr %t27
  store i64 %t28, ptr %slot29
  %t30 = inttoptr i64 %t14 to ptr
  %t31 = getelementptr i64, ptr %t30, i64 3
  %t32 = load i64, ptr %t31
  store i64 %t32, ptr %slot33
  %t34 = inttoptr i64 %t14 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 4
  %t36 = load i64, ptr %t35
  store i64 %t36, ptr %slot37
  %t38 = call i64 @kern_list_new()
  %t39 = call i64 @kern_map_new()
  %t40 = call i64 @kern_allocate(i64 16)
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr i64, ptr %t41, i64 0
  store i64 %t38, ptr %t42
  %t43 = inttoptr i64 %t40 to ptr
  %t44 = getelementptr i64, ptr %t43, i64 1
  store i64 %t39, ptr %t44
  %t45 = load i64, ptr %slot1
  %t46 = inttoptr i64 %t45 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 1
  %t48 = load i64, ptr %t47
  %t49 = load i64, ptr %slot25
  call void @kern_map_set(i64 %t48, i64 %t49, i64 %t40)
  br label %matched.15
next.20:
  %t52 = icmp eq i64 %t18, 2
  br i1 %t52, label %case.50, label %next.51
case.50:
  %t53 = inttoptr i64 %t14 to ptr
  %t54 = getelementptr i64, ptr %t53, i64 1
  %t55 = load i64, ptr %t54
  store i64 %t55, ptr %slot56
  %t57 = inttoptr i64 %t14 to ptr
  %t58 = getelementptr i64, ptr %t57, i64 2
  %t59 = load i64, ptr %t58
  store i64 %t59, ptr %slot60
  %t61 = inttoptr i64 %t14 to ptr
  %t62 = getelementptr i64, ptr %t61, i64 3
  %t63 = load i64, ptr %t62
  store i64 %t63, ptr %slot64
  %t65 = call i64 @kern_list_new()
  %t66 = load i64, ptr %slot1
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr i64, ptr %t67, i64 2
  %t69 = load i64, ptr %t68
  %t70 = load i64, ptr %slot56
  call void @kern_map_set(i64 %t69, i64 %t70, i64 %t65)
  br label %matched.15
next.51:
  br i1 true, label %case.71, label %next.72
case.71:
  br label %matched.15
next.72:
  %t73 = call i64 @kern_string_literal(ptr @.string.359, i64 15)
  call void @kern_panic(i64 %t73)
  unreachable
matched.15:
  br label %step.8
step.8:
  %t74 = load i64, ptr %slot3
  %t75 = add i64 %t74, 1
  store i64 %t75, ptr %slot3
  br label %for.6
done.9:
  %t77 = load i64, ptr %slot2
  store i64 0, ptr %slot76
  %t78 = call i64 @kern_list_length(i64 %t77)
  br label %for.79
for.79:
  %t83 = load i64, ptr %slot76
  %t84 = icmp slt i64 %t83, %t78
  br i1 %t84, label %body.80, label %done.82
body.80:
  %t85 = call i64 @kern_list_get(i64 %t77, i64 %t83)
  store i64 %t85, ptr %slot86
  %t87 = load i64, ptr %slot86
  %t89 = inttoptr i64 %t87 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 0
  %t91 = load i64, ptr %t90
  %t94 = icmp eq i64 %t91, 1
  br i1 %t94, label %case.92, label %next.93
case.92:
  %t95 = inttoptr i64 %t87 to ptr
  %t96 = getelementptr i64, ptr %t95, i64 1
  %t97 = load i64, ptr %t96
  store i64 %t97, ptr %slot98
  %t99 = inttoptr i64 %t87 to ptr
  %t100 = getelementptr i64, ptr %t99, i64 2
  %t101 = load i64, ptr %t100
  store i64 %t101, ptr %slot102
  %t103 = inttoptr i64 %t87 to ptr
  %t104 = getelementptr i64, ptr %t103, i64 3
  %t105 = load i64, ptr %t104
  store i64 %t105, ptr %slot106
  %t107 = inttoptr i64 %t87 to ptr
  %t108 = getelementptr i64, ptr %t107, i64 4
  %t109 = load i64, ptr %t108
  store i64 %t109, ptr %slot110
  %t111 = load i64, ptr %slot110
  %t112 = load i64, ptr %slot1
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr i64, ptr %t113, i64 16
  %t115 = load i64, ptr %t114
  %t116 = inttoptr i64 %t112 to ptr
  %t117 = getelementptr i64, ptr %t116, i64 16
  store i64 %t111, ptr %t117
  %t118 = load i64, ptr %slot1
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = getelementptr i64, ptr %t119, i64 1
  %t121 = load i64, ptr %t120
  %t122 = load i64, ptr %slot98
  %t123 = call i64 @kern_map_get(i64 %t121, i64 %t122)
  store i64 %t123, ptr %slot124
  %t126 = load i64, ptr %slot102
  store i64 0, ptr %slot125
  %t127 = call i64 @kern_list_length(i64 %t126)
  br label %for.128
for.128:
  %t132 = load i64, ptr %slot125
  %t133 = icmp slt i64 %t132, %t127
  br i1 %t133, label %body.129, label %done.131
body.129:
  %t134 = call i64 @kern_list_get(i64 %t126, i64 %t132)
  store i64 %t134, ptr %slot135
  %t136 = load i64, ptr %slot124
  %t137 = inttoptr i64 %t136 to ptr
  %t138 = getelementptr i64, ptr %t137, i64 0
  %t139 = load i64, ptr %t138
  %t140 = load i64, ptr %slot135
  %t141 = inttoptr i64 %t140 to ptr
  %t142 = getelementptr i64, ptr %t141, i64 0
  %t143 = load i64, ptr %t142
  %t144 = load i64, ptr %slot1
  %t145 = load i64, ptr %slot135
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr i64, ptr %t146, i64 1
  %t148 = load i64, ptr %t147
  %t149 = call i64 @"k.Generator.resolve"(i64 %t144, i64 %t148)
  %t150 = load i64, ptr %slot135
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr i64, ptr %t151, i64 2
  %t153 = load i64, ptr %t152
  %t154 = call i64 @kern_allocate(i64 24)
  %t155 = inttoptr i64 %t154 to ptr
  %t156 = getelementptr i64, ptr %t155, i64 0
  store i64 %t143, ptr %t156
  %t157 = inttoptr i64 %t154 to ptr
  %t158 = getelementptr i64, ptr %t157, i64 1
  store i64 %t149, ptr %t158
  %t159 = inttoptr i64 %t154 to ptr
  %t160 = getelementptr i64, ptr %t159, i64 2
  store i64 %t153, ptr %t160
  call void @kern_list_append(i64 %t139, i64 %t154)
  br label %step.130
step.130:
  %t161 = load i64, ptr %slot125
  %t162 = add i64 %t161, 1
  store i64 %t162, ptr %slot125
  br label %for.128
done.131:
  %t164 = load i64, ptr %slot106
  store i64 0, ptr %slot163
  %t165 = call i64 @kern_list_length(i64 %t164)
  br label %for.166
for.166:
  %t170 = load i64, ptr %slot163
  %t171 = icmp slt i64 %t170, %t165
  br i1 %t171, label %body.167, label %done.169
body.167:
  %t172 = call i64 @kern_list_get(i64 %t164, i64 %t170)
  store i64 %t172, ptr %slot173
  %t174 = load i64, ptr %slot1
  %t175 = load i64, ptr %slot173
  %t176 = load i64, ptr %slot98
  %t177 = call i64 @kern_string_literal(ptr @.string.360, i64 1)
  %t178 = call i64 @kern_string_concat(i64 %t176, i64 %t177)
  %t179 = load i64, ptr %slot173
  %t180 = inttoptr i64 %t179 to ptr
  %t181 = getelementptr i64, ptr %t180, i64 0
  %t182 = load i64, ptr %t181
  %t183 = call i64 @kern_string_concat(i64 %t178, i64 %t182)
  %t184 = load i64, ptr %slot98
  %t185 = call i64 @"k.Generator.signature"(i64 %t174, i64 %t175, i64 %t183, i64 %t184, i64 0)
  %t186 = load i64, ptr %slot124
  %t187 = inttoptr i64 %t186 to ptr
  %t188 = getelementptr i64, ptr %t187, i64 1
  %t189 = load i64, ptr %t188
  %t190 = load i64, ptr %slot173
  %t191 = inttoptr i64 %t190 to ptr
  %t192 = getelementptr i64, ptr %t191, i64 0
  %t193 = load i64, ptr %t192
  call void @kern_map_set(i64 %t189, i64 %t193, i64 %t185)
  br label %step.168
step.168:
  %t194 = load i64, ptr %slot163
  %t195 = add i64 %t194, 1
  store i64 %t195, ptr %slot163
  br label %for.166
done.169:
  br label %matched.88
next.93:
  %t198 = icmp eq i64 %t91, 2
  br i1 %t198, label %case.196, label %next.197
case.196:
  %t199 = inttoptr i64 %t87 to ptr
  %t200 = getelementptr i64, ptr %t199, i64 1
  %t201 = load i64, ptr %t200
  store i64 %t201, ptr %slot202
  %t203 = inttoptr i64 %t87 to ptr
  %t204 = getelementptr i64, ptr %t203, i64 2
  %t205 = load i64, ptr %t204
  store i64 %t205, ptr %slot206
  %t207 = inttoptr i64 %t87 to ptr
  %t208 = getelementptr i64, ptr %t207, i64 3
  %t209 = load i64, ptr %t208
  store i64 %t209, ptr %slot210
  %t211 = load i64, ptr %slot210
  %t212 = load i64, ptr %slot1
  %t213 = inttoptr i64 %t212 to ptr
  %t214 = getelementptr i64, ptr %t213, i64 16
  %t215 = load i64, ptr %t214
  %t216 = inttoptr i64 %t212 to ptr
  %t217 = getelementptr i64, ptr %t216, i64 16
  store i64 %t211, ptr %t217
  %t218 = load i64, ptr %slot1
  %t219 = inttoptr i64 %t218 to ptr
  %t220 = getelementptr i64, ptr %t219, i64 2
  %t221 = load i64, ptr %t220
  %t222 = load i64, ptr %slot202
  %t223 = call i64 @kern_map_get(i64 %t221, i64 %t222)
  store i64 %t223, ptr %slot224
  %t226 = load i64, ptr %slot206
  store i64 0, ptr %slot225
  %t227 = call i64 @kern_list_length(i64 %t226)
  br label %for.228
for.228:
  %t232 = load i64, ptr %slot225
  %t233 = icmp slt i64 %t232, %t227
  br i1 %t233, label %body.229, label %done.231
body.229:
  %t234 = call i64 @kern_list_get(i64 %t226, i64 %t232)
  store i64 %t234, ptr %slot235
  %t236 = call i64 @kern_list_new()
  store i64 %t236, ptr %slot237
  %t239 = load i64, ptr %slot235
  %t240 = inttoptr i64 %t239 to ptr
  %t241 = getelementptr i64, ptr %t240, i64 1
  %t242 = load i64, ptr %t241
  store i64 0, ptr %slot238
  %t243 = call i64 @kern_list_length(i64 %t242)
  br label %for.244
for.244:
  %t248 = load i64, ptr %slot238
  %t249 = icmp slt i64 %t248, %t243
  br i1 %t249, label %body.245, label %done.247
body.245:
  %t250 = call i64 @kern_list_get(i64 %t242, i64 %t248)
  store i64 %t250, ptr %slot251
  %t252 = load i64, ptr %slot237
  %t253 = load i64, ptr %slot251
  %t254 = inttoptr i64 %t253 to ptr
  %t255 = getelementptr i64, ptr %t254, i64 0
  %t256 = load i64, ptr %t255
  %t257 = load i64, ptr %slot1
  %t258 = load i64, ptr %slot251
  %t259 = inttoptr i64 %t258 to ptr
  %t260 = getelementptr i64, ptr %t259, i64 1
  %t261 = load i64, ptr %t260
  %t262 = call i64 @"k.Generator.resolve"(i64 %t257, i64 %t261)
  %t263 = call i64 @kern_allocate(i64 8)
  %t264 = inttoptr i64 %t263 to ptr
  %t265 = getelementptr i64, ptr %t264, i64 0
  store i64 0, ptr %t265
  %t266 = call i64 @kern_allocate(i64 24)
  %t267 = inttoptr i64 %t266 to ptr
  %t268 = getelementptr i64, ptr %t267, i64 0
  store i64 %t256, ptr %t268
  %t269 = inttoptr i64 %t266 to ptr
  %t270 = getelementptr i64, ptr %t269, i64 1
  store i64 %t262, ptr %t270
  %t271 = inttoptr i64 %t266 to ptr
  %t272 = getelementptr i64, ptr %t271, i64 2
  store i64 %t263, ptr %t272
  call void @kern_list_append(i64 %t252, i64 %t266)
  br label %step.246
step.246:
  %t273 = load i64, ptr %slot238
  %t274 = add i64 %t273, 1
  store i64 %t274, ptr %slot238
  br label %for.244
done.247:
  %t275 = load i64, ptr %slot224
  %t276 = load i64, ptr %slot235
  %t277 = inttoptr i64 %t276 to ptr
  %t278 = getelementptr i64, ptr %t277, i64 0
  %t279 = load i64, ptr %t278
  %t280 = load i64, ptr %slot237
  %t281 = call i64 @kern_allocate(i64 16)
  %t282 = inttoptr i64 %t281 to ptr
  %t283 = getelementptr i64, ptr %t282, i64 0
  store i64 %t279, ptr %t283
  %t284 = inttoptr i64 %t281 to ptr
  %t285 = getelementptr i64, ptr %t284, i64 1
  store i64 %t280, ptr %t285
  call void @kern_list_append(i64 %t275, i64 %t281)
  br label %step.230
step.230:
  %t286 = load i64, ptr %slot225
  %t287 = add i64 %t286, 1
  store i64 %t287, ptr %slot225
  br label %for.228
done.231:
  br label %matched.88
next.197:
  %t290 = icmp eq i64 %t91, 3
  br i1 %t290, label %case.288, label %next.289
case.288:
  %t291 = inttoptr i64 %t87 to ptr
  %t292 = getelementptr i64, ptr %t291, i64 1
  %t293 = load i64, ptr %t292
  store i64 %t293, ptr %slot294
  %t295 = load i64, ptr %slot1
  %t296 = load i64, ptr %slot294
  %t297 = load i64, ptr %slot294
  %t298 = inttoptr i64 %t297 to ptr
  %t299 = getelementptr i64, ptr %t298, i64 0
  %t300 = load i64, ptr %t299
  %t301 = call i64 @kern_string_literal(ptr @.string.361, i64 0)
  %t302 = call i64 @"k.Generator.signature"(i64 %t295, i64 %t296, i64 %t300, i64 %t301, i64 0)
  %t303 = load i64, ptr %slot1
  %t304 = inttoptr i64 %t303 to ptr
  %t305 = getelementptr i64, ptr %t304, i64 3
  %t306 = load i64, ptr %t305
  %t307 = load i64, ptr %slot294
  %t308 = inttoptr i64 %t307 to ptr
  %t309 = getelementptr i64, ptr %t308, i64 0
  %t310 = load i64, ptr %t309
  call void @kern_map_set(i64 %t306, i64 %t310, i64 %t302)
  %t311 = load i64, ptr %slot1
  %t312 = inttoptr i64 %t311 to ptr
  %t313 = getelementptr i64, ptr %t312, i64 4
  %t314 = load i64, ptr %t313
  %t315 = load i64, ptr %slot294
  %t316 = inttoptr i64 %t315 to ptr
  %t317 = getelementptr i64, ptr %t316, i64 0
  %t318 = load i64, ptr %t317
  call void @kern_list_append(i64 %t314, i64 %t318)
  br label %matched.88
next.289:
  %t321 = icmp eq i64 %t91, 4
  br i1 %t321, label %case.319, label %next.320
case.319:
  %t322 = inttoptr i64 %t87 to ptr
  %t323 = getelementptr i64, ptr %t322, i64 1
  %t324 = load i64, ptr %t323
  store i64 %t324, ptr %slot325
  %t326 = load i64, ptr %slot1
  %t327 = load i64, ptr %slot325
  %t328 = load i64, ptr %slot325
  %t329 = inttoptr i64 %t328 to ptr
  %t330 = getelementptr i64, ptr %t329, i64 0
  %t331 = load i64, ptr %t330
  %t332 = call i64 @kern_string_literal(ptr @.string.362, i64 0)
  %t333 = call i64 @"k.Generator.signature"(i64 %t326, i64 %t327, i64 %t331, i64 %t332, i64 1)
  %t334 = load i64, ptr %slot1
  %t335 = inttoptr i64 %t334 to ptr
  %t336 = getelementptr i64, ptr %t335, i64 3
  %t337 = load i64, ptr %t336
  %t338 = load i64, ptr %slot325
  %t339 = inttoptr i64 %t338 to ptr
  %t340 = getelementptr i64, ptr %t339, i64 0
  %t341 = load i64, ptr %t340
  call void @kern_map_set(i64 %t337, i64 %t341, i64 %t333)
  %t342 = load i64, ptr %slot1
  %t343 = inttoptr i64 %t342 to ptr
  %t344 = getelementptr i64, ptr %t343, i64 4
  %t345 = load i64, ptr %t344
  %t346 = load i64, ptr %slot325
  %t347 = inttoptr i64 %t346 to ptr
  %t348 = getelementptr i64, ptr %t347, i64 0
  %t349 = load i64, ptr %t348
  call void @kern_list_append(i64 %t345, i64 %t349)
  br label %matched.88
next.320:
  br i1 true, label %case.350, label %next.351
case.350:
  br label %matched.88
next.351:
  %t352 = call i64 @kern_string_literal(ptr @.string.363, i64 15)
  call void @kern_panic(i64 %t352)
  unreachable
matched.88:
  br label %step.81
step.81:
  %t353 = load i64, ptr %slot76
  %t354 = add i64 %t353, 1
  store i64 %t354, ptr %slot76
  br label %for.79
done.82:
  %t355 = load i64, ptr %slot1
  %t356 = call i64 @kern_string_literal(ptr @.string.364, i64 4)
  %t357 = call i64 @"k.Generator.begin_function"(i64 %t355, i64 %t356)
  %t359 = load i64, ptr %slot2
  store i64 0, ptr %slot358
  %t360 = call i64 @kern_list_length(i64 %t359)
  br label %for.361
for.361:
  %t365 = load i64, ptr %slot358
  %t366 = icmp slt i64 %t365, %t360
  br i1 %t366, label %body.362, label %done.364
body.362:
  %t367 = call i64 @kern_list_get(i64 %t359, i64 %t365)
  store i64 %t367, ptr %slot368
  %t369 = load i64, ptr %slot368
  %t371 = inttoptr i64 %t369 to ptr
  %t372 = getelementptr i64, ptr %t371, i64 0
  %t373 = load i64, ptr %t372
  %t376 = icmp eq i64 %t373, 5
  br i1 %t376, label %case.374, label %next.375
case.374:
  %t377 = inttoptr i64 %t369 to ptr
  %t378 = getelementptr i64, ptr %t377, i64 1
  %t379 = load i64, ptr %t378
  store i64 %t379, ptr %slot380
  %t381 = inttoptr i64 %t369 to ptr
  %t382 = getelementptr i64, ptr %t381, i64 2
  %t383 = load i64, ptr %t382
  store i64 %t383, ptr %slot384
  %t385 = inttoptr i64 %t369 to ptr
  %t386 = getelementptr i64, ptr %t385, i64 3
  %t387 = load i64, ptr %t386
  store i64 %t387, ptr %slot388
  %t389 = inttoptr i64 %t369 to ptr
  %t390 = getelementptr i64, ptr %t389, i64 4
  %t391 = load i64, ptr %t390
  store i64 %t391, ptr %slot392
  %t393 = load i64, ptr %slot392
  %t394 = load i64, ptr %slot1
  %t395 = inttoptr i64 %t394 to ptr
  %t396 = getelementptr i64, ptr %t395, i64 16
  %t397 = load i64, ptr %t396
  %t398 = inttoptr i64 %t394 to ptr
  %t399 = getelementptr i64, ptr %t398, i64 16
  store i64 %t393, ptr %t399
  %t400 = load i64, ptr %slot1
  %t401 = load i64, ptr %slot388
  %t402 = call i64 @"k.Generator.expression"(i64 %t400, i64 %t401)
  store i64 %t402, ptr %slot403
  %t404 = load i64, ptr %slot403
  %t405 = inttoptr i64 %t404 to ptr
  %t406 = getelementptr i64, ptr %t405, i64 1
  %t407 = load i64, ptr %t406
  store i64 %t407, ptr %slot408
  %t409 = load i64, ptr %slot384
  %t411 = inttoptr i64 %t409 to ptr
  %t412 = getelementptr i64, ptr %t411, i64 0
  %t413 = load i64, ptr %t412
  %t416 = icmp eq i64 %t413, 1
  br i1 %t416, label %case.414, label %next.415
case.414:
  %t417 = inttoptr i64 %t409 to ptr
  %t418 = getelementptr i64, ptr %t417, i64 1
  %t419 = load i64, ptr %t418
  store i64 %t419, ptr %slot420
  %t421 = load i64, ptr %slot1
  %t422 = load i64, ptr %slot1
  %t423 = load i64, ptr %slot420
  %t424 = call i64 @"k.Generator.resolve"(i64 %t422, i64 %t423)
  %t425 = load i64, ptr %slot403
  %t426 = inttoptr i64 %t425 to ptr
  %t427 = getelementptr i64, ptr %t426, i64 1
  %t428 = load i64, ptr %t427
  %t429 = call i64 @"k.Generator.check"(i64 %t421, i64 %t424, i64 %t428)
  store i64 %t429, ptr %slot408
  br label %matched.410
next.415:
  %t432 = icmp eq i64 %t413, 0
  br i1 %t432, label %case.430, label %next.431
case.430:
  br label %matched.410
next.431:
  %t433 = call i64 @kern_string_literal(ptr @.string.365, i64 15)
  call void @kern_panic(i64 %t433)
  unreachable
matched.410:
  %t434 = call i64 @kern_string_literal(ptr @.string.366, i64 11)
  %t435 = load i64, ptr %slot380
  %t436 = call i64 @kern_string_concat(i64 %t434, i64 %t435)
  %t437 = call i64 @kern_string_literal(ptr @.string.367, i64 1)
  %t438 = call i64 @kern_string_concat(i64 %t436, i64 %t437)
  store i64 %t438, ptr %slot439
  %t440 = load i64, ptr %slot1
  %t441 = inttoptr i64 %t440 to ptr
  %t442 = getelementptr i64, ptr %t441, i64 6
  %t443 = load i64, ptr %t442
  %t444 = load i64, ptr %slot439
  %t445 = call i64 @kern_string_literal(ptr @.string.368, i64 24)
  %t446 = call i64 @kern_string_concat(i64 %t444, i64 %t445)
  call void @kern_list_append(i64 %t443, i64 %t446)
  %t447 = load i64, ptr %slot1
  %t448 = call i64 @kern_string_literal(ptr @.string.369, i64 12)
  %t449 = load i64, ptr %slot403
  %t450 = inttoptr i64 %t449 to ptr
  %t451 = getelementptr i64, ptr %t450, i64 0
  %t452 = load i64, ptr %t451
  %t453 = call i64 @kern_string_concat(i64 %t448, i64 %t452)
  %t454 = call i64 @kern_string_literal(ptr @.string.370, i64 6)
  %t455 = call i64 @kern_string_concat(i64 %t453, i64 %t454)
  %t456 = load i64, ptr %slot439
  %t457 = call i64 @kern_string_concat(i64 %t455, i64 %t456)
  %t458 = call i64 @"k.Generator.out"(i64 %t447, i64 %t457)
  %t459 = load i64, ptr %slot408
  %t460 = load i64, ptr %slot439
  %t461 = call i64 @kern_allocate(i64 16)
  %t462 = inttoptr i64 %t461 to ptr
  %t463 = getelementptr i64, ptr %t462, i64 0
  store i64 %t459, ptr %t463
  %t464 = inttoptr i64 %t461 to ptr
  %t465 = getelementptr i64, ptr %t464, i64 1
  store i64 %t460, ptr %t465
  %t466 = load i64, ptr %slot1
  %t467 = inttoptr i64 %t466 to ptr
  %t468 = getelementptr i64, ptr %t467, i64 5
  %t469 = load i64, ptr %t468
  %t470 = load i64, ptr %slot380
  call void @kern_map_set(i64 %t469, i64 %t470, i64 %t461)
  br label %matched.370
next.375:
  br i1 true, label %case.471, label %next.472
case.471:
  br label %matched.370
next.472:
  %t473 = call i64 @kern_string_literal(ptr @.string.371, i64 15)
  call void @kern_panic(i64 %t473)
  unreachable
matched.370:
  br label %step.363
step.363:
  %t474 = load i64, ptr %slot358
  %t475 = add i64 %t474, 1
  store i64 %t475, ptr %slot358
  br label %for.361
done.364:
  %t476 = load i64, ptr %slot1
  %t477 = call i64 @kern_string_literal(ptr @.string.372, i64 10)
  %t478 = call i64 @"k.Generator.out"(i64 %t476, i64 %t477)
  %t479 = load i64, ptr %slot1
  %t480 = inttoptr i64 %t479 to ptr
  %t481 = getelementptr i64, ptr %t480, i64 7
  %t482 = load i64, ptr %t481
  %t483 = call i64 @kern_string_literal(ptr @.string.373, i64 49)
  %t484 = load i64, ptr %slot1
  %t485 = inttoptr i64 %t484 to ptr
  %t486 = getelementptr i64, ptr %t485, i64 9
  %t487 = load i64, ptr %t486
  %t488 = call i64 @kern_string_literal(ptr @.string.374, i64 1)
  %t489 = call i64 @kern_string_join(i64 %t487, i64 %t488)
  %t490 = call i64 @kern_string_concat(i64 %t483, i64 %t489)
  %t491 = call i64 @kern_string_literal(ptr @.string.375, i64 1)
  %t492 = call i64 @kern_string_concat(i64 %t490, i64 %t491)
  %t493 = load i64, ptr %slot1
  %t494 = inttoptr i64 %t493 to ptr
  %t495 = getelementptr i64, ptr %t494, i64 8
  %t496 = load i64, ptr %t495
  %t497 = call i64 @kern_string_literal(ptr @.string.376, i64 1)
  %t498 = call i64 @kern_string_join(i64 %t496, i64 %t497)
  %t499 = call i64 @kern_string_concat(i64 %t492, i64 %t498)
  %t500 = call i64 @kern_string_literal(ptr @.string.377, i64 3)
  %t501 = call i64 @kern_string_concat(i64 %t499, i64 %t500)
  call void @kern_list_append(i64 %t482, i64 %t501)
  %t503 = load i64, ptr %slot2
  store i64 0, ptr %slot502
  %t504 = call i64 @kern_list_length(i64 %t503)
  br label %for.505
for.505:
  %t509 = load i64, ptr %slot502
  %t510 = icmp slt i64 %t509, %t504
  br i1 %t510, label %body.506, label %done.508
body.506:
  %t511 = call i64 @kern_list_get(i64 %t503, i64 %t509)
  store i64 %t511, ptr %slot512
  %t513 = load i64, ptr %slot512
  %t515 = inttoptr i64 %t513 to ptr
  %t516 = getelementptr i64, ptr %t515, i64 0
  %t517 = load i64, ptr %t516
  %t520 = icmp eq i64 %t517, 3
  br i1 %t520, label %case.518, label %next.519
case.518:
  %t521 = inttoptr i64 %t513 to ptr
  %t522 = getelementptr i64, ptr %t521, i64 1
  %t523 = load i64, ptr %t522
  store i64 %t523, ptr %slot524
  %t525 = load i64, ptr %slot1
  %t526 = load i64, ptr %slot524
  %t527 = load i64, ptr %slot1
  %t528 = inttoptr i64 %t527 to ptr
  %t529 = getelementptr i64, ptr %t528, i64 3
  %t530 = load i64, ptr %t529
  %t531 = load i64, ptr %slot524
  %t532 = inttoptr i64 %t531 to ptr
  %t533 = getelementptr i64, ptr %t532, i64 0
  %t534 = load i64, ptr %t533
  %t535 = call i64 @kern_map_get(i64 %t530, i64 %t534)
  %t536 = call i64 @kern_string_literal(ptr @.string.378, i64 0)
  %t537 = call i64 @"k.Generator.emit_function"(i64 %t525, i64 %t526, i64 %t535, i64 %t536)
  br label %matched.514
next.519:
  %t540 = icmp eq i64 %t517, 1
  br i1 %t540, label %case.538, label %next.539
case.538:
  %t541 = inttoptr i64 %t513 to ptr
  %t542 = getelementptr i64, ptr %t541, i64 1
  %t543 = load i64, ptr %t542
  store i64 %t543, ptr %slot544
  %t545 = inttoptr i64 %t513 to ptr
  %t546 = getelementptr i64, ptr %t545, i64 2
  %t547 = load i64, ptr %t546
  store i64 %t547, ptr %slot548
  %t549 = inttoptr i64 %t513 to ptr
  %t550 = getelementptr i64, ptr %t549, i64 3
  %t551 = load i64, ptr %t550
  store i64 %t551, ptr %slot552
  %t553 = inttoptr i64 %t513 to ptr
  %t554 = getelementptr i64, ptr %t553, i64 4
  %t555 = load i64, ptr %t554
  store i64 %t555, ptr %slot556
  %t558 = load i64, ptr %slot552
  store i64 0, ptr %slot557
  %t559 = call i64 @kern_list_length(i64 %t558)
  br label %for.560
for.560:
  %t564 = load i64, ptr %slot557
  %t565 = icmp slt i64 %t564, %t559
  br i1 %t565, label %body.561, label %done.563
body.561:
  %t566 = call i64 @kern_list_get(i64 %t558, i64 %t564)
  store i64 %t566, ptr %slot567
  %t568 = load i64, ptr %slot1
  %t569 = load i64, ptr %slot567
  %t570 = load i64, ptr %slot1
  %t571 = inttoptr i64 %t570 to ptr
  %t572 = getelementptr i64, ptr %t571, i64 1
  %t573 = load i64, ptr %t572
  %t574 = load i64, ptr %slot544
  %t575 = call i64 @kern_map_get(i64 %t573, i64 %t574)
  %t576 = inttoptr i64 %t575 to ptr
  %t577 = getelementptr i64, ptr %t576, i64 1
  %t578 = load i64, ptr %t577
  %t579 = load i64, ptr %slot567
  %t580 = inttoptr i64 %t579 to ptr
  %t581 = getelementptr i64, ptr %t580, i64 0
  %t582 = load i64, ptr %t581
  %t583 = call i64 @kern_map_get(i64 %t578, i64 %t582)
  %t584 = load i64, ptr %slot544
  %t585 = call i64 @"k.Generator.emit_function"(i64 %t568, i64 %t569, i64 %t583, i64 %t584)
  br label %step.562
step.562:
  %t586 = load i64, ptr %slot557
  %t587 = add i64 %t586, 1
  store i64 %t587, ptr %slot557
  br label %for.560
done.563:
  br label %matched.514
next.539:
  br i1 true, label %case.588, label %next.589
case.588:
  br label %matched.514
next.589:
  %t590 = call i64 @kern_string_literal(ptr @.string.379, i64 15)
  call void @kern_panic(i64 %t590)
  unreachable
matched.514:
  br label %step.507
step.507:
  %t591 = load i64, ptr %slot502
  %t592 = add i64 %t591, 1
  store i64 %t592, ptr %slot502
  br label %for.505
done.508:
  %t593 = load i64, ptr %slot1
  %t594 = inttoptr i64 %t593 to ptr
  %t595 = getelementptr i64, ptr %t594, i64 3
  %t596 = load i64, ptr %t595
  %t597 = call i64 @kern_string_literal(ptr @.string.380, i64 4)
  %t598 = call i64 @kern_map_contains(i64 %t596, i64 %t597)
  %t599 = xor i64 %t598, 1
  %t600 = icmp ne i64 %t599, 0
  br i1 %t600, label %then.601, label %else.602
then.601:
  %t604 = load i64, ptr %slot1
  %t605 = inttoptr i64 %t604 to ptr
  %t606 = getelementptr i64, ptr %t605, i64 0
  %t607 = load i64, ptr %t606
  %t608 = call i64 @kern_string_literal(ptr @.string.381, i64 18)
  %t609 = call i64 @kern_string_concat(i64 %t607, i64 %t608)
  call void @kern_print_error(i64 %t609)
  call void @kern_exit(i64 1)
  br label %end.603
else.602:
  br label %end.603
end.603:
  %t610 = call i64 @kern_list_new()
  store i64 %t610, ptr %slot611
  %t613 = load i64, ptr @"constant.runtime_functions"
  store i64 0, ptr %slot612
  %t614 = call i64 @kern_list_length(i64 %t613)
  br label %for.615
for.615:
  %t619 = load i64, ptr %slot612
  %t620 = icmp slt i64 %t619, %t614
  br i1 %t620, label %body.616, label %done.618
body.616:
  %t621 = call i64 @kern_list_get(i64 %t613, i64 %t619)
  store i64 %t621, ptr %slot622
  %t623 = call i64 @kern_string_literal(ptr @.string.382, i64 4)
  store i64 %t623, ptr %slot624
  %t625 = load i64, ptr %slot622
  %t626 = inttoptr i64 %t625 to ptr
  %t627 = getelementptr i64, ptr %t626, i64 2
  %t628 = load i64, ptr %t627
  %t629 = icmp ne i64 %t628, 0
  br i1 %t629, label %then.630, label %else.631
then.630:
  %t633 = call i64 @kern_string_literal(ptr @.string.383, i64 3)
  store i64 %t633, ptr %slot624
  br label %end.632
else.631:
  br label %end.632
end.632:
  %t634 = load i64, ptr %slot611
  %t635 = call i64 @kern_string_literal(ptr @.string.384, i64 8)
  %t636 = load i64, ptr %slot624
  %t637 = call i64 @kern_string_concat(i64 %t635, i64 %t636)
  %t638 = call i64 @kern_string_literal(ptr @.string.385, i64 2)
  %t639 = call i64 @kern_string_concat(i64 %t637, i64 %t638)
  %t640 = load i64, ptr %slot622
  %t641 = inttoptr i64 %t640 to ptr
  %t642 = getelementptr i64, ptr %t641, i64 0
  %t643 = load i64, ptr %t642
  %t644 = call i64 @kern_string_concat(i64 %t639, i64 %t643)
  %t645 = call i64 @kern_string_literal(ptr @.string.386, i64 1)
  %t646 = call i64 @kern_string_concat(i64 %t644, i64 %t645)
  %t647 = load i64, ptr %slot622
  %t648 = inttoptr i64 %t647 to ptr
  %t649 = getelementptr i64, ptr %t648, i64 1
  %t650 = load i64, ptr %t649
  %t651 = call i64 @kern_string_concat(i64 %t646, i64 %t650)
  %t652 = call i64 @kern_string_literal(ptr @.string.387, i64 1)
  %t653 = call i64 @kern_string_concat(i64 %t651, i64 %t652)
  call void @kern_list_append(i64 %t634, i64 %t653)
  br label %step.617
step.617:
  %t654 = load i64, ptr %slot612
  %t655 = add i64 %t654, 1
  store i64 %t655, ptr %slot612
  br label %for.615
done.618:
  %t657 = load i64, ptr %slot1
  %t658 = inttoptr i64 %t657 to ptr
  %t659 = getelementptr i64, ptr %t658, i64 4
  %t660 = load i64, ptr %t659
  store i64 0, ptr %slot656
  %t661 = call i64 @kern_list_length(i64 %t660)
  br label %for.662
for.662:
  %t666 = load i64, ptr %slot656
  %t667 = icmp slt i64 %t666, %t661
  br i1 %t667, label %body.663, label %done.665
body.663:
  %t668 = call i64 @kern_list_get(i64 %t660, i64 %t666)
  store i64 %t668, ptr %slot669
  %t670 = load i64, ptr %slot1
  %t671 = inttoptr i64 %t670 to ptr
  %t672 = getelementptr i64, ptr %t671, i64 3
  %t673 = load i64, ptr %t672
  %t674 = load i64, ptr %slot669
  %t675 = call i64 @kern_map_get(i64 %t673, i64 %t674)
  store i64 %t675, ptr %slot676
  %t677 = load i64, ptr %slot676
  %t678 = inttoptr i64 %t677 to ptr
  %t679 = getelementptr i64, ptr %t678, i64 3
  %t680 = load i64, ptr %t679
  %t681 = icmp ne i64 %t680, 0
  br i1 %t681, label %then.682, label %else.683
then.682:
  %t685 = call i64 @kern_list_new()
  store i64 %t685, ptr %slot686
  %t688 = load i64, ptr %slot676
  %t689 = inttoptr i64 %t688 to ptr
  %t690 = getelementptr i64, ptr %t689, i64 1
  %t691 = load i64, ptr %t690
  store i64 0, ptr %slot687
  %t692 = call i64 @kern_list_length(i64 %t691)
  br label %for.693
for.693:
  %t697 = load i64, ptr %slot687
  %t698 = icmp slt i64 %t697, %t692
  br i1 %t698, label %body.694, label %done.696
body.694:
  %t699 = call i64 @kern_list_get(i64 %t691, i64 %t697)
  store i64 %t699, ptr %slot700
  %t701 = load i64, ptr %slot686
  %t702 = call i64 @kern_string_literal(ptr @.string.388, i64 3)
  call void @kern_list_append(i64 %t701, i64 %t702)
  br label %step.695
step.695:
  %t703 = load i64, ptr %slot687
  %t704 = add i64 %t703, 1
  store i64 %t704, ptr %slot687
  br label %for.693
done.696:
  %t705 = load i64, ptr %slot611
  %t706 = call i64 @kern_string_literal(ptr @.string.389, i64 13)
  %t707 = load i64, ptr %slot676
  %t708 = inttoptr i64 %t707 to ptr
  %t709 = getelementptr i64, ptr %t708, i64 0
  %t710 = load i64, ptr %t709
  %t711 = call i64 @kern_string_concat(i64 %t706, i64 %t710)
  %t712 = call i64 @kern_string_literal(ptr @.string.390, i64 1)
  %t713 = call i64 @kern_string_concat(i64 %t711, i64 %t712)
  %t714 = load i64, ptr %slot686
  %t715 = call i64 @kern_string_literal(ptr @.string.391, i64 2)
  %t716 = call i64 @kern_string_join(i64 %t714, i64 %t715)
  %t717 = call i64 @kern_string_concat(i64 %t713, i64 %t716)
  %t718 = call i64 @kern_string_literal(ptr @.string.392, i64 1)
  %t719 = call i64 @kern_string_concat(i64 %t717, i64 %t718)
  call void @kern_list_append(i64 %t705, i64 %t719)
  br label %end.684
else.683:
  br label %end.684
end.684:
  br label %step.664
step.664:
  %t720 = load i64, ptr %slot656
  %t721 = add i64 %t720, 1
  store i64 %t721, ptr %slot656
  br label %for.662
done.665:
  %t722 = load i64, ptr %slot611
  %t723 = call i64 @kern_string_literal(ptr @.string.393, i64 0)
  call void @kern_list_append(i64 %t722, i64 %t723)
  %t724 = load i64, ptr %slot611
  %t725 = load i64, ptr %slot1
  %t726 = inttoptr i64 %t725 to ptr
  %t727 = getelementptr i64, ptr %t726, i64 6
  %t728 = load i64, ptr %t727
  %t729 = call i64 @kern_string_literal(ptr @.string.394, i64 1)
  %t730 = call i64 @kern_string_join(i64 %t728, i64 %t729)
  call void @kern_list_append(i64 %t724, i64 %t730)
  %t731 = load i64, ptr %slot611
  %t732 = call i64 @kern_string_literal(ptr @.string.395, i64 0)
  call void @kern_list_append(i64 %t731, i64 %t732)
  %t733 = load i64, ptr %slot611
  %t734 = load i64, ptr %slot1
  %t735 = inttoptr i64 %t734 to ptr
  %t736 = getelementptr i64, ptr %t735, i64 7
  %t737 = load i64, ptr %t736
  %t738 = call i64 @kern_string_literal(ptr @.string.396, i64 1)
  %t739 = call i64 @kern_string_join(i64 %t737, i64 %t738)
  call void @kern_list_append(i64 %t733, i64 %t739)
  %t740 = load i64, ptr %slot611
  %t741 = call i64 @kern_string_literal(ptr @.string.397, i64 97)
  %t742 = load i64, ptr %slot1
  %t743 = inttoptr i64 %t742 to ptr
  %t744 = getelementptr i64, ptr %t743, i64 3
  %t745 = load i64, ptr %t744
  %t746 = call i64 @kern_string_literal(ptr @.string.398, i64 4)
  %t747 = call i64 @kern_map_get(i64 %t745, i64 %t746)
  %t748 = inttoptr i64 %t747 to ptr
  %t749 = getelementptr i64, ptr %t748, i64 0
  %t750 = load i64, ptr %t749
  %t751 = call i64 @kern_string_concat(i64 %t741, i64 %t750)
  %t752 = call i64 @kern_string_literal(ptr @.string.399, i64 35)
  %t753 = call i64 @kern_string_concat(i64 %t751, i64 %t752)
  call void @kern_list_append(i64 %t740, i64 %t753)
  %t754 = load i64, ptr %slot611
  %t755 = call i64 @kern_string_literal(ptr @.string.400, i64 1)
  %t756 = call i64 @kern_string_join(i64 %t754, i64 %t755)
  ret i64 %t756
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
  %slot38 = alloca i64
  %slot45 = alloca i64
  %slot105 = alloca i64
  %slot111 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  %t6 = call i64 @kern_list_new()
  store i64 %t6, ptr %slot7
  %t9 = load i64, ptr %slot2
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 1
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
  %t22 = call i64 @kern_string_literal(ptr @.string.401, i64 0)
  store i64 %t22, ptr %slot23
  %t24 = load i64, ptr %slot21
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 1
  %t27 = load i64, ptr %t26
  %t29 = inttoptr i64 %t27 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 0
  %t31 = load i64, ptr %t30
  %t34 = icmp eq i64 %t31, 1
  br i1 %t34, label %case.32, label %next.33
case.32:
  %t35 = inttoptr i64 %t27 to ptr
  %t36 = getelementptr i64, ptr %t35, i64 1
  %t37 = load i64, ptr %t36
  store i64 %t37, ptr %slot38
  %t39 = load i64, ptr %slot1
  %t40 = load i64, ptr %slot38
  %t41 = call i64 @"k.Generator.resolve"(i64 %t39, i64 %t40)
  store i64 %t41, ptr %slot23
  br label %matched.28
next.33:
  %t44 = icmp eq i64 %t31, 0
  br i1 %t44, label %case.42, label %next.43
case.42:
  %t46 = load i64, ptr %slot4
  %t47 = call i64 @kern_string_literal(ptr @.string.402, i64 0)
  %t48 = call i64 @kern_string_compare(i64 %t46, i64 %t47)
  %t49 = icmp ne i64 %t48, 0
  %t50 = zext i1 %t49 to i64
  store i64 %t50, ptr %slot45
  %t51 = icmp ne i64 %t50, 0
  br i1 %t51, label %right.52, label %logic.53
right.52:
  %t54 = load i64, ptr %slot21
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 0
  %t57 = load i64, ptr %t56
  %t58 = call i64 @kern_string_literal(ptr @.string.403, i64 4)
  %t59 = call i64 @kern_string_compare(i64 %t57, i64 %t58)
  %t60 = icmp eq i64 %t59, 0
  %t61 = zext i1 %t60 to i64
  store i64 %t61, ptr %slot45
  br label %logic.53
logic.53:
  %t62 = load i64, ptr %slot45
  %t63 = icmp ne i64 %t62, 0
  br i1 %t63, label %then.64, label %else.65
then.64:
  %t67 = load i64, ptr %slot4
  store i64 %t67, ptr %slot23
  br label %end.66
else.65:
  %t68 = load i64, ptr %slot1
  %t69 = call i64 @kern_string_literal(ptr @.string.404, i64 10)
  %t70 = load i64, ptr %slot21
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = getelementptr i64, ptr %t71, i64 0
  %t73 = load i64, ptr %t72
  %t74 = call i64 @kern_string_concat(i64 %t69, i64 %t73)
  %t75 = call i64 @kern_string_literal(ptr @.string.405, i64 13)
  %t76 = call i64 @kern_string_concat(i64 %t74, i64 %t75)
  %t77 = call i64 @"k.Generator.fail"(i64 %t68, i64 %t76)
  br label %end.66
end.66:
  br label %matched.28
next.43:
  %t78 = call i64 @kern_string_literal(ptr @.string.406, i64 15)
  call void @kern_panic(i64 %t78)
  unreachable
matched.28:
  %t79 = load i64, ptr %slot7
  %t80 = load i64, ptr %slot21
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = getelementptr i64, ptr %t81, i64 0
  %t83 = load i64, ptr %t82
  %t84 = load i64, ptr %slot23
  %t85 = load i64, ptr %slot21
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 3
  %t88 = load i64, ptr %t87
  %t89 = call i64 @kern_allocate(i64 24)
  %t90 = inttoptr i64 %t89 to ptr
  %t91 = getelementptr i64, ptr %t90, i64 0
  store i64 %t83, ptr %t91
  %t92 = inttoptr i64 %t89 to ptr
  %t93 = getelementptr i64, ptr %t92, i64 1
  store i64 %t84, ptr %t93
  %t94 = inttoptr i64 %t89 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 2
  store i64 %t88, ptr %t95
  call void @kern_list_append(i64 %t79, i64 %t89)
  br label %step.16
step.16:
  %t96 = load i64, ptr %slot8
  %t97 = add i64 %t96, 1
  store i64 %t97, ptr %slot8
  br label %for.14
done.17:
  %t98 = load i64, ptr %slot1
  %t99 = load i64, ptr %slot2
  %t100 = inttoptr i64 %t99 to ptr
  %t101 = getelementptr i64, ptr %t100, i64 2
  %t102 = load i64, ptr %t101
  %t103 = call i64 @kern_string_literal(ptr @.string.407, i64 4)
  %t104 = call i64 @"k.Generator.resolve_optional"(i64 %t98, i64 %t102, i64 %t103)
  store i64 %t104, ptr %slot105
  %t106 = call i64 @kern_string_literal(ptr @.string.408, i64 4)
  %t107 = load i64, ptr %slot3
  %t108 = call i64 @kern_string_concat(i64 %t106, i64 %t107)
  %t109 = call i64 @kern_string_literal(ptr @.string.409, i64 1)
  %t110 = call i64 @kern_string_concat(i64 %t108, i64 %t109)
  store i64 %t110, ptr %slot111
  %t112 = load i64, ptr %slot5
  %t113 = icmp ne i64 %t112, 0
  br i1 %t113, label %then.114, label %else.115
then.114:
  %t117 = load i64, ptr %slot3
  store i64 %t117, ptr %slot111
  br label %end.116
else.115:
  br label %end.116
end.116:
  %t118 = load i64, ptr %slot111
  %t119 = load i64, ptr %slot7
  %t120 = load i64, ptr %slot105
  %t121 = load i64, ptr %slot5
  %t122 = call i64 @kern_allocate(i64 32)
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr i64, ptr %t123, i64 0
  store i64 %t118, ptr %t124
  %t125 = inttoptr i64 %t122 to ptr
  %t126 = getelementptr i64, ptr %t125, i64 1
  store i64 %t119, ptr %t126
  %t127 = inttoptr i64 %t122 to ptr
  %t128 = getelementptr i64, ptr %t127, i64 2
  store i64 %t120, ptr %t128
  %t129 = inttoptr i64 %t122 to ptr
  %t130 = getelementptr i64, ptr %t129, i64 3
  store i64 %t121, ptr %t130
  ret i64 %t122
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
  %t6 = getelementptr i64, ptr %t5, i64 8
  %t7 = load i64, ptr %t6
  %t8 = inttoptr i64 %t4 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 8
  store i64 %t3, ptr %t9
  %t10 = call i64 @kern_list_new()
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 9
  %t14 = load i64, ptr %t13
  %t15 = inttoptr i64 %t11 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 9
  store i64 %t10, ptr %t16
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 13
  %t20 = load i64, ptr %t19
  %t21 = inttoptr i64 %t17 to ptr
  %t22 = getelementptr i64, ptr %t21, i64 13
  store i64 0, ptr %t22
  %t23 = call i64 @kern_list_new()
  %t24 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t23, i64 %t24)
  %t25 = load i64, ptr %slot1
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 10
  %t28 = load i64, ptr %t27
  %t29 = inttoptr i64 %t25 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 10
  store i64 %t23, ptr %t30
  %t31 = call i64 @kern_list_new()
  %t32 = load i64, ptr %slot1
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr i64, ptr %t33, i64 11
  %t35 = load i64, ptr %t34
  %t36 = inttoptr i64 %t32 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 11
  store i64 %t31, ptr %t37
  %t38 = load i64, ptr %slot2
  %t39 = load i64, ptr %slot1
  %t40 = inttoptr i64 %t39 to ptr
  %t41 = getelementptr i64, ptr %t40, i64 14
  %t42 = load i64, ptr %t41
  %t43 = inttoptr i64 %t39 to ptr
  %t44 = getelementptr i64, ptr %t43, i64 14
  store i64 %t38, ptr %t44
  %t45 = load i64, ptr %slot1
  %t46 = inttoptr i64 %t45 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 15
  %t48 = load i64, ptr %t47
  %t49 = inttoptr i64 %t45 to ptr
  %t50 = getelementptr i64, ptr %t49, i64 15
  store i64 0, ptr %t50
  ret i64 0
}

define internal i64 @"k.Generator.emit_function"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot22 = alloca i64
  %slot23 = alloca i64
  %slot35 = alloca i64
  %slot42 = alloca i64
  %slot50 = alloca i64
  %slot122 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot2
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr i64, ptr %t6, i64 4
  %t8 = load i64, ptr %t7
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 16
  %t12 = load i64, ptr %t11
  %t13 = inttoptr i64 %t9 to ptr
  %t14 = getelementptr i64, ptr %t13, i64 16
  store i64 %t8, ptr %t14
  %t15 = load i64, ptr %slot1
  %t16 = load i64, ptr %slot3
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr i64, ptr %t17, i64 2
  %t19 = load i64, ptr %t18
  %t20 = call i64 @"k.Generator.begin_function"(i64 %t15, i64 %t19)
  %t21 = call i64 @kern_list_new()
  store i64 %t21, ptr %slot22
  %t24 = load i64, ptr %slot3
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 1
  %t27 = load i64, ptr %t26
  %t28 = call i64 @kern_list_length(i64 %t27)
  store i64 0, ptr %slot23
  br label %for.29
for.29:
  %t33 = load i64, ptr %slot23
  %t34 = icmp slt i64 %t33, %t28
  br i1 %t34, label %body.30, label %done.32
body.30:
  store i64 %t33, ptr %slot35
  %t36 = load i64, ptr %slot3
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 1
  %t39 = load i64, ptr %t38
  %t40 = load i64, ptr %slot35
  %t41 = call i64 @kern_list_get(i64 %t39, i64 %t40)
  store i64 %t41, ptr %slot42
  %t43 = load i64, ptr %slot22
  %t44 = call i64 @kern_string_literal(ptr @.string.410, i64 6)
  %t45 = load i64, ptr %slot35
  %t46 = call i64 @kern_string_from_int(i64 %t45)
  %t47 = call i64 @kern_string_concat(i64 %t44, i64 %t46)
  call void @kern_list_append(i64 %t43, i64 %t47)
  %t48 = load i64, ptr %slot1
  %t49 = call i64 @"k.Generator.slot"(i64 %t48)
  store i64 %t49, ptr %slot50
  %t51 = load i64, ptr %slot1
  %t52 = call i64 @kern_string_literal(ptr @.string.411, i64 14)
  %t53 = load i64, ptr %slot35
  %t54 = call i64 @kern_string_from_int(i64 %t53)
  %t55 = call i64 @kern_string_concat(i64 %t52, i64 %t54)
  %t56 = call i64 @kern_string_literal(ptr @.string.412, i64 6)
  %t57 = call i64 @kern_string_concat(i64 %t55, i64 %t56)
  %t58 = load i64, ptr %slot50
  %t59 = call i64 @kern_string_concat(i64 %t57, i64 %t58)
  %t60 = call i64 @"k.Generator.out"(i64 %t51, i64 %t59)
  %t61 = load i64, ptr %slot42
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr i64, ptr %t62, i64 1
  %t64 = load i64, ptr %t63
  %t65 = load i64, ptr %slot50
  %t66 = call i64 @kern_allocate(i64 24)
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr i64, ptr %t67, i64 0
  store i64 %t64, ptr %t68
  %t69 = inttoptr i64 %t66 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 1
  store i64 %t65, ptr %t70
  %t71 = inttoptr i64 %t66 to ptr
  %t72 = getelementptr i64, ptr %t71, i64 2
  store i64 0, ptr %t72
  %t73 = load i64, ptr %slot1
  %t74 = inttoptr i64 %t73 to ptr
  %t75 = getelementptr i64, ptr %t74, i64 10
  %t76 = load i64, ptr %t75
  %t77 = call i64 @kern_list_get(i64 %t76, i64 0)
  %t78 = load i64, ptr %slot42
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr i64, ptr %t79, i64 0
  %t81 = load i64, ptr %t80
  call void @kern_map_set(i64 %t77, i64 %t81, i64 %t66)
  br label %step.31
step.31:
  %t82 = load i64, ptr %slot23
  %t83 = add i64 %t82, 1
  store i64 %t83, ptr %slot23
  br label %for.29
done.32:
  %t84 = load i64, ptr %slot1
  %t85 = load i64, ptr %slot2
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 3
  %t88 = load i64, ptr %t87
  %t89 = call i64 @"k.Generator.block"(i64 %t84, i64 %t88)
  %t90 = load i64, ptr %slot1
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr i64, ptr %t91, i64 15
  %t93 = load i64, ptr %t92
  %t94 = xor i64 %t93, 1
  %t95 = icmp ne i64 %t94, 0
  br i1 %t95, label %then.96, label %else.97
then.96:
  %t99 = load i64, ptr %slot3
  %t100 = inttoptr i64 %t99 to ptr
  %t101 = getelementptr i64, ptr %t100, i64 2
  %t102 = load i64, ptr %t101
  %t103 = call i64 @kern_string_literal(ptr @.string.413, i64 4)
  %t104 = call i64 @kern_string_compare(i64 %t102, i64 %t103)
  %t105 = icmp eq i64 %t104, 0
  %t106 = zext i1 %t105 to i64
  %t107 = icmp ne i64 %t106, 0
  br i1 %t107, label %then.108, label %else.109
then.108:
  %t111 = load i64, ptr %slot1
  %t112 = call i64 @kern_string_literal(ptr @.string.414, i64 11)
  %t113 = call i64 @"k.Generator.out"(i64 %t111, i64 %t112)
  br label %end.110
else.109:
  %t114 = load i64, ptr %slot1
  %t115 = load i64, ptr %slot2
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = getelementptr i64, ptr %t116, i64 0
  %t118 = load i64, ptr %t117
  %t119 = call i64 @kern_string_literal(ptr @.string.415, i64 31)
  %t120 = call i64 @kern_string_concat(i64 %t118, i64 %t119)
  %t121 = call i64 @"k.Generator.string_literal"(i64 %t114, i64 %t120)
  store i64 %t121, ptr %slot122
  %t123 = load i64, ptr %slot1
  %t124 = call i64 @kern_string_literal(ptr @.string.416, i64 28)
  %t125 = load i64, ptr %slot122
  %t126 = call i64 @kern_string_concat(i64 %t124, i64 %t125)
  %t127 = call i64 @kern_string_literal(ptr @.string.417, i64 1)
  %t128 = call i64 @kern_string_concat(i64 %t126, i64 %t127)
  %t129 = call i64 @"k.Generator.out"(i64 %t123, i64 %t128)
  %t130 = load i64, ptr %slot1
  %t131 = call i64 @kern_string_literal(ptr @.string.418, i64 13)
  %t132 = call i64 @"k.Generator.out"(i64 %t130, i64 %t131)
  br label %end.110
end.110:
  br label %end.98
else.97:
  br label %end.98
end.98:
  %t133 = load i64, ptr %slot1
  %t134 = inttoptr i64 %t133 to ptr
  %t135 = getelementptr i64, ptr %t134, i64 7
  %t136 = load i64, ptr %t135
  %t137 = call i64 @kern_string_literal(ptr @.string.419, i64 20)
  %t138 = load i64, ptr %slot3
  %t139 = inttoptr i64 %t138 to ptr
  %t140 = getelementptr i64, ptr %t139, i64 0
  %t141 = load i64, ptr %t140
  %t142 = call i64 @kern_string_concat(i64 %t137, i64 %t141)
  %t143 = call i64 @kern_string_literal(ptr @.string.420, i64 1)
  %t144 = call i64 @kern_string_concat(i64 %t142, i64 %t143)
  %t145 = load i64, ptr %slot22
  %t146 = call i64 @kern_string_literal(ptr @.string.421, i64 2)
  %t147 = call i64 @kern_string_join(i64 %t145, i64 %t146)
  %t148 = call i64 @kern_string_concat(i64 %t144, i64 %t147)
  %t149 = call i64 @kern_string_literal(ptr @.string.422, i64 11)
  %t150 = call i64 @kern_string_concat(i64 %t148, i64 %t149)
  %t151 = load i64, ptr %slot1
  %t152 = inttoptr i64 %t151 to ptr
  %t153 = getelementptr i64, ptr %t152, i64 9
  %t154 = load i64, ptr %t153
  %t155 = call i64 @kern_string_literal(ptr @.string.423, i64 1)
  %t156 = call i64 @kern_string_join(i64 %t154, i64 %t155)
  %t157 = call i64 @kern_string_concat(i64 %t150, i64 %t156)
  %t158 = call i64 @kern_string_literal(ptr @.string.424, i64 1)
  %t159 = call i64 @kern_string_concat(i64 %t157, i64 %t158)
  %t160 = load i64, ptr %slot1
  %t161 = inttoptr i64 %t160 to ptr
  %t162 = getelementptr i64, ptr %t161, i64 8
  %t163 = load i64, ptr %t162
  %t164 = call i64 @kern_string_literal(ptr @.string.425, i64 1)
  %t165 = call i64 @kern_string_join(i64 %t163, i64 %t164)
  %t166 = call i64 @kern_string_concat(i64 %t159, i64 %t165)
  %t167 = call i64 @kern_string_literal(ptr @.string.426, i64 3)
  %t168 = call i64 @kern_string_concat(i64 %t166, i64 %t167)
  call void @kern_list_append(i64 %t136, i64 %t168)
  ret i64 0
}

define internal i64 @"k.Generator.fresh"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr i64, ptr %t3, i64 13
  %t5 = load i64, ptr %t4
  %t6 = add i64 %t5, 1
  %t7 = inttoptr i64 %t2 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 13
  store i64 %t6, ptr %t8
  %t9 = call i64 @kern_string_literal(ptr @.string.427, i64 2)
  %t10 = load i64, ptr %slot1
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 13
  %t13 = load i64, ptr %t12
  %t14 = call i64 @kern_string_from_int(i64 %t13)
  %t15 = call i64 @kern_string_concat(i64 %t9, i64 %t14)
  ret i64 %t15
}

define internal i64 @"k.Generator.label"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr i64, ptr %t4, i64 13
  %t6 = load i64, ptr %t5
  %t7 = add i64 %t6, 1
  %t8 = inttoptr i64 %t3 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 13
  store i64 %t7, ptr %t9
  %t10 = load i64, ptr %slot2
  %t11 = call i64 @kern_string_literal(ptr @.string.428, i64 1)
  %t12 = call i64 @kern_string_concat(i64 %t10, i64 %t11)
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 13
  %t16 = load i64, ptr %t15
  %t17 = call i64 @kern_string_from_int(i64 %t16)
  %t18 = call i64 @kern_string_concat(i64 %t12, i64 %t17)
  ret i64 %t18
}

define internal i64 @"k.Generator.slot"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot16 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr i64, ptr %t3, i64 13
  %t5 = load i64, ptr %t4
  %t6 = add i64 %t5, 1
  %t7 = inttoptr i64 %t2 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 13
  store i64 %t6, ptr %t8
  %t9 = call i64 @kern_string_literal(ptr @.string.429, i64 5)
  %t10 = load i64, ptr %slot1
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 13
  %t13 = load i64, ptr %t12
  %t14 = call i64 @kern_string_from_int(i64 %t13)
  %t15 = call i64 @kern_string_concat(i64 %t9, i64 %t14)
  store i64 %t15, ptr %slot16
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 9
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_string_literal(ptr @.string.430, i64 2)
  %t22 = load i64, ptr %slot16
  %t23 = call i64 @kern_string_concat(i64 %t21, i64 %t22)
  %t24 = call i64 @kern_string_literal(ptr @.string.431, i64 13)
  %t25 = call i64 @kern_string_concat(i64 %t23, i64 %t24)
  call void @kern_list_append(i64 %t20, i64 %t25)
  %t26 = load i64, ptr %slot16
  ret i64 %t26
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
  %t7 = call i64 @kern_string_literal(ptr @.string.432, i64 2)
  %t8 = load i64, ptr %slot5
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @kern_string_literal(ptr @.string.433, i64 3)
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
  %t5 = call i64 @kern_string_literal(ptr @.string.434, i64 1)
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @"k.Generator.out"(i64 %t3, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr i64, ptr %t9, i64 15
  %t11 = load i64, ptr %t10
  %t12 = inttoptr i64 %t8 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 15
  store i64 0, ptr %t13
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
  %t5 = getelementptr i64, ptr %t4, i64 15
  %t6 = load i64, ptr %t5
  %t7 = xor i64 %t6, 1
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.435, i64 12)
  %t14 = load i64, ptr %slot2
  %t15 = call i64 @kern_string_concat(i64 %t13, i64 %t14)
  %t16 = call i64 @"k.Generator.out"(i64 %t12, i64 %t15)
  br label %end.11
else.10:
  br label %end.11
end.11:
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 15
  %t20 = load i64, ptr %t19
  %t21 = inttoptr i64 %t17 to ptr
  %t22 = getelementptr i64, ptr %t21, i64 15
  store i64 1, ptr %t22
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
  %t6 = call i64 @kern_string_literal(ptr @.string.436, i64 8)
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @kern_string_literal(ptr @.string.437, i64 9)
  %t10 = call i64 @kern_string_concat(i64 %t8, i64 %t9)
  %t11 = load i64, ptr %slot3
  %t12 = call i64 @kern_string_concat(i64 %t10, i64 %t11)
  %t13 = call i64 @kern_string_literal(ptr @.string.438, i64 9)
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
  %t18 = call i64 @kern_string_literal(ptr @.string.439, i64 4)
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
  %t30 = call i64 @kern_string_literal(ptr @.string.440, i64 10)
  %t31 = load i64, ptr %slot2
  %t32 = call i64 @kern_string_concat(i64 %t30, i64 %t31)
  %t33 = call i64 @kern_string_literal(ptr @.string.441, i64 1)
  %t34 = call i64 @kern_string_concat(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot5
  %t36 = call i64 @kern_string_literal(ptr @.string.442, i64 2)
  %t37 = call i64 @kern_string_join(i64 %t35, i64 %t36)
  %t38 = call i64 @kern_string_concat(i64 %t34, i64 %t37)
  %t39 = call i64 @kern_string_literal(ptr @.string.443, i64 1)
  %t40 = call i64 @kern_string_concat(i64 %t38, i64 %t39)
  %t41 = call i64 @"k.Generator.emit"(i64 %t29, i64 %t40)
  ret i64 %t41
else.27:
  br label %end.28
end.28:
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @kern_string_literal(ptr @.string.444, i64 13)
  %t44 = load i64, ptr %slot2
  %t45 = call i64 @kern_string_concat(i64 %t43, i64 %t44)
  %t46 = call i64 @kern_string_literal(ptr @.string.445, i64 1)
  %t47 = call i64 @kern_string_concat(i64 %t45, i64 %t46)
  %t48 = load i64, ptr %slot5
  %t49 = call i64 @kern_string_literal(ptr @.string.446, i64 2)
  %t50 = call i64 @kern_string_join(i64 %t48, i64 %t49)
  %t51 = call i64 @kern_string_concat(i64 %t47, i64 %t50)
  %t52 = call i64 @kern_string_literal(ptr @.string.447, i64 1)
  %t53 = call i64 @kern_string_concat(i64 %t51, i64 %t52)
  %t54 = call i64 @"k.Generator.out"(i64 %t42, i64 %t53)
  %t55 = call i64 @kern_string_literal(ptr @.string.448, i64 1)
  ret i64 %t55
}

define internal i64 @"k.Generator.string_literal"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot10 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_string_literal(ptr @.string.449, i64 9)
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr i64, ptr %t5, i64 12
  %t7 = load i64, ptr %t6
  %t8 = call i64 @kern_string_from_int(i64 %t7)
  %t9 = call i64 @kern_string_concat(i64 %t3, i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 12
  %t14 = load i64, ptr %t13
  %t15 = add i64 %t14, 1
  %t16 = inttoptr i64 %t11 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 12
  store i64 %t15, ptr %t17
  %t18 = load i64, ptr %slot1
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 6
  %t21 = load i64, ptr %t20
  %t22 = load i64, ptr %slot10
  %t23 = call i64 @kern_string_literal(ptr @.string.450, i64 21)
  %t24 = call i64 @kern_string_concat(i64 %t22, i64 %t23)
  %t25 = load i64, ptr %slot2
  %t26 = call i64 @kern_string_length(i64 %t25)
  %t27 = call i64 @kern_string_from_int(i64 %t26)
  %t28 = call i64 @kern_string_concat(i64 %t24, i64 %t27)
  %t29 = call i64 @kern_string_literal(ptr @.string.451, i64 9)
  %t30 = call i64 @kern_string_concat(i64 %t28, i64 %t29)
  %t31 = load i64, ptr %slot2
  %t32 = call i64 @"k.escape_llvm"(i64 %t31)
  %t33 = call i64 @kern_string_concat(i64 %t30, i64 %t32)
  %t34 = call i64 @kern_string_literal(ptr @.string.452, i64 1)
  %t35 = call i64 @kern_string_concat(i64 %t33, i64 %t34)
  call void @kern_list_append(i64 %t21, i64 %t35)
  %t36 = load i64, ptr %slot1
  %t37 = call i64 @kern_string_literal(ptr @.string.453, i64 34)
  %t38 = load i64, ptr %slot10
  %t39 = call i64 @kern_string_concat(i64 %t37, i64 %t38)
  %t40 = call i64 @kern_string_literal(ptr @.string.454, i64 6)
  %t41 = call i64 @kern_string_concat(i64 %t39, i64 %t40)
  %t42 = load i64, ptr %slot2
  %t43 = call i64 @kern_string_length(i64 %t42)
  %t44 = call i64 @kern_string_from_int(i64 %t43)
  %t45 = call i64 @kern_string_concat(i64 %t41, i64 %t44)
  %t46 = call i64 @kern_string_literal(ptr @.string.455, i64 1)
  %t47 = call i64 @kern_string_concat(i64 %t45, i64 %t46)
  %t48 = call i64 @"k.Generator.emit"(i64 %t36, i64 %t47)
  ret i64 %t48
}

define internal i64 @"k.Generator.truth"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.456, i64 12)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @kern_string_literal(ptr @.string.457, i64 3)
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
  %t5 = getelementptr i64, ptr %t4, i64 10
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
  %t19 = getelementptr i64, ptr %t18, i64 10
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
  %t31 = getelementptr i64, ptr %t30, i64 10
  %t32 = load i64, ptr %t31
  %t33 = load i64, ptr %slot9
  %t34 = call i64 @kern_list_get(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot2
  %t36 = call i64 @kern_map_get(i64 %t34, i64 %t35)
  %t37 = call i64 @kern_allocate(i64 16)
  %t38 = inttoptr i64 %t37 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 0
  store i64 1, ptr %t39
  %t40 = inttoptr i64 %t37 to ptr
  %t41 = getelementptr i64, ptr %t40, i64 1
  store i64 %t36, ptr %t41
  ret i64 %t37
else.27:
  br label %end.28
end.28:
  %t42 = load i64, ptr %slot9
  %t43 = sub i64 %t42, 1
  store i64 %t43, ptr %slot9
  br label %while.10
done.12:
  %t44 = call i64 @kern_allocate(i64 8)
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 0
  store i64 0, ptr %t46
  ret i64 %t44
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
  %t7 = getelementptr i64, ptr %t6, i64 10
  %t8 = load i64, ptr %t7
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 10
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
  %t5 = getelementptr i64, ptr %t4, i64 10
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
  %t21 = getelementptr i64, ptr %t20, i64 15
  %t22 = load i64, ptr %t21
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %then.24, label %else.25
then.24:
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @kern_string_literal(ptr @.string.458, i64 4)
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
  %t41 = getelementptr i64, ptr %t40, i64 10
  %t42 = load i64, ptr %t41
  %t43 = call i64 @kern_list_pop(i64 %t42)
  ret i64 0
}

define internal i64 @"k.Generator.field_address"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_string_literal(ptr @.string.459, i64 13)
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = call i64 @kern_string_literal(ptr @.string.460, i64 7)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Generator.emit"(i64 %t4, i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.461, i64 23)
  %t14 = load i64, ptr %slot11
  %t15 = call i64 @kern_string_concat(i64 %t13, i64 %t14)
  %t16 = call i64 @kern_string_literal(ptr @.string.462, i64 6)
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = load i64, ptr %slot3
  %t19 = call i64 @kern_string_from_int(i64 %t18)
  %t20 = call i64 @kern_string_concat(i64 %t17, i64 %t19)
  %t21 = call i64 @"k.Generator.emit"(i64 %t12, i64 %t20)
  ret i64 %t21
}

define internal i64 @"k.Generator.load_field"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot8 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = load i64, ptr %slot3
  %t7 = call i64 @"k.Generator.field_address"(i64 %t4, i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.463, i64 14)
  %t11 = load i64, ptr %slot8
  %t12 = call i64 @kern_string_concat(i64 %t10, i64 %t11)
  %t13 = call i64 @"k.Generator.emit"(i64 %t9, i64 %t12)
  ret i64 %t13
}

define internal i64 @"k.Generator.store_field"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot9 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = load i64, ptr %slot3
  %t8 = call i64 @"k.Generator.field_address"(i64 %t5, i64 %t6, i64 %t7)
  store i64 %t8, ptr %slot9
  %t10 = load i64, ptr %slot1
  %t11 = call i64 @kern_string_literal(ptr @.string.464, i64 12)
  %t12 = load i64, ptr %slot4
  %t13 = call i64 @kern_string_concat(i64 %t11, i64 %t12)
  %t14 = call i64 @kern_string_literal(ptr @.string.465, i64 6)
  %t15 = call i64 @kern_string_concat(i64 %t13, i64 %t14)
  %t16 = load i64, ptr %slot9
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = call i64 @"k.Generator.out"(i64 %t10, i64 %t17)
  ret i64 0
}

define internal i64 @"k.Generator.allocate_object"(i64 %p0, i64 %p1) {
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
  %t14 = call i64 @kern_string_literal(ptr @.string.466, i64 13)
  %t15 = call i64 @kern_list_new()
  %t16 = load i64, ptr %slot5
  %t17 = call i64 @kern_string_from_int(i64 %t16)
  call void @kern_list_append(i64 %t15, i64 %t17)
  %t18 = call i64 @"k.Generator.call"(i64 %t13, i64 %t14, i64 %t15)
  ret i64 %t18
}

define internal i64 @"k.Generator.store_local"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_string_literal(ptr @.string.467, i64 12)
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = call i64 @kern_string_literal(ptr @.string.468, i64 6)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = load i64, ptr %slot3
  %t11 = call i64 @kern_string_concat(i64 %t9, i64 %t10)
  %t12 = call i64 @"k.Generator.out"(i64 %t4, i64 %t11)
  ret i64 0
}

define internal i64 @"k.Generator.unwrap_or"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot29 = alloca i64
  %slot36 = alloca i64
  %slot40 = alloca i64
  %slot44 = alloca i64
  %slot48 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr i64, ptr %t5, i64 1
  %t7 = load i64, ptr %t6
  %t8 = call i64 @kern_string_literal(ptr @.string.469, i64 9)
  %t9 = call i64 @"k.starts_with"(i64 %t7, i64 %t8)
  %t10 = xor i64 %t9, 1
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %then.12, label %else.13
then.12:
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.470, i64 41)
  %t17 = load i64, ptr %slot2
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_string_concat(i64 %t16, i64 %t20)
  %t22 = call i64 @"k.Generator.fail"(i64 %t15, i64 %t21)
  br label %end.14
else.13:
  br label %end.14
end.14:
  %t23 = load i64, ptr %slot2
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 1
  %t26 = load i64, ptr %t25
  %t27 = call i64 @kern_string_literal(ptr @.string.471, i64 9)
  %t28 = call i64 @"k.inner_type"(i64 %t26, i64 %t27)
  store i64 %t28, ptr %slot29
  %t30 = load i64, ptr %slot1
  %t31 = load i64, ptr %slot2
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 0
  %t34 = load i64, ptr %t33
  %t35 = call i64 @"k.Generator.load_field"(i64 %t30, i64 %t34, i64 0)
  store i64 %t35, ptr %slot36
  %t37 = load i64, ptr %slot1
  %t38 = load i64, ptr %slot36
  %t39 = call i64 @"k.Generator.truth"(i64 %t37, i64 %t38)
  store i64 %t39, ptr %slot40
  %t41 = load i64, ptr %slot1
  %t42 = call i64 @kern_string_literal(ptr @.string.472, i64 7)
  %t43 = call i64 @"k.Generator.label"(i64 %t41, i64 %t42)
  store i64 %t43, ptr %slot44
  %t45 = load i64, ptr %slot1
  %t46 = call i64 @kern_string_literal(ptr @.string.473, i64 7)
  %t47 = call i64 @"k.Generator.label"(i64 %t45, i64 %t46)
  store i64 %t47, ptr %slot48
  %t49 = load i64, ptr %slot1
  %t50 = load i64, ptr %slot40
  %t51 = load i64, ptr %slot48
  %t52 = load i64, ptr %slot44
  %t53 = call i64 @"k.Generator.conditional"(i64 %t49, i64 %t50, i64 %t51, i64 %t52)
  %t54 = load i64, ptr %slot1
  %t55 = load i64, ptr %slot44
  %t56 = call i64 @"k.Generator.start_block"(i64 %t54, i64 %t55)
  %t57 = load i64, ptr %slot1
  %t58 = call i64 @kern_list_new()
  %t59 = load i64, ptr %slot3
  call void @kern_list_append(i64 %t58, i64 %t59)
  %t60 = call i64 @"k.Generator.block"(i64 %t57, i64 %t58)
  %t61 = load i64, ptr %slot1
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr i64, ptr %t62, i64 15
  %t64 = load i64, ptr %t63
  %t65 = xor i64 %t64, 1
  %t66 = icmp ne i64 %t65, 0
  br i1 %t66, label %then.67, label %else.68
then.67:
  %t70 = load i64, ptr %slot1
  %t71 = call i64 @kern_string_literal(ptr @.string.474, i64 66)
  %t72 = call i64 @"k.Generator.fail"(i64 %t70, i64 %t71)
  br label %end.69
else.68:
  br label %end.69
end.69:
  %t73 = load i64, ptr %slot1
  %t74 = load i64, ptr %slot48
  %t75 = call i64 @"k.Generator.start_block"(i64 %t73, i64 %t74)
  %t76 = load i64, ptr %slot1
  %t77 = load i64, ptr %slot2
  %t78 = inttoptr i64 %t77 to ptr
  %t79 = getelementptr i64, ptr %t78, i64 0
  %t80 = load i64, ptr %t79
  %t81 = call i64 @"k.Generator.load_field"(i64 %t76, i64 %t80, i64 1)
  %t82 = load i64, ptr %slot29
  %t83 = call i64 @kern_allocate(i64 16)
  %t84 = inttoptr i64 %t83 to ptr
  %t85 = getelementptr i64, ptr %t84, i64 0
  store i64 %t81, ptr %t85
  %t86 = inttoptr i64 %t83 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 1
  store i64 %t82, ptr %t87
  ret i64 %t83
}

define internal i64 @"k.Generator.statement"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot27 = alloca i64
  %slot31 = alloca i64
  %slot35 = alloca i64
  %slot39 = alloca i64
  %slot43 = alloca i64
  %slot57 = alloca i64
  %slot61 = alloca i64
  %slot65 = alloca i64
  %slot77 = alloca i64
  %slot81 = alloca i64
  %slot85 = alloca i64
  %slot97 = alloca i64
  %slot112 = alloca i64
  %slot114 = alloca i64
  %slot126 = alloca i64
  %slot130 = alloca i64
  %slot186 = alloca i64
  %slot190 = alloca i64
  %slot194 = alloca i64
  %slot206 = alloca i64
  %slot210 = alloca i64
  %slot214 = alloca i64
  %slot218 = alloca i64
  %slot222 = alloca i64
  %slot232 = alloca i64
  %slot246 = alloca i64
  %slot286 = alloca i64
  %slot290 = alloca i64
  %slot294 = alloca i64
  %slot306 = alloca i64
  %slot310 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr i64, ptr %t4, i64 1
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 16
  %t10 = load i64, ptr %t9
  %t11 = inttoptr i64 %t7 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 16
  store i64 %t6, ptr %t12
  %t13 = load i64, ptr %slot2
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 0
  %t16 = load i64, ptr %t15
  %t18 = inttoptr i64 %t16 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 0
  %t20 = load i64, ptr %t19
  %t23 = icmp eq i64 %t20, 0
  br i1 %t23, label %case.21, label %next.22
case.21:
  %t24 = inttoptr i64 %t16 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 1
  %t26 = load i64, ptr %t25
  store i64 %t26, ptr %slot27
  %t28 = inttoptr i64 %t16 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 2
  %t30 = load i64, ptr %t29
  store i64 %t30, ptr %slot31
  %t32 = inttoptr i64 %t16 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 3
  %t34 = load i64, ptr %t33
  store i64 %t34, ptr %slot35
  %t36 = inttoptr i64 %t16 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 4
  %t38 = load i64, ptr %t37
  store i64 %t38, ptr %slot39
  %t40 = inttoptr i64 %t16 to ptr
  %t41 = getelementptr i64, ptr %t40, i64 5
  %t42 = load i64, ptr %t41
  store i64 %t42, ptr %slot43
  %t44 = load i64, ptr %slot1
  %t45 = load i64, ptr %slot27
  %t46 = load i64, ptr %slot31
  %t47 = load i64, ptr %slot35
  %t48 = load i64, ptr %slot39
  %t49 = load i64, ptr %slot43
  %t50 = call i64 @"k.Generator.bind"(i64 %t44, i64 %t45, i64 %t46, i64 %t47, i64 %t48, i64 %t49)
  br label %matched.17
next.22:
  %t53 = icmp eq i64 %t20, 1
  br i1 %t53, label %case.51, label %next.52
case.51:
  %t54 = inttoptr i64 %t16 to ptr
  %t55 = getelementptr i64, ptr %t54, i64 1
  %t56 = load i64, ptr %t55
  store i64 %t56, ptr %slot57
  %t58 = inttoptr i64 %t16 to ptr
  %t59 = getelementptr i64, ptr %t58, i64 2
  %t60 = load i64, ptr %t59
  store i64 %t60, ptr %slot61
  %t62 = inttoptr i64 %t16 to ptr
  %t63 = getelementptr i64, ptr %t62, i64 3
  %t64 = load i64, ptr %t63
  store i64 %t64, ptr %slot65
  %t66 = load i64, ptr %slot1
  %t67 = load i64, ptr %slot57
  %t68 = load i64, ptr %slot61
  %t69 = load i64, ptr %slot65
  %t70 = call i64 @"k.Generator.assign"(i64 %t66, i64 %t67, i64 %t68, i64 %t69)
  br label %matched.17
next.52:
  %t73 = icmp eq i64 %t20, 2
  br i1 %t73, label %case.71, label %next.72
case.71:
  %t74 = inttoptr i64 %t16 to ptr
  %t75 = getelementptr i64, ptr %t74, i64 1
  %t76 = load i64, ptr %t75
  store i64 %t76, ptr %slot77
  %t78 = inttoptr i64 %t16 to ptr
  %t79 = getelementptr i64, ptr %t78, i64 2
  %t80 = load i64, ptr %t79
  store i64 %t80, ptr %slot81
  %t82 = load i64, ptr %slot1
  %t83 = load i64, ptr %slot77
  %t84 = call i64 @"k.Generator.expression"(i64 %t82, i64 %t83)
  store i64 %t84, ptr %slot85
  %t86 = load i64, ptr %slot81
  %t88 = inttoptr i64 %t86 to ptr
  %t89 = getelementptr i64, ptr %t88, i64 0
  %t90 = load i64, ptr %t89
  %t93 = icmp eq i64 %t90, 1
  br i1 %t93, label %case.91, label %next.92
case.91:
  %t94 = inttoptr i64 %t86 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 1
  %t96 = load i64, ptr %t95
  store i64 %t96, ptr %slot97
  %t98 = load i64, ptr %slot1
  %t99 = load i64, ptr %slot85
  %t100 = load i64, ptr %slot97
  %t101 = call i64 @"k.Generator.unwrap_or"(i64 %t98, i64 %t99, i64 %t100)
  br label %matched.87
next.92:
  %t104 = icmp eq i64 %t90, 0
  br i1 %t104, label %case.102, label %next.103
case.102:
  br label %matched.87
next.103:
  %t105 = call i64 @kern_string_literal(ptr @.string.475, i64 15)
  call void @kern_panic(i64 %t105)
  unreachable
matched.87:
  br label %matched.17
next.72:
  %t108 = icmp eq i64 %t20, 3
  br i1 %t108, label %case.106, label %next.107
case.106:
  %t109 = inttoptr i64 %t16 to ptr
  %t110 = getelementptr i64, ptr %t109, i64 1
  %t111 = load i64, ptr %t110
  store i64 %t111, ptr %slot112
  %t113 = call i64 @kern_string_literal(ptr @.string.476, i64 1)
  store i64 %t113, ptr %slot114
  %t115 = load i64, ptr %slot112
  %t117 = inttoptr i64 %t115 to ptr
  %t118 = getelementptr i64, ptr %t117, i64 0
  %t119 = load i64, ptr %t118
  %t122 = icmp eq i64 %t119, 1
  br i1 %t122, label %case.120, label %next.121
case.120:
  %t123 = inttoptr i64 %t115 to ptr
  %t124 = getelementptr i64, ptr %t123, i64 1
  %t125 = load i64, ptr %t124
  store i64 %t125, ptr %slot126
  %t127 = load i64, ptr %slot1
  %t128 = load i64, ptr %slot126
  %t129 = call i64 @"k.Generator.expression"(i64 %t127, i64 %t128)
  store i64 %t129, ptr %slot130
  %t131 = load i64, ptr %slot1
  %t132 = load i64, ptr %slot1
  %t133 = inttoptr i64 %t132 to ptr
  %t134 = getelementptr i64, ptr %t133, i64 14
  %t135 = load i64, ptr %t134
  %t136 = load i64, ptr %slot130
  %t137 = inttoptr i64 %t136 to ptr
  %t138 = getelementptr i64, ptr %t137, i64 1
  %t139 = load i64, ptr %t138
  %t140 = call i64 @"k.Generator.check"(i64 %t131, i64 %t135, i64 %t139)
  %t141 = load i64, ptr %slot130
  %t142 = inttoptr i64 %t141 to ptr
  %t143 = getelementptr i64, ptr %t142, i64 0
  %t144 = load i64, ptr %t143
  store i64 %t144, ptr %slot114
  br label %matched.116
next.121:
  %t147 = icmp eq i64 %t119, 0
  br i1 %t147, label %case.145, label %next.146
case.145:
  %t148 = load i64, ptr %slot1
  %t149 = inttoptr i64 %t148 to ptr
  %t150 = getelementptr i64, ptr %t149, i64 14
  %t151 = load i64, ptr %t150
  %t152 = call i64 @kern_string_literal(ptr @.string.477, i64 4)
  %t153 = call i64 @kern_string_compare(i64 %t151, i64 %t152)
  %t154 = icmp ne i64 %t153, 0
  %t155 = zext i1 %t154 to i64
  %t156 = icmp ne i64 %t155, 0
  br i1 %t156, label %then.157, label %else.158
then.157:
  %t160 = load i64, ptr %slot1
  %t161 = call i64 @kern_string_literal(ptr @.string.478, i64 15)
  %t162 = load i64, ptr %slot1
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = getelementptr i64, ptr %t163, i64 14
  %t165 = load i64, ptr %t164
  %t166 = call i64 @kern_string_concat(i64 %t161, i64 %t165)
  %t167 = call i64 @"k.Generator.fail"(i64 %t160, i64 %t166)
  br label %end.159
else.158:
  br label %end.159
end.159:
  br label %matched.116
next.146:
  %t168 = call i64 @kern_string_literal(ptr @.string.479, i64 15)
  call void @kern_panic(i64 %t168)
  unreachable
matched.116:
  %t169 = load i64, ptr %slot1
  %t170 = call i64 @kern_string_literal(ptr @.string.480, i64 10)
  %t171 = load i64, ptr %slot114
  %t172 = call i64 @kern_string_concat(i64 %t170, i64 %t171)
  %t173 = call i64 @"k.Generator.out"(i64 %t169, i64 %t172)
  %t174 = load i64, ptr %slot1
  %t175 = inttoptr i64 %t174 to ptr
  %t176 = getelementptr i64, ptr %t175, i64 15
  %t177 = load i64, ptr %t176
  %t178 = inttoptr i64 %t174 to ptr
  %t179 = getelementptr i64, ptr %t178, i64 15
  store i64 1, ptr %t179
  br label %matched.17
next.107:
  %t182 = icmp eq i64 %t20, 4
  br i1 %t182, label %case.180, label %next.181
case.180:
  %t183 = inttoptr i64 %t16 to ptr
  %t184 = getelementptr i64, ptr %t183, i64 1
  %t185 = load i64, ptr %t184
  store i64 %t185, ptr %slot186
  %t187 = inttoptr i64 %t16 to ptr
  %t188 = getelementptr i64, ptr %t187, i64 2
  %t189 = load i64, ptr %t188
  store i64 %t189, ptr %slot190
  %t191 = inttoptr i64 %t16 to ptr
  %t192 = getelementptr i64, ptr %t191, i64 3
  %t193 = load i64, ptr %t192
  store i64 %t193, ptr %slot194
  %t195 = load i64, ptr %slot1
  %t196 = load i64, ptr %slot186
  %t197 = load i64, ptr %slot190
  %t198 = load i64, ptr %slot194
  %t199 = call i64 @"k.Generator.if_statement"(i64 %t195, i64 %t196, i64 %t197, i64 %t198)
  br label %matched.17
next.181:
  %t202 = icmp eq i64 %t20, 5
  br i1 %t202, label %case.200, label %next.201
case.200:
  %t203 = inttoptr i64 %t16 to ptr
  %t204 = getelementptr i64, ptr %t203, i64 1
  %t205 = load i64, ptr %t204
  store i64 %t205, ptr %slot206
  %t207 = inttoptr i64 %t16 to ptr
  %t208 = getelementptr i64, ptr %t207, i64 2
  %t209 = load i64, ptr %t208
  store i64 %t209, ptr %slot210
  %t211 = load i64, ptr %slot1
  %t212 = call i64 @kern_string_literal(ptr @.string.481, i64 5)
  %t213 = call i64 @"k.Generator.label"(i64 %t211, i64 %t212)
  store i64 %t213, ptr %slot214
  %t215 = load i64, ptr %slot1
  %t216 = call i64 @kern_string_literal(ptr @.string.482, i64 4)
  %t217 = call i64 @"k.Generator.label"(i64 %t215, i64 %t216)
  store i64 %t217, ptr %slot218
  %t219 = load i64, ptr %slot1
  %t220 = call i64 @kern_string_literal(ptr @.string.483, i64 4)
  %t221 = call i64 @"k.Generator.label"(i64 %t219, i64 %t220)
  store i64 %t221, ptr %slot222
  %t223 = load i64, ptr %slot1
  %t224 = load i64, ptr %slot214
  %t225 = call i64 @"k.Generator.branch"(i64 %t223, i64 %t224)
  %t226 = load i64, ptr %slot1
  %t227 = load i64, ptr %slot214
  %t228 = call i64 @"k.Generator.start_block"(i64 %t226, i64 %t227)
  %t229 = load i64, ptr %slot1
  %t230 = load i64, ptr %slot206
  %t231 = call i64 @"k.Generator.expression"(i64 %t229, i64 %t230)
  store i64 %t231, ptr %slot232
  %t233 = load i64, ptr %slot1
  %t234 = call i64 @kern_string_literal(ptr @.string.484, i64 4)
  %t235 = load i64, ptr %slot232
  %t236 = inttoptr i64 %t235 to ptr
  %t237 = getelementptr i64, ptr %t236, i64 1
  %t238 = load i64, ptr %t237
  %t239 = call i64 @"k.Generator.check"(i64 %t233, i64 %t234, i64 %t238)
  %t240 = load i64, ptr %slot1
  %t241 = load i64, ptr %slot232
  %t242 = inttoptr i64 %t241 to ptr
  %t243 = getelementptr i64, ptr %t242, i64 0
  %t244 = load i64, ptr %t243
  %t245 = call i64 @"k.Generator.truth"(i64 %t240, i64 %t244)
  store i64 %t245, ptr %slot246
  %t247 = load i64, ptr %slot1
  %t248 = load i64, ptr %slot246
  %t249 = load i64, ptr %slot218
  %t250 = load i64, ptr %slot222
  %t251 = call i64 @"k.Generator.conditional"(i64 %t247, i64 %t248, i64 %t249, i64 %t250)
  %t252 = load i64, ptr %slot1
  %t253 = load i64, ptr %slot218
  %t254 = call i64 @"k.Generator.start_block"(i64 %t252, i64 %t253)
  %t255 = load i64, ptr %slot1
  %t256 = inttoptr i64 %t255 to ptr
  %t257 = getelementptr i64, ptr %t256, i64 11
  %t258 = load i64, ptr %t257
  %t259 = load i64, ptr %slot214
  %t260 = load i64, ptr %slot222
  %t261 = call i64 @kern_allocate(i64 16)
  %t262 = inttoptr i64 %t261 to ptr
  %t263 = getelementptr i64, ptr %t262, i64 0
  store i64 %t259, ptr %t263
  %t264 = inttoptr i64 %t261 to ptr
  %t265 = getelementptr i64, ptr %t264, i64 1
  store i64 %t260, ptr %t265
  call void @kern_list_append(i64 %t258, i64 %t261)
  %t266 = load i64, ptr %slot1
  %t267 = load i64, ptr %slot210
  %t268 = call i64 @"k.Generator.block"(i64 %t266, i64 %t267)
  %t269 = load i64, ptr %slot1
  %t270 = inttoptr i64 %t269 to ptr
  %t271 = getelementptr i64, ptr %t270, i64 11
  %t272 = load i64, ptr %t271
  %t273 = call i64 @kern_list_pop(i64 %t272)
  %t274 = load i64, ptr %slot1
  %t275 = load i64, ptr %slot214
  %t276 = call i64 @"k.Generator.branch"(i64 %t274, i64 %t275)
  %t277 = load i64, ptr %slot1
  %t278 = load i64, ptr %slot222
  %t279 = call i64 @"k.Generator.start_block"(i64 %t277, i64 %t278)
  br label %matched.17
next.201:
  %t282 = icmp eq i64 %t20, 6
  br i1 %t282, label %case.280, label %next.281
case.280:
  %t283 = inttoptr i64 %t16 to ptr
  %t284 = getelementptr i64, ptr %t283, i64 1
  %t285 = load i64, ptr %t284
  store i64 %t285, ptr %slot286
  %t287 = inttoptr i64 %t16 to ptr
  %t288 = getelementptr i64, ptr %t287, i64 2
  %t289 = load i64, ptr %t288
  store i64 %t289, ptr %slot290
  %t291 = inttoptr i64 %t16 to ptr
  %t292 = getelementptr i64, ptr %t291, i64 3
  %t293 = load i64, ptr %t292
  store i64 %t293, ptr %slot294
  %t295 = load i64, ptr %slot1
  %t296 = load i64, ptr %slot286
  %t297 = load i64, ptr %slot290
  %t298 = load i64, ptr %slot294
  %t299 = call i64 @"k.Generator.for_loop"(i64 %t295, i64 %t296, i64 %t297, i64 %t298)
  br label %matched.17
next.281:
  %t302 = icmp eq i64 %t20, 7
  br i1 %t302, label %case.300, label %next.301
case.300:
  %t303 = inttoptr i64 %t16 to ptr
  %t304 = getelementptr i64, ptr %t303, i64 1
  %t305 = load i64, ptr %t304
  store i64 %t305, ptr %slot306
  %t307 = inttoptr i64 %t16 to ptr
  %t308 = getelementptr i64, ptr %t307, i64 2
  %t309 = load i64, ptr %t308
  store i64 %t309, ptr %slot310
  %t311 = load i64, ptr %slot1
  %t312 = load i64, ptr %slot306
  %t313 = load i64, ptr %slot310
  %t314 = call i64 @"k.Generator.match_statement"(i64 %t311, i64 %t312, i64 %t313)
  br label %matched.17
next.301:
  %t317 = icmp eq i64 %t20, 8
  br i1 %t317, label %case.315, label %next.316
case.315:
  %t318 = load i64, ptr %slot1
  %t319 = inttoptr i64 %t318 to ptr
  %t320 = getelementptr i64, ptr %t319, i64 11
  %t321 = load i64, ptr %t320
  %t322 = call i64 @kern_list_length(i64 %t321)
  %t323 = icmp eq i64 %t322, 0
  %t324 = zext i1 %t323 to i64
  %t325 = icmp ne i64 %t324, 0
  br i1 %t325, label %then.326, label %else.327
then.326:
  %t329 = load i64, ptr %slot1
  %t330 = call i64 @kern_string_literal(ptr @.string.485, i64 20)
  %t331 = call i64 @"k.Generator.fail"(i64 %t329, i64 %t330)
  br label %end.328
else.327:
  br label %end.328
end.328:
  %t332 = load i64, ptr %slot1
  %t333 = load i64, ptr %slot1
  %t334 = inttoptr i64 %t333 to ptr
  %t335 = getelementptr i64, ptr %t334, i64 11
  %t336 = load i64, ptr %t335
  %t337 = load i64, ptr %slot1
  %t338 = inttoptr i64 %t337 to ptr
  %t339 = getelementptr i64, ptr %t338, i64 11
  %t340 = load i64, ptr %t339
  %t341 = call i64 @kern_list_length(i64 %t340)
  %t342 = sub i64 %t341, 1
  %t343 = call i64 @kern_list_get(i64 %t336, i64 %t342)
  %t344 = inttoptr i64 %t343 to ptr
  %t345 = getelementptr i64, ptr %t344, i64 1
  %t346 = load i64, ptr %t345
  %t347 = call i64 @"k.Generator.branch"(i64 %t332, i64 %t346)
  br label %matched.17
next.316:
  %t350 = icmp eq i64 %t20, 9
  br i1 %t350, label %case.348, label %next.349
case.348:
  %t351 = load i64, ptr %slot1
  %t352 = inttoptr i64 %t351 to ptr
  %t353 = getelementptr i64, ptr %t352, i64 11
  %t354 = load i64, ptr %t353
  %t355 = call i64 @kern_list_length(i64 %t354)
  %t356 = icmp eq i64 %t355, 0
  %t357 = zext i1 %t356 to i64
  %t358 = icmp ne i64 %t357, 0
  br i1 %t358, label %then.359, label %else.360
then.359:
  %t362 = load i64, ptr %slot1
  %t363 = call i64 @kern_string_literal(ptr @.string.486, i64 23)
  %t364 = call i64 @"k.Generator.fail"(i64 %t362, i64 %t363)
  br label %end.361
else.360:
  br label %end.361
end.361:
  %t365 = load i64, ptr %slot1
  %t366 = load i64, ptr %slot1
  %t367 = inttoptr i64 %t366 to ptr
  %t368 = getelementptr i64, ptr %t367, i64 11
  %t369 = load i64, ptr %t368
  %t370 = load i64, ptr %slot1
  %t371 = inttoptr i64 %t370 to ptr
  %t372 = getelementptr i64, ptr %t371, i64 11
  %t373 = load i64, ptr %t372
  %t374 = call i64 @kern_list_length(i64 %t373)
  %t375 = sub i64 %t374, 1
  %t376 = call i64 @kern_list_get(i64 %t369, i64 %t375)
  %t377 = inttoptr i64 %t376 to ptr
  %t378 = getelementptr i64, ptr %t377, i64 0
  %t379 = load i64, ptr %t378
  %t380 = call i64 @"k.Generator.branch"(i64 %t365, i64 %t379)
  br label %matched.17
next.349:
  %t383 = icmp eq i64 %t20, 10
  br i1 %t383, label %case.381, label %next.382
case.381:
  br label %matched.17
next.382:
  %t384 = call i64 @kern_string_literal(ptr @.string.487, i64 15)
  call void @kern_panic(i64 %t384)
  unreachable
matched.17:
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
  %slot22 = alloca i64
  %slot35 = alloca i64
  %slot36 = alloca i64
  %slot48 = alloca i64
  %slot62 = alloca i64
  %slot63 = alloca i64
  %slot64 = alloca i64
  %slot96 = alloca i64
  %slot148 = alloca i64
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
  %t14 = getelementptr i64, ptr %t13, i64 0
  %t15 = load i64, ptr %t14
  %t18 = icmp eq i64 %t15, 1
  br i1 %t18, label %case.16, label %next.17
case.16:
  %t19 = inttoptr i64 %t11 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 1
  %t21 = load i64, ptr %t20
  store i64 %t21, ptr %slot22
  %t23 = load i64, ptr %slot1
  %t24 = load i64, ptr %slot10
  %t25 = load i64, ptr %slot22
  %t26 = call i64 @"k.Generator.unwrap_or"(i64 %t23, i64 %t24, i64 %t25)
  store i64 %t26, ptr %slot10
  br label %matched.12
next.17:
  %t29 = icmp eq i64 %t15, 0
  br i1 %t29, label %case.27, label %next.28
case.27:
  br label %matched.12
next.28:
  %t30 = call i64 @kern_string_literal(ptr @.string.488, i64 15)
  call void @kern_panic(i64 %t30)
  unreachable
matched.12:
  %t31 = load i64, ptr %slot10
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 1
  %t34 = load i64, ptr %t33
  store i64 %t34, ptr %slot35
  store i64 0, ptr %slot36
  %t37 = load i64, ptr %slot4
  %t39 = inttoptr i64 %t37 to ptr
  %t40 = getelementptr i64, ptr %t39, i64 0
  %t41 = load i64, ptr %t40
  %t44 = icmp eq i64 %t41, 1
  br i1 %t44, label %case.42, label %next.43
case.42:
  %t45 = inttoptr i64 %t37 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 1
  %t47 = load i64, ptr %t46
  store i64 %t47, ptr %slot48
  %t49 = load i64, ptr %slot1
  %t50 = load i64, ptr %slot1
  %t51 = load i64, ptr %slot48
  %t52 = call i64 @"k.Generator.resolve"(i64 %t50, i64 %t51)
  %t53 = load i64, ptr %slot35
  %t54 = call i64 @"k.Generator.check"(i64 %t49, i64 %t52, i64 %t53)
  store i64 %t54, ptr %slot35
  store i64 1, ptr %slot36
  br label %matched.38
next.43:
  %t57 = icmp eq i64 %t41, 0
  br i1 %t57, label %case.55, label %next.56
case.55:
  br label %matched.38
next.56:
  %t58 = call i64 @kern_string_literal(ptr @.string.489, i64 15)
  call void @kern_panic(i64 %t58)
  unreachable
matched.38:
  %t59 = load i64, ptr %slot1
  %t60 = load i64, ptr %slot2
  %t61 = call i64 @"k.Generator.lookup"(i64 %t59, i64 %t60)
  store i64 %t61, ptr %slot62
  %t65 = load i64, ptr %slot62
  %t66 = inttoptr i64 %t65 to ptr
  %t67 = getelementptr i64, ptr %t66, i64 0
  %t68 = load i64, ptr %t67
  store i64 %t68, ptr %slot64
  %t69 = icmp ne i64 %t68, 0
  br i1 %t69, label %right.70, label %logic.71
right.70:
  %t72 = load i64, ptr %slot3
  %t73 = xor i64 %t72, 1
  store i64 %t73, ptr %slot64
  br label %logic.71
logic.71:
  %t74 = load i64, ptr %slot64
  store i64 %t74, ptr %slot63
  %t75 = icmp ne i64 %t74, 0
  br i1 %t75, label %right.76, label %logic.77
right.76:
  %t78 = load i64, ptr %slot36
  %t79 = xor i64 %t78, 1
  store i64 %t79, ptr %slot63
  br label %logic.77
logic.77:
  %t80 = load i64, ptr %slot63
  %t81 = icmp ne i64 %t80, 0
  br i1 %t81, label %then.82, label %else.83
then.82:
  %t85 = load i64, ptr %slot62
  %t87 = inttoptr i64 %t85 to ptr
  %t88 = getelementptr i64, ptr %t87, i64 0
  %t89 = load i64, ptr %t88
  %t92 = icmp eq i64 %t89, 1
  br i1 %t92, label %case.90, label %next.91
case.90:
  %t93 = inttoptr i64 %t85 to ptr
  %t94 = getelementptr i64, ptr %t93, i64 1
  %t95 = load i64, ptr %t94
  store i64 %t95, ptr %slot96
  %t97 = load i64, ptr %slot96
  %t98 = inttoptr i64 %t97 to ptr
  %t99 = getelementptr i64, ptr %t98, i64 2
  %t100 = load i64, ptr %t99
  %t101 = xor i64 %t100, 1
  %t102 = icmp ne i64 %t101, 0
  br i1 %t102, label %then.103, label %else.104
then.103:
  %t106 = load i64, ptr %slot1
  %t107 = load i64, ptr %slot2
  %t108 = call i64 @kern_string_literal(ptr @.string.490, i64 15)
  %t109 = call i64 @kern_string_concat(i64 %t107, i64 %t108)
  %t110 = call i64 @"k.Generator.fail"(i64 %t106, i64 %t109)
  br label %end.105
else.104:
  br label %end.105
end.105:
  %t111 = load i64, ptr %slot1
  %t112 = load i64, ptr %slot96
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr i64, ptr %t113, i64 0
  %t115 = load i64, ptr %t114
  %t116 = load i64, ptr %slot35
  %t117 = call i64 @"k.Generator.check"(i64 %t111, i64 %t115, i64 %t116)
  %t118 = load i64, ptr %slot1
  %t119 = load i64, ptr %slot10
  %t120 = inttoptr i64 %t119 to ptr
  %t121 = getelementptr i64, ptr %t120, i64 0
  %t122 = load i64, ptr %t121
  %t123 = load i64, ptr %slot96
  %t124 = inttoptr i64 %t123 to ptr
  %t125 = getelementptr i64, ptr %t124, i64 1
  %t126 = load i64, ptr %t125
  %t127 = call i64 @"k.Generator.store_local"(i64 %t118, i64 %t122, i64 %t126)
  br label %matched.86
next.91:
  %t130 = icmp eq i64 %t89, 0
  br i1 %t130, label %case.128, label %next.129
case.128:
  br label %matched.86
next.129:
  %t131 = call i64 @kern_string_literal(ptr @.string.491, i64 15)
  call void @kern_panic(i64 %t131)
  unreachable
matched.86:
  ret i64 0
else.83:
  br label %end.84
end.84:
  %t132 = load i64, ptr %slot35
  %t133 = call i64 @kern_string_literal(ptr @.string.492, i64 4)
  %t134 = call i64 @kern_string_compare(i64 %t132, i64 %t133)
  %t135 = icmp eq i64 %t134, 0
  %t136 = zext i1 %t135 to i64
  %t137 = icmp ne i64 %t136, 0
  br i1 %t137, label %then.138, label %else.139
then.138:
  %t141 = load i64, ptr %slot1
  %t142 = load i64, ptr %slot2
  %t143 = call i64 @kern_string_literal(ptr @.string.493, i64 20)
  %t144 = call i64 @kern_string_concat(i64 %t142, i64 %t143)
  %t145 = call i64 @"k.Generator.fail"(i64 %t141, i64 %t144)
  br label %end.140
else.139:
  br label %end.140
end.140:
  %t146 = load i64, ptr %slot1
  %t147 = call i64 @"k.Generator.slot"(i64 %t146)
  store i64 %t147, ptr %slot148
  %t149 = load i64, ptr %slot1
  %t150 = load i64, ptr %slot10
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr i64, ptr %t151, i64 0
  %t153 = load i64, ptr %t152
  %t154 = load i64, ptr %slot148
  %t155 = call i64 @"k.Generator.store_local"(i64 %t149, i64 %t153, i64 %t154)
  %t156 = load i64, ptr %slot1
  %t157 = load i64, ptr %slot2
  %t158 = load i64, ptr %slot35
  %t159 = load i64, ptr %slot148
  %t160 = load i64, ptr %slot3
  %t161 = call i64 @kern_allocate(i64 24)
  %t162 = inttoptr i64 %t161 to ptr
  %t163 = getelementptr i64, ptr %t162, i64 0
  store i64 %t158, ptr %t163
  %t164 = inttoptr i64 %t161 to ptr
  %t165 = getelementptr i64, ptr %t164, i64 1
  store i64 %t159, ptr %t165
  %t166 = inttoptr i64 %t161 to ptr
  %t167 = getelementptr i64, ptr %t166, i64 2
  store i64 %t160, ptr %t167
  %t168 = call i64 @"k.Generator.declare"(i64 %t156, i64 %t157, i64 %t161)
  ret i64 0
}

define internal i64 @"k.Generator.combine"(i64 %p0, i64 %p1, i64 %p2, i64 %p3, i64 %p4) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  store i64 %p4, ptr %slot5
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @kern_string_literal(ptr @.string.494, i64 1)
  %t8 = call i64 @kern_string_compare(i64 %t6, i64 %t7)
  %t9 = icmp eq i64 %t8, 0
  %t10 = zext i1 %t9 to i64
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %then.12, label %else.13
then.12:
  %t15 = load i64, ptr %slot1
  %t16 = load i64, ptr %slot4
  %t17 = load i64, ptr %slot5
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @"k.Generator.check"(i64 %t15, i64 %t16, i64 %t20)
  %t22 = load i64, ptr %slot5
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr i64, ptr %t23, i64 0
  %t25 = load i64, ptr %t24
  ret i64 %t25
else.13:
  br label %end.14
end.14:
  %t26 = load i64, ptr %slot1
  %t27 = load i64, ptr %slot2
  %t28 = call i64 @kern_string_slice(i64 %t27, i64 0, i64 1)
  %t29 = load i64, ptr %slot3
  %t30 = load i64, ptr %slot4
  %t31 = call i64 @kern_allocate(i64 16)
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 0
  store i64 %t29, ptr %t33
  %t34 = inttoptr i64 %t31 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 1
  store i64 %t30, ptr %t35
  %t36 = load i64, ptr %slot5
  %t37 = call i64 @"k.Generator.arithmetic"(i64 %t26, i64 %t28, i64 %t31, i64 %t36)
  %t38 = inttoptr i64 %t37 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 0
  %t40 = load i64, ptr %t39
  ret i64 %t40
}

define internal i64 @"k.Generator.assign"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot23 = alloca i64
  %slot41 = alloca i64
  %slot64 = alloca i64
  %slot86 = alloca i64
  %slot90 = alloca i64
  %slot94 = alloca i64
  %slot102 = alloca i64
  %slot110 = alloca i64
  %slot118 = alloca i64
  %slot138 = alloca i64
  %slot142 = alloca i64
  %slot146 = alloca i64
  %slot150 = alloca i64
  %slot169 = alloca i64
  %slot202 = alloca i64
  %slot234 = alloca i64
  %slot267 = alloca i64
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
  %t11 = getelementptr i64, ptr %t10, i64 0
  %t12 = load i64, ptr %t11
  %t14 = inttoptr i64 %t12 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 0
  %t16 = load i64, ptr %t15
  %t19 = icmp eq i64 %t16, 4
  br i1 %t19, label %case.17, label %next.18
case.17:
  %t20 = inttoptr i64 %t12 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 1
  %t22 = load i64, ptr %t21
  store i64 %t22, ptr %slot23
  %t24 = load i64, ptr %slot1
  %t25 = load i64, ptr %slot23
  %t26 = call i64 @"k.Generator.lookup"(i64 %t24, i64 %t25)
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr i64, ptr %t27, i64 0
  %t29 = load i64, ptr %t28
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %present.32, label %missing.31
missing.31:
  %t33 = load i64, ptr %slot1
  %t34 = call i64 @kern_string_literal(ptr @.string.495, i64 13)
  %t35 = load i64, ptr %slot23
  %t36 = call i64 @kern_string_concat(i64 %t34, i64 %t35)
  %t37 = call i64 @"k.Generator.fail"(i64 %t33, i64 %t36)
  ret i64 %t37
present.32:
  %t38 = inttoptr i64 %t26 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 1
  %t40 = load i64, ptr %t39
  store i64 %t40, ptr %slot41
  %t42 = load i64, ptr %slot41
  %t43 = inttoptr i64 %t42 to ptr
  %t44 = getelementptr i64, ptr %t43, i64 2
  %t45 = load i64, ptr %t44
  %t46 = xor i64 %t45, 1
  %t47 = icmp ne i64 %t46, 0
  br i1 %t47, label %then.48, label %else.49
then.48:
  %t51 = load i64, ptr %slot1
  %t52 = load i64, ptr %slot23
  %t53 = call i64 @kern_string_literal(ptr @.string.496, i64 15)
  %t54 = call i64 @kern_string_concat(i64 %t52, i64 %t53)
  %t55 = call i64 @"k.Generator.fail"(i64 %t51, i64 %t54)
  br label %end.50
else.49:
  br label %end.50
end.50:
  %t56 = load i64, ptr %slot1
  %t57 = call i64 @kern_string_literal(ptr @.string.497, i64 14)
  %t58 = load i64, ptr %slot41
  %t59 = inttoptr i64 %t58 to ptr
  %t60 = getelementptr i64, ptr %t59, i64 1
  %t61 = load i64, ptr %t60
  %t62 = call i64 @kern_string_concat(i64 %t57, i64 %t61)
  %t63 = call i64 @"k.Generator.emit"(i64 %t56, i64 %t62)
  store i64 %t63, ptr %slot64
  %t65 = load i64, ptr %slot1
  %t66 = load i64, ptr %slot1
  %t67 = load i64, ptr %slot3
  %t68 = load i64, ptr %slot64
  %t69 = load i64, ptr %slot41
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr i64, ptr %t70, i64 0
  %t72 = load i64, ptr %t71
  %t73 = load i64, ptr %slot8
  %t74 = call i64 @"k.Generator.combine"(i64 %t66, i64 %t67, i64 %t68, i64 %t72, i64 %t73)
  %t75 = load i64, ptr %slot41
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr i64, ptr %t76, i64 1
  %t78 = load i64, ptr %t77
  %t79 = call i64 @"k.Generator.store_local"(i64 %t65, i64 %t74, i64 %t78)
  br label %matched.13
next.18:
  %t82 = icmp eq i64 %t16, 5
  br i1 %t82, label %case.80, label %next.81
case.80:
  %t83 = inttoptr i64 %t12 to ptr
  %t84 = getelementptr i64, ptr %t83, i64 1
  %t85 = load i64, ptr %t84
  store i64 %t85, ptr %slot86
  %t87 = inttoptr i64 %t12 to ptr
  %t88 = getelementptr i64, ptr %t87, i64 2
  %t89 = load i64, ptr %t88
  store i64 %t89, ptr %slot90
  %t91 = load i64, ptr %slot1
  %t92 = load i64, ptr %slot86
  %t93 = call i64 @"k.Generator.expression"(i64 %t91, i64 %t92)
  store i64 %t93, ptr %slot94
  %t95 = load i64, ptr %slot1
  %t96 = load i64, ptr %slot94
  %t97 = inttoptr i64 %t96 to ptr
  %t98 = getelementptr i64, ptr %t97, i64 1
  %t99 = load i64, ptr %t98
  %t100 = load i64, ptr %slot90
  %t101 = call i64 @"k.Generator.field_index"(i64 %t95, i64 %t99, i64 %t100)
  store i64 %t101, ptr %slot102
  %t103 = load i64, ptr %slot1
  %t104 = load i64, ptr %slot94
  %t105 = inttoptr i64 %t104 to ptr
  %t106 = getelementptr i64, ptr %t105, i64 1
  %t107 = load i64, ptr %t106
  %t108 = load i64, ptr %slot90
  %t109 = call i64 @"k.Generator.field_type"(i64 %t103, i64 %t107, i64 %t108)
  store i64 %t109, ptr %slot110
  %t111 = load i64, ptr %slot1
  %t112 = load i64, ptr %slot94
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr i64, ptr %t113, i64 0
  %t115 = load i64, ptr %t114
  %t116 = load i64, ptr %slot102
  %t117 = call i64 @"k.Generator.load_field"(i64 %t111, i64 %t115, i64 %t116)
  store i64 %t117, ptr %slot118
  %t119 = load i64, ptr %slot1
  %t120 = load i64, ptr %slot94
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr i64, ptr %t121, i64 0
  %t123 = load i64, ptr %t122
  %t124 = load i64, ptr %slot102
  %t125 = load i64, ptr %slot1
  %t126 = load i64, ptr %slot3
  %t127 = load i64, ptr %slot118
  %t128 = load i64, ptr %slot110
  %t129 = load i64, ptr %slot8
  %t130 = call i64 @"k.Generator.combine"(i64 %t125, i64 %t126, i64 %t127, i64 %t128, i64 %t129)
  %t131 = call i64 @"k.Generator.store_field"(i64 %t119, i64 %t123, i64 %t124, i64 %t130)
  br label %matched.13
next.81:
  %t134 = icmp eq i64 %t16, 6
  br i1 %t134, label %case.132, label %next.133
case.132:
  %t135 = inttoptr i64 %t12 to ptr
  %t136 = getelementptr i64, ptr %t135, i64 1
  %t137 = load i64, ptr %t136
  store i64 %t137, ptr %slot138
  %t139 = inttoptr i64 %t12 to ptr
  %t140 = getelementptr i64, ptr %t139, i64 2
  %t141 = load i64, ptr %t140
  store i64 %t141, ptr %slot142
  %t143 = load i64, ptr %slot1
  %t144 = load i64, ptr %slot138
  %t145 = call i64 @"k.Generator.expression"(i64 %t143, i64 %t144)
  store i64 %t145, ptr %slot146
  %t147 = load i64, ptr %slot1
  %t148 = load i64, ptr %slot142
  %t149 = call i64 @"k.Generator.expression"(i64 %t147, i64 %t148)
  store i64 %t149, ptr %slot150
  %t151 = load i64, ptr %slot146
  %t152 = inttoptr i64 %t151 to ptr
  %t153 = getelementptr i64, ptr %t152, i64 1
  %t154 = load i64, ptr %t153
  %t155 = call i64 @kern_string_literal(ptr @.string.498, i64 5)
  %t156 = call i64 @"k.starts_with"(i64 %t154, i64 %t155)
  %t157 = icmp ne i64 %t156, 0
  br i1 %t157, label %then.158, label %else.159
then.158:
  %t161 = load i64, ptr %slot1
  %t162 = call i64 @kern_string_literal(ptr @.string.499, i64 3)
  %t163 = load i64, ptr %slot150
  %t164 = inttoptr i64 %t163 to ptr
  %t165 = getelementptr i64, ptr %t164, i64 1
  %t166 = load i64, ptr %t165
  %t167 = call i64 @"k.Generator.check"(i64 %t161, i64 %t162, i64 %t166)
  %t168 = call i64 @kern_string_literal(ptr @.string.500, i64 1)
  store i64 %t168, ptr %slot169
  %t170 = load i64, ptr %slot3
  %t171 = call i64 @kern_string_literal(ptr @.string.501, i64 1)
  %t172 = call i64 @kern_string_compare(i64 %t170, i64 %t171)
  %t173 = icmp ne i64 %t172, 0
  %t174 = zext i1 %t173 to i64
  %t175 = icmp ne i64 %t174, 0
  br i1 %t175, label %then.176, label %else.177
then.176:
  %t179 = load i64, ptr %slot1
  %t180 = call i64 @kern_string_literal(ptr @.string.502, i64 13)
  %t181 = call i64 @kern_list_new()
  %t182 = load i64, ptr %slot146
  %t183 = inttoptr i64 %t182 to ptr
  %t184 = getelementptr i64, ptr %t183, i64 0
  %t185 = load i64, ptr %t184
  call void @kern_list_append(i64 %t181, i64 %t185)
  %t186 = load i64, ptr %slot150
  %t187 = inttoptr i64 %t186 to ptr
  %t188 = getelementptr i64, ptr %t187, i64 0
  %t189 = load i64, ptr %t188
  call void @kern_list_append(i64 %t181, i64 %t189)
  %t190 = call i64 @"k.Generator.call"(i64 %t179, i64 %t180, i64 %t181)
  store i64 %t190, ptr %slot169
  br label %end.178
else.177:
  br label %end.178
end.178:
  %t191 = load i64, ptr %slot1
  %t192 = load i64, ptr %slot3
  %t193 = load i64, ptr %slot169
  %t194 = load i64, ptr %slot146
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr i64, ptr %t195, i64 1
  %t197 = load i64, ptr %t196
  %t198 = call i64 @kern_string_literal(ptr @.string.503, i64 5)
  %t199 = call i64 @"k.inner_type"(i64 %t197, i64 %t198)
  %t200 = load i64, ptr %slot8
  %t201 = call i64 @"k.Generator.combine"(i64 %t191, i64 %t192, i64 %t193, i64 %t199, i64 %t200)
  store i64 %t201, ptr %slot202
  %t203 = load i64, ptr %slot1
  %t204 = call i64 @kern_string_literal(ptr @.string.504, i64 13)
  %t205 = call i64 @kern_list_new()
  %t206 = load i64, ptr %slot146
  %t207 = inttoptr i64 %t206 to ptr
  %t208 = getelementptr i64, ptr %t207, i64 0
  %t209 = load i64, ptr %t208
  call void @kern_list_append(i64 %t205, i64 %t209)
  %t210 = load i64, ptr %slot150
  %t211 = inttoptr i64 %t210 to ptr
  %t212 = getelementptr i64, ptr %t211, i64 0
  %t213 = load i64, ptr %t212
  call void @kern_list_append(i64 %t205, i64 %t213)
  %t214 = load i64, ptr %slot202
  call void @kern_list_append(i64 %t205, i64 %t214)
  %t215 = call i64 @"k.Generator.call"(i64 %t203, i64 %t204, i64 %t205)
  br label %end.160
else.159:
  %t216 = load i64, ptr %slot146
  %t217 = inttoptr i64 %t216 to ptr
  %t218 = getelementptr i64, ptr %t217, i64 1
  %t219 = load i64, ptr %t218
  %t220 = call i64 @kern_string_literal(ptr @.string.505, i64 4)
  %t221 = call i64 @"k.starts_with"(i64 %t219, i64 %t220)
  %t222 = icmp ne i64 %t221, 0
  br i1 %t222, label %then.223, label %else.224
then.223:
  %t226 = load i64, ptr %slot1
  %t227 = call i64 @kern_string_literal(ptr @.string.506, i64 6)
  %t228 = load i64, ptr %slot150
  %t229 = inttoptr i64 %t228 to ptr
  %t230 = getelementptr i64, ptr %t229, i64 1
  %t231 = load i64, ptr %t230
  %t232 = call i64 @"k.Generator.check"(i64 %t226, i64 %t227, i64 %t231)
  %t233 = call i64 @kern_string_literal(ptr @.string.507, i64 1)
  store i64 %t233, ptr %slot234
  %t235 = load i64, ptr %slot3
  %t236 = call i64 @kern_string_literal(ptr @.string.508, i64 1)
  %t237 = call i64 @kern_string_compare(i64 %t235, i64 %t236)
  %t238 = icmp ne i64 %t237, 0
  %t239 = zext i1 %t238 to i64
  %t240 = icmp ne i64 %t239, 0
  br i1 %t240, label %then.241, label %else.242
then.241:
  %t244 = load i64, ptr %slot1
  %t245 = call i64 @kern_string_literal(ptr @.string.509, i64 12)
  %t246 = call i64 @kern_list_new()
  %t247 = load i64, ptr %slot146
  %t248 = inttoptr i64 %t247 to ptr
  %t249 = getelementptr i64, ptr %t248, i64 0
  %t250 = load i64, ptr %t249
  call void @kern_list_append(i64 %t246, i64 %t250)
  %t251 = load i64, ptr %slot150
  %t252 = inttoptr i64 %t251 to ptr
  %t253 = getelementptr i64, ptr %t252, i64 0
  %t254 = load i64, ptr %t253
  call void @kern_list_append(i64 %t246, i64 %t254)
  %t255 = call i64 @"k.Generator.call"(i64 %t244, i64 %t245, i64 %t246)
  store i64 %t255, ptr %slot234
  br label %end.243
else.242:
  br label %end.243
end.243:
  %t256 = load i64, ptr %slot1
  %t257 = load i64, ptr %slot3
  %t258 = load i64, ptr %slot234
  %t259 = load i64, ptr %slot146
  %t260 = inttoptr i64 %t259 to ptr
  %t261 = getelementptr i64, ptr %t260, i64 1
  %t262 = load i64, ptr %t261
  %t263 = call i64 @kern_string_literal(ptr @.string.510, i64 4)
  %t264 = call i64 @"k.inner_type"(i64 %t262, i64 %t263)
  %t265 = load i64, ptr %slot8
  %t266 = call i64 @"k.Generator.combine"(i64 %t256, i64 %t257, i64 %t258, i64 %t264, i64 %t265)
  store i64 %t266, ptr %slot267
  %t268 = load i64, ptr %slot1
  %t269 = call i64 @kern_string_literal(ptr @.string.511, i64 12)
  %t270 = call i64 @kern_list_new()
  %t271 = load i64, ptr %slot146
  %t272 = inttoptr i64 %t271 to ptr
  %t273 = getelementptr i64, ptr %t272, i64 0
  %t274 = load i64, ptr %t273
  call void @kern_list_append(i64 %t270, i64 %t274)
  %t275 = load i64, ptr %slot150
  %t276 = inttoptr i64 %t275 to ptr
  %t277 = getelementptr i64, ptr %t276, i64 0
  %t278 = load i64, ptr %t277
  call void @kern_list_append(i64 %t270, i64 %t278)
  %t279 = load i64, ptr %slot267
  call void @kern_list_append(i64 %t270, i64 %t279)
  %t280 = call i64 @"k.Generator.call"(i64 %t268, i64 %t269, i64 %t270)
  br label %end.225
else.224:
  %t281 = load i64, ptr %slot1
  %t282 = call i64 @kern_string_literal(ptr @.string.512, i64 13)
  %t283 = load i64, ptr %slot146
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = getelementptr i64, ptr %t284, i64 1
  %t286 = load i64, ptr %t285
  %t287 = call i64 @kern_string_concat(i64 %t282, i64 %t286)
  %t288 = call i64 @"k.Generator.fail"(i64 %t281, i64 %t287)
  br label %end.225
end.225:
  br label %end.160
end.160:
  br label %matched.13
next.133:
  br i1 true, label %case.289, label %next.290
case.289:
  %t291 = load i64, ptr %slot1
  %t292 = call i64 @kern_string_literal(ptr @.string.513, i64 32)
  %t293 = call i64 @"k.Generator.fail"(i64 %t291, i64 %t292)
  br label %matched.13
next.290:
  %t294 = call i64 @kern_string_literal(ptr @.string.514, i64 15)
  call void @kern_panic(i64 %t294)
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
  %t10 = call i64 @kern_string_literal(ptr @.string.515, i64 4)
  %t11 = load i64, ptr %slot8
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 1
  %t14 = load i64, ptr %t13
  %t15 = call i64 @"k.Generator.check"(i64 %t9, i64 %t10, i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = load i64, ptr %slot8
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 0
  %t20 = load i64, ptr %t19
  %t21 = call i64 @"k.Generator.truth"(i64 %t16, i64 %t20)
  store i64 %t21, ptr %slot22
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @kern_string_literal(ptr @.string.516, i64 4)
  %t25 = call i64 @"k.Generator.label"(i64 %t23, i64 %t24)
  store i64 %t25, ptr %slot26
  %t27 = load i64, ptr %slot1
  %t28 = call i64 @kern_string_literal(ptr @.string.517, i64 4)
  %t29 = call i64 @"k.Generator.label"(i64 %t27, i64 %t28)
  store i64 %t29, ptr %slot30
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @kern_string_literal(ptr @.string.518, i64 3)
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
  %t48 = getelementptr i64, ptr %t47, i64 15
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
  %t62 = getelementptr i64, ptr %t61, i64 15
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
  %t83 = call i64 @kern_string_literal(ptr @.string.519, i64 13)
  %t84 = call i64 @"k.Generator.out"(i64 %t82, i64 %t83)
  %t85 = load i64, ptr %slot1
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 15
  %t88 = load i64, ptr %t87
  %t89 = inttoptr i64 %t85 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 15
  store i64 1, ptr %t90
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
  %slot7 = alloca i64
  %slot9 = alloca i64
  %slot11 = alloca i64
  %slot13 = alloca i64
  %slot14 = alloca i64
  %slot29 = alloca i64
  %slot33 = alloca i64
  %slot37 = alloca i64
  %slot41 = alloca i64
  %slot52 = alloca i64
  %slot77 = alloca i64
  %slot123 = alloca i64
  %slot127 = alloca i64
  %slot131 = alloca i64
  %slot135 = alloca i64
  %slot147 = alloca i64
  %slot149 = alloca i64
  %slot169 = alloca i64
  %slot179 = alloca i64
  %slot197 = alloca i64
  %slot254 = alloca i64
  %slot262 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @"k.Generator.slot"(i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = call i64 @kern_string_literal(ptr @.string.520, i64 0)
  store i64 %t8, ptr %slot9
  %t10 = call i64 @kern_string_literal(ptr @.string.521, i64 3)
  store i64 %t10, ptr %slot11
  %t12 = call i64 @kern_string_literal(ptr @.string.522, i64 0)
  store i64 %t12, ptr %slot13
  store i64 0, ptr %slot14
  %t15 = load i64, ptr %slot3
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 0
  %t18 = load i64, ptr %t17
  %t20 = inttoptr i64 %t18 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 0
  %t22 = load i64, ptr %t21
  %t25 = icmp eq i64 %t22, 10
  br i1 %t25, label %case.23, label %next.24
case.23:
  %t26 = inttoptr i64 %t18 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 1
  %t28 = load i64, ptr %t27
  store i64 %t28, ptr %slot29
  %t30 = inttoptr i64 %t18 to ptr
  %t31 = getelementptr i64, ptr %t30, i64 2
  %t32 = load i64, ptr %t31
  store i64 %t32, ptr %slot33
  %t34 = inttoptr i64 %t18 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 3
  %t36 = load i64, ptr %t35
  store i64 %t36, ptr %slot37
  %t38 = load i64, ptr %slot1
  %t39 = load i64, ptr %slot29
  %t40 = call i64 @"k.Generator.expression"(i64 %t38, i64 %t39)
  store i64 %t40, ptr %slot41
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @kern_string_literal(ptr @.string.523, i64 3)
  %t44 = load i64, ptr %slot41
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 1
  %t47 = load i64, ptr %t46
  %t48 = call i64 @"k.Generator.check"(i64 %t42, i64 %t43, i64 %t47)
  %t49 = load i64, ptr %slot1
  %t50 = load i64, ptr %slot33
  %t51 = call i64 @"k.Generator.expression"(i64 %t49, i64 %t50)
  store i64 %t51, ptr %slot52
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @kern_string_literal(ptr @.string.524, i64 3)
  %t55 = load i64, ptr %slot52
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = getelementptr i64, ptr %t56, i64 1
  %t58 = load i64, ptr %t57
  %t59 = call i64 @"k.Generator.check"(i64 %t53, i64 %t54, i64 %t58)
  %t60 = load i64, ptr %slot1
  %t61 = load i64, ptr %slot41
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr i64, ptr %t62, i64 0
  %t64 = load i64, ptr %t63
  %t65 = load i64, ptr %slot7
  %t66 = call i64 @"k.Generator.store_local"(i64 %t60, i64 %t64, i64 %t65)
  %t67 = load i64, ptr %slot52
  %t68 = inttoptr i64 %t67 to ptr
  %t69 = getelementptr i64, ptr %t68, i64 0
  %t70 = load i64, ptr %t69
  store i64 %t70, ptr %slot9
  %t71 = load i64, ptr %slot37
  store i64 %t71, ptr %slot14
  br label %matched.19
next.24:
  br i1 true, label %case.72, label %next.73
case.72:
  %t74 = load i64, ptr %slot1
  %t75 = load i64, ptr %slot3
  %t76 = call i64 @"k.Generator.expression"(i64 %t74, i64 %t75)
  store i64 %t76, ptr %slot77
  %t78 = load i64, ptr %slot77
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr i64, ptr %t79, i64 1
  %t81 = load i64, ptr %t80
  %t82 = call i64 @kern_string_literal(ptr @.string.525, i64 5)
  %t83 = call i64 @"k.starts_with"(i64 %t81, i64 %t82)
  %t84 = xor i64 %t83, 1
  %t85 = icmp ne i64 %t84, 0
  br i1 %t85, label %then.86, label %else.87
then.86:
  %t89 = load i64, ptr %slot1
  %t90 = call i64 @kern_string_literal(ptr @.string.526, i64 17)
  %t91 = load i64, ptr %slot77
  %t92 = inttoptr i64 %t91 to ptr
  %t93 = getelementptr i64, ptr %t92, i64 1
  %t94 = load i64, ptr %t93
  %t95 = call i64 @kern_string_concat(i64 %t90, i64 %t94)
  %t96 = call i64 @"k.Generator.fail"(i64 %t89, i64 %t95)
  br label %end.88
else.87:
  br label %end.88
end.88:
  %t97 = load i64, ptr %slot77
  %t98 = inttoptr i64 %t97 to ptr
  %t99 = getelementptr i64, ptr %t98, i64 1
  %t100 = load i64, ptr %t99
  %t101 = call i64 @kern_string_literal(ptr @.string.527, i64 5)
  %t102 = call i64 @"k.inner_type"(i64 %t100, i64 %t101)
  store i64 %t102, ptr %slot11
  %t103 = load i64, ptr %slot1
  %t104 = call i64 @kern_string_literal(ptr @.string.528, i64 1)
  %t105 = load i64, ptr %slot7
  %t106 = call i64 @"k.Generator.store_local"(i64 %t103, i64 %t104, i64 %t105)
  %t107 = load i64, ptr %slot1
  %t108 = call i64 @kern_string_literal(ptr @.string.529, i64 16)
  %t109 = call i64 @kern_list_new()
  %t110 = load i64, ptr %slot77
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr i64, ptr %t111, i64 0
  %t113 = load i64, ptr %t112
  call void @kern_list_append(i64 %t109, i64 %t113)
  %t114 = call i64 @"k.Generator.call"(i64 %t107, i64 %t108, i64 %t109)
  store i64 %t114, ptr %slot9
  %t115 = load i64, ptr %slot77
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = getelementptr i64, ptr %t116, i64 0
  %t118 = load i64, ptr %t117
  store i64 %t118, ptr %slot13
  br label %matched.19
next.73:
  %t119 = call i64 @kern_string_literal(ptr @.string.530, i64 15)
  call void @kern_panic(i64 %t119)
  unreachable
matched.19:
  %t120 = load i64, ptr %slot1
  %t121 = call i64 @kern_string_literal(ptr @.string.531, i64 3)
  %t122 = call i64 @"k.Generator.label"(i64 %t120, i64 %t121)
  store i64 %t122, ptr %slot123
  %t124 = load i64, ptr %slot1
  %t125 = call i64 @kern_string_literal(ptr @.string.532, i64 4)
  %t126 = call i64 @"k.Generator.label"(i64 %t124, i64 %t125)
  store i64 %t126, ptr %slot127
  %t128 = load i64, ptr %slot1
  %t129 = call i64 @kern_string_literal(ptr @.string.533, i64 4)
  %t130 = call i64 @"k.Generator.label"(i64 %t128, i64 %t129)
  store i64 %t130, ptr %slot131
  %t132 = load i64, ptr %slot1
  %t133 = call i64 @kern_string_literal(ptr @.string.534, i64 4)
  %t134 = call i64 @"k.Generator.label"(i64 %t132, i64 %t133)
  store i64 %t134, ptr %slot135
  %t136 = load i64, ptr %slot1
  %t137 = load i64, ptr %slot123
  %t138 = call i64 @"k.Generator.branch"(i64 %t136, i64 %t137)
  %t139 = load i64, ptr %slot1
  %t140 = load i64, ptr %slot123
  %t141 = call i64 @"k.Generator.start_block"(i64 %t139, i64 %t140)
  %t142 = load i64, ptr %slot1
  %t143 = call i64 @kern_string_literal(ptr @.string.535, i64 14)
  %t144 = load i64, ptr %slot7
  %t145 = call i64 @kern_string_concat(i64 %t143, i64 %t144)
  %t146 = call i64 @"k.Generator.emit"(i64 %t142, i64 %t145)
  store i64 %t146, ptr %slot147
  %t148 = call i64 @kern_string_literal(ptr @.string.536, i64 3)
  store i64 %t148, ptr %slot149
  %t150 = load i64, ptr %slot14
  %t151 = icmp ne i64 %t150, 0
  br i1 %t151, label %then.152, label %else.153
then.152:
  %t155 = call i64 @kern_string_literal(ptr @.string.537, i64 3)
  store i64 %t155, ptr %slot149
  br label %end.154
else.153:
  br label %end.154
end.154:
  %t156 = load i64, ptr %slot1
  %t157 = call i64 @kern_string_literal(ptr @.string.538, i64 5)
  %t158 = load i64, ptr %slot149
  %t159 = call i64 @kern_string_concat(i64 %t157, i64 %t158)
  %t160 = call i64 @kern_string_literal(ptr @.string.539, i64 5)
  %t161 = call i64 @kern_string_concat(i64 %t159, i64 %t160)
  %t162 = load i64, ptr %slot147
  %t163 = call i64 @kern_string_concat(i64 %t161, i64 %t162)
  %t164 = call i64 @kern_string_literal(ptr @.string.540, i64 2)
  %t165 = call i64 @kern_string_concat(i64 %t163, i64 %t164)
  %t166 = load i64, ptr %slot9
  %t167 = call i64 @kern_string_concat(i64 %t165, i64 %t166)
  %t168 = call i64 @"k.Generator.emit"(i64 %t156, i64 %t167)
  store i64 %t168, ptr %slot169
  %t170 = load i64, ptr %slot1
  %t171 = load i64, ptr %slot169
  %t172 = load i64, ptr %slot127
  %t173 = load i64, ptr %slot135
  %t174 = call i64 @"k.Generator.conditional"(i64 %t170, i64 %t171, i64 %t172, i64 %t173)
  %t175 = load i64, ptr %slot1
  %t176 = load i64, ptr %slot127
  %t177 = call i64 @"k.Generator.start_block"(i64 %t175, i64 %t176)
  %t178 = load i64, ptr %slot147
  store i64 %t178, ptr %slot179
  %t180 = load i64, ptr %slot13
  %t181 = call i64 @kern_string_literal(ptr @.string.541, i64 0)
  %t182 = call i64 @kern_string_compare(i64 %t180, i64 %t181)
  %t183 = icmp ne i64 %t182, 0
  %t184 = zext i1 %t183 to i64
  %t185 = icmp ne i64 %t184, 0
  br i1 %t185, label %then.186, label %else.187
then.186:
  %t189 = load i64, ptr %slot1
  %t190 = call i64 @kern_string_literal(ptr @.string.542, i64 13)
  %t191 = call i64 @kern_list_new()
  %t192 = load i64, ptr %slot13
  call void @kern_list_append(i64 %t191, i64 %t192)
  %t193 = load i64, ptr %slot147
  call void @kern_list_append(i64 %t191, i64 %t193)
  %t194 = call i64 @"k.Generator.call"(i64 %t189, i64 %t190, i64 %t191)
  store i64 %t194, ptr %slot179
  br label %end.188
else.187:
  br label %end.188
end.188:
  %t195 = load i64, ptr %slot1
  %t196 = call i64 @"k.Generator.slot"(i64 %t195)
  store i64 %t196, ptr %slot197
  %t198 = load i64, ptr %slot1
  %t199 = load i64, ptr %slot179
  %t200 = load i64, ptr %slot197
  %t201 = call i64 @"k.Generator.store_local"(i64 %t198, i64 %t199, i64 %t200)
  %t202 = load i64, ptr %slot1
  %t203 = inttoptr i64 %t202 to ptr
  %t204 = getelementptr i64, ptr %t203, i64 10
  %t205 = load i64, ptr %t204
  %t206 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t205, i64 %t206)
  %t207 = load i64, ptr %slot1
  %t208 = load i64, ptr %slot2
  %t209 = load i64, ptr %slot11
  %t210 = load i64, ptr %slot197
  %t211 = call i64 @kern_allocate(i64 24)
  %t212 = inttoptr i64 %t211 to ptr
  %t213 = getelementptr i64, ptr %t212, i64 0
  store i64 %t209, ptr %t213
  %t214 = inttoptr i64 %t211 to ptr
  %t215 = getelementptr i64, ptr %t214, i64 1
  store i64 %t210, ptr %t215
  %t216 = inttoptr i64 %t211 to ptr
  %t217 = getelementptr i64, ptr %t216, i64 2
  store i64 0, ptr %t217
  %t218 = call i64 @"k.Generator.declare"(i64 %t207, i64 %t208, i64 %t211)
  %t219 = load i64, ptr %slot1
  %t220 = inttoptr i64 %t219 to ptr
  %t221 = getelementptr i64, ptr %t220, i64 11
  %t222 = load i64, ptr %t221
  %t223 = load i64, ptr %slot131
  %t224 = load i64, ptr %slot135
  %t225 = call i64 @kern_allocate(i64 16)
  %t226 = inttoptr i64 %t225 to ptr
  %t227 = getelementptr i64, ptr %t226, i64 0
  store i64 %t223, ptr %t227
  %t228 = inttoptr i64 %t225 to ptr
  %t229 = getelementptr i64, ptr %t228, i64 1
  store i64 %t224, ptr %t229
  call void @kern_list_append(i64 %t222, i64 %t225)
  %t230 = load i64, ptr %slot1
  %t231 = load i64, ptr %slot4
  %t232 = call i64 @"k.Generator.block"(i64 %t230, i64 %t231)
  %t233 = load i64, ptr %slot1
  %t234 = inttoptr i64 %t233 to ptr
  %t235 = getelementptr i64, ptr %t234, i64 11
  %t236 = load i64, ptr %t235
  %t237 = call i64 @kern_list_pop(i64 %t236)
  %t238 = load i64, ptr %slot1
  %t239 = inttoptr i64 %t238 to ptr
  %t240 = getelementptr i64, ptr %t239, i64 10
  %t241 = load i64, ptr %t240
  %t242 = call i64 @kern_list_pop(i64 %t241)
  %t243 = load i64, ptr %slot1
  %t244 = load i64, ptr %slot131
  %t245 = call i64 @"k.Generator.branch"(i64 %t243, i64 %t244)
  %t246 = load i64, ptr %slot1
  %t247 = load i64, ptr %slot131
  %t248 = call i64 @"k.Generator.start_block"(i64 %t246, i64 %t247)
  %t249 = load i64, ptr %slot1
  %t250 = call i64 @kern_string_literal(ptr @.string.543, i64 14)
  %t251 = load i64, ptr %slot7
  %t252 = call i64 @kern_string_concat(i64 %t250, i64 %t251)
  %t253 = call i64 @"k.Generator.emit"(i64 %t249, i64 %t252)
  store i64 %t253, ptr %slot254
  %t255 = load i64, ptr %slot1
  %t256 = call i64 @kern_string_literal(ptr @.string.544, i64 8)
  %t257 = load i64, ptr %slot254
  %t258 = call i64 @kern_string_concat(i64 %t256, i64 %t257)
  %t259 = call i64 @kern_string_literal(ptr @.string.545, i64 3)
  %t260 = call i64 @kern_string_concat(i64 %t258, i64 %t259)
  %t261 = call i64 @"k.Generator.emit"(i64 %t255, i64 %t260)
  store i64 %t261, ptr %slot262
  %t263 = load i64, ptr %slot1
  %t264 = load i64, ptr %slot262
  %t265 = load i64, ptr %slot7
  %t266 = call i64 @"k.Generator.store_local"(i64 %t263, i64 %t264, i64 %t265)
  %t267 = load i64, ptr %slot1
  %t268 = load i64, ptr %slot123
  %t269 = call i64 @"k.Generator.branch"(i64 %t267, i64 %t268)
  %t270 = load i64, ptr %slot1
  %t271 = load i64, ptr %slot135
  %t272 = call i64 @"k.Generator.start_block"(i64 %t270, i64 %t271)
  ret i64 0
}

define internal i64 @"k.Generator.cases_of"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot40 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr i64, ptr %t4, i64 2
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot2
  %t8 = call i64 @kern_map_contains(i64 %t6, i64 %t7)
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 2
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot2
  %t18 = call i64 @kern_map_get(i64 %t16, i64 %t17)
  ret i64 %t18
else.11:
  br label %end.12
end.12:
  %t19 = load i64, ptr %slot2
  %t20 = call i64 @kern_string_literal(ptr @.string.546, i64 9)
  %t21 = call i64 @"k.starts_with"(i64 %t19, i64 %t20)
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %then.23, label %else.24
then.23:
  %t26 = call i64 @kern_string_literal(ptr @.string.547, i64 5)
  %t27 = load i64, ptr %slot2
  %t28 = call i64 @kern_string_literal(ptr @.string.548, i64 9)
  %t29 = call i64 @"k.inner_type"(i64 %t27, i64 %t28)
  %t30 = call i64 @kern_allocate(i64 8)
  %t31 = inttoptr i64 %t30 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 0
  store i64 0, ptr %t32
  %t33 = call i64 @kern_allocate(i64 24)
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 0
  store i64 %t26, ptr %t35
  %t36 = inttoptr i64 %t33 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 1
  store i64 %t29, ptr %t37
  %t38 = inttoptr i64 %t33 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 2
  store i64 %t30, ptr %t39
  store i64 %t33, ptr %slot40
  %t41 = call i64 @kern_list_new()
  %t42 = call i64 @kern_string_literal(ptr @.string.549, i64 7)
  %t43 = call i64 @kern_list_new()
  %t44 = call i64 @kern_allocate(i64 16)
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 0
  store i64 %t42, ptr %t46
  %t47 = inttoptr i64 %t44 to ptr
  %t48 = getelementptr i64, ptr %t47, i64 1
  store i64 %t43, ptr %t48
  call void @kern_list_append(i64 %t41, i64 %t44)
  %t49 = call i64 @kern_string_literal(ptr @.string.550, i64 7)
  %t50 = call i64 @kern_list_new()
  %t51 = load i64, ptr %slot40
  call void @kern_list_append(i64 %t50, i64 %t51)
  %t52 = call i64 @kern_allocate(i64 16)
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr i64, ptr %t53, i64 0
  store i64 %t49, ptr %t54
  %t55 = inttoptr i64 %t52 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 1
  store i64 %t50, ptr %t56
  call void @kern_list_append(i64 %t41, i64 %t52)
  ret i64 %t41
else.24:
  br label %end.25
end.25:
  %t57 = load i64, ptr %slot1
  %t58 = load i64, ptr %slot2
  %t59 = call i64 @kern_string_literal(ptr @.string.551, i64 13)
  %t60 = call i64 @kern_string_concat(i64 %t58, i64 %t59)
  %t61 = call i64 @"k.Generator.fail"(i64 %t57, i64 %t60)
  %t62 = call i64 @kern_list_new()
  ret i64 %t62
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
  %t19 = getelementptr i64, ptr %t18, i64 0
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
  %t34 = call i64 @kern_string_literal(ptr @.string.552, i64 13)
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
  %slot113 = alloca i64
  %slot117 = alloca i64
  %slot142 = alloca i64
  %slot149 = alloca i64
  %slot150 = alloca i64
  %slot182 = alloca i64
  %slot205 = alloca i64
  %slot214 = alloca i64
  %slot247 = alloca i64
  %slot251 = alloca i64
  %slot257 = alloca i64
  %slot270 = alloca i64
  %slot271 = alloca i64
  %slot280 = alloca i64
  %slot307 = alloca i64
  %slot316 = alloca i64
  %slot325 = alloca i64
  %slot328 = alloca i64
  %slot362 = alloca i64
  %slot381 = alloca i64
  %slot382 = alloca i64
  %slot395 = alloca i64
  %slot396 = alloca i64
  %slot406 = alloca i64
  %slot443 = alloca i64
  %slot463 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @"k.Generator.expression"(i64 %t4, i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @kern_string_literal(ptr @.string.553, i64 7)
  %t10 = call i64 @"k.Generator.label"(i64 %t8, i64 %t9)
  store i64 %t10, ptr %slot11
  %t13 = load i64, ptr %slot1
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 2
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot7
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_map_contains(i64 %t16, i64 %t20)
  store i64 %t21, ptr %slot12
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %logic.24, label %right.23
right.23:
  %t25 = load i64, ptr %slot7
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 1
  %t28 = load i64, ptr %t27
  %t29 = call i64 @kern_string_literal(ptr @.string.554, i64 9)
  %t30 = call i64 @"k.starts_with"(i64 %t28, i64 %t29)
  store i64 %t30, ptr %slot12
  br label %logic.24
logic.24:
  %t31 = load i64, ptr %slot12
  store i64 %t31, ptr %slot32
  %t33 = call i64 @kern_list_new()
  store i64 %t33, ptr %slot34
  %t35 = call i64 @kern_string_literal(ptr @.string.555, i64 0)
  store i64 %t35, ptr %slot36
  %t37 = load i64, ptr %slot32
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = load i64, ptr %slot1
  %t43 = load i64, ptr %slot7
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  %t46 = load i64, ptr %t45
  %t47 = call i64 @"k.Generator.cases_of"(i64 %t42, i64 %t46)
  store i64 %t47, ptr %slot34
  %t48 = load i64, ptr %slot1
  %t49 = load i64, ptr %slot7
  %t50 = inttoptr i64 %t49 to ptr
  %t51 = getelementptr i64, ptr %t50, i64 0
  %t52 = load i64, ptr %t51
  %t53 = call i64 @"k.Generator.load_field"(i64 %t48, i64 %t52, i64 0)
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
  %t70 = call i64 @kern_string_literal(ptr @.string.556, i64 4)
  %t71 = call i64 @"k.Generator.label"(i64 %t69, i64 %t70)
  store i64 %t71, ptr %slot72
  %t73 = load i64, ptr %slot1
  %t74 = call i64 @kern_string_literal(ptr @.string.557, i64 4)
  %t75 = call i64 @"k.Generator.label"(i64 %t73, i64 %t74)
  store i64 %t75, ptr %slot76
  %t77 = call i64 @kern_list_new()
  store i64 %t77, ptr %slot78
  %t79 = call i64 @kern_list_new()
  store i64 %t79, ptr %slot80
  %t81 = call i64 @kern_list_new()
  store i64 %t81, ptr %slot82
  %t84 = load i64, ptr %slot68
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = getelementptr i64, ptr %t85, i64 0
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
  %t100 = getelementptr i64, ptr %t99, i64 0
  %t101 = load i64, ptr %t100
  %t104 = icmp eq i64 %t101, 0
  br i1 %t104, label %case.102, label %next.103
case.102:
  store i64 1, ptr %slot55
  %t105 = load i64, ptr %slot82
  %t106 = call i64 @kern_string_literal(ptr @.string.558, i64 4)
  call void @kern_list_append(i64 %t105, i64 %t106)
  br label %matched.98
next.103:
  %t109 = icmp eq i64 %t101, 1
  br i1 %t109, label %case.107, label %next.108
case.107:
  %t110 = inttoptr i64 %t97 to ptr
  %t111 = getelementptr i64, ptr %t110, i64 1
  %t112 = load i64, ptr %t111
  store i64 %t112, ptr %slot113
  %t114 = inttoptr i64 %t97 to ptr
  %t115 = getelementptr i64, ptr %t114, i64 2
  %t116 = load i64, ptr %t115
  store i64 %t116, ptr %slot117
  %t118 = load i64, ptr %slot32
  %t119 = xor i64 %t118, 1
  %t120 = icmp ne i64 %t119, 0
  br i1 %t120, label %then.121, label %else.122
then.121:
  %t124 = load i64, ptr %slot1
  %t125 = load i64, ptr %slot113
  %t126 = call i64 @kern_string_literal(ptr @.string.559, i64 18)
  %t127 = call i64 @kern_string_concat(i64 %t125, i64 %t126)
  %t128 = load i64, ptr %slot7
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = getelementptr i64, ptr %t129, i64 1
  %t131 = load i64, ptr %t130
  %t132 = call i64 @kern_string_concat(i64 %t127, i64 %t131)
  %t133 = call i64 @"k.Generator.fail"(i64 %t124, i64 %t132)
  br label %end.123
else.122:
  br label %end.123
end.123:
  %t134 = load i64, ptr %slot1
  %t135 = load i64, ptr %slot34
  %t136 = load i64, ptr %slot7
  %t137 = inttoptr i64 %t136 to ptr
  %t138 = getelementptr i64, ptr %t137, i64 1
  %t139 = load i64, ptr %t138
  %t140 = load i64, ptr %slot113
  %t141 = call i64 @"k.Generator.case_index"(i64 %t134, i64 %t135, i64 %t139, i64 %t140)
  store i64 %t141, ptr %slot142
  %t143 = load i64, ptr %slot34
  %t144 = load i64, ptr %slot142
  %t145 = call i64 @kern_list_get(i64 %t143, i64 %t144)
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr i64, ptr %t146, i64 1
  %t148 = load i64, ptr %t147
  store i64 %t148, ptr %slot149
  %t151 = load i64, ptr %slot117
  %t152 = call i64 @kern_list_length(i64 %t151)
  %t153 = icmp sgt i64 %t152, 0
  %t154 = zext i1 %t153 to i64
  store i64 %t154, ptr %slot150
  %t155 = icmp ne i64 %t154, 0
  br i1 %t155, label %right.156, label %logic.157
right.156:
  %t158 = load i64, ptr %slot117
  %t159 = call i64 @kern_list_length(i64 %t158)
  %t160 = load i64, ptr %slot149
  %t161 = call i64 @kern_list_length(i64 %t160)
  %t162 = icmp ne i64 %t159, %t161
  %t163 = zext i1 %t162 to i64
  store i64 %t163, ptr %slot150
  br label %logic.157
logic.157:
  %t164 = load i64, ptr %slot150
  %t165 = icmp ne i64 %t164, 0
  br i1 %t165, label %then.166, label %else.167
then.166:
  %t169 = load i64, ptr %slot1
  %t170 = call i64 @kern_string_literal(ptr @.string.560, i64 5)
  %t171 = load i64, ptr %slot113
  %t172 = call i64 @kern_string_concat(i64 %t170, i64 %t171)
  %t173 = call i64 @kern_string_literal(ptr @.string.561, i64 5)
  %t174 = call i64 @kern_string_concat(i64 %t172, i64 %t173)
  %t175 = load i64, ptr %slot149
  %t176 = call i64 @kern_list_length(i64 %t175)
  %t177 = call i64 @kern_string_from_int(i64 %t176)
  %t178 = call i64 @kern_string_concat(i64 %t174, i64 %t177)
  %t179 = call i64 @kern_string_literal(ptr @.string.562, i64 7)
  %t180 = call i64 @kern_string_concat(i64 %t178, i64 %t179)
  %t181 = call i64 @"k.Generator.fail"(i64 %t169, i64 %t180)
  br label %end.168
else.167:
  br label %end.168
end.168:
  %t183 = load i64, ptr %slot68
  %t184 = inttoptr i64 %t183 to ptr
  %t185 = getelementptr i64, ptr %t184, i64 0
  %t186 = load i64, ptr %t185
  %t187 = call i64 @kern_list_length(i64 %t186)
  %t188 = icmp sgt i64 %t187, 1
  %t189 = zext i1 %t188 to i64
  store i64 %t189, ptr %slot182
  %t190 = icmp ne i64 %t189, 0
  br i1 %t190, label %right.191, label %logic.192
right.191:
  %t193 = load i64, ptr %slot117
  %t194 = call i64 @kern_list_length(i64 %t193)
  %t195 = icmp sgt i64 %t194, 0
  %t196 = zext i1 %t195 to i64
  store i64 %t196, ptr %slot182
  br label %logic.192
logic.192:
  %t197 = load i64, ptr %slot182
  %t198 = icmp ne i64 %t197, 0
  br i1 %t198, label %then.199, label %else.200
then.199:
  %t202 = load i64, ptr %slot1
  %t203 = call i64 @kern_string_literal(ptr @.string.563, i64 38)
  %t204 = call i64 @"k.Generator.fail"(i64 %t202, i64 %t203)
  br label %end.201
else.200:
  br label %end.201
end.201:
  %t206 = load i64, ptr %slot117
  %t207 = call i64 @kern_list_length(i64 %t206)
  store i64 0, ptr %slot205
  br label %for.208
for.208:
  %t212 = load i64, ptr %slot205
  %t213 = icmp slt i64 %t212, %t207
  br i1 %t213, label %body.209, label %done.211
body.209:
  store i64 %t212, ptr %slot214
  %t215 = load i64, ptr %slot78
  %t216 = load i64, ptr %slot117
  %t217 = load i64, ptr %slot214
  %t218 = call i64 @kern_list_get(i64 %t216, i64 %t217)
  call void @kern_list_append(i64 %t215, i64 %t218)
  %t219 = load i64, ptr %slot80
  %t220 = load i64, ptr %slot149
  %t221 = load i64, ptr %slot214
  %t222 = call i64 @kern_list_get(i64 %t220, i64 %t221)
  %t223 = inttoptr i64 %t222 to ptr
  %t224 = getelementptr i64, ptr %t223, i64 1
  %t225 = load i64, ptr %t224
  call void @kern_list_append(i64 %t219, i64 %t225)
  br label %step.210
step.210:
  %t226 = load i64, ptr %slot205
  %t227 = add i64 %t226, 1
  store i64 %t227, ptr %slot205
  br label %for.208
done.211:
  %t228 = load i64, ptr %slot57
  %t229 = load i64, ptr %slot113
  call void @kern_map_set(i64 %t228, i64 %t229, i64 1)
  %t230 = load i64, ptr %slot82
  %t231 = load i64, ptr %slot1
  %t232 = call i64 @kern_string_literal(ptr @.string.564, i64 12)
  %t233 = load i64, ptr %slot36
  %t234 = call i64 @kern_string_concat(i64 %t232, i64 %t233)
  %t235 = call i64 @kern_string_literal(ptr @.string.565, i64 2)
  %t236 = call i64 @kern_string_concat(i64 %t234, i64 %t235)
  %t237 = load i64, ptr %slot142
  %t238 = call i64 @kern_string_from_int(i64 %t237)
  %t239 = call i64 @kern_string_concat(i64 %t236, i64 %t238)
  %t240 = call i64 @"k.Generator.emit"(i64 %t231, i64 %t239)
  call void @kern_list_append(i64 %t230, i64 %t240)
  br label %matched.98
next.108:
  %t243 = icmp eq i64 %t101, 2
  br i1 %t243, label %case.241, label %next.242
case.241:
  %t244 = inttoptr i64 %t97 to ptr
  %t245 = getelementptr i64, ptr %t244, i64 1
  %t246 = load i64, ptr %t245
  store i64 %t246, ptr %slot247
  %t248 = load i64, ptr %slot1
  %t249 = load i64, ptr %slot247
  %t250 = call i64 @"k.Generator.expression"(i64 %t248, i64 %t249)
  store i64 %t250, ptr %slot251
  %t252 = load i64, ptr %slot1
  %t253 = call i64 @kern_string_literal(ptr @.string.566, i64 2)
  %t254 = load i64, ptr %slot7
  %t255 = load i64, ptr %slot251
  %t256 = call i64 @"k.Generator.compare"(i64 %t252, i64 %t253, i64 %t254, i64 %t255)
  store i64 %t256, ptr %slot257
  %t258 = load i64, ptr %slot82
  %t259 = load i64, ptr %slot1
  %t260 = load i64, ptr %slot257
  %t261 = inttoptr i64 %t260 to ptr
  %t262 = getelementptr i64, ptr %t261, i64 0
  %t263 = load i64, ptr %t262
  %t264 = call i64 @"k.Generator.truth"(i64 %t259, i64 %t263)
  call void @kern_list_append(i64 %t258, i64 %t264)
  br label %matched.98
next.242:
  %t265 = call i64 @kern_string_literal(ptr @.string.567, i64 15)
  call void @kern_panic(i64 %t265)
  unreachable
matched.98:
  br label %step.91
step.91:
  %t266 = load i64, ptr %slot83
  %t267 = add i64 %t266, 1
  store i64 %t267, ptr %slot83
  br label %for.89
done.92:
  %t268 = load i64, ptr %slot82
  %t269 = call i64 @kern_list_get(i64 %t268, i64 0)
  store i64 %t269, ptr %slot270
  %t272 = load i64, ptr %slot82
  %t273 = call i64 @kern_list_length(i64 %t272)
  store i64 1, ptr %slot271
  br label %for.274
for.274:
  %t278 = load i64, ptr %slot271
  %t279 = icmp slt i64 %t278, %t273
  br i1 %t279, label %body.275, label %done.277
body.275:
  store i64 %t278, ptr %slot280
  %t281 = load i64, ptr %slot1
  %t282 = call i64 @kern_string_literal(ptr @.string.568, i64 6)
  %t283 = load i64, ptr %slot270
  %t284 = call i64 @kern_string_concat(i64 %t282, i64 %t283)
  %t285 = call i64 @kern_string_literal(ptr @.string.569, i64 2)
  %t286 = call i64 @kern_string_concat(i64 %t284, i64 %t285)
  %t287 = load i64, ptr %slot82
  %t288 = load i64, ptr %slot280
  %t289 = call i64 @kern_list_get(i64 %t287, i64 %t288)
  %t290 = call i64 @kern_string_concat(i64 %t286, i64 %t289)
  %t291 = call i64 @"k.Generator.emit"(i64 %t281, i64 %t290)
  store i64 %t291, ptr %slot270
  br label %step.276
step.276:
  %t292 = load i64, ptr %slot271
  %t293 = add i64 %t292, 1
  store i64 %t293, ptr %slot271
  br label %for.274
done.277:
  %t294 = load i64, ptr %slot1
  %t295 = load i64, ptr %slot270
  %t296 = load i64, ptr %slot72
  %t297 = load i64, ptr %slot76
  %t298 = call i64 @"k.Generator.conditional"(i64 %t294, i64 %t295, i64 %t296, i64 %t297)
  %t299 = load i64, ptr %slot1
  %t300 = load i64, ptr %slot72
  %t301 = call i64 @"k.Generator.start_block"(i64 %t299, i64 %t300)
  %t302 = load i64, ptr %slot1
  %t303 = inttoptr i64 %t302 to ptr
  %t304 = getelementptr i64, ptr %t303, i64 10
  %t305 = load i64, ptr %t304
  %t306 = call i64 @kern_map_new()
  call void @kern_list_append(i64 %t305, i64 %t306)
  %t308 = load i64, ptr %slot78
  %t309 = call i64 @kern_list_length(i64 %t308)
  store i64 0, ptr %slot307
  br label %for.310
for.310:
  %t314 = load i64, ptr %slot307
  %t315 = icmp slt i64 %t314, %t309
  br i1 %t315, label %body.311, label %done.313
body.311:
  store i64 %t314, ptr %slot316
  %t317 = load i64, ptr %slot1
  %t318 = load i64, ptr %slot7
  %t319 = inttoptr i64 %t318 to ptr
  %t320 = getelementptr i64, ptr %t319, i64 0
  %t321 = load i64, ptr %t320
  %t322 = load i64, ptr %slot316
  %t323 = add i64 %t322, 1
  %t324 = call i64 @"k.Generator.load_field"(i64 %t317, i64 %t321, i64 %t323)
  store i64 %t324, ptr %slot325
  %t326 = load i64, ptr %slot1
  %t327 = call i64 @"k.Generator.slot"(i64 %t326)
  store i64 %t327, ptr %slot328
  %t329 = load i64, ptr %slot1
  %t330 = load i64, ptr %slot325
  %t331 = load i64, ptr %slot328
  %t332 = call i64 @"k.Generator.store_local"(i64 %t329, i64 %t330, i64 %t331)
  %t333 = load i64, ptr %slot1
  %t334 = load i64, ptr %slot78
  %t335 = load i64, ptr %slot316
  %t336 = call i64 @kern_list_get(i64 %t334, i64 %t335)
  %t337 = load i64, ptr %slot80
  %t338 = load i64, ptr %slot316
  %t339 = call i64 @kern_list_get(i64 %t337, i64 %t338)
  %t340 = load i64, ptr %slot328
  %t341 = call i64 @kern_allocate(i64 24)
  %t342 = inttoptr i64 %t341 to ptr
  %t343 = getelementptr i64, ptr %t342, i64 0
  store i64 %t339, ptr %t343
  %t344 = inttoptr i64 %t341 to ptr
  %t345 = getelementptr i64, ptr %t344, i64 1
  store i64 %t340, ptr %t345
  %t346 = inttoptr i64 %t341 to ptr
  %t347 = getelementptr i64, ptr %t346, i64 2
  store i64 0, ptr %t347
  %t348 = call i64 @"k.Generator.declare"(i64 %t333, i64 %t336, i64 %t341)
  br label %step.312
step.312:
  %t349 = load i64, ptr %slot307
  %t350 = add i64 %t349, 1
  store i64 %t350, ptr %slot307
  br label %for.310
done.313:
  %t351 = load i64, ptr %slot1
  %t352 = load i64, ptr %slot68
  %t353 = inttoptr i64 %t352 to ptr
  %t354 = getelementptr i64, ptr %t353, i64 1
  %t355 = load i64, ptr %t354
  %t356 = call i64 @"k.Generator.block"(i64 %t351, i64 %t355)
  %t357 = load i64, ptr %slot1
  %t358 = inttoptr i64 %t357 to ptr
  %t359 = getelementptr i64, ptr %t358, i64 10
  %t360 = load i64, ptr %t359
  %t361 = call i64 @kern_list_pop(i64 %t360)
  %t363 = load i64, ptr %slot54
  store i64 %t363, ptr %slot362
  %t364 = icmp ne i64 %t363, 0
  br i1 %t364, label %right.365, label %logic.366
right.365:
  %t367 = load i64, ptr %slot1
  %t368 = inttoptr i64 %t367 to ptr
  %t369 = getelementptr i64, ptr %t368, i64 15
  %t370 = load i64, ptr %t369
  store i64 %t370, ptr %slot362
  br label %logic.366
logic.366:
  %t371 = load i64, ptr %slot362
  store i64 %t371, ptr %slot54
  %t372 = load i64, ptr %slot1
  %t373 = load i64, ptr %slot11
  %t374 = call i64 @"k.Generator.branch"(i64 %t372, i64 %t373)
  %t375 = load i64, ptr %slot1
  %t376 = load i64, ptr %slot76
  %t377 = call i64 @"k.Generator.start_block"(i64 %t375, i64 %t376)
  br label %step.63
step.63:
  %t378 = load i64, ptr %slot58
  %t379 = add i64 %t378, 1
  store i64 %t379, ptr %slot58
  br label %for.61
done.64:
  %t380 = load i64, ptr %slot55
  store i64 %t380, ptr %slot381
  %t383 = load i64, ptr %slot32
  store i64 %t383, ptr %slot382
  %t384 = icmp ne i64 %t383, 0
  br i1 %t384, label %right.385, label %logic.386
right.385:
  %t387 = load i64, ptr %slot55
  %t388 = xor i64 %t387, 1
  store i64 %t388, ptr %slot382
  br label %logic.386
logic.386:
  %t389 = load i64, ptr %slot382
  %t390 = icmp ne i64 %t389, 0
  br i1 %t390, label %then.391, label %else.392
then.391:
  %t394 = call i64 @kern_list_new()
  store i64 %t394, ptr %slot395
  %t397 = load i64, ptr %slot34
  store i64 0, ptr %slot396
  %t398 = call i64 @kern_list_length(i64 %t397)
  br label %for.399
for.399:
  %t403 = load i64, ptr %slot396
  %t404 = icmp slt i64 %t403, %t398
  br i1 %t404, label %body.400, label %done.402
body.400:
  %t405 = call i64 @kern_list_get(i64 %t397, i64 %t403)
  store i64 %t405, ptr %slot406
  %t407 = load i64, ptr %slot57
  %t408 = load i64, ptr %slot406
  %t409 = inttoptr i64 %t408 to ptr
  %t410 = getelementptr i64, ptr %t409, i64 0
  %t411 = load i64, ptr %t410
  %t412 = call i64 @kern_map_contains(i64 %t407, i64 %t411)
  %t413 = xor i64 %t412, 1
  %t414 = icmp ne i64 %t413, 0
  br i1 %t414, label %then.415, label %else.416
then.415:
  %t418 = load i64, ptr %slot395
  %t419 = load i64, ptr %slot406
  %t420 = inttoptr i64 %t419 to ptr
  %t421 = getelementptr i64, ptr %t420, i64 0
  %t422 = load i64, ptr %t421
  call void @kern_list_append(i64 %t418, i64 %t422)
  br label %end.417
else.416:
  br label %end.417
end.417:
  br label %step.401
step.401:
  %t423 = load i64, ptr %slot396
  %t424 = add i64 %t423, 1
  store i64 %t424, ptr %slot396
  br label %for.399
done.402:
  %t425 = load i64, ptr %slot395
  %t426 = call i64 @kern_list_length(i64 %t425)
  %t427 = icmp sgt i64 %t426, 0
  %t428 = zext i1 %t427 to i64
  %t429 = icmp ne i64 %t428, 0
  br i1 %t429, label %then.430, label %else.431
then.430:
  %t433 = load i64, ptr %slot1
  %t434 = call i64 @kern_string_literal(ptr @.string.570, i64 21)
  %t435 = load i64, ptr %slot395
  %t436 = call i64 @kern_string_literal(ptr @.string.571, i64 2)
  %t437 = call i64 @kern_string_join(i64 %t435, i64 %t436)
  %t438 = call i64 @kern_string_concat(i64 %t434, i64 %t437)
  %t439 = call i64 @"k.Generator.fail"(i64 %t433, i64 %t438)
  br label %end.432
else.431:
  br label %end.432
end.432:
  store i64 1, ptr %slot381
  br label %end.393
else.392:
  br label %end.393
end.393:
  %t440 = load i64, ptr %slot1
  %t441 = call i64 @kern_string_literal(ptr @.string.572, i64 15)
  %t442 = call i64 @"k.Generator.string_literal"(i64 %t440, i64 %t441)
  store i64 %t442, ptr %slot443
  %t444 = load i64, ptr %slot1
  %t445 = call i64 @kern_string_literal(ptr @.string.573, i64 28)
  %t446 = load i64, ptr %slot443
  %t447 = call i64 @kern_string_concat(i64 %t445, i64 %t446)
  %t448 = call i64 @kern_string_literal(ptr @.string.574, i64 1)
  %t449 = call i64 @kern_string_concat(i64 %t447, i64 %t448)
  %t450 = call i64 @"k.Generator.out"(i64 %t444, i64 %t449)
  %t451 = load i64, ptr %slot1
  %t452 = call i64 @kern_string_literal(ptr @.string.575, i64 13)
  %t453 = call i64 @"k.Generator.out"(i64 %t451, i64 %t452)
  %t454 = load i64, ptr %slot1
  %t455 = inttoptr i64 %t454 to ptr
  %t456 = getelementptr i64, ptr %t455, i64 15
  %t457 = load i64, ptr %t456
  %t458 = inttoptr i64 %t454 to ptr
  %t459 = getelementptr i64, ptr %t458, i64 15
  store i64 1, ptr %t459
  %t460 = load i64, ptr %slot1
  %t461 = load i64, ptr %slot11
  %t462 = call i64 @"k.Generator.start_block"(i64 %t460, i64 %t461)
  %t464 = load i64, ptr %slot54
  store i64 %t464, ptr %slot463
  %t465 = icmp ne i64 %t464, 0
  br i1 %t465, label %right.466, label %logic.467
right.466:
  %t468 = load i64, ptr %slot381
  store i64 %t468, ptr %slot463
  br label %logic.467
logic.467:
  %t469 = load i64, ptr %slot463
  %t470 = icmp ne i64 %t469, 0
  br i1 %t470, label %then.471, label %else.472
then.471:
  %t474 = load i64, ptr %slot1
  %t475 = call i64 @kern_string_literal(ptr @.string.576, i64 13)
  %t476 = call i64 @"k.Generator.out"(i64 %t474, i64 %t475)
  %t477 = load i64, ptr %slot1
  %t478 = inttoptr i64 %t477 to ptr
  %t479 = getelementptr i64, ptr %t478, i64 15
  %t480 = load i64, ptr %t479
  %t481 = inttoptr i64 %t477 to ptr
  %t482 = getelementptr i64, ptr %t481, i64 15
  store i64 1, ptr %t482
  br label %end.473
else.472:
  br label %end.473
end.473:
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
  %t6 = getelementptr i64, ptr %t5, i64 1
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_map_contains(i64 %t7, i64 %t8)
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot1
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 1
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot2
  %t19 = call i64 @kern_map_get(i64 %t17, i64 %t18)
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 0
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
  %t38 = getelementptr i64, ptr %t37, i64 0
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
  %t53 = call i64 @kern_string_literal(ptr @.string.577, i64 14)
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
  %t6 = getelementptr i64, ptr %t5, i64 1
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_map_get(i64 %t7, i64 %t8)
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 0
  %t12 = load i64, ptr %t11
  %t13 = load i64, ptr %slot1
  %t14 = load i64, ptr %slot2
  %t15 = load i64, ptr %slot3
  %t16 = call i64 @"k.Generator.field_index"(i64 %t13, i64 %t14, i64 %t15)
  %t17 = call i64 @kern_list_get(i64 %t12, i64 %t16)
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 1
  %t20 = load i64, ptr %t19
  ret i64 %t20
}

define internal i64 @"k.Generator.to_double"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = call i64 @kern_string_literal(ptr @.string.578, i64 12)
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @kern_string_concat(i64 %t4, i64 %t5)
  %t7 = call i64 @kern_string_literal(ptr @.string.579, i64 10)
  %t8 = call i64 @kern_string_concat(i64 %t6, i64 %t7)
  %t9 = call i64 @"k.Generator.emit"(i64 %t3, i64 %t8)
  ret i64 %t9
}

define internal i64 @"k.Generator.arithmetic"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot15 = alloca i64
  %slot26 = alloca i64
  %slot100 = alloca i64
  %slot147 = alloca i64
  %slot154 = alloca i64
  %slot166 = alloca i64
  %slot180 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot3
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 1
  %t9 = load i64, ptr %t8
  %t10 = load i64, ptr %slot4
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 1
  %t13 = load i64, ptr %t12
  %t14 = call i64 @"k.Generator.check"(i64 %t5, i64 %t9, i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot15
  %t17 = call i64 @kern_string_literal(ptr @.string.580, i64 3)
  %t18 = call i64 @kern_string_compare(i64 %t16, i64 %t17)
  %t19 = icmp eq i64 %t18, 0
  %t20 = zext i1 %t19 to i64
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = call i64 @kern_string_literal(ptr @.string.581, i64 3)
  store i64 %t25, ptr %slot26
  %t27 = load i64, ptr %slot2
  %t28 = call i64 @kern_string_literal(ptr @.string.582, i64 1)
  %t29 = call i64 @kern_string_compare(i64 %t27, i64 %t28)
  %t30 = icmp eq i64 %t29, 0
  %t31 = zext i1 %t30 to i64
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %then.33, label %else.34
then.33:
  %t36 = call i64 @kern_string_literal(ptr @.string.583, i64 3)
  store i64 %t36, ptr %slot26
  br label %end.35
else.34:
  %t37 = load i64, ptr %slot2
  %t38 = call i64 @kern_string_literal(ptr @.string.584, i64 1)
  %t39 = call i64 @kern_string_compare(i64 %t37, i64 %t38)
  %t40 = icmp eq i64 %t39, 0
  %t41 = zext i1 %t40 to i64
  %t42 = icmp ne i64 %t41, 0
  br i1 %t42, label %then.43, label %else.44
then.43:
  %t46 = call i64 @kern_string_literal(ptr @.string.585, i64 3)
  store i64 %t46, ptr %slot26
  br label %end.45
else.44:
  %t47 = load i64, ptr %slot2
  %t48 = call i64 @kern_string_literal(ptr @.string.586, i64 1)
  %t49 = call i64 @kern_string_compare(i64 %t47, i64 %t48)
  %t50 = icmp eq i64 %t49, 0
  %t51 = zext i1 %t50 to i64
  %t52 = icmp ne i64 %t51, 0
  br i1 %t52, label %then.53, label %else.54
then.53:
  %t56 = call i64 @kern_string_literal(ptr @.string.587, i64 4)
  store i64 %t56, ptr %slot26
  br label %end.55
else.54:
  %t57 = load i64, ptr %slot2
  %t58 = call i64 @kern_string_literal(ptr @.string.588, i64 1)
  %t59 = call i64 @kern_string_compare(i64 %t57, i64 %t58)
  %t60 = icmp eq i64 %t59, 0
  %t61 = zext i1 %t60 to i64
  %t62 = icmp ne i64 %t61, 0
  br i1 %t62, label %then.63, label %else.64
then.63:
  %t66 = call i64 @kern_string_literal(ptr @.string.589, i64 4)
  store i64 %t66, ptr %slot26
  br label %end.65
else.64:
  br label %end.65
end.65:
  br label %end.55
end.55:
  br label %end.45
end.45:
  br label %end.35
end.35:
  %t67 = load i64, ptr %slot1
  %t68 = load i64, ptr %slot26
  %t69 = call i64 @kern_string_literal(ptr @.string.590, i64 5)
  %t70 = call i64 @kern_string_concat(i64 %t68, i64 %t69)
  %t71 = load i64, ptr %slot3
  %t72 = inttoptr i64 %t71 to ptr
  %t73 = getelementptr i64, ptr %t72, i64 0
  %t74 = load i64, ptr %t73
  %t75 = call i64 @kern_string_concat(i64 %t70, i64 %t74)
  %t76 = call i64 @kern_string_literal(ptr @.string.591, i64 2)
  %t77 = call i64 @kern_string_concat(i64 %t75, i64 %t76)
  %t78 = load i64, ptr %slot4
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr i64, ptr %t79, i64 0
  %t81 = load i64, ptr %t80
  %t82 = call i64 @kern_string_concat(i64 %t77, i64 %t81)
  %t83 = call i64 @"k.Generator.emit"(i64 %t67, i64 %t82)
  %t84 = call i64 @kern_string_literal(ptr @.string.592, i64 3)
  %t85 = call i64 @kern_allocate(i64 16)
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 0
  store i64 %t83, ptr %t87
  %t88 = inttoptr i64 %t85 to ptr
  %t89 = getelementptr i64, ptr %t88, i64 1
  store i64 %t84, ptr %t89
  ret i64 %t85
else.23:
  br label %end.24
end.24:
  %t90 = load i64, ptr %slot15
  %t91 = call i64 @kern_string_literal(ptr @.string.593, i64 5)
  %t92 = call i64 @kern_string_compare(i64 %t90, i64 %t91)
  %t93 = icmp eq i64 %t92, 0
  %t94 = zext i1 %t93 to i64
  %t95 = icmp ne i64 %t94, 0
  br i1 %t95, label %then.96, label %else.97
then.96:
  %t99 = call i64 @kern_string_literal(ptr @.string.594, i64 4)
  store i64 %t99, ptr %slot100
  %t101 = load i64, ptr %slot2
  %t102 = call i64 @kern_string_literal(ptr @.string.595, i64 1)
  %t103 = call i64 @kern_string_compare(i64 %t101, i64 %t102)
  %t104 = icmp eq i64 %t103, 0
  %t105 = zext i1 %t104 to i64
  %t106 = icmp ne i64 %t105, 0
  br i1 %t106, label %then.107, label %else.108
then.107:
  %t110 = call i64 @kern_string_literal(ptr @.string.596, i64 4)
  store i64 %t110, ptr %slot100
  br label %end.109
else.108:
  %t111 = load i64, ptr %slot2
  %t112 = call i64 @kern_string_literal(ptr @.string.597, i64 1)
  %t113 = call i64 @kern_string_compare(i64 %t111, i64 %t112)
  %t114 = icmp eq i64 %t113, 0
  %t115 = zext i1 %t114 to i64
  %t116 = icmp ne i64 %t115, 0
  br i1 %t116, label %then.117, label %else.118
then.117:
  %t120 = call i64 @kern_string_literal(ptr @.string.598, i64 4)
  store i64 %t120, ptr %slot100
  br label %end.119
else.118:
  %t121 = load i64, ptr %slot2
  %t122 = call i64 @kern_string_literal(ptr @.string.599, i64 1)
  %t123 = call i64 @kern_string_compare(i64 %t121, i64 %t122)
  %t124 = icmp eq i64 %t123, 0
  %t125 = zext i1 %t124 to i64
  %t126 = icmp ne i64 %t125, 0
  br i1 %t126, label %then.127, label %else.128
then.127:
  %t130 = call i64 @kern_string_literal(ptr @.string.600, i64 4)
  store i64 %t130, ptr %slot100
  br label %end.129
else.128:
  %t131 = load i64, ptr %slot2
  %t132 = call i64 @kern_string_literal(ptr @.string.601, i64 1)
  %t133 = call i64 @kern_string_compare(i64 %t131, i64 %t132)
  %t134 = icmp eq i64 %t133, 0
  %t135 = zext i1 %t134 to i64
  %t136 = icmp ne i64 %t135, 0
  br i1 %t136, label %then.137, label %else.138
then.137:
  %t140 = call i64 @kern_string_literal(ptr @.string.602, i64 4)
  store i64 %t140, ptr %slot100
  br label %end.139
else.138:
  br label %end.139
end.139:
  br label %end.129
end.129:
  br label %end.119
end.119:
  br label %end.109
end.109:
  %t141 = load i64, ptr %slot1
  %t142 = load i64, ptr %slot3
  %t143 = inttoptr i64 %t142 to ptr
  %t144 = getelementptr i64, ptr %t143, i64 0
  %t145 = load i64, ptr %t144
  %t146 = call i64 @"k.Generator.to_double"(i64 %t141, i64 %t145)
  store i64 %t146, ptr %slot147
  %t148 = load i64, ptr %slot1
  %t149 = load i64, ptr %slot4
  %t150 = inttoptr i64 %t149 to ptr
  %t151 = getelementptr i64, ptr %t150, i64 0
  %t152 = load i64, ptr %t151
  %t153 = call i64 @"k.Generator.to_double"(i64 %t148, i64 %t152)
  store i64 %t153, ptr %slot154
  %t155 = load i64, ptr %slot1
  %t156 = load i64, ptr %slot100
  %t157 = call i64 @kern_string_literal(ptr @.string.603, i64 8)
  %t158 = call i64 @kern_string_concat(i64 %t156, i64 %t157)
  %t159 = load i64, ptr %slot147
  %t160 = call i64 @kern_string_concat(i64 %t158, i64 %t159)
  %t161 = call i64 @kern_string_literal(ptr @.string.604, i64 2)
  %t162 = call i64 @kern_string_concat(i64 %t160, i64 %t161)
  %t163 = load i64, ptr %slot154
  %t164 = call i64 @kern_string_concat(i64 %t162, i64 %t163)
  %t165 = call i64 @"k.Generator.emit"(i64 %t155, i64 %t164)
  store i64 %t165, ptr %slot166
  %t167 = load i64, ptr %slot1
  %t168 = call i64 @kern_string_literal(ptr @.string.605, i64 15)
  %t169 = load i64, ptr %slot166
  %t170 = call i64 @kern_string_concat(i64 %t168, i64 %t169)
  %t171 = call i64 @kern_string_literal(ptr @.string.606, i64 7)
  %t172 = call i64 @kern_string_concat(i64 %t170, i64 %t171)
  %t173 = call i64 @"k.Generator.emit"(i64 %t167, i64 %t172)
  %t174 = call i64 @kern_string_literal(ptr @.string.607, i64 5)
  %t175 = call i64 @kern_allocate(i64 16)
  %t176 = inttoptr i64 %t175 to ptr
  %t177 = getelementptr i64, ptr %t176, i64 0
  store i64 %t173, ptr %t177
  %t178 = inttoptr i64 %t175 to ptr
  %t179 = getelementptr i64, ptr %t178, i64 1
  store i64 %t174, ptr %t179
  ret i64 %t175
else.97:
  br label %end.98
end.98:
  %t181 = load i64, ptr %slot15
  %t182 = call i64 @kern_string_literal(ptr @.string.608, i64 6)
  %t183 = call i64 @kern_string_compare(i64 %t181, i64 %t182)
  %t184 = icmp eq i64 %t183, 0
  %t185 = zext i1 %t184 to i64
  store i64 %t185, ptr %slot180
  %t186 = icmp ne i64 %t185, 0
  br i1 %t186, label %right.187, label %logic.188
right.187:
  %t189 = load i64, ptr %slot2
  %t190 = call i64 @kern_string_literal(ptr @.string.609, i64 1)
  %t191 = call i64 @kern_string_compare(i64 %t189, i64 %t190)
  %t192 = icmp eq i64 %t191, 0
  %t193 = zext i1 %t192 to i64
  store i64 %t193, ptr %slot180
  br label %logic.188
logic.188:
  %t194 = load i64, ptr %slot180
  %t195 = icmp ne i64 %t194, 0
  br i1 %t195, label %then.196, label %else.197
then.196:
  %t199 = load i64, ptr %slot1
  %t200 = call i64 @kern_string_literal(ptr @.string.610, i64 18)
  %t201 = call i64 @kern_list_new()
  %t202 = load i64, ptr %slot3
  %t203 = inttoptr i64 %t202 to ptr
  %t204 = getelementptr i64, ptr %t203, i64 0
  %t205 = load i64, ptr %t204
  call void @kern_list_append(i64 %t201, i64 %t205)
  %t206 = load i64, ptr %slot4
  %t207 = inttoptr i64 %t206 to ptr
  %t208 = getelementptr i64, ptr %t207, i64 0
  %t209 = load i64, ptr %t208
  call void @kern_list_append(i64 %t201, i64 %t209)
  %t210 = call i64 @"k.Generator.call"(i64 %t199, i64 %t200, i64 %t201)
  %t211 = call i64 @kern_string_literal(ptr @.string.611, i64 6)
  %t212 = call i64 @kern_allocate(i64 16)
  %t213 = inttoptr i64 %t212 to ptr
  %t214 = getelementptr i64, ptr %t213, i64 0
  store i64 %t210, ptr %t214
  %t215 = inttoptr i64 %t212 to ptr
  %t216 = getelementptr i64, ptr %t215, i64 1
  store i64 %t211, ptr %t216
  ret i64 %t212
else.197:
  br label %end.198
end.198:
  %t217 = load i64, ptr %slot1
  %t218 = call i64 @kern_string_literal(ptr @.string.612, i64 13)
  %t219 = load i64, ptr %slot2
  %t220 = call i64 @kern_string_concat(i64 %t218, i64 %t219)
  %t221 = call i64 @kern_string_literal(ptr @.string.613, i64 4)
  %t222 = call i64 @kern_string_concat(i64 %t220, i64 %t221)
  %t223 = load i64, ptr %slot15
  %t224 = call i64 @kern_string_concat(i64 %t222, i64 %t223)
  %t225 = call i64 @"k.Generator.fail"(i64 %t217, i64 %t224)
  %t226 = load i64, ptr %slot3
  ret i64 %t226
}

define internal i64 @"k.Generator.integer_predicate"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @kern_string_literal(ptr @.string.614, i64 2)
  %t5 = call i64 @kern_string_compare(i64 %t3, i64 %t4)
  %t6 = icmp eq i64 %t5, 0
  %t7 = zext i1 %t6 to i64
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = call i64 @kern_string_literal(ptr @.string.615, i64 2)
  ret i64 %t12
else.10:
  br label %end.11
end.11:
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @kern_string_literal(ptr @.string.616, i64 2)
  %t15 = call i64 @kern_string_compare(i64 %t13, i64 %t14)
  %t16 = icmp eq i64 %t15, 0
  %t17 = zext i1 %t16 to i64
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %then.19, label %else.20
then.19:
  %t22 = call i64 @kern_string_literal(ptr @.string.617, i64 2)
  ret i64 %t22
else.20:
  br label %end.21
end.21:
  %t23 = load i64, ptr %slot2
  %t24 = call i64 @kern_string_literal(ptr @.string.618, i64 1)
  %t25 = call i64 @kern_string_compare(i64 %t23, i64 %t24)
  %t26 = icmp eq i64 %t25, 0
  %t27 = zext i1 %t26 to i64
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %then.29, label %else.30
then.29:
  %t32 = call i64 @kern_string_literal(ptr @.string.619, i64 3)
  ret i64 %t32
else.30:
  br label %end.31
end.31:
  %t33 = load i64, ptr %slot2
  %t34 = call i64 @kern_string_literal(ptr @.string.620, i64 2)
  %t35 = call i64 @kern_string_compare(i64 %t33, i64 %t34)
  %t36 = icmp eq i64 %t35, 0
  %t37 = zext i1 %t36 to i64
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = call i64 @kern_string_literal(ptr @.string.621, i64 3)
  ret i64 %t42
else.40:
  br label %end.41
end.41:
  %t43 = load i64, ptr %slot2
  %t44 = call i64 @kern_string_literal(ptr @.string.622, i64 1)
  %t45 = call i64 @kern_string_compare(i64 %t43, i64 %t44)
  %t46 = icmp eq i64 %t45, 0
  %t47 = zext i1 %t46 to i64
  %t48 = icmp ne i64 %t47, 0
  br i1 %t48, label %then.49, label %else.50
then.49:
  %t52 = call i64 @kern_string_literal(ptr @.string.623, i64 3)
  ret i64 %t52
else.50:
  br label %end.51
end.51:
  %t53 = call i64 @kern_string_literal(ptr @.string.624, i64 3)
  ret i64 %t53
}

define internal i64 @"k.Generator.compare"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot15 = alloca i64
  %slot17 = alloca i64
  %slot18 = alloca i64
  %slot68 = alloca i64
  %slot125 = alloca i64
  %slot132 = alloca i64
  %slot167 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot3
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 1
  %t9 = load i64, ptr %t8
  %t10 = load i64, ptr %slot4
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 1
  %t13 = load i64, ptr %t12
  %t14 = call i64 @"k.Generator.check"(i64 %t5, i64 %t9, i64 %t13)
  store i64 %t14, ptr %slot15
  %t16 = call i64 @kern_string_literal(ptr @.string.625, i64 0)
  store i64 %t16, ptr %slot17
  %t19 = load i64, ptr %slot15
  %t20 = call i64 @kern_string_literal(ptr @.string.626, i64 3)
  %t21 = call i64 @kern_string_compare(i64 %t19, i64 %t20)
  %t22 = icmp eq i64 %t21, 0
  %t23 = zext i1 %t22 to i64
  store i64 %t23, ptr %slot18
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %logic.26, label %right.25
right.25:
  %t27 = load i64, ptr %slot15
  %t28 = call i64 @kern_string_literal(ptr @.string.627, i64 4)
  %t29 = call i64 @kern_string_compare(i64 %t27, i64 %t28)
  %t30 = icmp eq i64 %t29, 0
  %t31 = zext i1 %t30 to i64
  store i64 %t31, ptr %slot18
  br label %logic.26
logic.26:
  %t32 = load i64, ptr %slot18
  %t33 = icmp ne i64 %t32, 0
  br i1 %t33, label %then.34, label %else.35
then.34:
  %t37 = load i64, ptr %slot1
  %t38 = call i64 @kern_string_literal(ptr @.string.628, i64 5)
  %t39 = load i64, ptr %slot1
  %t40 = load i64, ptr %slot2
  %t41 = call i64 @"k.Generator.integer_predicate"(i64 %t39, i64 %t40)
  %t42 = call i64 @kern_string_concat(i64 %t38, i64 %t41)
  %t43 = call i64 @kern_string_literal(ptr @.string.629, i64 5)
  %t44 = call i64 @kern_string_concat(i64 %t42, i64 %t43)
  %t45 = load i64, ptr %slot3
  %t46 = inttoptr i64 %t45 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 0
  %t48 = load i64, ptr %t47
  %t49 = call i64 @kern_string_concat(i64 %t44, i64 %t48)
  %t50 = call i64 @kern_string_literal(ptr @.string.630, i64 2)
  %t51 = call i64 @kern_string_concat(i64 %t49, i64 %t50)
  %t52 = load i64, ptr %slot4
  %t53 = inttoptr i64 %t52 to ptr
  %t54 = getelementptr i64, ptr %t53, i64 0
  %t55 = load i64, ptr %t54
  %t56 = call i64 @kern_string_concat(i64 %t51, i64 %t55)
  %t57 = call i64 @"k.Generator.emit"(i64 %t37, i64 %t56)
  store i64 %t57, ptr %slot17
  br label %end.36
else.35:
  %t58 = load i64, ptr %slot15
  %t59 = call i64 @kern_string_literal(ptr @.string.631, i64 5)
  %t60 = call i64 @kern_string_compare(i64 %t58, i64 %t59)
  %t61 = icmp eq i64 %t60, 0
  %t62 = zext i1 %t61 to i64
  %t63 = icmp ne i64 %t62, 0
  br i1 %t63, label %then.64, label %else.65
then.64:
  %t67 = call i64 @kern_string_literal(ptr @.string.632, i64 3)
  store i64 %t67, ptr %slot68
  %t69 = load i64, ptr %slot2
  %t70 = call i64 @kern_string_literal(ptr @.string.633, i64 2)
  %t71 = call i64 @kern_string_compare(i64 %t69, i64 %t70)
  %t72 = icmp eq i64 %t71, 0
  %t73 = zext i1 %t72 to i64
  %t74 = icmp ne i64 %t73, 0
  br i1 %t74, label %then.75, label %else.76
then.75:
  %t78 = call i64 @kern_string_literal(ptr @.string.634, i64 3)
  store i64 %t78, ptr %slot68
  br label %end.77
else.76:
  %t79 = load i64, ptr %slot2
  %t80 = call i64 @kern_string_literal(ptr @.string.635, i64 2)
  %t81 = call i64 @kern_string_compare(i64 %t79, i64 %t80)
  %t82 = icmp eq i64 %t81, 0
  %t83 = zext i1 %t82 to i64
  %t84 = icmp ne i64 %t83, 0
  br i1 %t84, label %then.85, label %else.86
then.85:
  %t88 = call i64 @kern_string_literal(ptr @.string.636, i64 3)
  store i64 %t88, ptr %slot68
  br label %end.87
else.86:
  %t89 = load i64, ptr %slot2
  %t90 = call i64 @kern_string_literal(ptr @.string.637, i64 1)
  %t91 = call i64 @kern_string_compare(i64 %t89, i64 %t90)
  %t92 = icmp eq i64 %t91, 0
  %t93 = zext i1 %t92 to i64
  %t94 = icmp ne i64 %t93, 0
  br i1 %t94, label %then.95, label %else.96
then.95:
  %t98 = call i64 @kern_string_literal(ptr @.string.638, i64 3)
  store i64 %t98, ptr %slot68
  br label %end.97
else.96:
  %t99 = load i64, ptr %slot2
  %t100 = call i64 @kern_string_literal(ptr @.string.639, i64 2)
  %t101 = call i64 @kern_string_compare(i64 %t99, i64 %t100)
  %t102 = icmp eq i64 %t101, 0
  %t103 = zext i1 %t102 to i64
  %t104 = icmp ne i64 %t103, 0
  br i1 %t104, label %then.105, label %else.106
then.105:
  %t108 = call i64 @kern_string_literal(ptr @.string.640, i64 3)
  store i64 %t108, ptr %slot68
  br label %end.107
else.106:
  %t109 = load i64, ptr %slot2
  %t110 = call i64 @kern_string_literal(ptr @.string.641, i64 1)
  %t111 = call i64 @kern_string_compare(i64 %t109, i64 %t110)
  %t112 = icmp eq i64 %t111, 0
  %t113 = zext i1 %t112 to i64
  %t114 = icmp ne i64 %t113, 0
  br i1 %t114, label %then.115, label %else.116
then.115:
  %t118 = call i64 @kern_string_literal(ptr @.string.642, i64 3)
  store i64 %t118, ptr %slot68
  br label %end.117
else.116:
  br label %end.117
end.117:
  br label %end.107
end.107:
  br label %end.97
end.97:
  br label %end.87
end.87:
  br label %end.77
end.77:
  %t119 = load i64, ptr %slot1
  %t120 = load i64, ptr %slot3
  %t121 = inttoptr i64 %t120 to ptr
  %t122 = getelementptr i64, ptr %t121, i64 0
  %t123 = load i64, ptr %t122
  %t124 = call i64 @"k.Generator.to_double"(i64 %t119, i64 %t123)
  store i64 %t124, ptr %slot125
  %t126 = load i64, ptr %slot1
  %t127 = load i64, ptr %slot4
  %t128 = inttoptr i64 %t127 to ptr
  %t129 = getelementptr i64, ptr %t128, i64 0
  %t130 = load i64, ptr %t129
  %t131 = call i64 @"k.Generator.to_double"(i64 %t126, i64 %t130)
  store i64 %t131, ptr %slot132
  %t133 = load i64, ptr %slot1
  %t134 = call i64 @kern_string_literal(ptr @.string.643, i64 5)
  %t135 = load i64, ptr %slot68
  %t136 = call i64 @kern_string_concat(i64 %t134, i64 %t135)
  %t137 = call i64 @kern_string_literal(ptr @.string.644, i64 8)
  %t138 = call i64 @kern_string_concat(i64 %t136, i64 %t137)
  %t139 = load i64, ptr %slot125
  %t140 = call i64 @kern_string_concat(i64 %t138, i64 %t139)
  %t141 = call i64 @kern_string_literal(ptr @.string.645, i64 2)
  %t142 = call i64 @kern_string_concat(i64 %t140, i64 %t141)
  %t143 = load i64, ptr %slot132
  %t144 = call i64 @kern_string_concat(i64 %t142, i64 %t143)
  %t145 = call i64 @"k.Generator.emit"(i64 %t133, i64 %t144)
  store i64 %t145, ptr %slot17
  br label %end.66
else.65:
  %t146 = load i64, ptr %slot15
  %t147 = call i64 @kern_string_literal(ptr @.string.646, i64 6)
  %t148 = call i64 @kern_string_compare(i64 %t146, i64 %t147)
  %t149 = icmp eq i64 %t148, 0
  %t150 = zext i1 %t149 to i64
  %t151 = icmp ne i64 %t150, 0
  br i1 %t151, label %then.152, label %else.153
then.152:
  %t155 = load i64, ptr %slot1
  %t156 = call i64 @kern_string_literal(ptr @.string.647, i64 19)
  %t157 = call i64 @kern_list_new()
  %t158 = load i64, ptr %slot3
  %t159 = inttoptr i64 %t158 to ptr
  %t160 = getelementptr i64, ptr %t159, i64 0
  %t161 = load i64, ptr %t160
  call void @kern_list_append(i64 %t157, i64 %t161)
  %t162 = load i64, ptr %slot4
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = getelementptr i64, ptr %t163, i64 0
  %t165 = load i64, ptr %t164
  call void @kern_list_append(i64 %t157, i64 %t165)
  %t166 = call i64 @"k.Generator.call"(i64 %t155, i64 %t156, i64 %t157)
  store i64 %t166, ptr %slot167
  %t168 = load i64, ptr %slot1
  %t169 = call i64 @kern_string_literal(ptr @.string.648, i64 5)
  %t170 = load i64, ptr %slot1
  %t171 = load i64, ptr %slot2
  %t172 = call i64 @"k.Generator.integer_predicate"(i64 %t170, i64 %t171)
  %t173 = call i64 @kern_string_concat(i64 %t169, i64 %t172)
  %t174 = call i64 @kern_string_literal(ptr @.string.649, i64 5)
  %t175 = call i64 @kern_string_concat(i64 %t173, i64 %t174)
  %t176 = load i64, ptr %slot167
  %t177 = call i64 @kern_string_concat(i64 %t175, i64 %t176)
  %t178 = call i64 @kern_string_literal(ptr @.string.650, i64 3)
  %t179 = call i64 @kern_string_concat(i64 %t177, i64 %t178)
  %t180 = call i64 @"k.Generator.emit"(i64 %t168, i64 %t179)
  store i64 %t180, ptr %slot17
  br label %end.154
else.153:
  %t181 = load i64, ptr %slot1
  %t182 = call i64 @kern_string_literal(ptr @.string.651, i64 15)
  %t183 = load i64, ptr %slot15
  %t184 = call i64 @kern_string_concat(i64 %t182, i64 %t183)
  %t185 = call i64 @"k.Generator.fail"(i64 %t181, i64 %t184)
  br label %end.154
end.154:
  br label %end.66
end.66:
  br label %end.36
end.36:
  %t186 = load i64, ptr %slot1
  %t187 = call i64 @kern_string_literal(ptr @.string.652, i64 8)
  %t188 = load i64, ptr %slot17
  %t189 = call i64 @kern_string_concat(i64 %t187, i64 %t188)
  %t190 = call i64 @kern_string_literal(ptr @.string.653, i64 7)
  %t191 = call i64 @kern_string_concat(i64 %t189, i64 %t190)
  %t192 = call i64 @"k.Generator.emit"(i64 %t186, i64 %t191)
  %t193 = call i64 @kern_string_literal(ptr @.string.654, i64 4)
  %t194 = call i64 @kern_allocate(i64 16)
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr i64, ptr %t195, i64 0
  store i64 %t192, ptr %t196
  %t197 = inttoptr i64 %t194 to ptr
  %t198 = getelementptr i64, ptr %t197, i64 1
  store i64 %t193, ptr %t198
  ret i64 %t194
}

define internal i64 @"k.Generator.expression"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot27 = alloca i64
  %slot42 = alloca i64
  %slot57 = alloca i64
  %slot83 = alloca i64
  %slot99 = alloca i64
  %slot103 = alloca i64
  %slot115 = alloca i64
  %slot153 = alloca i64
  %slot182 = alloca i64
  %slot186 = alloca i64
  %slot197 = alloca i64
  %slot201 = alloca i64
  %slot205 = alloca i64
  %slot209 = alloca i64
  %slot239 = alloca i64
  %slot281 = alloca i64
  %slot308 = alloca i64
  %slot312 = alloca i64
  %slot323 = alloca i64
  %slot327 = alloca i64
  %slot331 = alloca i64
  %slot332 = alloca i64
  %slot359 = alloca i64
  %slot363 = alloca i64
  %slot364 = alloca i64
  %slot365 = alloca i64
  %slot366 = alloca i64
  %slot367 = alloca i64
  %slot441 = alloca i64
  %slot445 = alloca i64
  %slot449 = alloca i64
  %slot450 = alloca i64
  %slot486 = alloca i64
  %slot514 = alloca i64
  %slot520 = alloca i64
  %slot534 = alloca i64
  %slot590 = alloca i64
  %slot594 = alloca i64
  %slot598 = alloca i64
  %slot608 = alloca i64
  %slot612 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr i64, ptr %t4, i64 1
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 16
  %t10 = load i64, ptr %t9
  %t11 = inttoptr i64 %t7 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 16
  store i64 %t6, ptr %t12
  %t13 = load i64, ptr %slot2
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 0
  %t16 = load i64, ptr %t15
  %t18 = inttoptr i64 %t16 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 0
  %t20 = load i64, ptr %t19
  %t23 = icmp eq i64 %t20, 0
  br i1 %t23, label %case.21, label %next.22
case.21:
  %t24 = inttoptr i64 %t16 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 1
  %t26 = load i64, ptr %t25
  store i64 %t26, ptr %slot27
  %t28 = load i64, ptr %slot27
  %t29 = call i64 @kern_string_from_int(i64 %t28)
  %t30 = call i64 @kern_string_literal(ptr @.string.655, i64 3)
  %t31 = call i64 @kern_allocate(i64 16)
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 0
  store i64 %t29, ptr %t33
  %t34 = inttoptr i64 %t31 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 1
  store i64 %t30, ptr %t35
  ret i64 %t31
next.22:
  %t38 = icmp eq i64 %t20, 1
  br i1 %t38, label %case.36, label %next.37
case.36:
  %t39 = inttoptr i64 %t16 to ptr
  %t40 = getelementptr i64, ptr %t39, i64 1
  %t41 = load i64, ptr %t40
  store i64 %t41, ptr %slot42
  %t43 = load i64, ptr %slot42
  %t44 = call i64 @kern_string_from_int(i64 %t43)
  %t45 = call i64 @kern_string_literal(ptr @.string.656, i64 5)
  %t46 = call i64 @kern_allocate(i64 16)
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr i64, ptr %t47, i64 0
  store i64 %t44, ptr %t48
  %t49 = inttoptr i64 %t46 to ptr
  %t50 = getelementptr i64, ptr %t49, i64 1
  store i64 %t45, ptr %t50
  ret i64 %t46
next.37:
  %t53 = icmp eq i64 %t20, 3
  br i1 %t53, label %case.51, label %next.52
case.51:
  %t54 = inttoptr i64 %t16 to ptr
  %t55 = getelementptr i64, ptr %t54, i64 1
  %t56 = load i64, ptr %t55
  store i64 %t56, ptr %slot57
  %t58 = load i64, ptr %slot57
  %t59 = icmp ne i64 %t58, 0
  br i1 %t59, label %then.60, label %else.61
then.60:
  %t63 = call i64 @kern_string_literal(ptr @.string.657, i64 1)
  %t64 = call i64 @kern_string_literal(ptr @.string.658, i64 4)
  %t65 = call i64 @kern_allocate(i64 16)
  %t66 = inttoptr i64 %t65 to ptr
  %t67 = getelementptr i64, ptr %t66, i64 0
  store i64 %t63, ptr %t67
  %t68 = inttoptr i64 %t65 to ptr
  %t69 = getelementptr i64, ptr %t68, i64 1
  store i64 %t64, ptr %t69
  ret i64 %t65
else.61:
  br label %end.62
end.62:
  %t70 = call i64 @kern_string_literal(ptr @.string.659, i64 1)
  %t71 = call i64 @kern_string_literal(ptr @.string.660, i64 4)
  %t72 = call i64 @kern_allocate(i64 16)
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr i64, ptr %t73, i64 0
  store i64 %t70, ptr %t74
  %t75 = inttoptr i64 %t72 to ptr
  %t76 = getelementptr i64, ptr %t75, i64 1
  store i64 %t71, ptr %t76
  ret i64 %t72
next.52:
  %t79 = icmp eq i64 %t20, 2
  br i1 %t79, label %case.77, label %next.78
case.77:
  %t80 = inttoptr i64 %t16 to ptr
  %t81 = getelementptr i64, ptr %t80, i64 1
  %t82 = load i64, ptr %t81
  store i64 %t82, ptr %slot83
  %t84 = load i64, ptr %slot1
  %t85 = load i64, ptr %slot83
  %t86 = call i64 @"k.Generator.string_literal"(i64 %t84, i64 %t85)
  %t87 = call i64 @kern_string_literal(ptr @.string.661, i64 6)
  %t88 = call i64 @kern_allocate(i64 16)
  %t89 = inttoptr i64 %t88 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 0
  store i64 %t86, ptr %t90
  %t91 = inttoptr i64 %t88 to ptr
  %t92 = getelementptr i64, ptr %t91, i64 1
  store i64 %t87, ptr %t92
  ret i64 %t88
next.78:
  %t95 = icmp eq i64 %t20, 4
  br i1 %t95, label %case.93, label %next.94
case.93:
  %t96 = inttoptr i64 %t16 to ptr
  %t97 = getelementptr i64, ptr %t96, i64 1
  %t98 = load i64, ptr %t97
  store i64 %t98, ptr %slot99
  %t100 = load i64, ptr %slot1
  %t101 = load i64, ptr %slot99
  %t102 = call i64 @"k.Generator.lookup"(i64 %t100, i64 %t101)
  store i64 %t102, ptr %slot103
  %t104 = load i64, ptr %slot103
  %t106 = inttoptr i64 %t104 to ptr
  %t107 = getelementptr i64, ptr %t106, i64 0
  %t108 = load i64, ptr %t107
  %t111 = icmp eq i64 %t108, 1
  br i1 %t111, label %case.109, label %next.110
case.109:
  %t112 = inttoptr i64 %t104 to ptr
  %t113 = getelementptr i64, ptr %t112, i64 1
  %t114 = load i64, ptr %t113
  store i64 %t114, ptr %slot115
  %t116 = load i64, ptr %slot1
  %t117 = call i64 @kern_string_literal(ptr @.string.662, i64 14)
  %t118 = load i64, ptr %slot115
  %t119 = inttoptr i64 %t118 to ptr
  %t120 = getelementptr i64, ptr %t119, i64 1
  %t121 = load i64, ptr %t120
  %t122 = call i64 @kern_string_concat(i64 %t117, i64 %t121)
  %t123 = call i64 @"k.Generator.emit"(i64 %t116, i64 %t122)
  %t124 = load i64, ptr %slot115
  %t125 = inttoptr i64 %t124 to ptr
  %t126 = getelementptr i64, ptr %t125, i64 0
  %t127 = load i64, ptr %t126
  %t128 = call i64 @kern_allocate(i64 16)
  %t129 = inttoptr i64 %t128 to ptr
  %t130 = getelementptr i64, ptr %t129, i64 0
  store i64 %t123, ptr %t130
  %t131 = inttoptr i64 %t128 to ptr
  %t132 = getelementptr i64, ptr %t131, i64 1
  store i64 %t127, ptr %t132
  ret i64 %t128
next.110:
  %t135 = icmp eq i64 %t108, 0
  br i1 %t135, label %case.133, label %next.134
case.133:
  br label %matched.105
next.134:
  %t136 = call i64 @kern_string_literal(ptr @.string.663, i64 15)
  call void @kern_panic(i64 %t136)
  unreachable
matched.105:
  %t137 = load i64, ptr %slot1
  %t138 = inttoptr i64 %t137 to ptr
  %t139 = getelementptr i64, ptr %t138, i64 5
  %t140 = load i64, ptr %t139
  %t141 = load i64, ptr %slot99
  %t142 = call i64 @kern_map_contains(i64 %t140, i64 %t141)
  %t143 = icmp ne i64 %t142, 0
  br i1 %t143, label %then.144, label %else.145
then.144:
  %t147 = load i64, ptr %slot1
  %t148 = inttoptr i64 %t147 to ptr
  %t149 = getelementptr i64, ptr %t148, i64 5
  %t150 = load i64, ptr %t149
  %t151 = load i64, ptr %slot99
  %t152 = call i64 @kern_map_get(i64 %t150, i64 %t151)
  store i64 %t152, ptr %slot153
  %t154 = load i64, ptr %slot1
  %t155 = call i64 @kern_string_literal(ptr @.string.664, i64 14)
  %t156 = load i64, ptr %slot153
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr i64, ptr %t157, i64 1
  %t159 = load i64, ptr %t158
  %t160 = call i64 @kern_string_concat(i64 %t155, i64 %t159)
  %t161 = call i64 @"k.Generator.emit"(i64 %t154, i64 %t160)
  %t162 = load i64, ptr %slot153
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = getelementptr i64, ptr %t163, i64 0
  %t165 = load i64, ptr %t164
  %t166 = call i64 @kern_allocate(i64 16)
  %t167 = inttoptr i64 %t166 to ptr
  %t168 = getelementptr i64, ptr %t167, i64 0
  store i64 %t161, ptr %t168
  %t169 = inttoptr i64 %t166 to ptr
  %t170 = getelementptr i64, ptr %t169, i64 1
  store i64 %t165, ptr %t170
  ret i64 %t166
else.145:
  br label %end.146
end.146:
  %t171 = load i64, ptr %slot1
  %t172 = call i64 @kern_string_literal(ptr @.string.665, i64 13)
  %t173 = load i64, ptr %slot99
  %t174 = call i64 @kern_string_concat(i64 %t172, i64 %t173)
  %t175 = call i64 @"k.Generator.fail"(i64 %t171, i64 %t174)
  br label %matched.17
next.94:
  %t178 = icmp eq i64 %t20, 5
  br i1 %t178, label %case.176, label %next.177
case.176:
  %t179 = inttoptr i64 %t16 to ptr
  %t180 = getelementptr i64, ptr %t179, i64 1
  %t181 = load i64, ptr %t180
  store i64 %t181, ptr %slot182
  %t183 = inttoptr i64 %t16 to ptr
  %t184 = getelementptr i64, ptr %t183, i64 2
  %t185 = load i64, ptr %t184
  store i64 %t185, ptr %slot186
  %t187 = load i64, ptr %slot1
  %t188 = load i64, ptr %slot182
  %t189 = load i64, ptr %slot186
  %t190 = call i64 @"k.Generator.field_expression"(i64 %t187, i64 %t188, i64 %t189)
  ret i64 %t190
next.177:
  %t193 = icmp eq i64 %t20, 6
  br i1 %t193, label %case.191, label %next.192
case.191:
  %t194 = inttoptr i64 %t16 to ptr
  %t195 = getelementptr i64, ptr %t194, i64 1
  %t196 = load i64, ptr %t195
  store i64 %t196, ptr %slot197
  %t198 = inttoptr i64 %t16 to ptr
  %t199 = getelementptr i64, ptr %t198, i64 2
  %t200 = load i64, ptr %t199
  store i64 %t200, ptr %slot201
  %t202 = load i64, ptr %slot1
  %t203 = load i64, ptr %slot197
  %t204 = call i64 @"k.Generator.expression"(i64 %t202, i64 %t203)
  store i64 %t204, ptr %slot205
  %t206 = load i64, ptr %slot1
  %t207 = load i64, ptr %slot201
  %t208 = call i64 @"k.Generator.expression"(i64 %t206, i64 %t207)
  store i64 %t208, ptr %slot209
  %t210 = load i64, ptr %slot205
  %t211 = inttoptr i64 %t210 to ptr
  %t212 = getelementptr i64, ptr %t211, i64 1
  %t213 = load i64, ptr %t212
  %t214 = call i64 @kern_string_literal(ptr @.string.666, i64 5)
  %t215 = call i64 @"k.starts_with"(i64 %t213, i64 %t214)
  %t216 = icmp ne i64 %t215, 0
  br i1 %t216, label %then.217, label %else.218
then.217:
  %t220 = load i64, ptr %slot1
  %t221 = call i64 @kern_string_literal(ptr @.string.667, i64 3)
  %t222 = load i64, ptr %slot209
  %t223 = inttoptr i64 %t222 to ptr
  %t224 = getelementptr i64, ptr %t223, i64 1
  %t225 = load i64, ptr %t224
  %t226 = call i64 @"k.Generator.check"(i64 %t220, i64 %t221, i64 %t225)
  %t227 = load i64, ptr %slot1
  %t228 = call i64 @kern_string_literal(ptr @.string.668, i64 13)
  %t229 = call i64 @kern_list_new()
  %t230 = load i64, ptr %slot205
  %t231 = inttoptr i64 %t230 to ptr
  %t232 = getelementptr i64, ptr %t231, i64 0
  %t233 = load i64, ptr %t232
  call void @kern_list_append(i64 %t229, i64 %t233)
  %t234 = load i64, ptr %slot209
  %t235 = inttoptr i64 %t234 to ptr
  %t236 = getelementptr i64, ptr %t235, i64 0
  %t237 = load i64, ptr %t236
  call void @kern_list_append(i64 %t229, i64 %t237)
  %t238 = call i64 @"k.Generator.call"(i64 %t227, i64 %t228, i64 %t229)
  store i64 %t238, ptr %slot239
  %t240 = load i64, ptr %slot239
  %t241 = load i64, ptr %slot205
  %t242 = inttoptr i64 %t241 to ptr
  %t243 = getelementptr i64, ptr %t242, i64 1
  %t244 = load i64, ptr %t243
  %t245 = call i64 @kern_string_literal(ptr @.string.669, i64 5)
  %t246 = call i64 @"k.inner_type"(i64 %t244, i64 %t245)
  %t247 = call i64 @kern_allocate(i64 16)
  %t248 = inttoptr i64 %t247 to ptr
  %t249 = getelementptr i64, ptr %t248, i64 0
  store i64 %t240, ptr %t249
  %t250 = inttoptr i64 %t247 to ptr
  %t251 = getelementptr i64, ptr %t250, i64 1
  store i64 %t246, ptr %t251
  ret i64 %t247
else.218:
  br label %end.219
end.219:
  %t252 = load i64, ptr %slot205
  %t253 = inttoptr i64 %t252 to ptr
  %t254 = getelementptr i64, ptr %t253, i64 1
  %t255 = load i64, ptr %t254
  %t256 = call i64 @kern_string_literal(ptr @.string.670, i64 4)
  %t257 = call i64 @"k.starts_with"(i64 %t255, i64 %t256)
  %t258 = icmp ne i64 %t257, 0
  br i1 %t258, label %then.259, label %else.260
then.259:
  %t262 = load i64, ptr %slot1
  %t263 = call i64 @kern_string_literal(ptr @.string.671, i64 6)
  %t264 = load i64, ptr %slot209
  %t265 = inttoptr i64 %t264 to ptr
  %t266 = getelementptr i64, ptr %t265, i64 1
  %t267 = load i64, ptr %t266
  %t268 = call i64 @"k.Generator.check"(i64 %t262, i64 %t263, i64 %t267)
  %t269 = load i64, ptr %slot1
  %t270 = call i64 @kern_string_literal(ptr @.string.672, i64 12)
  %t271 = call i64 @kern_list_new()
  %t272 = load i64, ptr %slot205
  %t273 = inttoptr i64 %t272 to ptr
  %t274 = getelementptr i64, ptr %t273, i64 0
  %t275 = load i64, ptr %t274
  call void @kern_list_append(i64 %t271, i64 %t275)
  %t276 = load i64, ptr %slot209
  %t277 = inttoptr i64 %t276 to ptr
  %t278 = getelementptr i64, ptr %t277, i64 0
  %t279 = load i64, ptr %t278
  call void @kern_list_append(i64 %t271, i64 %t279)
  %t280 = call i64 @"k.Generator.call"(i64 %t269, i64 %t270, i64 %t271)
  store i64 %t280, ptr %slot281
  %t282 = load i64, ptr %slot281
  %t283 = load i64, ptr %slot205
  %t284 = inttoptr i64 %t283 to ptr
  %t285 = getelementptr i64, ptr %t284, i64 1
  %t286 = load i64, ptr %t285
  %t287 = call i64 @kern_string_literal(ptr @.string.673, i64 4)
  %t288 = call i64 @"k.inner_type"(i64 %t286, i64 %t287)
  %t289 = call i64 @kern_allocate(i64 16)
  %t290 = inttoptr i64 %t289 to ptr
  %t291 = getelementptr i64, ptr %t290, i64 0
  store i64 %t282, ptr %t291
  %t292 = inttoptr i64 %t289 to ptr
  %t293 = getelementptr i64, ptr %t292, i64 1
  store i64 %t288, ptr %t293
  ret i64 %t289
else.260:
  br label %end.261
end.261:
  %t294 = load i64, ptr %slot1
  %t295 = call i64 @kern_string_literal(ptr @.string.674, i64 13)
  %t296 = load i64, ptr %slot205
  %t297 = inttoptr i64 %t296 to ptr
  %t298 = getelementptr i64, ptr %t297, i64 1
  %t299 = load i64, ptr %t298
  %t300 = call i64 @kern_string_concat(i64 %t295, i64 %t299)
  %t301 = call i64 @"k.Generator.fail"(i64 %t294, i64 %t300)
  br label %matched.17
next.192:
  %t304 = icmp eq i64 %t20, 7
  br i1 %t304, label %case.302, label %next.303
case.302:
  %t305 = inttoptr i64 %t16 to ptr
  %t306 = getelementptr i64, ptr %t305, i64 1
  %t307 = load i64, ptr %t306
  store i64 %t307, ptr %slot308
  %t309 = inttoptr i64 %t16 to ptr
  %t310 = getelementptr i64, ptr %t309, i64 2
  %t311 = load i64, ptr %t310
  store i64 %t311, ptr %slot312
  %t313 = load i64, ptr %slot1
  %t314 = load i64, ptr %slot308
  %t315 = load i64, ptr %slot312
  %t316 = call i64 @"k.Generator.call_expression"(i64 %t313, i64 %t314, i64 %t315)
  ret i64 %t316
next.303:
  %t319 = icmp eq i64 %t20, 8
  br i1 %t319, label %case.317, label %next.318
case.317:
  %t320 = inttoptr i64 %t16 to ptr
  %t321 = getelementptr i64, ptr %t320, i64 1
  %t322 = load i64, ptr %t321
  store i64 %t322, ptr %slot323
  %t324 = inttoptr i64 %t16 to ptr
  %t325 = getelementptr i64, ptr %t324, i64 2
  %t326 = load i64, ptr %t325
  store i64 %t326, ptr %slot327
  %t328 = inttoptr i64 %t16 to ptr
  %t329 = getelementptr i64, ptr %t328, i64 3
  %t330 = load i64, ptr %t329
  store i64 %t330, ptr %slot331
  %t333 = load i64, ptr %slot323
  %t334 = call i64 @kern_string_literal(ptr @.string.675, i64 3)
  %t335 = call i64 @kern_string_compare(i64 %t333, i64 %t334)
  %t336 = icmp eq i64 %t335, 0
  %t337 = zext i1 %t336 to i64
  store i64 %t337, ptr %slot332
  %t338 = icmp ne i64 %t337, 0
  br i1 %t338, label %logic.340, label %right.339
right.339:
  %t341 = load i64, ptr %slot323
  %t342 = call i64 @kern_string_literal(ptr @.string.676, i64 2)
  %t343 = call i64 @kern_string_compare(i64 %t341, i64 %t342)
  %t344 = icmp eq i64 %t343, 0
  %t345 = zext i1 %t344 to i64
  store i64 %t345, ptr %slot332
  br label %logic.340
logic.340:
  %t346 = load i64, ptr %slot332
  %t347 = icmp ne i64 %t346, 0
  br i1 %t347, label %then.348, label %else.349
then.348:
  %t351 = load i64, ptr %slot1
  %t352 = load i64, ptr %slot323
  %t353 = load i64, ptr %slot327
  %t354 = load i64, ptr %slot331
  %t355 = call i64 @"k.Generator.logical"(i64 %t351, i64 %t352, i64 %t353, i64 %t354)
  ret i64 %t355
else.349:
  br label %end.350
end.350:
  %t356 = load i64, ptr %slot1
  %t357 = load i64, ptr %slot327
  %t358 = call i64 @"k.Generator.expression"(i64 %t356, i64 %t357)
  store i64 %t358, ptr %slot359
  %t360 = load i64, ptr %slot1
  %t361 = load i64, ptr %slot331
  %t362 = call i64 @"k.Generator.expression"(i64 %t360, i64 %t361)
  store i64 %t362, ptr %slot363
  %t368 = load i64, ptr %slot323
  %t369 = call i64 @kern_string_literal(ptr @.string.677, i64 1)
  %t370 = call i64 @kern_string_compare(i64 %t368, i64 %t369)
  %t371 = icmp eq i64 %t370, 0
  %t372 = zext i1 %t371 to i64
  store i64 %t372, ptr %slot367
  %t373 = icmp ne i64 %t372, 0
  br i1 %t373, label %logic.375, label %right.374
right.374:
  %t376 = load i64, ptr %slot323
  %t377 = call i64 @kern_string_literal(ptr @.string.678, i64 1)
  %t378 = call i64 @kern_string_compare(i64 %t376, i64 %t377)
  %t379 = icmp eq i64 %t378, 0
  %t380 = zext i1 %t379 to i64
  store i64 %t380, ptr %slot367
  br label %logic.375
logic.375:
  %t381 = load i64, ptr %slot367
  store i64 %t381, ptr %slot366
  %t382 = icmp ne i64 %t381, 0
  br i1 %t382, label %logic.384, label %right.383
right.383:
  %t385 = load i64, ptr %slot323
  %t386 = call i64 @kern_string_literal(ptr @.string.679, i64 1)
  %t387 = call i64 @kern_string_compare(i64 %t385, i64 %t386)
  %t388 = icmp eq i64 %t387, 0
  %t389 = zext i1 %t388 to i64
  store i64 %t389, ptr %slot366
  br label %logic.384
logic.384:
  %t390 = load i64, ptr %slot366
  store i64 %t390, ptr %slot365
  %t391 = icmp ne i64 %t390, 0
  br i1 %t391, label %logic.393, label %right.392
right.392:
  %t394 = load i64, ptr %slot323
  %t395 = call i64 @kern_string_literal(ptr @.string.680, i64 1)
  %t396 = call i64 @kern_string_compare(i64 %t394, i64 %t395)
  %t397 = icmp eq i64 %t396, 0
  %t398 = zext i1 %t397 to i64
  store i64 %t398, ptr %slot365
  br label %logic.393
logic.393:
  %t399 = load i64, ptr %slot365
  store i64 %t399, ptr %slot364
  %t400 = icmp ne i64 %t399, 0
  br i1 %t400, label %logic.402, label %right.401
right.401:
  %t403 = load i64, ptr %slot323
  %t404 = call i64 @kern_string_literal(ptr @.string.681, i64 1)
  %t405 = call i64 @kern_string_compare(i64 %t403, i64 %t404)
  %t406 = icmp eq i64 %t405, 0
  %t407 = zext i1 %t406 to i64
  store i64 %t407, ptr %slot364
  br label %logic.402
logic.402:
  %t408 = load i64, ptr %slot364
  %t409 = icmp ne i64 %t408, 0
  br i1 %t409, label %then.410, label %else.411
then.410:
  %t413 = load i64, ptr %slot1
  %t414 = load i64, ptr %slot323
  %t415 = load i64, ptr %slot359
  %t416 = load i64, ptr %slot363
  %t417 = call i64 @"k.Generator.arithmetic"(i64 %t413, i64 %t414, i64 %t415, i64 %t416)
  ret i64 %t417
else.411:
  br label %end.412
end.412:
  %t418 = load i64, ptr %slot323
  %t419 = call i64 @kern_string_literal(ptr @.string.682, i64 1)
  %t420 = call i64 @kern_string_compare(i64 %t418, i64 %t419)
  %t421 = icmp eq i64 %t420, 0
  %t422 = zext i1 %t421 to i64
  %t423 = icmp ne i64 %t422, 0
  br i1 %t423, label %then.424, label %else.425
then.424:
  %t427 = load i64, ptr %slot1
  %t428 = call i64 @kern_string_literal(ptr @.string.683, i64 43)
  %t429 = call i64 @"k.Generator.fail"(i64 %t427, i64 %t428)
  br label %end.426
else.425:
  br label %end.426
end.426:
  %t430 = load i64, ptr %slot1
  %t431 = load i64, ptr %slot323
  %t432 = load i64, ptr %slot359
  %t433 = load i64, ptr %slot363
  %t434 = call i64 @"k.Generator.compare"(i64 %t430, i64 %t431, i64 %t432, i64 %t433)
  ret i64 %t434
next.318:
  %t437 = icmp eq i64 %t20, 9
  br i1 %t437, label %case.435, label %next.436
case.435:
  %t438 = inttoptr i64 %t16 to ptr
  %t439 = getelementptr i64, ptr %t438, i64 1
  %t440 = load i64, ptr %t439
  store i64 %t440, ptr %slot441
  %t442 = inttoptr i64 %t16 to ptr
  %t443 = getelementptr i64, ptr %t442, i64 2
  %t444 = load i64, ptr %t443
  store i64 %t444, ptr %slot445
  %t446 = load i64, ptr %slot1
  %t447 = load i64, ptr %slot445
  %t448 = call i64 @"k.Generator.expression"(i64 %t446, i64 %t447)
  store i64 %t448, ptr %slot449
  %t451 = load i64, ptr %slot441
  %t452 = call i64 @kern_string_literal(ptr @.string.684, i64 1)
  %t453 = call i64 @kern_string_compare(i64 %t451, i64 %t452)
  %t454 = icmp eq i64 %t453, 0
  %t455 = zext i1 %t454 to i64
  store i64 %t455, ptr %slot450
  %t456 = icmp ne i64 %t455, 0
  br i1 %t456, label %right.457, label %logic.458
right.457:
  %t459 = load i64, ptr %slot449
  %t460 = inttoptr i64 %t459 to ptr
  %t461 = getelementptr i64, ptr %t460, i64 1
  %t462 = load i64, ptr %t461
  %t463 = call i64 @kern_string_literal(ptr @.string.685, i64 3)
  %t464 = call i64 @kern_string_compare(i64 %t462, i64 %t463)
  %t465 = icmp eq i64 %t464, 0
  %t466 = zext i1 %t465 to i64
  store i64 %t466, ptr %slot450
  br label %logic.458
logic.458:
  %t467 = load i64, ptr %slot450
  %t468 = icmp ne i64 %t467, 0
  br i1 %t468, label %then.469, label %else.470
then.469:
  %t472 = load i64, ptr %slot1
  %t473 = call i64 @kern_string_literal(ptr @.string.686, i64 11)
  %t474 = load i64, ptr %slot449
  %t475 = inttoptr i64 %t474 to ptr
  %t476 = getelementptr i64, ptr %t475, i64 0
  %t477 = load i64, ptr %t476
  %t478 = call i64 @kern_string_concat(i64 %t473, i64 %t477)
  %t479 = call i64 @"k.Generator.emit"(i64 %t472, i64 %t478)
  %t480 = call i64 @kern_string_literal(ptr @.string.687, i64 3)
  %t481 = call i64 @kern_allocate(i64 16)
  %t482 = inttoptr i64 %t481 to ptr
  %t483 = getelementptr i64, ptr %t482, i64 0
  store i64 %t479, ptr %t483
  %t484 = inttoptr i64 %t481 to ptr
  %t485 = getelementptr i64, ptr %t484, i64 1
  store i64 %t480, ptr %t485
  ret i64 %t481
else.470:
  br label %end.471
end.471:
  %t487 = load i64, ptr %slot441
  %t488 = call i64 @kern_string_literal(ptr @.string.688, i64 1)
  %t489 = call i64 @kern_string_compare(i64 %t487, i64 %t488)
  %t490 = icmp eq i64 %t489, 0
  %t491 = zext i1 %t490 to i64
  store i64 %t491, ptr %slot486
  %t492 = icmp ne i64 %t491, 0
  br i1 %t492, label %right.493, label %logic.494
right.493:
  %t495 = load i64, ptr %slot449
  %t496 = inttoptr i64 %t495 to ptr
  %t497 = getelementptr i64, ptr %t496, i64 1
  %t498 = load i64, ptr %t497
  %t499 = call i64 @kern_string_literal(ptr @.string.689, i64 5)
  %t500 = call i64 @kern_string_compare(i64 %t498, i64 %t499)
  %t501 = icmp eq i64 %t500, 0
  %t502 = zext i1 %t501 to i64
  store i64 %t502, ptr %slot486
  br label %logic.494
logic.494:
  %t503 = load i64, ptr %slot486
  %t504 = icmp ne i64 %t503, 0
  br i1 %t504, label %then.505, label %else.506
then.505:
  %t508 = load i64, ptr %slot1
  %t509 = load i64, ptr %slot449
  %t510 = inttoptr i64 %t509 to ptr
  %t511 = getelementptr i64, ptr %t510, i64 0
  %t512 = load i64, ptr %t511
  %t513 = call i64 @"k.Generator.to_double"(i64 %t508, i64 %t512)
  store i64 %t513, ptr %slot514
  %t515 = load i64, ptr %slot1
  %t516 = call i64 @kern_string_literal(ptr @.string.690, i64 12)
  %t517 = load i64, ptr %slot514
  %t518 = call i64 @kern_string_concat(i64 %t516, i64 %t517)
  %t519 = call i64 @"k.Generator.emit"(i64 %t515, i64 %t518)
  store i64 %t519, ptr %slot520
  %t521 = load i64, ptr %slot1
  %t522 = call i64 @kern_string_literal(ptr @.string.691, i64 15)
  %t523 = load i64, ptr %slot520
  %t524 = call i64 @kern_string_concat(i64 %t522, i64 %t523)
  %t525 = call i64 @kern_string_literal(ptr @.string.692, i64 7)
  %t526 = call i64 @kern_string_concat(i64 %t524, i64 %t525)
  %t527 = call i64 @"k.Generator.emit"(i64 %t521, i64 %t526)
  %t528 = call i64 @kern_string_literal(ptr @.string.693, i64 5)
  %t529 = call i64 @kern_allocate(i64 16)
  %t530 = inttoptr i64 %t529 to ptr
  %t531 = getelementptr i64, ptr %t530, i64 0
  store i64 %t527, ptr %t531
  %t532 = inttoptr i64 %t529 to ptr
  %t533 = getelementptr i64, ptr %t532, i64 1
  store i64 %t528, ptr %t533
  ret i64 %t529
else.506:
  br label %end.507
end.507:
  %t535 = load i64, ptr %slot441
  %t536 = call i64 @kern_string_literal(ptr @.string.694, i64 3)
  %t537 = call i64 @kern_string_compare(i64 %t535, i64 %t536)
  %t538 = icmp eq i64 %t537, 0
  %t539 = zext i1 %t538 to i64
  store i64 %t539, ptr %slot534
  %t540 = icmp ne i64 %t539, 0
  br i1 %t540, label %right.541, label %logic.542
right.541:
  %t543 = load i64, ptr %slot449
  %t544 = inttoptr i64 %t543 to ptr
  %t545 = getelementptr i64, ptr %t544, i64 1
  %t546 = load i64, ptr %t545
  %t547 = call i64 @kern_string_literal(ptr @.string.695, i64 4)
  %t548 = call i64 @kern_string_compare(i64 %t546, i64 %t547)
  %t549 = icmp eq i64 %t548, 0
  %t550 = zext i1 %t549 to i64
  store i64 %t550, ptr %slot534
  br label %logic.542
logic.542:
  %t551 = load i64, ptr %slot534
  %t552 = icmp ne i64 %t551, 0
  br i1 %t552, label %then.553, label %else.554
then.553:
  %t556 = load i64, ptr %slot1
  %t557 = call i64 @kern_string_literal(ptr @.string.696, i64 8)
  %t558 = load i64, ptr %slot449
  %t559 = inttoptr i64 %t558 to ptr
  %t560 = getelementptr i64, ptr %t559, i64 0
  %t561 = load i64, ptr %t560
  %t562 = call i64 @kern_string_concat(i64 %t557, i64 %t561)
  %t563 = call i64 @kern_string_literal(ptr @.string.697, i64 3)
  %t564 = call i64 @kern_string_concat(i64 %t562, i64 %t563)
  %t565 = call i64 @"k.Generator.emit"(i64 %t556, i64 %t564)
  %t566 = call i64 @kern_string_literal(ptr @.string.698, i64 4)
  %t567 = call i64 @kern_allocate(i64 16)
  %t568 = inttoptr i64 %t567 to ptr
  %t569 = getelementptr i64, ptr %t568, i64 0
  store i64 %t565, ptr %t569
  %t570 = inttoptr i64 %t567 to ptr
  %t571 = getelementptr i64, ptr %t570, i64 1
  store i64 %t566, ptr %t571
  ret i64 %t567
else.554:
  br label %end.555
end.555:
  %t572 = load i64, ptr %slot1
  %t573 = call i64 @kern_string_literal(ptr @.string.699, i64 13)
  %t574 = load i64, ptr %slot441
  %t575 = call i64 @kern_string_concat(i64 %t573, i64 %t574)
  %t576 = call i64 @kern_string_literal(ptr @.string.700, i64 4)
  %t577 = call i64 @kern_string_concat(i64 %t575, i64 %t576)
  %t578 = load i64, ptr %slot449
  %t579 = inttoptr i64 %t578 to ptr
  %t580 = getelementptr i64, ptr %t579, i64 1
  %t581 = load i64, ptr %t580
  %t582 = call i64 @kern_string_concat(i64 %t577, i64 %t581)
  %t583 = call i64 @"k.Generator.fail"(i64 %t572, i64 %t582)
  br label %matched.17
next.436:
  %t586 = icmp eq i64 %t20, 10
  br i1 %t586, label %case.584, label %next.585
case.584:
  %t587 = inttoptr i64 %t16 to ptr
  %t588 = getelementptr i64, ptr %t587, i64 1
  %t589 = load i64, ptr %t588
  store i64 %t589, ptr %slot590
  %t591 = inttoptr i64 %t16 to ptr
  %t592 = getelementptr i64, ptr %t591, i64 2
  %t593 = load i64, ptr %t592
  store i64 %t593, ptr %slot594
  %t595 = inttoptr i64 %t16 to ptr
  %t596 = getelementptr i64, ptr %t595, i64 3
  %t597 = load i64, ptr %t596
  store i64 %t597, ptr %slot598
  %t599 = load i64, ptr %slot1
  %t600 = call i64 @kern_string_literal(ptr @.string.701, i64 31)
  %t601 = call i64 @"k.Generator.fail"(i64 %t599, i64 %t600)
  br label %matched.17
next.585:
  %t604 = icmp eq i64 %t20, 11
  br i1 %t604, label %case.602, label %next.603
case.602:
  %t605 = inttoptr i64 %t16 to ptr
  %t606 = getelementptr i64, ptr %t605, i64 1
  %t607 = load i64, ptr %t606
  store i64 %t607, ptr %slot608
  %t609 = inttoptr i64 %t16 to ptr
  %t610 = getelementptr i64, ptr %t609, i64 2
  %t611 = load i64, ptr %t610
  store i64 %t611, ptr %slot612
  %t613 = load i64, ptr %slot1
  %t614 = call i64 @kern_string_literal(ptr @.string.702, i64 48)
  %t615 = call i64 @"k.Generator.fail"(i64 %t613, i64 %t614)
  br label %matched.17
next.603:
  %t616 = call i64 @kern_string_literal(ptr @.string.703, i64 15)
  call void @kern_panic(i64 %t616)
  unreachable
matched.17:
  %t617 = call i64 @kern_string_literal(ptr @.string.704, i64 1)
  %t618 = call i64 @kern_string_literal(ptr @.string.705, i64 4)
  %t619 = call i64 @kern_allocate(i64 16)
  %t620 = inttoptr i64 %t619 to ptr
  %t621 = getelementptr i64, ptr %t620, i64 0
  store i64 %t617, ptr %t621
  %t622 = inttoptr i64 %t619 to ptr
  %t623 = getelementptr i64, ptr %t622, i64 1
  store i64 %t618, ptr %t623
  ret i64 %t619
}

define internal i64 @"k.Generator.logical"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot7 = alloca i64
  %slot11 = alloca i64
  %slot32 = alloca i64
  %slot36 = alloca i64
  %slot40 = alloca i64
  %slot66 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @"k.Generator.slot"(i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot1
  %t9 = load i64, ptr %slot3
  %t10 = call i64 @"k.Generator.expression"(i64 %t8, i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @kern_string_literal(ptr @.string.706, i64 4)
  %t14 = load i64, ptr %slot11
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 1
  %t17 = load i64, ptr %t16
  %t18 = call i64 @"k.Generator.check"(i64 %t12, i64 %t13, i64 %t17)
  %t19 = load i64, ptr %slot1
  %t20 = load i64, ptr %slot11
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr i64, ptr %t21, i64 0
  %t23 = load i64, ptr %t22
  %t24 = load i64, ptr %slot7
  %t25 = call i64 @"k.Generator.store_local"(i64 %t19, i64 %t23, i64 %t24)
  %t26 = load i64, ptr %slot1
  %t27 = load i64, ptr %slot11
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 0
  %t30 = load i64, ptr %t29
  %t31 = call i64 @"k.Generator.truth"(i64 %t26, i64 %t30)
  store i64 %t31, ptr %slot32
  %t33 = load i64, ptr %slot1
  %t34 = call i64 @kern_string_literal(ptr @.string.707, i64 5)
  %t35 = call i64 @"k.Generator.label"(i64 %t33, i64 %t34)
  store i64 %t35, ptr %slot36
  %t37 = load i64, ptr %slot1
  %t38 = call i64 @kern_string_literal(ptr @.string.708, i64 5)
  %t39 = call i64 @"k.Generator.label"(i64 %t37, i64 %t38)
  store i64 %t39, ptr %slot40
  %t41 = load i64, ptr %slot2
  %t42 = call i64 @kern_string_literal(ptr @.string.709, i64 3)
  %t43 = call i64 @kern_string_compare(i64 %t41, i64 %t42)
  %t44 = icmp eq i64 %t43, 0
  %t45 = zext i1 %t44 to i64
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %then.47, label %else.48
then.47:
  %t50 = load i64, ptr %slot1
  %t51 = load i64, ptr %slot32
  %t52 = load i64, ptr %slot36
  %t53 = load i64, ptr %slot40
  %t54 = call i64 @"k.Generator.conditional"(i64 %t50, i64 %t51, i64 %t52, i64 %t53)
  br label %end.49
else.48:
  %t55 = load i64, ptr %slot1
  %t56 = load i64, ptr %slot32
  %t57 = load i64, ptr %slot40
  %t58 = load i64, ptr %slot36
  %t59 = call i64 @"k.Generator.conditional"(i64 %t55, i64 %t56, i64 %t57, i64 %t58)
  br label %end.49
end.49:
  %t60 = load i64, ptr %slot1
  %t61 = load i64, ptr %slot36
  %t62 = call i64 @"k.Generator.start_block"(i64 %t60, i64 %t61)
  %t63 = load i64, ptr %slot1
  %t64 = load i64, ptr %slot4
  %t65 = call i64 @"k.Generator.expression"(i64 %t63, i64 %t64)
  store i64 %t65, ptr %slot66
  %t67 = load i64, ptr %slot1
  %t68 = call i64 @kern_string_literal(ptr @.string.710, i64 4)
  %t69 = load i64, ptr %slot66
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr i64, ptr %t70, i64 1
  %t72 = load i64, ptr %t71
  %t73 = call i64 @"k.Generator.check"(i64 %t67, i64 %t68, i64 %t72)
  %t74 = load i64, ptr %slot1
  %t75 = load i64, ptr %slot66
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr i64, ptr %t76, i64 0
  %t78 = load i64, ptr %t77
  %t79 = load i64, ptr %slot7
  %t80 = call i64 @"k.Generator.store_local"(i64 %t74, i64 %t78, i64 %t79)
  %t81 = load i64, ptr %slot1
  %t82 = load i64, ptr %slot40
  %t83 = call i64 @"k.Generator.branch"(i64 %t81, i64 %t82)
  %t84 = load i64, ptr %slot1
  %t85 = load i64, ptr %slot40
  %t86 = call i64 @"k.Generator.start_block"(i64 %t84, i64 %t85)
  %t87 = load i64, ptr %slot1
  %t88 = call i64 @kern_string_literal(ptr @.string.711, i64 14)
  %t89 = load i64, ptr %slot7
  %t90 = call i64 @kern_string_concat(i64 %t88, i64 %t89)
  %t91 = call i64 @"k.Generator.emit"(i64 %t87, i64 %t90)
  %t92 = call i64 @kern_string_literal(ptr @.string.712, i64 4)
  %t93 = call i64 @kern_allocate(i64 16)
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 0
  store i64 %t91, ptr %t95
  %t96 = inttoptr i64 %t93 to ptr
  %t97 = getelementptr i64, ptr %t96, i64 1
  store i64 %t92, ptr %t97
  ret i64 %t93
}

define internal i64 @"k.Generator.construct_case"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot14 = alloca i64
  %slot25 = alloca i64
  %slot31 = alloca i64
  %slot37 = alloca i64
  %slot46 = alloca i64
  %slot60 = alloca i64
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
  %t15 = load i64, ptr %slot1
  %t16 = load i64, ptr %slot8
  %t17 = load i64, ptr %slot14
  %t18 = call i64 @kern_list_get(i64 %t16, i64 %t17)
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 1
  %t21 = load i64, ptr %t20
  %t22 = load i64, ptr %slot4
  %t23 = load i64, ptr %slot3
  %t24 = call i64 @"k.Generator.arrange"(i64 %t15, i64 %t21, i64 %t22, i64 %t23)
  store i64 %t24, ptr %slot25
  %t26 = load i64, ptr %slot1
  %t27 = load i64, ptr %slot25
  %t28 = call i64 @kern_list_length(i64 %t27)
  %t29 = add i64 1, %t28
  %t30 = call i64 @"k.Generator.allocate_object"(i64 %t26, i64 %t29)
  store i64 %t30, ptr %slot31
  %t32 = load i64, ptr %slot1
  %t33 = load i64, ptr %slot31
  %t34 = load i64, ptr %slot14
  %t35 = call i64 @kern_string_from_int(i64 %t34)
  %t36 = call i64 @"k.Generator.store_field"(i64 %t32, i64 %t33, i64 0, i64 %t35)
  %t38 = load i64, ptr %slot25
  %t39 = call i64 @kern_list_length(i64 %t38)
  store i64 0, ptr %slot37
  br label %for.40
for.40:
  %t44 = load i64, ptr %slot37
  %t45 = icmp slt i64 %t44, %t39
  br i1 %t45, label %body.41, label %done.43
body.41:
  store i64 %t44, ptr %slot46
  %t47 = load i64, ptr %slot1
  %t48 = load i64, ptr %slot31
  %t49 = load i64, ptr %slot46
  %t50 = add i64 %t49, 1
  %t51 = load i64, ptr %slot25
  %t52 = load i64, ptr %slot46
  %t53 = call i64 @kern_list_get(i64 %t51, i64 %t52)
  %t54 = inttoptr i64 %t53 to ptr
  %t55 = getelementptr i64, ptr %t54, i64 0
  %t56 = load i64, ptr %t55
  %t57 = call i64 @"k.Generator.store_field"(i64 %t47, i64 %t48, i64 %t50, i64 %t56)
  br label %step.42
step.42:
  %t58 = load i64, ptr %slot37
  %t59 = add i64 %t58, 1
  store i64 %t59, ptr %slot37
  br label %for.40
done.43:
  %t61 = load i64, ptr %slot2
  %t62 = call i64 @kern_string_literal(ptr @.string.713, i64 9)
  %t63 = call i64 @"k.starts_with"(i64 %t61, i64 %t62)
  store i64 %t63, ptr %slot60
  %t64 = icmp ne i64 %t63, 0
  br i1 %t64, label %right.65, label %logic.66
right.65:
  %t67 = load i64, ptr %slot3
  %t68 = call i64 @kern_string_literal(ptr @.string.714, i64 7)
  %t69 = call i64 @kern_string_compare(i64 %t67, i64 %t68)
  %t70 = icmp eq i64 %t69, 0
  %t71 = zext i1 %t70 to i64
  store i64 %t71, ptr %slot60
  br label %logic.66
logic.66:
  %t72 = load i64, ptr %slot60
  %t73 = icmp ne i64 %t72, 0
  br i1 %t73, label %then.74, label %else.75
then.74:
  %t77 = load i64, ptr %slot31
  %t78 = call i64 @kern_string_literal(ptr @.string.715, i64 9)
  %t79 = load i64, ptr %slot25
  %t80 = call i64 @kern_list_get(i64 %t79, i64 0)
  %t81 = inttoptr i64 %t80 to ptr
  %t82 = getelementptr i64, ptr %t81, i64 1
  %t83 = load i64, ptr %t82
  %t84 = call i64 @kern_string_concat(i64 %t78, i64 %t83)
  %t85 = call i64 @kern_string_literal(ptr @.string.716, i64 1)
  %t86 = call i64 @kern_string_concat(i64 %t84, i64 %t85)
  %t87 = call i64 @kern_allocate(i64 16)
  %t88 = inttoptr i64 %t87 to ptr
  %t89 = getelementptr i64, ptr %t88, i64 0
  store i64 %t77, ptr %t89
  %t90 = inttoptr i64 %t87 to ptr
  %t91 = getelementptr i64, ptr %t90, i64 1
  store i64 %t86, ptr %t91
  ret i64 %t87
else.75:
  br label %end.76
end.76:
  %t92 = load i64, ptr %slot31
  %t93 = load i64, ptr %slot2
  %t94 = call i64 @kern_allocate(i64 16)
  %t95 = inttoptr i64 %t94 to ptr
  %t96 = getelementptr i64, ptr %t95, i64 0
  store i64 %t92, ptr %t96
  %t97 = inttoptr i64 %t94 to ptr
  %t98 = getelementptr i64, ptr %t97, i64 1
  store i64 %t93, ptr %t98
  ret i64 %t94
}

define internal i64 @"k.Generator.arrange"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot6 = alloca i64
  %slot7 = alloca i64
  %slot17 = alloca i64
  %slot24 = alloca i64
  %slot25 = alloca i64
  %slot35 = alloca i64
  %slot36 = alloca i64
  %slot51 = alloca i64
  %slot53 = alloca i64
  %slot54 = alloca i64
  %slot63 = alloca i64
  %slot153 = alloca i64
  %slot154 = alloca i64
  %slot163 = alloca i64
  %slot167 = alloca i64
  %slot171 = alloca i64
  %slot202 = alloca i64
  %slot206 = alloca i64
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
  %t21 = getelementptr i64, ptr %t20, i64 0
  store i64 0, ptr %t21
  call void @kern_list_append(i64 %t18, i64 %t19)
  br label %step.12
step.12:
  %t22 = load i64, ptr %slot7
  %t23 = add i64 %t22, 1
  store i64 %t23, ptr %slot7
  br label %for.10
done.13:
  store i64 0, ptr %slot24
  %t26 = load i64, ptr %slot3
  store i64 0, ptr %slot25
  %t27 = call i64 @kern_list_length(i64 %t26)
  br label %for.28
for.28:
  %t32 = load i64, ptr %slot25
  %t33 = icmp slt i64 %t32, %t27
  br i1 %t33, label %body.29, label %done.31
body.29:
  %t34 = call i64 @kern_list_get(i64 %t26, i64 %t32)
  store i64 %t34, ptr %slot35
  store i64 0, ptr %slot36
  %t37 = load i64, ptr %slot35
  %t38 = inttoptr i64 %t37 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 0
  %t40 = load i64, ptr %t39
  %t42 = inttoptr i64 %t40 to ptr
  %t43 = getelementptr i64, ptr %t42, i64 0
  %t44 = load i64, ptr %t43
  %t47 = icmp eq i64 %t44, 1
  br i1 %t47, label %case.45, label %next.46
case.45:
  %t48 = inttoptr i64 %t40 to ptr
  %t49 = getelementptr i64, ptr %t48, i64 1
  %t50 = load i64, ptr %t49
  store i64 %t50, ptr %slot51
  %t52 = sub i64 0, 1
  store i64 %t52, ptr %slot53
  %t55 = load i64, ptr %slot2
  %t56 = call i64 @kern_list_length(i64 %t55)
  store i64 0, ptr %slot54
  br label %for.57
for.57:
  %t61 = load i64, ptr %slot54
  %t62 = icmp slt i64 %t61, %t56
  br i1 %t62, label %body.58, label %done.60
body.58:
  store i64 %t61, ptr %slot63
  %t64 = load i64, ptr %slot2
  %t65 = load i64, ptr %slot63
  %t66 = call i64 @kern_list_get(i64 %t64, i64 %t65)
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr i64, ptr %t67, i64 0
  %t69 = load i64, ptr %t68
  %t70 = load i64, ptr %slot51
  %t71 = call i64 @kern_string_compare(i64 %t69, i64 %t70)
  %t72 = icmp eq i64 %t71, 0
  %t73 = zext i1 %t72 to i64
  %t74 = icmp ne i64 %t73, 0
  br i1 %t74, label %then.75, label %else.76
then.75:
  %t78 = load i64, ptr %slot63
  store i64 %t78, ptr %slot53
  br label %end.77
else.76:
  br label %end.77
end.77:
  br label %step.59
step.59:
  %t79 = load i64, ptr %slot54
  %t80 = add i64 %t79, 1
  store i64 %t80, ptr %slot54
  br label %for.57
done.60:
  %t81 = load i64, ptr %slot53
  %t82 = icmp slt i64 %t81, 0
  %t83 = zext i1 %t82 to i64
  %t84 = icmp ne i64 %t83, 0
  br i1 %t84, label %then.85, label %else.86
then.85:
  %t88 = load i64, ptr %slot1
  %t89 = load i64, ptr %slot4
  %t90 = call i64 @kern_string_literal(ptr @.string.717, i64 18)
  %t91 = call i64 @kern_string_concat(i64 %t89, i64 %t90)
  %t92 = load i64, ptr %slot51
  %t93 = call i64 @kern_string_concat(i64 %t91, i64 %t92)
  %t94 = call i64 @"k.Generator.fail"(i64 %t88, i64 %t93)
  br label %end.87
else.86:
  br label %end.87
end.87:
  %t95 = load i64, ptr %slot53
  store i64 %t95, ptr %slot36
  br label %matched.41
next.46:
  %t98 = icmp eq i64 %t44, 0
  br i1 %t98, label %case.96, label %next.97
case.96:
  %t99 = load i64, ptr %slot24
  store i64 %t99, ptr %slot36
  %t100 = load i64, ptr %slot24
  %t101 = add i64 %t100, 1
  store i64 %t101, ptr %slot24
  br label %matched.41
next.97:
  %t102 = call i64 @kern_string_literal(ptr @.string.718, i64 15)
  call void @kern_panic(i64 %t102)
  unreachable
matched.41:
  %t103 = load i64, ptr %slot36
  %t104 = load i64, ptr %slot2
  %t105 = call i64 @kern_list_length(i64 %t104)
  %t106 = icmp sge i64 %t103, %t105
  %t107 = zext i1 %t106 to i64
  %t108 = icmp ne i64 %t107, 0
  br i1 %t108, label %then.109, label %else.110
then.109:
  %t112 = load i64, ptr %slot1
  %t113 = call i64 @kern_string_literal(ptr @.string.719, i64 23)
  %t114 = load i64, ptr %slot4
  %t115 = call i64 @kern_string_concat(i64 %t113, i64 %t114)
  %t116 = call i64 @"k.Generator.fail"(i64 %t112, i64 %t115)
  br label %end.111
else.110:
  br label %end.111
end.111:
  %t117 = load i64, ptr %slot6
  %t118 = load i64, ptr %slot36
  %t119 = call i64 @kern_list_get(i64 %t117, i64 %t118)
  %t120 = inttoptr i64 %t119 to ptr
  %t121 = getelementptr i64, ptr %t120, i64 0
  %t122 = load i64, ptr %t121
  %t123 = icmp ne i64 %t122, 0
  br i1 %t123, label %then.124, label %else.125
then.124:
  %t127 = load i64, ptr %slot1
  %t128 = load i64, ptr %slot2
  %t129 = load i64, ptr %slot36
  %t130 = call i64 @kern_list_get(i64 %t128, i64 %t129)
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = getelementptr i64, ptr %t131, i64 0
  %t133 = load i64, ptr %t132
  %t134 = call i64 @kern_string_literal(ptr @.string.720, i64 16)
  %t135 = call i64 @kern_string_concat(i64 %t133, i64 %t134)
  %t136 = load i64, ptr %slot4
  %t137 = call i64 @kern_string_concat(i64 %t135, i64 %t136)
  %t138 = call i64 @"k.Generator.fail"(i64 %t127, i64 %t137)
  br label %end.126
else.125:
  br label %end.126
end.126:
  %t139 = load i64, ptr %slot35
  %t140 = inttoptr i64 %t139 to ptr
  %t141 = getelementptr i64, ptr %t140, i64 1
  %t142 = load i64, ptr %t141
  %t143 = call i64 @kern_allocate(i64 16)
  %t144 = inttoptr i64 %t143 to ptr
  %t145 = getelementptr i64, ptr %t144, i64 0
  store i64 1, ptr %t145
  %t146 = inttoptr i64 %t143 to ptr
  %t147 = getelementptr i64, ptr %t146, i64 1
  store i64 %t142, ptr %t147
  %t148 = load i64, ptr %slot6
  %t149 = load i64, ptr %slot36
  call void @kern_list_set(i64 %t148, i64 %t149, i64 %t143)
  br label %step.30
step.30:
  %t150 = load i64, ptr %slot25
  %t151 = add i64 %t150, 1
  store i64 %t151, ptr %slot25
  br label %for.28
done.31:
  %t152 = call i64 @kern_list_new()
  store i64 %t152, ptr %slot153
  %t155 = load i64, ptr %slot2
  %t156 = call i64 @kern_list_length(i64 %t155)
  store i64 0, ptr %slot154
  br label %for.157
for.157:
  %t161 = load i64, ptr %slot154
  %t162 = icmp slt i64 %t161, %t156
  br i1 %t162, label %body.158, label %done.160
body.158:
  store i64 %t161, ptr %slot163
  %t164 = load i64, ptr %slot2
  %t165 = load i64, ptr %slot163
  %t166 = call i64 @kern_list_get(i64 %t164, i64 %t165)
  store i64 %t166, ptr %slot167
  %t168 = load i64, ptr %slot6
  %t169 = load i64, ptr %slot163
  %t170 = call i64 @kern_list_get(i64 %t168, i64 %t169)
  store i64 %t170, ptr %slot171
  %t172 = load i64, ptr %slot171
  %t173 = inttoptr i64 %t172 to ptr
  %t174 = getelementptr i64, ptr %t173, i64 0
  %t175 = load i64, ptr %t174
  %t176 = xor i64 %t175, 1
  %t177 = icmp ne i64 %t176, 0
  br i1 %t177, label %then.178, label %else.179
then.178:
  %t181 = load i64, ptr %slot167
  %t182 = inttoptr i64 %t181 to ptr
  %t183 = getelementptr i64, ptr %t182, i64 2
  %t184 = load i64, ptr %t183
  store i64 %t184, ptr %slot171
  br label %end.180
else.179:
  br label %end.180
end.180:
  %t185 = load i64, ptr %slot171
  %t186 = inttoptr i64 %t185 to ptr
  %t187 = getelementptr i64, ptr %t186, i64 0
  %t188 = load i64, ptr %t187
  %t189 = icmp ne i64 %t188, 0
  br i1 %t189, label %present.191, label %missing.190
missing.190:
  %t192 = load i64, ptr %slot1
  %t193 = load i64, ptr %slot4
  %t194 = load i64, ptr %slot167
  %t195 = inttoptr i64 %t194 to ptr
  %t196 = getelementptr i64, ptr %t195, i64 0
  %t197 = load i64, ptr %t196
  %t198 = call i64 @"k.Generator.missing_argument"(i64 %t192, i64 %t193, i64 %t197)
  ret i64 %t198
present.191:
  %t199 = inttoptr i64 %t185 to ptr
  %t200 = getelementptr i64, ptr %t199, i64 1
  %t201 = load i64, ptr %t200
  store i64 %t201, ptr %slot202
  %t203 = load i64, ptr %slot1
  %t204 = load i64, ptr %slot202
  %t205 = call i64 @"k.Generator.expression"(i64 %t203, i64 %t204)
  store i64 %t205, ptr %slot206
  %t207 = load i64, ptr %slot153
  %t208 = load i64, ptr %slot206
  %t209 = inttoptr i64 %t208 to ptr
  %t210 = getelementptr i64, ptr %t209, i64 0
  %t211 = load i64, ptr %t210
  %t212 = load i64, ptr %slot1
  %t213 = load i64, ptr %slot167
  %t214 = inttoptr i64 %t213 to ptr
  %t215 = getelementptr i64, ptr %t214, i64 1
  %t216 = load i64, ptr %t215
  %t217 = load i64, ptr %slot206
  %t218 = inttoptr i64 %t217 to ptr
  %t219 = getelementptr i64, ptr %t218, i64 1
  %t220 = load i64, ptr %t219
  %t221 = call i64 @"k.Generator.check"(i64 %t212, i64 %t216, i64 %t220)
  %t222 = call i64 @kern_allocate(i64 16)
  %t223 = inttoptr i64 %t222 to ptr
  %t224 = getelementptr i64, ptr %t223, i64 0
  store i64 %t211, ptr %t224
  %t225 = inttoptr i64 %t222 to ptr
  %t226 = getelementptr i64, ptr %t225, i64 1
  store i64 %t221, ptr %t226
  call void @kern_list_append(i64 %t207, i64 %t222)
  br label %step.159
step.159:
  %t227 = load i64, ptr %slot154
  %t228 = add i64 %t227, 1
  store i64 %t228, ptr %slot154
  br label %for.157
done.160:
  %t229 = load i64, ptr %slot153
  ret i64 %t229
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
  %t6 = call i64 @kern_string_literal(ptr @.string.721, i64 7)
  %t7 = call i64 @kern_string_concat(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot3
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = call i64 @"k.Generator.fail"(i64 %t4, i64 %t9)
  %t11 = call i64 @kern_list_new()
  ret i64 %t11
}

define internal i64 @"k.Generator.is_type_name"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot18 = alloca i64
  %slot19 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr i64, ptr %t5, i64 0
  %t7 = load i64, ptr %t6
  %t9 = inttoptr i64 %t7 to ptr
  %t10 = getelementptr i64, ptr %t9, i64 0
  %t11 = load i64, ptr %t10
  %t14 = icmp eq i64 %t11, 4
  br i1 %t14, label %case.12, label %next.13
case.12:
  %t15 = inttoptr i64 %t7 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 1
  %t17 = load i64, ptr %t16
  store i64 %t17, ptr %slot18
  %t20 = load i64, ptr %slot18
  %t21 = load i64, ptr %slot3
  %t22 = call i64 @kern_string_compare(i64 %t20, i64 %t21)
  %t23 = icmp eq i64 %t22, 0
  %t24 = zext i1 %t23 to i64
  store i64 %t24, ptr %slot19
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %right.26, label %logic.27
right.26:
  %t28 = load i64, ptr %slot1
  %t29 = load i64, ptr %slot18
  %t30 = call i64 @"k.Generator.lookup"(i64 %t28, i64 %t29)
  %t31 = inttoptr i64 %t30 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 0
  %t33 = load i64, ptr %t32
  %t34 = xor i64 %t33, 1
  store i64 %t34, ptr %slot19
  br label %logic.27
logic.27:
  %t35 = load i64, ptr %slot19
  ret i64 %t35
next.13:
  br i1 true, label %case.36, label %next.37
case.36:
  ret i64 0
next.37:
  %t38 = call i64 @kern_string_literal(ptr @.string.722, i64 15)
  call void @kern_panic(i64 %t38)
  unreachable
matched.8:
  unreachable
}

define internal i64 @"k.Generator.plain_name"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot17 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr i64, ptr %t4, i64 0
  %t6 = load i64, ptr %t5
  %t8 = inttoptr i64 %t6 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 0
  %t10 = load i64, ptr %t9
  %t13 = icmp eq i64 %t10, 4
  br i1 %t13, label %case.11, label %next.12
case.11:
  %t14 = inttoptr i64 %t6 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 1
  %t16 = load i64, ptr %t15
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot1
  %t19 = load i64, ptr %slot17
  %t20 = call i64 @"k.Generator.lookup"(i64 %t18, i64 %t19)
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr i64, ptr %t21, i64 0
  %t23 = load i64, ptr %t22
  %t24 = xor i64 %t23, 1
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %then.26, label %else.27
then.26:
  %t29 = load i64, ptr %slot17
  ret i64 %t29
else.27:
  br label %end.28
end.28:
  br label %matched.7
next.12:
  br i1 true, label %case.30, label %next.31
case.30:
  br label %matched.7
next.31:
  %t32 = call i64 @kern_string_literal(ptr @.string.723, i64 15)
  call void @kern_panic(i64 %t32)
  unreachable
matched.7:
  %t33 = call i64 @kern_string_literal(ptr @.string.724, i64 0)
  ret i64 %t33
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
  %slot87 = alloca i64
  %slot121 = alloca i64
  %slot155 = alloca i64
  %slot194 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = load i64, ptr %slot2
  %t6 = call i64 @"k.Generator.plain_name"(i64 %t4, i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot1
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr i64, ptr %t9, i64 2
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
  %t25 = call i64 @kern_string_literal(ptr @.string.725, i64 8)
  %t26 = call i64 @kern_string_compare(i64 %t24, i64 %t25)
  %t27 = icmp eq i64 %t26, 0
  %t28 = zext i1 %t27 to i64
  store i64 %t28, ptr %slot23
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %right.30, label %logic.31
right.30:
  %t32 = load i64, ptr %slot3
  %t33 = call i64 @kern_string_literal(ptr @.string.726, i64 7)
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
  %t43 = call i64 @kern_string_literal(ptr @.string.727, i64 11)
  %t44 = call i64 @kern_string_literal(ptr @.string.728, i64 7)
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
  %t54 = getelementptr i64, ptr %t53, i64 1
  %t55 = load i64, ptr %t54
  %t56 = call i64 @kern_string_literal(ptr @.string.729, i64 6)
  %t57 = call i64 @kern_string_compare(i64 %t55, i64 %t56)
  %t58 = icmp eq i64 %t57, 0
  %t59 = zext i1 %t58 to i64
  store i64 %t59, ptr %slot51
  %t60 = icmp ne i64 %t59, 0
  br i1 %t60, label %right.61, label %logic.62
right.61:
  %t63 = load i64, ptr %slot3
  %t64 = call i64 @kern_string_literal(ptr @.string.730, i64 6)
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
  %t74 = call i64 @kern_string_literal(ptr @.string.731, i64 18)
  %t75 = call i64 @kern_list_new()
  %t76 = load i64, ptr %slot50
  %t77 = inttoptr i64 %t76 to ptr
  %t78 = getelementptr i64, ptr %t77, i64 0
  %t79 = load i64, ptr %t78
  call void @kern_list_append(i64 %t75, i64 %t79)
  %t80 = call i64 @"k.Generator.call"(i64 %t73, i64 %t74, i64 %t75)
  %t81 = call i64 @kern_string_literal(ptr @.string.732, i64 3)
  %t82 = call i64 @kern_allocate(i64 16)
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = getelementptr i64, ptr %t83, i64 0
  store i64 %t80, ptr %t84
  %t85 = inttoptr i64 %t82 to ptr
  %t86 = getelementptr i64, ptr %t85, i64 1
  store i64 %t81, ptr %t86
  ret i64 %t82
else.71:
  br label %end.72
end.72:
  %t88 = load i64, ptr %slot50
  %t89 = inttoptr i64 %t88 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 1
  %t91 = load i64, ptr %t90
  %t92 = call i64 @kern_string_literal(ptr @.string.733, i64 5)
  %t93 = call i64 @"k.starts_with"(i64 %t91, i64 %t92)
  store i64 %t93, ptr %slot87
  %t94 = icmp ne i64 %t93, 0
  br i1 %t94, label %right.95, label %logic.96
right.95:
  %t97 = load i64, ptr %slot3
  %t98 = call i64 @kern_string_literal(ptr @.string.734, i64 6)
  %t99 = call i64 @kern_string_compare(i64 %t97, i64 %t98)
  %t100 = icmp eq i64 %t99, 0
  %t101 = zext i1 %t100 to i64
  store i64 %t101, ptr %slot87
  br label %logic.96
logic.96:
  %t102 = load i64, ptr %slot87
  %t103 = icmp ne i64 %t102, 0
  br i1 %t103, label %then.104, label %else.105
then.104:
  %t107 = load i64, ptr %slot1
  %t108 = call i64 @kern_string_literal(ptr @.string.735, i64 16)
  %t109 = call i64 @kern_list_new()
  %t110 = load i64, ptr %slot50
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr i64, ptr %t111, i64 0
  %t113 = load i64, ptr %t112
  call void @kern_list_append(i64 %t109, i64 %t113)
  %t114 = call i64 @"k.Generator.call"(i64 %t107, i64 %t108, i64 %t109)
  %t115 = call i64 @kern_string_literal(ptr @.string.736, i64 3)
  %t116 = call i64 @kern_allocate(i64 16)
  %t117 = inttoptr i64 %t116 to ptr
  %t118 = getelementptr i64, ptr %t117, i64 0
  store i64 %t114, ptr %t118
  %t119 = inttoptr i64 %t116 to ptr
  %t120 = getelementptr i64, ptr %t119, i64 1
  store i64 %t115, ptr %t120
  ret i64 %t116
else.105:
  br label %end.106
end.106:
  %t122 = load i64, ptr %slot50
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr i64, ptr %t123, i64 1
  %t125 = load i64, ptr %t124
  %t126 = call i64 @kern_string_literal(ptr @.string.737, i64 4)
  %t127 = call i64 @"k.starts_with"(i64 %t125, i64 %t126)
  store i64 %t127, ptr %slot121
  %t128 = icmp ne i64 %t127, 0
  br i1 %t128, label %right.129, label %logic.130
right.129:
  %t131 = load i64, ptr %slot3
  %t132 = call i64 @kern_string_literal(ptr @.string.738, i64 5)
  %t133 = call i64 @kern_string_compare(i64 %t131, i64 %t132)
  %t134 = icmp eq i64 %t133, 0
  %t135 = zext i1 %t134 to i64
  store i64 %t135, ptr %slot121
  br label %logic.130
logic.130:
  %t136 = load i64, ptr %slot121
  %t137 = icmp ne i64 %t136, 0
  br i1 %t137, label %then.138, label %else.139
then.138:
  %t141 = load i64, ptr %slot1
  %t142 = call i64 @kern_string_literal(ptr @.string.739, i64 14)
  %t143 = call i64 @kern_list_new()
  %t144 = load i64, ptr %slot50
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = getelementptr i64, ptr %t145, i64 0
  %t147 = load i64, ptr %t146
  call void @kern_list_append(i64 %t143, i64 %t147)
  %t148 = call i64 @"k.Generator.call"(i64 %t141, i64 %t142, i64 %t143)
  %t149 = call i64 @kern_string_literal(ptr @.string.740, i64 3)
  %t150 = call i64 @kern_allocate(i64 16)
  %t151 = inttoptr i64 %t150 to ptr
  %t152 = getelementptr i64, ptr %t151, i64 0
  store i64 %t148, ptr %t152
  %t153 = inttoptr i64 %t150 to ptr
  %t154 = getelementptr i64, ptr %t153, i64 1
  store i64 %t149, ptr %t154
  ret i64 %t150
else.139:
  br label %end.140
end.140:
  %t156 = load i64, ptr %slot50
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr i64, ptr %t157, i64 1
  %t159 = load i64, ptr %t158
  %t160 = call i64 @kern_string_literal(ptr @.string.741, i64 9)
  %t161 = call i64 @"k.starts_with"(i64 %t159, i64 %t160)
  store i64 %t161, ptr %slot155
  %t162 = icmp ne i64 %t161, 0
  br i1 %t162, label %right.163, label %logic.164
right.163:
  %t165 = load i64, ptr %slot3
  %t166 = call i64 @kern_string_literal(ptr @.string.742, i64 10)
  %t167 = call i64 @kern_string_compare(i64 %t165, i64 %t166)
  %t168 = icmp eq i64 %t167, 0
  %t169 = zext i1 %t168 to i64
  store i64 %t169, ptr %slot155
  br label %logic.164
logic.164:
  %t170 = load i64, ptr %slot155
  %t171 = icmp ne i64 %t170, 0
  br i1 %t171, label %then.172, label %else.173
then.172:
  %t175 = load i64, ptr %slot1
  %t176 = load i64, ptr %slot50
  %t177 = inttoptr i64 %t176 to ptr
  %t178 = getelementptr i64, ptr %t177, i64 0
  %t179 = load i64, ptr %t178
  %t180 = call i64 @"k.Generator.load_field"(i64 %t175, i64 %t179, i64 0)
  %t181 = call i64 @kern_string_literal(ptr @.string.743, i64 4)
  %t182 = call i64 @kern_allocate(i64 16)
  %t183 = inttoptr i64 %t182 to ptr
  %t184 = getelementptr i64, ptr %t183, i64 0
  store i64 %t180, ptr %t184
  %t185 = inttoptr i64 %t182 to ptr
  %t186 = getelementptr i64, ptr %t185, i64 1
  store i64 %t181, ptr %t186
  ret i64 %t182
else.173:
  br label %end.174
end.174:
  %t187 = load i64, ptr %slot1
  %t188 = load i64, ptr %slot50
  %t189 = inttoptr i64 %t188 to ptr
  %t190 = getelementptr i64, ptr %t189, i64 1
  %t191 = load i64, ptr %t190
  %t192 = load i64, ptr %slot3
  %t193 = call i64 @"k.Generator.field_index"(i64 %t187, i64 %t191, i64 %t192)
  store i64 %t193, ptr %slot194
  %t195 = load i64, ptr %slot1
  %t196 = load i64, ptr %slot50
  %t197 = inttoptr i64 %t196 to ptr
  %t198 = getelementptr i64, ptr %t197, i64 0
  %t199 = load i64, ptr %t198
  %t200 = load i64, ptr %slot194
  %t201 = call i64 @"k.Generator.load_field"(i64 %t195, i64 %t199, i64 %t200)
  %t202 = load i64, ptr %slot1
  %t203 = load i64, ptr %slot50
  %t204 = inttoptr i64 %t203 to ptr
  %t205 = getelementptr i64, ptr %t204, i64 1
  %t206 = load i64, ptr %t205
  %t207 = load i64, ptr %slot3
  %t208 = call i64 @"k.Generator.field_type"(i64 %t202, i64 %t206, i64 %t207)
  %t209 = call i64 @kern_allocate(i64 16)
  %t210 = inttoptr i64 %t209 to ptr
  %t211 = getelementptr i64, ptr %t210, i64 0
  store i64 %t201, ptr %t211
  %t212 = inttoptr i64 %t209 to ptr
  %t213 = getelementptr i64, ptr %t212, i64 1
  store i64 %t208, ptr %t213
  ret i64 %t209
}

define internal i64 @"k.Generator.call_expression"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot18 = alloca i64
  %slot40 = alloca i64
  %slot44 = alloca i64
  %slot48 = alloca i64
  %slot66 = alloca i64
  %slot124 = alloca i64
  %slot128 = alloca i64
  %slot132 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot2
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr i64, ptr %t5, i64 0
  %t7 = load i64, ptr %t6
  %t9 = inttoptr i64 %t7 to ptr
  %t10 = getelementptr i64, ptr %t9, i64 0
  %t11 = load i64, ptr %t10
  %t14 = icmp eq i64 %t11, 4
  br i1 %t14, label %case.12, label %next.13
case.12:
  %t15 = inttoptr i64 %t7 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 1
  %t17 = load i64, ptr %t16
  store i64 %t17, ptr %slot18
  %t19 = load i64, ptr %slot1
  %t20 = load i64, ptr %slot18
  %t21 = call i64 @"k.Generator.lookup"(i64 %t19, i64 %t20)
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 0
  %t24 = load i64, ptr %t23
  %t25 = xor i64 %t24, 1
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %then.27, label %else.28
then.27:
  %t30 = load i64, ptr %slot1
  %t31 = load i64, ptr %slot18
  %t32 = load i64, ptr %slot3
  %t33 = call i64 @"k.Generator.call_named"(i64 %t30, i64 %t31, i64 %t32)
  ret i64 %t33
else.28:
  br label %end.29
end.29:
  br label %matched.8
next.13:
  %t36 = icmp eq i64 %t11, 11
  br i1 %t36, label %case.34, label %next.35
case.34:
  %t37 = inttoptr i64 %t7 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 1
  %t39 = load i64, ptr %t38
  store i64 %t39, ptr %slot40
  %t41 = inttoptr i64 %t7 to ptr
  %t42 = getelementptr i64, ptr %t41, i64 2
  %t43 = load i64, ptr %t42
  store i64 %t43, ptr %slot44
  %t45 = load i64, ptr %slot1
  %t46 = load i64, ptr %slot40
  %t47 = call i64 @"k.Generator.plain_name"(i64 %t45, i64 %t46)
  store i64 %t47, ptr %slot48
  %t49 = load i64, ptr %slot3
  %t50 = call i64 @kern_list_length(i64 %t49)
  %t51 = icmp sgt i64 %t50, 0
  %t52 = zext i1 %t51 to i64
  %t53 = icmp ne i64 %t52, 0
  br i1 %t53, label %then.54, label %else.55
then.54:
  %t57 = load i64, ptr %slot1
  %t58 = load i64, ptr %slot48
  %t59 = call i64 @kern_string_literal(ptr @.string.744, i64 26)
  %t60 = call i64 @kern_string_concat(i64 %t58, i64 %t59)
  %t61 = call i64 @"k.Generator.fail"(i64 %t57, i64 %t60)
  br label %end.56
else.55:
  br label %end.56
end.56:
  %t62 = load i64, ptr %slot1
  %t63 = load i64, ptr %slot44
  %t64 = call i64 @kern_list_get(i64 %t63, i64 0)
  %t65 = call i64 @"k.Generator.resolve"(i64 %t62, i64 %t64)
  store i64 %t65, ptr %slot66
  %t67 = load i64, ptr %slot48
  %t68 = call i64 @kern_string_literal(ptr @.string.745, i64 4)
  %t69 = call i64 @kern_string_compare(i64 %t67, i64 %t68)
  %t70 = icmp eq i64 %t69, 0
  %t71 = zext i1 %t70 to i64
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %then.73, label %else.74
then.73:
  %t76 = load i64, ptr %slot1
  %t77 = call i64 @kern_string_literal(ptr @.string.746, i64 13)
  %t78 = call i64 @kern_list_new()
  %t79 = call i64 @"k.Generator.call"(i64 %t76, i64 %t77, i64 %t78)
  %t80 = call i64 @kern_string_literal(ptr @.string.747, i64 5)
  %t81 = load i64, ptr %slot66
  %t82 = call i64 @kern_string_concat(i64 %t80, i64 %t81)
  %t83 = call i64 @kern_string_literal(ptr @.string.748, i64 1)
  %t84 = call i64 @kern_string_concat(i64 %t82, i64 %t83)
  %t85 = call i64 @kern_allocate(i64 16)
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 0
  store i64 %t79, ptr %t87
  %t88 = inttoptr i64 %t85 to ptr
  %t89 = getelementptr i64, ptr %t88, i64 1
  store i64 %t84, ptr %t89
  ret i64 %t85
else.74:
  br label %end.75
end.75:
  %t90 = load i64, ptr %slot48
  %t91 = call i64 @kern_string_literal(ptr @.string.749, i64 3)
  %t92 = call i64 @kern_string_compare(i64 %t90, i64 %t91)
  %t93 = icmp eq i64 %t92, 0
  %t94 = zext i1 %t93 to i64
  %t95 = icmp ne i64 %t94, 0
  br i1 %t95, label %then.96, label %else.97
then.96:
  %t99 = load i64, ptr %slot1
  %t100 = call i64 @kern_string_literal(ptr @.string.750, i64 12)
  %t101 = call i64 @kern_list_new()
  %t102 = call i64 @"k.Generator.call"(i64 %t99, i64 %t100, i64 %t101)
  %t103 = call i64 @kern_string_literal(ptr @.string.751, i64 4)
  %t104 = load i64, ptr %slot66
  %t105 = call i64 @kern_string_concat(i64 %t103, i64 %t104)
  %t106 = call i64 @kern_string_literal(ptr @.string.752, i64 1)
  %t107 = call i64 @kern_string_concat(i64 %t105, i64 %t106)
  %t108 = call i64 @kern_allocate(i64 16)
  %t109 = inttoptr i64 %t108 to ptr
  %t110 = getelementptr i64, ptr %t109, i64 0
  store i64 %t102, ptr %t110
  %t111 = inttoptr i64 %t108 to ptr
  %t112 = getelementptr i64, ptr %t111, i64 1
  store i64 %t107, ptr %t112
  ret i64 %t108
else.97:
  br label %end.98
end.98:
  %t113 = load i64, ptr %slot1
  %t114 = call i64 @kern_string_literal(ptr @.string.753, i64 16)
  %t115 = load i64, ptr %slot48
  %t116 = call i64 @kern_string_concat(i64 %t114, i64 %t115)
  %t117 = call i64 @"k.Generator.fail"(i64 %t113, i64 %t116)
  br label %matched.8
next.35:
  %t120 = icmp eq i64 %t11, 5
  br i1 %t120, label %case.118, label %next.119
case.118:
  %t121 = inttoptr i64 %t7 to ptr
  %t122 = getelementptr i64, ptr %t121, i64 1
  %t123 = load i64, ptr %t122
  store i64 %t123, ptr %slot124
  %t125 = inttoptr i64 %t7 to ptr
  %t126 = getelementptr i64, ptr %t125, i64 2
  %t127 = load i64, ptr %t126
  store i64 %t127, ptr %slot128
  %t129 = load i64, ptr %slot1
  %t130 = load i64, ptr %slot124
  %t131 = call i64 @"k.Generator.plain_name"(i64 %t129, i64 %t130)
  store i64 %t131, ptr %slot132
  %t133 = load i64, ptr %slot1
  %t134 = inttoptr i64 %t133 to ptr
  %t135 = getelementptr i64, ptr %t134, i64 2
  %t136 = load i64, ptr %t135
  %t137 = load i64, ptr %slot132
  %t138 = call i64 @kern_map_contains(i64 %t136, i64 %t137)
  %t139 = icmp ne i64 %t138, 0
  br i1 %t139, label %then.140, label %else.141
then.140:
  %t143 = load i64, ptr %slot1
  %t144 = load i64, ptr %slot132
  %t145 = load i64, ptr %slot128
  %t146 = load i64, ptr %slot3
  %t147 = call i64 @"k.Generator.construct_case"(i64 %t143, i64 %t144, i64 %t145, i64 %t146)
  ret i64 %t147
else.141:
  br label %end.142
end.142:
  %t148 = load i64, ptr %slot132
  %t149 = call i64 @kern_string_literal(ptr @.string.754, i64 8)
  %t150 = call i64 @kern_string_compare(i64 %t148, i64 %t149)
  %t151 = icmp eq i64 %t150, 0
  %t152 = zext i1 %t151 to i64
  %t153 = icmp ne i64 %t152, 0
  br i1 %t153, label %then.154, label %else.155
then.154:
  %t157 = load i64, ptr %slot1
  %t158 = call i64 @kern_string_literal(ptr @.string.755, i64 11)
  %t159 = load i64, ptr %slot128
  %t160 = load i64, ptr %slot3
  %t161 = call i64 @"k.Generator.construct_case"(i64 %t157, i64 %t158, i64 %t159, i64 %t160)
  ret i64 %t161
else.155:
  br label %end.156
end.156:
  %t162 = load i64, ptr %slot1
  %t163 = load i64, ptr %slot124
  %t164 = load i64, ptr %slot128
  %t165 = load i64, ptr %slot3
  %t166 = call i64 @"k.Generator.method_call"(i64 %t162, i64 %t163, i64 %t164, i64 %t165)
  ret i64 %t166
next.119:
  br i1 true, label %case.167, label %next.168
case.167:
  br label %matched.8
next.168:
  %t169 = call i64 @kern_string_literal(ptr @.string.756, i64 15)
  call void @kern_panic(i64 %t169)
  unreachable
matched.8:
  %t170 = load i64, ptr %slot1
  %t171 = call i64 @kern_string_literal(ptr @.string.757, i64 27)
  %t172 = call i64 @"k.Generator.fail"(i64 %t170, i64 %t171)
  %t173 = call i64 @kern_string_literal(ptr @.string.758, i64 1)
  %t174 = call i64 @kern_string_literal(ptr @.string.759, i64 4)
  %t175 = call i64 @kern_allocate(i64 16)
  %t176 = inttoptr i64 %t175 to ptr
  %t177 = getelementptr i64, ptr %t176, i64 0
  store i64 %t173, ptr %t177
  %t178 = inttoptr i64 %t175 to ptr
  %t179 = getelementptr i64, ptr %t178, i64 1
  store i64 %t174, ptr %t179
  ret i64 %t175
}

define internal i64 @"k.Generator.call_signature"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot5 = alloca i64
  %slot6 = alloca i64
  %slot16 = alloca i64
  %slot42 = alloca i64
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
  %t18 = call i64 @kern_string_literal(ptr @.string.760, i64 4)
  %t19 = load i64, ptr %slot16
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 0
  %t22 = load i64, ptr %t21
  %t23 = call i64 @kern_string_concat(i64 %t18, i64 %t22)
  call void @kern_list_append(i64 %t17, i64 %t23)
  br label %step.11
step.11:
  %t24 = load i64, ptr %slot6
  %t25 = add i64 %t24, 1
  store i64 %t25, ptr %slot6
  br label %for.9
done.12:
  %t26 = load i64, ptr %slot1
  %t27 = call i64 @kern_string_literal(ptr @.string.761, i64 9)
  %t28 = load i64, ptr %slot2
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 0
  %t31 = load i64, ptr %t30
  %t32 = call i64 @kern_string_concat(i64 %t27, i64 %t31)
  %t33 = call i64 @kern_string_literal(ptr @.string.762, i64 1)
  %t34 = call i64 @kern_string_concat(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot5
  %t36 = call i64 @kern_string_literal(ptr @.string.763, i64 2)
  %t37 = call i64 @kern_string_join(i64 %t35, i64 %t36)
  %t38 = call i64 @kern_string_concat(i64 %t34, i64 %t37)
  %t39 = call i64 @kern_string_literal(ptr @.string.764, i64 1)
  %t40 = call i64 @kern_string_concat(i64 %t38, i64 %t39)
  %t41 = call i64 @"k.Generator.emit"(i64 %t26, i64 %t40)
  store i64 %t41, ptr %slot42
  %t43 = load i64, ptr %slot42
  %t44 = load i64, ptr %slot2
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 2
  %t47 = load i64, ptr %t46
  %t48 = call i64 @kern_allocate(i64 16)
  %t49 = inttoptr i64 %t48 to ptr
  %t50 = getelementptr i64, ptr %t49, i64 0
  store i64 %t43, ptr %t50
  %t51 = inttoptr i64 %t48 to ptr
  %t52 = getelementptr i64, ptr %t51, i64 1
  store i64 %t47, ptr %t52
  ret i64 %t48
}

define internal i64 @"k.Generator.call_named"(i64 %p0, i64 %p1, i64 %p2) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot20 = alloca i64
  %slot55 = alloca i64
  %slot60 = alloca i64
  %slot61 = alloca i64
  %slot70 = alloca i64
  %slot90 = alloca i64
  %slot100 = alloca i64
  %slot141 = alloca i64
  %slot142 = alloca i64
  %slot151 = alloca i64
  %slot160 = alloca i64
  %slot225 = alloca i64
  %slot352 = alloca i64
  %slot397 = alloca i64
  %slot413 = alloca i64
  %slot421 = alloca i64
  %slot429 = alloca i64
  %slot432 = alloca i64
  %slot461 = alloca i64
  %slot463 = alloca i64
  %slot464 = alloca i64
  %slot474 = alloca i64
  %slot481 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = inttoptr i64 %t4 to ptr
  %t6 = getelementptr i64, ptr %t5, i64 3
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_map_contains(i64 %t7, i64 %t8)
  %t10 = icmp ne i64 %t9, 0
  br i1 %t10, label %then.11, label %else.12
then.11:
  %t14 = load i64, ptr %slot1
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 3
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot2
  %t19 = call i64 @kern_map_get(i64 %t17, i64 %t18)
  store i64 %t19, ptr %slot20
  %t21 = load i64, ptr %slot1
  %t22 = load i64, ptr %slot20
  %t23 = load i64, ptr %slot1
  %t24 = load i64, ptr %slot20
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 1
  %t27 = load i64, ptr %t26
  %t28 = load i64, ptr %slot3
  %t29 = load i64, ptr %slot2
  %t30 = call i64 @"k.Generator.arrange"(i64 %t23, i64 %t27, i64 %t28, i64 %t29)
  %t31 = call i64 @"k.Generator.call_signature"(i64 %t21, i64 %t22, i64 %t30)
  ret i64 %t31
else.12:
  br label %end.13
end.13:
  %t32 = load i64, ptr %slot1
  %t33 = inttoptr i64 %t32 to ptr
  %t34 = getelementptr i64, ptr %t33, i64 1
  %t35 = load i64, ptr %t34
  %t36 = load i64, ptr %slot2
  %t37 = call i64 @kern_map_contains(i64 %t35, i64 %t36)
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %then.39, label %else.40
then.39:
  %t42 = load i64, ptr %slot1
  %t43 = load i64, ptr %slot1
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  %t46 = load i64, ptr %t45
  %t47 = load i64, ptr %slot2
  %t48 = call i64 @kern_map_get(i64 %t46, i64 %t47)
  %t49 = inttoptr i64 %t48 to ptr
  %t50 = getelementptr i64, ptr %t49, i64 0
  %t51 = load i64, ptr %t50
  %t52 = load i64, ptr %slot3
  %t53 = load i64, ptr %slot2
  %t54 = call i64 @"k.Generator.arrange"(i64 %t42, i64 %t51, i64 %t52, i64 %t53)
  store i64 %t54, ptr %slot55
  %t56 = load i64, ptr %slot1
  %t57 = load i64, ptr %slot55
  %t58 = call i64 @kern_list_length(i64 %t57)
  %t59 = call i64 @"k.Generator.allocate_object"(i64 %t56, i64 %t58)
  store i64 %t59, ptr %slot60
  %t62 = load i64, ptr %slot55
  %t63 = call i64 @kern_list_length(i64 %t62)
  store i64 0, ptr %slot61
  br label %for.64
for.64:
  %t68 = load i64, ptr %slot61
  %t69 = icmp slt i64 %t68, %t63
  br i1 %t69, label %body.65, label %done.67
body.65:
  store i64 %t68, ptr %slot70
  %t71 = load i64, ptr %slot1
  %t72 = load i64, ptr %slot60
  %t73 = load i64, ptr %slot70
  %t74 = load i64, ptr %slot55
  %t75 = load i64, ptr %slot70
  %t76 = call i64 @kern_list_get(i64 %t74, i64 %t75)
  %t77 = inttoptr i64 %t76 to ptr
  %t78 = getelementptr i64, ptr %t77, i64 0
  %t79 = load i64, ptr %t78
  %t80 = call i64 @"k.Generator.store_field"(i64 %t71, i64 %t72, i64 %t73, i64 %t79)
  br label %step.66
step.66:
  %t81 = load i64, ptr %slot61
  %t82 = add i64 %t81, 1
  store i64 %t82, ptr %slot61
  br label %for.64
done.67:
  %t83 = load i64, ptr %slot60
  %t84 = load i64, ptr %slot2
  %t85 = call i64 @kern_allocate(i64 16)
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 0
  store i64 %t83, ptr %t87
  %t88 = inttoptr i64 %t85 to ptr
  %t89 = getelementptr i64, ptr %t88, i64 1
  store i64 %t84, ptr %t89
  ret i64 %t85
else.40:
  br label %end.41
end.41:
  %t91 = load i64, ptr @"constant.builtins"
  store i64 0, ptr %slot90
  %t92 = call i64 @kern_list_length(i64 %t91)
  br label %for.93
for.93:
  %t97 = load i64, ptr %slot90
  %t98 = icmp slt i64 %t97, %t92
  br i1 %t98, label %body.94, label %done.96
body.94:
  %t99 = call i64 @kern_list_get(i64 %t91, i64 %t97)
  store i64 %t99, ptr %slot100
  %t101 = load i64, ptr %slot100
  %t102 = inttoptr i64 %t101 to ptr
  %t103 = getelementptr i64, ptr %t102, i64 0
  %t104 = load i64, ptr %t103
  %t105 = load i64, ptr %slot2
  %t106 = call i64 @kern_string_compare(i64 %t104, i64 %t105)
  %t107 = icmp eq i64 %t106, 0
  %t108 = zext i1 %t107 to i64
  %t109 = icmp ne i64 %t108, 0
  br i1 %t109, label %then.110, label %else.111
then.110:
  %t113 = load i64, ptr %slot3
  %t114 = call i64 @kern_list_length(i64 %t113)
  %t115 = load i64, ptr %slot100
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = getelementptr i64, ptr %t116, i64 1
  %t118 = load i64, ptr %t117
  %t119 = call i64 @kern_list_length(i64 %t118)
  %t120 = icmp ne i64 %t114, %t119
  %t121 = zext i1 %t120 to i64
  %t122 = icmp ne i64 %t121, 0
  br i1 %t122, label %then.123, label %else.124
then.123:
  %t126 = load i64, ptr %slot1
  %t127 = load i64, ptr %slot2
  %t128 = call i64 @kern_string_literal(ptr @.string.765, i64 7)
  %t129 = call i64 @kern_string_concat(i64 %t127, i64 %t128)
  %t130 = load i64, ptr %slot100
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = getelementptr i64, ptr %t131, i64 1
  %t133 = load i64, ptr %t132
  %t134 = call i64 @kern_list_length(i64 %t133)
  %t135 = call i64 @kern_string_from_int(i64 %t134)
  %t136 = call i64 @kern_string_concat(i64 %t129, i64 %t135)
  %t137 = call i64 @kern_string_literal(ptr @.string.766, i64 10)
  %t138 = call i64 @kern_string_concat(i64 %t136, i64 %t137)
  %t139 = call i64 @"k.Generator.fail"(i64 %t126, i64 %t138)
  br label %end.125
else.124:
  br label %end.125
end.125:
  %t140 = call i64 @kern_list_new()
  store i64 %t140, ptr %slot141
  %t143 = load i64, ptr %slot3
  %t144 = call i64 @kern_list_length(i64 %t143)
  store i64 0, ptr %slot142
  br label %for.145
for.145:
  %t149 = load i64, ptr %slot142
  %t150 = icmp slt i64 %t149, %t144
  br i1 %t150, label %body.146, label %done.148
body.146:
  store i64 %t149, ptr %slot151
  %t152 = load i64, ptr %slot1
  %t153 = load i64, ptr %slot3
  %t154 = load i64, ptr %slot151
  %t155 = call i64 @kern_list_get(i64 %t153, i64 %t154)
  %t156 = inttoptr i64 %t155 to ptr
  %t157 = getelementptr i64, ptr %t156, i64 1
  %t158 = load i64, ptr %t157
  %t159 = call i64 @"k.Generator.expression"(i64 %t152, i64 %t158)
  store i64 %t159, ptr %slot160
  %t161 = load i64, ptr %slot1
  %t162 = load i64, ptr %slot100
  %t163 = inttoptr i64 %t162 to ptr
  %t164 = getelementptr i64, ptr %t163, i64 1
  %t165 = load i64, ptr %t164
  %t166 = load i64, ptr %slot151
  %t167 = call i64 @kern_list_get(i64 %t165, i64 %t166)
  %t168 = load i64, ptr %slot160
  %t169 = inttoptr i64 %t168 to ptr
  %t170 = getelementptr i64, ptr %t169, i64 1
  %t171 = load i64, ptr %t170
  %t172 = call i64 @"k.Generator.check"(i64 %t161, i64 %t167, i64 %t171)
  %t173 = load i64, ptr %slot141
  %t174 = load i64, ptr %slot160
  %t175 = inttoptr i64 %t174 to ptr
  %t176 = getelementptr i64, ptr %t175, i64 0
  %t177 = load i64, ptr %t176
  call void @kern_list_append(i64 %t173, i64 %t177)
  br label %step.147
step.147:
  %t178 = load i64, ptr %slot142
  %t179 = add i64 %t178, 1
  store i64 %t179, ptr %slot142
  br label %for.145
done.148:
  %t180 = load i64, ptr %slot1
  %t181 = load i64, ptr %slot100
  %t182 = inttoptr i64 %t181 to ptr
  %t183 = getelementptr i64, ptr %t182, i64 3
  %t184 = load i64, ptr %t183
  %t185 = load i64, ptr %slot141
  %t186 = call i64 @"k.Generator.call"(i64 %t180, i64 %t184, i64 %t185)
  %t187 = load i64, ptr %slot100
  %t188 = inttoptr i64 %t187 to ptr
  %t189 = getelementptr i64, ptr %t188, i64 2
  %t190 = load i64, ptr %t189
  %t191 = call i64 @kern_allocate(i64 16)
  %t192 = inttoptr i64 %t191 to ptr
  %t193 = getelementptr i64, ptr %t192, i64 0
  store i64 %t186, ptr %t193
  %t194 = inttoptr i64 %t191 to ptr
  %t195 = getelementptr i64, ptr %t194, i64 1
  store i64 %t190, ptr %t195
  ret i64 %t191
else.111:
  br label %end.112
end.112:
  br label %step.95
step.95:
  %t196 = load i64, ptr %slot90
  %t197 = add i64 %t196, 1
  store i64 %t197, ptr %slot90
  br label %for.93
done.96:
  %t198 = load i64, ptr %slot2
  %t199 = call i64 @kern_string_literal(ptr @.string.767, i64 6)
  %t200 = call i64 @kern_string_compare(i64 %t198, i64 %t199)
  %t201 = icmp eq i64 %t200, 0
  %t202 = zext i1 %t201 to i64
  %t203 = icmp ne i64 %t202, 0
  br i1 %t203, label %then.204, label %else.205
then.204:
  %t207 = load i64, ptr %slot3
  %t208 = call i64 @kern_list_length(i64 %t207)
  %t209 = icmp ne i64 %t208, 1
  %t210 = zext i1 %t209 to i64
  %t211 = icmp ne i64 %t210, 0
  br i1 %t211, label %then.212, label %else.213
then.212:
  %t215 = load i64, ptr %slot1
  %t216 = call i64 @kern_string_literal(ptr @.string.768, i64 23)
  %t217 = call i64 @"k.Generator.fail"(i64 %t215, i64 %t216)
  br label %end.214
else.213:
  br label %end.214
end.214:
  %t218 = load i64, ptr %slot1
  %t219 = load i64, ptr %slot3
  %t220 = call i64 @kern_list_get(i64 %t219, i64 0)
  %t221 = inttoptr i64 %t220 to ptr
  %t222 = getelementptr i64, ptr %t221, i64 1
  %t223 = load i64, ptr %t222
  %t224 = call i64 @"k.Generator.expression"(i64 %t218, i64 %t223)
  store i64 %t224, ptr %slot225
  %t226 = load i64, ptr %slot225
  %t227 = inttoptr i64 %t226 to ptr
  %t228 = getelementptr i64, ptr %t227, i64 1
  %t229 = load i64, ptr %t228
  %t230 = call i64 @kern_string_literal(ptr @.string.769, i64 3)
  %t231 = call i64 @kern_string_compare(i64 %t229, i64 %t230)
  %t232 = icmp eq i64 %t231, 0
  %t233 = zext i1 %t232 to i64
  %t234 = icmp ne i64 %t233, 0
  br i1 %t234, label %then.235, label %else.236
then.235:
  %t238 = load i64, ptr %slot1
  %t239 = call i64 @kern_string_literal(ptr @.string.770, i64 20)
  %t240 = call i64 @kern_list_new()
  %t241 = load i64, ptr %slot225
  %t242 = inttoptr i64 %t241 to ptr
  %t243 = getelementptr i64, ptr %t242, i64 0
  %t244 = load i64, ptr %t243
  call void @kern_list_append(i64 %t240, i64 %t244)
  %t245 = call i64 @"k.Generator.call"(i64 %t238, i64 %t239, i64 %t240)
  %t246 = call i64 @kern_string_literal(ptr @.string.771, i64 6)
  %t247 = call i64 @kern_allocate(i64 16)
  %t248 = inttoptr i64 %t247 to ptr
  %t249 = getelementptr i64, ptr %t248, i64 0
  store i64 %t245, ptr %t249
  %t250 = inttoptr i64 %t247 to ptr
  %t251 = getelementptr i64, ptr %t250, i64 1
  store i64 %t246, ptr %t251
  ret i64 %t247
else.236:
  br label %end.237
end.237:
  %t252 = load i64, ptr %slot225
  %t253 = inttoptr i64 %t252 to ptr
  %t254 = getelementptr i64, ptr %t253, i64 1
  %t255 = load i64, ptr %t254
  %t256 = call i64 @kern_string_literal(ptr @.string.772, i64 5)
  %t257 = call i64 @kern_string_compare(i64 %t255, i64 %t256)
  %t258 = icmp eq i64 %t257, 0
  %t259 = zext i1 %t258 to i64
  %t260 = icmp ne i64 %t259, 0
  br i1 %t260, label %then.261, label %else.262
then.261:
  %t264 = load i64, ptr %slot1
  %t265 = call i64 @kern_string_literal(ptr @.string.773, i64 22)
  %t266 = call i64 @kern_list_new()
  %t267 = load i64, ptr %slot225
  %t268 = inttoptr i64 %t267 to ptr
  %t269 = getelementptr i64, ptr %t268, i64 0
  %t270 = load i64, ptr %t269
  call void @kern_list_append(i64 %t266, i64 %t270)
  %t271 = call i64 @"k.Generator.call"(i64 %t264, i64 %t265, i64 %t266)
  %t272 = call i64 @kern_string_literal(ptr @.string.774, i64 6)
  %t273 = call i64 @kern_allocate(i64 16)
  %t274 = inttoptr i64 %t273 to ptr
  %t275 = getelementptr i64, ptr %t274, i64 0
  store i64 %t271, ptr %t275
  %t276 = inttoptr i64 %t273 to ptr
  %t277 = getelementptr i64, ptr %t276, i64 1
  store i64 %t272, ptr %t277
  ret i64 %t273
else.262:
  br label %end.263
end.263:
  %t278 = load i64, ptr %slot225
  %t279 = inttoptr i64 %t278 to ptr
  %t280 = getelementptr i64, ptr %t279, i64 1
  %t281 = load i64, ptr %t280
  %t282 = call i64 @kern_string_literal(ptr @.string.775, i64 4)
  %t283 = call i64 @kern_string_compare(i64 %t281, i64 %t282)
  %t284 = icmp eq i64 %t283, 0
  %t285 = zext i1 %t284 to i64
  %t286 = icmp ne i64 %t285, 0
  br i1 %t286, label %then.287, label %else.288
then.287:
  %t290 = load i64, ptr %slot1
  %t291 = call i64 @kern_string_literal(ptr @.string.776, i64 21)
  %t292 = call i64 @kern_list_new()
  %t293 = load i64, ptr %slot225
  %t294 = inttoptr i64 %t293 to ptr
  %t295 = getelementptr i64, ptr %t294, i64 0
  %t296 = load i64, ptr %t295
  call void @kern_list_append(i64 %t292, i64 %t296)
  %t297 = call i64 @"k.Generator.call"(i64 %t290, i64 %t291, i64 %t292)
  %t298 = call i64 @kern_string_literal(ptr @.string.777, i64 6)
  %t299 = call i64 @kern_allocate(i64 16)
  %t300 = inttoptr i64 %t299 to ptr
  %t301 = getelementptr i64, ptr %t300, i64 0
  store i64 %t297, ptr %t301
  %t302 = inttoptr i64 %t299 to ptr
  %t303 = getelementptr i64, ptr %t302, i64 1
  store i64 %t298, ptr %t303
  ret i64 %t299
else.288:
  br label %end.289
end.289:
  %t304 = load i64, ptr %slot225
  %t305 = inttoptr i64 %t304 to ptr
  %t306 = getelementptr i64, ptr %t305, i64 1
  %t307 = load i64, ptr %t306
  %t308 = call i64 @kern_string_literal(ptr @.string.778, i64 6)
  %t309 = call i64 @kern_string_compare(i64 %t307, i64 %t308)
  %t310 = icmp eq i64 %t309, 0
  %t311 = zext i1 %t310 to i64
  %t312 = icmp ne i64 %t311, 0
  br i1 %t312, label %then.313, label %else.314
then.313:
  %t316 = load i64, ptr %slot225
  ret i64 %t316
else.314:
  br label %end.315
end.315:
  %t317 = load i64, ptr %slot1
  %t318 = call i64 @kern_string_literal(ptr @.string.779, i64 26)
  %t319 = load i64, ptr %slot225
  %t320 = inttoptr i64 %t319 to ptr
  %t321 = getelementptr i64, ptr %t320, i64 1
  %t322 = load i64, ptr %t321
  %t323 = call i64 @kern_string_concat(i64 %t318, i64 %t322)
  %t324 = call i64 @"k.Generator.fail"(i64 %t317, i64 %t323)
  br label %end.206
else.205:
  br label %end.206
end.206:
  %t325 = load i64, ptr %slot2
  %t326 = call i64 @kern_string_literal(ptr @.string.780, i64 4)
  %t327 = call i64 @kern_string_compare(i64 %t325, i64 %t326)
  %t328 = icmp eq i64 %t327, 0
  %t329 = zext i1 %t328 to i64
  %t330 = icmp ne i64 %t329, 0
  br i1 %t330, label %then.331, label %else.332
then.331:
  %t334 = load i64, ptr %slot3
  %t335 = call i64 @kern_list_length(i64 %t334)
  %t336 = icmp ne i64 %t335, 1
  %t337 = zext i1 %t336 to i64
  %t338 = icmp ne i64 %t337, 0
  br i1 %t338, label %then.339, label %else.340
then.339:
  %t342 = load i64, ptr %slot1
  %t343 = call i64 @kern_string_literal(ptr @.string.781, i64 21)
  %t344 = call i64 @"k.Generator.fail"(i64 %t342, i64 %t343)
  br label %end.341
else.340:
  br label %end.341
end.341:
  %t345 = load i64, ptr %slot1
  %t346 = load i64, ptr %slot3
  %t347 = call i64 @kern_list_get(i64 %t346, i64 0)
  %t348 = inttoptr i64 %t347 to ptr
  %t349 = getelementptr i64, ptr %t348, i64 1
  %t350 = load i64, ptr %t349
  %t351 = call i64 @"k.Generator.expression"(i64 %t345, i64 %t350)
  store i64 %t351, ptr %slot352
  %t353 = load i64, ptr %slot1
  %t354 = call i64 @kern_string_literal(ptr @.string.782, i64 5)
  %t355 = load i64, ptr %slot352
  %t356 = inttoptr i64 %t355 to ptr
  %t357 = getelementptr i64, ptr %t356, i64 1
  %t358 = load i64, ptr %t357
  %t359 = call i64 @"k.Generator.check"(i64 %t353, i64 %t354, i64 %t358)
  %t360 = load i64, ptr %slot352
  %t361 = inttoptr i64 %t360 to ptr
  %t362 = getelementptr i64, ptr %t361, i64 0
  %t363 = load i64, ptr %t362
  %t364 = call i64 @kern_string_literal(ptr @.string.783, i64 3)
  %t365 = call i64 @kern_allocate(i64 16)
  %t366 = inttoptr i64 %t365 to ptr
  %t367 = getelementptr i64, ptr %t366, i64 0
  store i64 %t363, ptr %t367
  %t368 = inttoptr i64 %t365 to ptr
  %t369 = getelementptr i64, ptr %t368, i64 1
  store i64 %t364, ptr %t369
  ret i64 %t365
else.332:
  br label %end.333
end.333:
  %t370 = load i64, ptr %slot2
  %t371 = call i64 @kern_string_literal(ptr @.string.784, i64 9)
  %t372 = call i64 @kern_string_compare(i64 %t370, i64 %t371)
  %t373 = icmp eq i64 %t372, 0
  %t374 = zext i1 %t373 to i64
  %t375 = icmp ne i64 %t374, 0
  br i1 %t375, label %then.376, label %else.377
then.376:
  %t379 = load i64, ptr %slot3
  %t380 = call i64 @kern_list_length(i64 %t379)
  %t381 = icmp ne i64 %t380, 1
  %t382 = zext i1 %t381 to i64
  %t383 = icmp ne i64 %t382, 0
  br i1 %t383, label %then.384, label %else.385
then.384:
  %t387 = load i64, ptr %slot1
  %t388 = call i64 @kern_string_literal(ptr @.string.785, i64 26)
  %t389 = call i64 @"k.Generator.fail"(i64 %t387, i64 %t388)
  br label %end.386
else.385:
  br label %end.386
end.386:
  %t390 = load i64, ptr %slot1
  %t391 = load i64, ptr %slot3
  %t392 = call i64 @kern_list_get(i64 %t391, i64 0)
  %t393 = inttoptr i64 %t392 to ptr
  %t394 = getelementptr i64, ptr %t393, i64 1
  %t395 = load i64, ptr %t394
  %t396 = call i64 @"k.Generator.expression"(i64 %t390, i64 %t395)
  store i64 %t396, ptr %slot397
  %t398 = load i64, ptr %slot1
  %t399 = call i64 @kern_string_literal(ptr @.string.786, i64 6)
  %t400 = load i64, ptr %slot397
  %t401 = inttoptr i64 %t400 to ptr
  %t402 = getelementptr i64, ptr %t401, i64 1
  %t403 = load i64, ptr %t402
  %t404 = call i64 @"k.Generator.check"(i64 %t398, i64 %t399, i64 %t403)
  %t405 = load i64, ptr %slot1
  %t406 = call i64 @kern_string_literal(ptr @.string.787, i64 14)
  %t407 = call i64 @kern_list_new()
  %t408 = load i64, ptr %slot397
  %t409 = inttoptr i64 %t408 to ptr
  %t410 = getelementptr i64, ptr %t409, i64 0
  %t411 = load i64, ptr %t410
  call void @kern_list_append(i64 %t407, i64 %t411)
  %t412 = call i64 @"k.Generator.call"(i64 %t405, i64 %t406, i64 %t407)
  store i64 %t412, ptr %slot413
  %t414 = load i64, ptr %slot1
  %t415 = call i64 @kern_string_literal(ptr @.string.788, i64 12)
  %t416 = load i64, ptr %slot413
  %t417 = call i64 @kern_string_concat(i64 %t415, i64 %t416)
  %t418 = call i64 @kern_string_literal(ptr @.string.789, i64 3)
  %t419 = call i64 @kern_string_concat(i64 %t417, i64 %t418)
  %t420 = call i64 @"k.Generator.emit"(i64 %t414, i64 %t419)
  store i64 %t420, ptr %slot421
  %t422 = load i64, ptr %slot1
  %t423 = call i64 @kern_string_literal(ptr @.string.790, i64 8)
  %t424 = load i64, ptr %slot421
  %t425 = call i64 @kern_string_concat(i64 %t423, i64 %t424)
  %t426 = call i64 @kern_string_literal(ptr @.string.791, i64 7)
  %t427 = call i64 @kern_string_concat(i64 %t425, i64 %t426)
  %t428 = call i64 @"k.Generator.emit"(i64 %t422, i64 %t427)
  store i64 %t428, ptr %slot429
  %t430 = load i64, ptr %slot1
  %t431 = call i64 @"k.Generator.allocate_object"(i64 %t430, i64 2)
  store i64 %t431, ptr %slot432
  %t433 = load i64, ptr %slot1
  %t434 = load i64, ptr %slot432
  %t435 = load i64, ptr %slot429
  %t436 = call i64 @"k.Generator.store_field"(i64 %t433, i64 %t434, i64 0, i64 %t435)
  %t437 = load i64, ptr %slot1
  %t438 = load i64, ptr %slot432
  %t439 = load i64, ptr %slot413
  %t440 = call i64 @"k.Generator.store_field"(i64 %t437, i64 %t438, i64 1, i64 %t439)
  %t441 = load i64, ptr %slot432
  %t442 = call i64 @kern_string_literal(ptr @.string.792, i64 16)
  %t443 = call i64 @kern_allocate(i64 16)
  %t444 = inttoptr i64 %t443 to ptr
  %t445 = getelementptr i64, ptr %t444, i64 0
  store i64 %t441, ptr %t445
  %t446 = inttoptr i64 %t443 to ptr
  %t447 = getelementptr i64, ptr %t446, i64 1
  store i64 %t442, ptr %t447
  ret i64 %t443
else.377:
  br label %end.378
end.378:
  %t448 = load i64, ptr %slot2
  %t449 = call i64 @kern_string_literal(ptr @.string.793, i64 4)
  %t450 = call i64 @kern_string_compare(i64 %t448, i64 %t449)
  %t451 = icmp eq i64 %t450, 0
  %t452 = zext i1 %t451 to i64
  %t453 = icmp ne i64 %t452, 0
  br i1 %t453, label %then.454, label %else.455
then.454:
  %t457 = load i64, ptr %slot1
  %t458 = call i64 @kern_string_literal(ptr @.string.794, i64 13)
  %t459 = call i64 @kern_list_new()
  %t460 = call i64 @"k.Generator.call"(i64 %t457, i64 %t458, i64 %t459)
  store i64 %t460, ptr %slot461
  %t462 = call i64 @kern_string_literal(ptr @.string.795, i64 1)
  store i64 %t462, ptr %slot463
  %t465 = load i64, ptr %slot3
  store i64 0, ptr %slot464
  %t466 = call i64 @kern_list_length(i64 %t465)
  br label %for.467
for.467:
  %t471 = load i64, ptr %slot464
  %t472 = icmp slt i64 %t471, %t466
  br i1 %t472, label %body.468, label %done.470
body.468:
  %t473 = call i64 @kern_list_get(i64 %t465, i64 %t471)
  store i64 %t473, ptr %slot474
  %t475 = load i64, ptr %slot1
  %t476 = load i64, ptr %slot474
  %t477 = inttoptr i64 %t476 to ptr
  %t478 = getelementptr i64, ptr %t477, i64 1
  %t479 = load i64, ptr %t478
  %t480 = call i64 @"k.Generator.expression"(i64 %t475, i64 %t479)
  store i64 %t480, ptr %slot481
  %t482 = load i64, ptr %slot1
  %t483 = load i64, ptr %slot463
  %t484 = load i64, ptr %slot481
  %t485 = inttoptr i64 %t484 to ptr
  %t486 = getelementptr i64, ptr %t485, i64 1
  %t487 = load i64, ptr %t486
  %t488 = call i64 @"k.Generator.check"(i64 %t482, i64 %t483, i64 %t487)
  store i64 %t488, ptr %slot463
  %t489 = load i64, ptr %slot1
  %t490 = call i64 @kern_string_literal(ptr @.string.796, i64 16)
  %t491 = call i64 @kern_list_new()
  %t492 = load i64, ptr %slot461
  call void @kern_list_append(i64 %t491, i64 %t492)
  %t493 = load i64, ptr %slot481
  %t494 = inttoptr i64 %t493 to ptr
  %t495 = getelementptr i64, ptr %t494, i64 0
  %t496 = load i64, ptr %t495
  call void @kern_list_append(i64 %t491, i64 %t496)
  %t497 = call i64 @"k.Generator.call"(i64 %t489, i64 %t490, i64 %t491)
  br label %step.469
step.469:
  %t498 = load i64, ptr %slot464
  %t499 = add i64 %t498, 1
  store i64 %t499, ptr %slot464
  br label %for.467
done.470:
  %t500 = load i64, ptr %slot461
  %t501 = call i64 @kern_string_literal(ptr @.string.797, i64 5)
  %t502 = load i64, ptr %slot463
  %t503 = call i64 @kern_string_concat(i64 %t501, i64 %t502)
  %t504 = call i64 @kern_string_literal(ptr @.string.798, i64 1)
  %t505 = call i64 @kern_string_concat(i64 %t503, i64 %t504)
  %t506 = call i64 @kern_allocate(i64 16)
  %t507 = inttoptr i64 %t506 to ptr
  %t508 = getelementptr i64, ptr %t507, i64 0
  store i64 %t500, ptr %t508
  %t509 = inttoptr i64 %t506 to ptr
  %t510 = getelementptr i64, ptr %t509, i64 1
  store i64 %t505, ptr %t510
  ret i64 %t506
else.455:
  br label %end.456
end.456:
  %t511 = load i64, ptr %slot1
  %t512 = call i64 @kern_string_literal(ptr @.string.799, i64 17)
  %t513 = load i64, ptr %slot2
  %t514 = call i64 @kern_string_concat(i64 %t512, i64 %t513)
  %t515 = call i64 @"k.Generator.fail"(i64 %t511, i64 %t514)
  %t516 = call i64 @kern_string_literal(ptr @.string.800, i64 1)
  %t517 = call i64 @kern_string_literal(ptr @.string.801, i64 4)
  %t518 = call i64 @kern_allocate(i64 16)
  %t519 = inttoptr i64 %t518 to ptr
  %t520 = getelementptr i64, ptr %t519, i64 0
  store i64 %t516, ptr %t520
  %t521 = inttoptr i64 %t518 to ptr
  %t522 = getelementptr i64, ptr %t521, i64 1
  store i64 %t517, ptr %t522
  ret i64 %t518
}

define internal i64 @"k.Generator.method_call"(i64 %p0, i64 %p1, i64 %p2, i64 %p3) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot3 = alloca i64
  %slot4 = alloca i64
  %slot8 = alloca i64
  %slot34 = alloca i64
  %slot56 = alloca i64
  %slot58 = alloca i64
  %slot59 = alloca i64
  %slot71 = alloca i64
  %slot83 = alloca i64
  %slot84 = alloca i64
  %slot98 = alloca i64
  %slot112 = alloca i64
  %slot114 = alloca i64
  %slot115 = alloca i64
  %slot125 = alloca i64
  %slot132 = alloca i64
  %slot149 = alloca i64
  %slot150 = alloca i64
  %slot188 = alloca i64
  %slot231 = alloca i64
  %slot270 = alloca i64
  %slot303 = alloca i64
  %slot339 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  store i64 %p2, ptr %slot3
  store i64 %p3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = load i64, ptr %slot2
  %t7 = call i64 @"k.Generator.expression"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 1
  %t12 = load i64, ptr %t11
  %t13 = load i64, ptr %slot8
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 1
  %t16 = load i64, ptr %t15
  %t17 = call i64 @kern_map_contains(i64 %t12, i64 %t16)
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %then.19, label %else.20
then.19:
  %t22 = load i64, ptr %slot1
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr i64, ptr %t23, i64 1
  %t25 = load i64, ptr %t24
  %t26 = load i64, ptr %slot8
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr i64, ptr %t27, i64 1
  %t29 = load i64, ptr %t28
  %t30 = call i64 @kern_map_get(i64 %t25, i64 %t29)
  %t31 = inttoptr i64 %t30 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 1
  %t33 = load i64, ptr %t32
  store i64 %t33, ptr %slot34
  %t35 = load i64, ptr %slot34
  %t36 = load i64, ptr %slot3
  %t37 = call i64 @kern_map_contains(i64 %t35, i64 %t36)
  %t38 = xor i64 %t37, 1
  %t39 = icmp ne i64 %t38, 0
  br i1 %t39, label %then.40, label %else.41
then.40:
  %t43 = load i64, ptr %slot1
  %t44 = load i64, ptr %slot8
  %t45 = inttoptr i64 %t44 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 1
  %t47 = load i64, ptr %t46
  %t48 = call i64 @kern_string_literal(ptr @.string.802, i64 15)
  %t49 = call i64 @kern_string_concat(i64 %t47, i64 %t48)
  %t50 = load i64, ptr %slot3
  %t51 = call i64 @kern_string_concat(i64 %t49, i64 %t50)
  %t52 = call i64 @"k.Generator.fail"(i64 %t43, i64 %t51)
  br label %end.42
else.41:
  br label %end.42
end.42:
  %t53 = load i64, ptr %slot34
  %t54 = load i64, ptr %slot3
  %t55 = call i64 @kern_map_get(i64 %t53, i64 %t54)
  store i64 %t55, ptr %slot56
  %t57 = call i64 @kern_list_new()
  store i64 %t57, ptr %slot58
  %t60 = load i64, ptr %slot56
  %t61 = inttoptr i64 %t60 to ptr
  %t62 = getelementptr i64, ptr %t61, i64 1
  %t63 = load i64, ptr %t62
  %t64 = call i64 @kern_list_length(i64 %t63)
  store i64 1, ptr %slot59
  br label %for.65
for.65:
  %t69 = load i64, ptr %slot59
  %t70 = icmp slt i64 %t69, %t64
  br i1 %t70, label %body.66, label %done.68
body.66:
  store i64 %t69, ptr %slot71
  %t72 = load i64, ptr %slot58
  %t73 = load i64, ptr %slot56
  %t74 = inttoptr i64 %t73 to ptr
  %t75 = getelementptr i64, ptr %t74, i64 1
  %t76 = load i64, ptr %t75
  %t77 = load i64, ptr %slot71
  %t78 = call i64 @kern_list_get(i64 %t76, i64 %t77)
  call void @kern_list_append(i64 %t72, i64 %t78)
  br label %step.67
step.67:
  %t79 = load i64, ptr %slot59
  %t80 = add i64 %t79, 1
  store i64 %t80, ptr %slot59
  br label %for.65
done.68:
  %t81 = call i64 @kern_list_new()
  %t82 = load i64, ptr %slot8
  call void @kern_list_append(i64 %t81, i64 %t82)
  store i64 %t81, ptr %slot83
  %t85 = load i64, ptr %slot1
  %t86 = load i64, ptr %slot58
  %t87 = load i64, ptr %slot4
  %t88 = load i64, ptr %slot3
  %t89 = call i64 @"k.Generator.arrange"(i64 %t85, i64 %t86, i64 %t87, i64 %t88)
  store i64 0, ptr %slot84
  %t90 = call i64 @kern_list_length(i64 %t89)
  br label %for.91
for.91:
  %t95 = load i64, ptr %slot84
  %t96 = icmp slt i64 %t95, %t90
  br i1 %t96, label %body.92, label %done.94
body.92:
  %t97 = call i64 @kern_list_get(i64 %t89, i64 %t95)
  store i64 %t97, ptr %slot98
  %t99 = load i64, ptr %slot83
  %t100 = load i64, ptr %slot98
  call void @kern_list_append(i64 %t99, i64 %t100)
  br label %step.93
step.93:
  %t101 = load i64, ptr %slot84
  %t102 = add i64 %t101, 1
  store i64 %t102, ptr %slot84
  br label %for.91
done.94:
  %t103 = load i64, ptr %slot1
  %t104 = load i64, ptr %slot56
  %t105 = load i64, ptr %slot83
  %t106 = call i64 @"k.Generator.call_signature"(i64 %t103, i64 %t104, i64 %t105)
  ret i64 %t106
else.20:
  br label %end.21
end.21:
  %t107 = call i64 @kern_list_new()
  %t108 = load i64, ptr %slot8
  %t109 = inttoptr i64 %t108 to ptr
  %t110 = getelementptr i64, ptr %t109, i64 0
  %t111 = load i64, ptr %t110
  call void @kern_list_append(i64 %t107, i64 %t111)
  store i64 %t107, ptr %slot112
  %t113 = call i64 @kern_list_new()
  store i64 %t113, ptr %slot114
  %t116 = load i64, ptr %slot4
  store i64 0, ptr %slot115
  %t117 = call i64 @kern_list_length(i64 %t116)
  br label %for.118
for.118:
  %t122 = load i64, ptr %slot115
  %t123 = icmp slt i64 %t122, %t117
  br i1 %t123, label %body.119, label %done.121
body.119:
  %t124 = call i64 @kern_list_get(i64 %t116, i64 %t122)
  store i64 %t124, ptr %slot125
  %t126 = load i64, ptr %slot1
  %t127 = load i64, ptr %slot125
  %t128 = inttoptr i64 %t127 to ptr
  %t129 = getelementptr i64, ptr %t128, i64 1
  %t130 = load i64, ptr %t129
  %t131 = call i64 @"k.Generator.expression"(i64 %t126, i64 %t130)
  store i64 %t131, ptr %slot132
  %t133 = load i64, ptr %slot112
  %t134 = load i64, ptr %slot132
  %t135 = inttoptr i64 %t134 to ptr
  %t136 = getelementptr i64, ptr %t135, i64 0
  %t137 = load i64, ptr %t136
  call void @kern_list_append(i64 %t133, i64 %t137)
  %t138 = load i64, ptr %slot114
  %t139 = load i64, ptr %slot132
  %t140 = inttoptr i64 %t139 to ptr
  %t141 = getelementptr i64, ptr %t140, i64 1
  %t142 = load i64, ptr %t141
  call void @kern_list_append(i64 %t138, i64 %t142)
  br label %step.120
step.120:
  %t143 = load i64, ptr %slot115
  %t144 = add i64 %t143, 1
  store i64 %t144, ptr %slot115
  br label %for.118
done.121:
  %t145 = load i64, ptr %slot8
  %t146 = inttoptr i64 %t145 to ptr
  %t147 = getelementptr i64, ptr %t146, i64 1
  %t148 = load i64, ptr %t147
  store i64 %t148, ptr %slot149
  %t151 = load i64, ptr %slot149
  %t152 = call i64 @kern_string_literal(ptr @.string.803, i64 6)
  %t153 = call i64 @kern_string_compare(i64 %t151, i64 %t152)
  %t154 = icmp eq i64 %t153, 0
  %t155 = zext i1 %t154 to i64
  store i64 %t155, ptr %slot150
  %t156 = icmp ne i64 %t155, 0
  br i1 %t156, label %right.157, label %logic.158
right.157:
  %t159 = load i64, ptr %slot3
  %t160 = call i64 @kern_string_literal(ptr @.string.804, i64 4)
  %t161 = call i64 @kern_string_compare(i64 %t159, i64 %t160)
  %t162 = icmp eq i64 %t161, 0
  %t163 = zext i1 %t162 to i64
  store i64 %t163, ptr %slot150
  br label %logic.158
logic.158:
  %t164 = load i64, ptr %slot150
  %t165 = icmp ne i64 %t164, 0
  br i1 %t165, label %then.166, label %else.167
then.166:
  %t169 = load i64, ptr %slot1
  %t170 = load i64, ptr %slot3
  %t171 = load i64, ptr %slot114
  %t172 = call i64 @"k.Generator.arity"(i64 %t169, i64 %t170, i64 %t171, i64 1)
  %t173 = load i64, ptr %slot1
  %t174 = call i64 @kern_string_literal(ptr @.string.805, i64 3)
  %t175 = load i64, ptr %slot114
  %t176 = call i64 @kern_list_get(i64 %t175, i64 0)
  %t177 = call i64 @"k.Generator.check"(i64 %t173, i64 %t174, i64 %t176)
  %t178 = load i64, ptr %slot1
  %t179 = call i64 @kern_string_literal(ptr @.string.806, i64 16)
  %t180 = load i64, ptr %slot112
  %t181 = call i64 @"k.Generator.call"(i64 %t178, i64 %t179, i64 %t180)
  %t182 = call i64 @kern_string_literal(ptr @.string.807, i64 3)
  %t183 = call i64 @kern_allocate(i64 16)
  %t184 = inttoptr i64 %t183 to ptr
  %t185 = getelementptr i64, ptr %t184, i64 0
  store i64 %t181, ptr %t185
  %t186 = inttoptr i64 %t183 to ptr
  %t187 = getelementptr i64, ptr %t186, i64 1
  store i64 %t182, ptr %t187
  ret i64 %t183
else.167:
  br label %end.168
end.168:
  %t189 = load i64, ptr %slot149
  %t190 = call i64 @kern_string_literal(ptr @.string.808, i64 6)
  %t191 = call i64 @kern_string_compare(i64 %t189, i64 %t190)
  %t192 = icmp eq i64 %t191, 0
  %t193 = zext i1 %t192 to i64
  store i64 %t193, ptr %slot188
  %t194 = icmp ne i64 %t193, 0
  br i1 %t194, label %right.195, label %logic.196
right.195:
  %t197 = load i64, ptr %slot3
  %t198 = call i64 @kern_string_literal(ptr @.string.809, i64 5)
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
  %t207 = load i64, ptr %slot1
  %t208 = load i64, ptr %slot3
  %t209 = load i64, ptr %slot114
  %t210 = call i64 @"k.Generator.arity"(i64 %t207, i64 %t208, i64 %t209, i64 2)
  %t211 = load i64, ptr %slot1
  %t212 = call i64 @kern_string_literal(ptr @.string.810, i64 3)
  %t213 = load i64, ptr %slot114
  %t214 = call i64 @kern_list_get(i64 %t213, i64 0)
  %t215 = call i64 @"k.Generator.check"(i64 %t211, i64 %t212, i64 %t214)
  %t216 = load i64, ptr %slot1
  %t217 = call i64 @kern_string_literal(ptr @.string.811, i64 3)
  %t218 = load i64, ptr %slot114
  %t219 = call i64 @kern_list_get(i64 %t218, i64 1)
  %t220 = call i64 @"k.Generator.check"(i64 %t216, i64 %t217, i64 %t219)
  %t221 = load i64, ptr %slot1
  %t222 = call i64 @kern_string_literal(ptr @.string.812, i64 17)
  %t223 = load i64, ptr %slot112
  %t224 = call i64 @"k.Generator.call"(i64 %t221, i64 %t222, i64 %t223)
  %t225 = call i64 @kern_string_literal(ptr @.string.813, i64 6)
  %t226 = call i64 @kern_allocate(i64 16)
  %t227 = inttoptr i64 %t226 to ptr
  %t228 = getelementptr i64, ptr %t227, i64 0
  store i64 %t224, ptr %t228
  %t229 = inttoptr i64 %t226 to ptr
  %t230 = getelementptr i64, ptr %t229, i64 1
  store i64 %t225, ptr %t230
  ret i64 %t226
else.205:
  br label %end.206
end.206:
  %t232 = load i64, ptr %slot149
  %t233 = call i64 @kern_string_literal(ptr @.string.814, i64 5)
  %t234 = call i64 @"k.starts_with"(i64 %t232, i64 %t233)
  store i64 %t234, ptr %slot231
  %t235 = icmp ne i64 %t234, 0
  br i1 %t235, label %right.236, label %logic.237
right.236:
  %t238 = load i64, ptr %slot3
  %t239 = call i64 @kern_string_literal(ptr @.string.815, i64 6)
  %t240 = call i64 @kern_string_compare(i64 %t238, i64 %t239)
  %t241 = icmp eq i64 %t240, 0
  %t242 = zext i1 %t241 to i64
  store i64 %t242, ptr %slot231
  br label %logic.237
logic.237:
  %t243 = load i64, ptr %slot231
  %t244 = icmp ne i64 %t243, 0
  br i1 %t244, label %then.245, label %else.246
then.245:
  %t248 = load i64, ptr %slot1
  %t249 = load i64, ptr %slot3
  %t250 = load i64, ptr %slot114
  %t251 = call i64 @"k.Generator.arity"(i64 %t248, i64 %t249, i64 %t250, i64 1)
  %t252 = load i64, ptr %slot1
  %t253 = load i64, ptr %slot149
  %t254 = call i64 @kern_string_literal(ptr @.string.816, i64 5)
  %t255 = call i64 @"k.inner_type"(i64 %t253, i64 %t254)
  %t256 = load i64, ptr %slot114
  %t257 = call i64 @kern_list_get(i64 %t256, i64 0)
  %t258 = call i64 @"k.Generator.check"(i64 %t252, i64 %t255, i64 %t257)
  %t259 = load i64, ptr %slot1
  %t260 = call i64 @kern_string_literal(ptr @.string.817, i64 16)
  %t261 = load i64, ptr %slot112
  %t262 = call i64 @"k.Generator.call"(i64 %t259, i64 %t260, i64 %t261)
  %t263 = call i64 @kern_string_literal(ptr @.string.818, i64 1)
  %t264 = call i64 @kern_string_literal(ptr @.string.819, i64 4)
  %t265 = call i64 @kern_allocate(i64 16)
  %t266 = inttoptr i64 %t265 to ptr
  %t267 = getelementptr i64, ptr %t266, i64 0
  store i64 %t263, ptr %t267
  %t268 = inttoptr i64 %t265 to ptr
  %t269 = getelementptr i64, ptr %t268, i64 1
  store i64 %t264, ptr %t269
  ret i64 %t265
else.246:
  br label %end.247
end.247:
  %t271 = load i64, ptr %slot149
  %t272 = call i64 @kern_string_literal(ptr @.string.820, i64 5)
  %t273 = call i64 @"k.starts_with"(i64 %t271, i64 %t272)
  store i64 %t273, ptr %slot270
  %t274 = icmp ne i64 %t273, 0
  br i1 %t274, label %right.275, label %logic.276
right.275:
  %t277 = load i64, ptr %slot3
  %t278 = call i64 @kern_string_literal(ptr @.string.821, i64 3)
  %t279 = call i64 @kern_string_compare(i64 %t277, i64 %t278)
  %t280 = icmp eq i64 %t279, 0
  %t281 = zext i1 %t280 to i64
  store i64 %t281, ptr %slot270
  br label %logic.276
logic.276:
  %t282 = load i64, ptr %slot270
  %t283 = icmp ne i64 %t282, 0
  br i1 %t283, label %then.284, label %else.285
then.284:
  %t287 = load i64, ptr %slot1
  %t288 = load i64, ptr %slot3
  %t289 = load i64, ptr %slot114
  %t290 = call i64 @"k.Generator.arity"(i64 %t287, i64 %t288, i64 %t289, i64 0)
  %t291 = load i64, ptr %slot1
  %t292 = call i64 @kern_string_literal(ptr @.string.822, i64 13)
  %t293 = load i64, ptr %slot112
  %t294 = call i64 @"k.Generator.call"(i64 %t291, i64 %t292, i64 %t293)
  %t295 = load i64, ptr %slot149
  %t296 = call i64 @kern_string_literal(ptr @.string.823, i64 5)
  %t297 = call i64 @"k.inner_type"(i64 %t295, i64 %t296)
  %t298 = call i64 @kern_allocate(i64 16)
  %t299 = inttoptr i64 %t298 to ptr
  %t300 = getelementptr i64, ptr %t299, i64 0
  store i64 %t294, ptr %t300
  %t301 = inttoptr i64 %t298 to ptr
  %t302 = getelementptr i64, ptr %t301, i64 1
  store i64 %t297, ptr %t302
  ret i64 %t298
else.285:
  br label %end.286
end.286:
  %t304 = load i64, ptr %slot149
  %t305 = call i64 @kern_string_literal(ptr @.string.824, i64 4)
  %t306 = call i64 @"k.starts_with"(i64 %t304, i64 %t305)
  store i64 %t306, ptr %slot303
  %t307 = icmp ne i64 %t306, 0
  br i1 %t307, label %right.308, label %logic.309
right.308:
  %t310 = load i64, ptr %slot3
  %t311 = call i64 @kern_string_literal(ptr @.string.825, i64 8)
  %t312 = call i64 @kern_string_compare(i64 %t310, i64 %t311)
  %t313 = icmp eq i64 %t312, 0
  %t314 = zext i1 %t313 to i64
  store i64 %t314, ptr %slot303
  br label %logic.309
logic.309:
  %t315 = load i64, ptr %slot303
  %t316 = icmp ne i64 %t315, 0
  br i1 %t316, label %then.317, label %else.318
then.317:
  %t320 = load i64, ptr %slot1
  %t321 = load i64, ptr %slot3
  %t322 = load i64, ptr %slot114
  %t323 = call i64 @"k.Generator.arity"(i64 %t320, i64 %t321, i64 %t322, i64 1)
  %t324 = load i64, ptr %slot1
  %t325 = call i64 @kern_string_literal(ptr @.string.826, i64 6)
  %t326 = load i64, ptr %slot114
  %t327 = call i64 @kern_list_get(i64 %t326, i64 0)
  %t328 = call i64 @"k.Generator.check"(i64 %t324, i64 %t325, i64 %t327)
  %t329 = load i64, ptr %slot1
  %t330 = call i64 @kern_string_literal(ptr @.string.827, i64 17)
  %t331 = load i64, ptr %slot112
  %t332 = call i64 @"k.Generator.call"(i64 %t329, i64 %t330, i64 %t331)
  %t333 = call i64 @kern_string_literal(ptr @.string.828, i64 4)
  %t334 = call i64 @kern_allocate(i64 16)
  %t335 = inttoptr i64 %t334 to ptr
  %t336 = getelementptr i64, ptr %t335, i64 0
  store i64 %t332, ptr %t336
  %t337 = inttoptr i64 %t334 to ptr
  %t338 = getelementptr i64, ptr %t337, i64 1
  store i64 %t333, ptr %t338
  ret i64 %t334
else.318:
  br label %end.319
end.319:
  %t340 = load i64, ptr %slot149
  %t341 = call i64 @kern_string_literal(ptr @.string.829, i64 4)
  %t342 = call i64 @"k.starts_with"(i64 %t340, i64 %t341)
  store i64 %t342, ptr %slot339
  %t343 = icmp ne i64 %t342, 0
  br i1 %t343, label %right.344, label %logic.345
right.344:
  %t346 = load i64, ptr %slot3
  %t347 = call i64 @kern_string_literal(ptr @.string.830, i64 4)
  %t348 = call i64 @kern_string_compare(i64 %t346, i64 %t347)
  %t349 = icmp eq i64 %t348, 0
  %t350 = zext i1 %t349 to i64
  store i64 %t350, ptr %slot339
  br label %logic.345
logic.345:
  %t351 = load i64, ptr %slot339
  %t352 = icmp ne i64 %t351, 0
  br i1 %t352, label %then.353, label %else.354
then.353:
  %t356 = load i64, ptr %slot1
  %t357 = load i64, ptr %slot3
  %t358 = load i64, ptr %slot114
  %t359 = call i64 @"k.Generator.arity"(i64 %t356, i64 %t357, i64 %t358, i64 0)
  %t360 = load i64, ptr %slot1
  %t361 = call i64 @kern_string_literal(ptr @.string.831, i64 13)
  %t362 = load i64, ptr %slot112
  %t363 = call i64 @"k.Generator.call"(i64 %t360, i64 %t361, i64 %t362)
  %t364 = call i64 @kern_string_literal(ptr @.string.832, i64 12)
  %t365 = call i64 @kern_allocate(i64 16)
  %t366 = inttoptr i64 %t365 to ptr
  %t367 = getelementptr i64, ptr %t366, i64 0
  store i64 %t363, ptr %t367
  %t368 = inttoptr i64 %t365 to ptr
  %t369 = getelementptr i64, ptr %t368, i64 1
  store i64 %t364, ptr %t369
  ret i64 %t365
else.354:
  br label %end.355
end.355:
  %t370 = load i64, ptr %slot1
  %t371 = load i64, ptr %slot149
  %t372 = call i64 @kern_string_literal(ptr @.string.833, i64 15)
  %t373 = call i64 @kern_string_concat(i64 %t371, i64 %t372)
  %t374 = load i64, ptr %slot3
  %t375 = call i64 @kern_string_concat(i64 %t373, i64 %t374)
  %t376 = call i64 @"k.Generator.fail"(i64 %t370, i64 %t375)
  %t377 = load i64, ptr %slot8
  ret i64 %t377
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
  %t16 = call i64 @kern_string_literal(ptr @.string.834, i64 7)
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = load i64, ptr %slot4
  %t19 = call i64 @kern_string_from_int(i64 %t18)
  %t20 = call i64 @kern_string_concat(i64 %t17, i64 %t19)
  %t21 = call i64 @kern_string_literal(ptr @.string.835, i64 10)
  %t22 = call i64 @kern_string_concat(i64 %t20, i64 %t21)
  %t23 = call i64 @"k.Generator.fail"(i64 %t14, i64 %t22)
  br label %end.13
else.12:
  br label %end.13
end.13:
  ret i64 0
}

define internal i64 @"k.generate"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot51 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot2
  %t4 = call i64 @kern_map_new()
  %t5 = call i64 @kern_map_new()
  %t6 = call i64 @kern_map_new()
  %t7 = call i64 @kern_list_new()
  %t8 = call i64 @kern_map_new()
  %t9 = call i64 @kern_list_new()
  %t10 = call i64 @kern_list_new()
  %t11 = call i64 @kern_list_new()
  %t12 = call i64 @kern_list_new()
  %t13 = call i64 @kern_list_new()
  %t14 = call i64 @kern_list_new()
  %t15 = call i64 @kern_string_literal(ptr @.string.836, i64 4)
  %t16 = call i64 @kern_allocate(i64 136)
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr i64, ptr %t17, i64 0
  store i64 %t3, ptr %t18
  %t19 = inttoptr i64 %t16 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 1
  store i64 %t4, ptr %t20
  %t21 = inttoptr i64 %t16 to ptr
  %t22 = getelementptr i64, ptr %t21, i64 2
  store i64 %t5, ptr %t22
  %t23 = inttoptr i64 %t16 to ptr
  %t24 = getelementptr i64, ptr %t23, i64 3
  store i64 %t6, ptr %t24
  %t25 = inttoptr i64 %t16 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 4
  store i64 %t7, ptr %t26
  %t27 = inttoptr i64 %t16 to ptr
  %t28 = getelementptr i64, ptr %t27, i64 5
  store i64 %t8, ptr %t28
  %t29 = inttoptr i64 %t16 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 6
  store i64 %t9, ptr %t30
  %t31 = inttoptr i64 %t16 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 7
  store i64 %t10, ptr %t32
  %t33 = inttoptr i64 %t16 to ptr
  %t34 = getelementptr i64, ptr %t33, i64 8
  store i64 %t11, ptr %t34
  %t35 = inttoptr i64 %t16 to ptr
  %t36 = getelementptr i64, ptr %t35, i64 9
  store i64 %t12, ptr %t36
  %t37 = inttoptr i64 %t16 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 10
  store i64 %t13, ptr %t38
  %t39 = inttoptr i64 %t16 to ptr
  %t40 = getelementptr i64, ptr %t39, i64 11
  store i64 %t14, ptr %t40
  %t41 = inttoptr i64 %t16 to ptr
  %t42 = getelementptr i64, ptr %t41, i64 12
  store i64 0, ptr %t42
  %t43 = inttoptr i64 %t16 to ptr
  %t44 = getelementptr i64, ptr %t43, i64 13
  store i64 0, ptr %t44
  %t45 = inttoptr i64 %t16 to ptr
  %t46 = getelementptr i64, ptr %t45, i64 14
  store i64 %t15, ptr %t46
  %t47 = inttoptr i64 %t16 to ptr
  %t48 = getelementptr i64, ptr %t47, i64 15
  store i64 0, ptr %t48
  %t49 = inttoptr i64 %t16 to ptr
  %t50 = getelementptr i64, ptr %t49, i64 16
  store i64 0, ptr %t50
  store i64 %t16, ptr %slot51
  %t52 = load i64, ptr %slot51
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @"k.Generator.generate"(i64 %t52, i64 %t53)
  ret i64 %t54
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
  %t7 = getelementptr i64, ptr %t6, i64 0
  store i64 %t3, ptr %t7
  %t8 = inttoptr i64 %t5 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 1
  store i64 %t4, ptr %t9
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
  %t7 = getelementptr i64, ptr %t6, i64 0
  store i64 %t3, ptr %t7
  %t8 = inttoptr i64 %t5 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 1
  store i64 %t4, ptr %t9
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
  %t5 = getelementptr i64, ptr %t4, i64 0
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 2
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_list_get(i64 %t6, i64 %t10)
  store i64 %t11, ptr %slot12
  %t13 = load i64, ptr %slot12
  %t14 = inttoptr i64 %t13 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 0
  %t16 = load i64, ptr %t15
  store i64 %t16, ptr %slot17
  %t18 = load i64, ptr %slot12
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 1
  %t21 = load i64, ptr %t20
  %t22 = call i64 @kern_string_literal(ptr @.string.837, i64 0)
  %t23 = call i64 @kern_string_compare(i64 %t21, i64 %t22)
  %t24 = icmp ne i64 %t23, 0
  %t25 = zext i1 %t24 to i64
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %then.27, label %else.28
then.27:
  %t30 = load i64, ptr %slot17
  %t31 = call i64 @kern_string_literal(ptr @.string.838, i64 2)
  %t32 = call i64 @kern_string_concat(i64 %t30, i64 %t31)
  %t33 = load i64, ptr %slot12
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 1
  %t36 = load i64, ptr %t35
  %t37 = call i64 @kern_string_concat(i64 %t32, i64 %t36)
  %t38 = call i64 @kern_string_literal(ptr @.string.839, i64 1)
  %t39 = call i64 @kern_string_concat(i64 %t37, i64 %t38)
  store i64 %t39, ptr %slot17
  br label %end.29
else.28:
  br label %end.29
end.29:
  %t40 = load i64, ptr %slot1
  %t41 = inttoptr i64 %t40 to ptr
  %t42 = getelementptr i64, ptr %t41, i64 1
  %t43 = load i64, ptr %t42
  %t44 = call i64 @kern_string_literal(ptr @.string.840, i64 1)
  %t45 = call i64 @kern_string_concat(i64 %t43, i64 %t44)
  %t46 = load i64, ptr %slot12
  %t47 = inttoptr i64 %t46 to ptr
  %t48 = getelementptr i64, ptr %t47, i64 4
  %t49 = load i64, ptr %t48
  %t50 = call i64 @kern_string_from_int(i64 %t49)
  %t51 = call i64 @kern_string_concat(i64 %t45, i64 %t50)
  %t52 = call i64 @kern_string_literal(ptr @.string.841, i64 1)
  %t53 = call i64 @kern_string_concat(i64 %t51, i64 %t52)
  %t54 = load i64, ptr %slot12
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 5
  %t57 = load i64, ptr %t56
  %t58 = call i64 @kern_string_from_int(i64 %t57)
  %t59 = call i64 @kern_string_concat(i64 %t53, i64 %t58)
  %t60 = call i64 @kern_string_literal(ptr @.string.842, i64 2)
  %t61 = call i64 @kern_string_concat(i64 %t59, i64 %t60)
  %t62 = load i64, ptr %slot2
  %t63 = call i64 @kern_string_concat(i64 %t61, i64 %t62)
  %t64 = call i64 @kern_string_literal(ptr @.string.843, i64 8)
  %t65 = call i64 @kern_string_concat(i64 %t63, i64 %t64)
  %t66 = load i64, ptr %slot17
  %t67 = call i64 @kern_string_concat(i64 %t65, i64 %t66)
  %t68 = call i64 @kern_string_literal(ptr @.string.844, i64 1)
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
  %t4 = getelementptr i64, ptr %t3, i64 0
  %t5 = load i64, ptr %t4
  %t6 = load i64, ptr %slot1
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 2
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
  %t5 = getelementptr i64, ptr %t4, i64 2
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot2
  %t8 = add i64 %t6, %t7
  store i64 %t8, ptr %slot9
  %t10 = load i64, ptr %slot9
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 0
  %t14 = load i64, ptr %t13
  %t15 = call i64 @kern_list_length(i64 %t14)
  %t16 = icmp sge i64 %t10, %t15
  %t17 = zext i1 %t16 to i64
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %then.19, label %else.20
then.19:
  %t22 = load i64, ptr %slot1
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr i64, ptr %t23, i64 0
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
  %t30 = getelementptr i64, ptr %t29, i64 0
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
  %t4 = getelementptr i64, ptr %t3, i64 0
  %t5 = load i64, ptr %t4
  %t6 = load i64, ptr %slot1
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 2
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_list_get(i64 %t5, i64 %t9)
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 4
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
  %t4 = getelementptr i64, ptr %t3, i64 0
  %t5 = load i64, ptr %t4
  %t6 = load i64, ptr %slot1
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 2
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_list_get(i64 %t5, i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr i64, ptr %t13, i64 2
  %t15 = load i64, ptr %t14
  %t16 = load i64, ptr %slot1
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr i64, ptr %t17, i64 0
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
  %t30 = getelementptr i64, ptr %t29, i64 2
  %t31 = load i64, ptr %t30
  %t32 = add i64 %t31, 1
  %t33 = inttoptr i64 %t28 to ptr
  %t34 = getelementptr i64, ptr %t33, i64 2
  store i64 %t32, ptr %t34
  br label %end.27
else.26:
  br label %end.27
end.27:
  %t35 = load i64, ptr %slot11
  ret i64 %t35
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
  %t6 = getelementptr i64, ptr %t5, i64 0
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
  %t9 = getelementptr i64, ptr %t8, i64 0
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_string_literal(ptr @.string.845, i64 8)
  %t12 = call i64 @kern_string_compare(i64 %t10, i64 %t11)
  %t13 = icmp eq i64 %t12, 0
  %t14 = zext i1 %t13 to i64
  store i64 %t14, ptr %slot6
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %right.16, label %logic.17
right.16:
  %t18 = load i64, ptr %slot5
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 1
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
  %t9 = getelementptr i64, ptr %t8, i64 0
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_string_literal(ptr @.string.846, i64 7)
  %t12 = call i64 @kern_string_compare(i64 %t10, i64 %t11)
  %t13 = icmp eq i64 %t12, 0
  %t14 = zext i1 %t13 to i64
  store i64 %t14, ptr %slot6
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %right.16, label %logic.17
right.16:
  %t18 = load i64, ptr %slot5
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 1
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
  %t12 = call i64 @kern_string_literal(ptr @.string.847, i64 10)
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.848, i64 1)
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
  %t12 = call i64 @kern_string_literal(ptr @.string.849, i64 10)
  %t13 = load i64, ptr %slot2
  %t14 = call i64 @kern_string_concat(i64 %t12, i64 %t13)
  %t15 = call i64 @kern_string_literal(ptr @.string.850, i64 1)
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
  %t3 = call i64 @kern_string_literal(ptr @.string.851, i64 10)
  %t4 = call i64 @"k.Parser.is_kind"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.advance"(i64 %t9)
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 1
  %t13 = load i64, ptr %t12
  ret i64 %t13
else.7:
  br label %end.8
end.8:
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @kern_string_literal(ptr @.string.852, i64 15)
  %t16 = call i64 @"k.Parser.fail"(i64 %t14, i64 %t15)
  %t17 = call i64 @kern_string_literal(ptr @.string.853, i64 0)
  ret i64 %t17
}

define internal i64 @"k.Parser.expect_newline"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.854, i64 7)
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
  %t13 = call i64 @kern_string_literal(ptr @.string.855, i64 6)
  %t14 = call i64 @"k.Parser.is_kind"(i64 %t12, i64 %t13)
  store i64 %t14, ptr %slot11
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %logic.17, label %right.16
right.16:
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @kern_string_literal(ptr @.string.856, i64 3)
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
  %t27 = call i64 @kern_string_literal(ptr @.string.857, i64 28)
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
  %t4 = call i64 @kern_string_literal(ptr @.string.858, i64 6)
  %t5 = call i64 @"k.Parser.is_kind"(i64 %t3, i64 %t4)
  %t6 = xor i64 %t5, 1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %then.8, label %else.9
then.8:
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.859, i64 9)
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
  %t6 = call i64 @kern_string_literal(ptr @.string.860, i64 7)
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
  %t4 = call i64 @kern_string_literal(ptr @.string.861, i64 6)
  %t5 = call i64 @"k.Parser.is_kind"(i64 %t3, i64 %t4)
  store i64 %t5, ptr %slot2
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %logic.8, label %right.7
right.7:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.862, i64 3)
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
  %t10 = call i64 @kern_string_literal(ptr @.string.863, i64 3)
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
  %t10 = call i64 @kern_string_literal(ptr @.string.864, i64 1)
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
  %slot46 = alloca i64
  %slot82 = alloca i64
  %slot116 = alloca i64
  %slot120 = alloca i64
  %slot140 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.865, i64 4)
  %t7 = call i64 @"k.Parser.accept_keyword"(i64 %t5, i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.parse_dotted"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.866, i64 6)
  %t17 = call i64 @"k.Parser.expect_keyword"(i64 %t15, i64 %t16)
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @"k.Parser.expect_ident"(i64 %t18)
  br label %while.20
while.20:
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @kern_string_literal(ptr @.string.867, i64 1)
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
  %t34 = getelementptr i64, ptr %t33, i64 0
  store i64 0, ptr %t34
  %t35 = inttoptr i64 %t32 to ptr
  %t36 = getelementptr i64, ptr %t35, i64 1
  store i64 %t31, ptr %t36
  ret i64 %t32
else.10:
  br label %end.11
end.11:
  %t37 = load i64, ptr %slot1
  %t38 = call i64 @kern_string_literal(ptr @.string.868, i64 6)
  %t39 = call i64 @"k.Parser.accept_keyword"(i64 %t37, i64 %t38)
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %then.41, label %else.42
then.41:
  %t44 = load i64, ptr %slot1
  %t45 = call i64 @"k.Parser.parse_dotted"(i64 %t44)
  store i64 %t45, ptr %slot46
  %t47 = load i64, ptr %slot1
  %t48 = call i64 @"k.Parser.expect_newline"(i64 %t47)
  %t49 = load i64, ptr %slot46
  %t50 = call i64 @kern_allocate(i64 16)
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr i64, ptr %t51, i64 0
  store i64 0, ptr %t52
  %t53 = inttoptr i64 %t50 to ptr
  %t54 = getelementptr i64, ptr %t53, i64 1
  store i64 %t49, ptr %t54
  ret i64 %t50
else.42:
  br label %end.43
end.43:
  %t55 = load i64, ptr %slot1
  %t56 = call i64 @kern_string_literal(ptr @.string.869, i64 6)
  %t57 = call i64 @"k.Parser.is_keyword"(i64 %t55, i64 %t56)
  %t58 = icmp ne i64 %t57, 0
  br i1 %t58, label %then.59, label %else.60
then.59:
  %t62 = load i64, ptr %slot1
  %t63 = call i64 @"k.Parser.parse_struct"(i64 %t62)
  ret i64 %t63
else.60:
  br label %end.61
end.61:
  %t64 = load i64, ptr %slot1
  %t65 = call i64 @kern_string_literal(ptr @.string.870, i64 4)
  %t66 = call i64 @"k.Parser.is_keyword"(i64 %t64, i64 %t65)
  %t67 = icmp ne i64 %t66, 0
  br i1 %t67, label %then.68, label %else.69
then.68:
  %t71 = load i64, ptr %slot1
  %t72 = call i64 @"k.Parser.parse_enum"(i64 %t71)
  ret i64 %t72
else.69:
  br label %end.70
end.70:
  %t73 = load i64, ptr %slot1
  %t74 = call i64 @kern_string_literal(ptr @.string.871, i64 8)
  %t75 = call i64 @"k.Parser.accept_keyword"(i64 %t73, i64 %t74)
  %t76 = icmp ne i64 %t75, 0
  br i1 %t76, label %then.77, label %else.78
then.77:
  %t80 = load i64, ptr %slot1
  %t81 = call i64 @"k.Parser.parse_function_header"(i64 %t80)
  store i64 %t81, ptr %slot82
  %t83 = load i64, ptr %slot1
  %t84 = call i64 @"k.Parser.expect_newline"(i64 %t83)
  %t85 = load i64, ptr %slot82
  %t86 = call i64 @kern_allocate(i64 16)
  %t87 = inttoptr i64 %t86 to ptr
  %t88 = getelementptr i64, ptr %t87, i64 0
  store i64 4, ptr %t88
  %t89 = inttoptr i64 %t86 to ptr
  %t90 = getelementptr i64, ptr %t89, i64 1
  store i64 %t85, ptr %t90
  ret i64 %t86
else.78:
  br label %end.79
end.79:
  %t91 = load i64, ptr %slot1
  %t92 = call i64 @kern_string_literal(ptr @.string.872, i64 8)
  %t93 = call i64 @"k.Parser.is_keyword"(i64 %t91, i64 %t92)
  %t94 = icmp ne i64 %t93, 0
  br i1 %t94, label %then.95, label %else.96
then.95:
  %t98 = load i64, ptr %slot1
  %t99 = call i64 @"k.Parser.parse_function"(i64 %t98)
  %t100 = call i64 @kern_allocate(i64 16)
  %t101 = inttoptr i64 %t100 to ptr
  %t102 = getelementptr i64, ptr %t101, i64 0
  store i64 3, ptr %t102
  %t103 = inttoptr i64 %t100 to ptr
  %t104 = getelementptr i64, ptr %t103, i64 1
  store i64 %t99, ptr %t104
  ret i64 %t100
else.96:
  br label %end.97
end.97:
  %t105 = load i64, ptr %slot1
  %t106 = call i64 @kern_string_literal(ptr @.string.873, i64 7)
  %t107 = call i64 @"k.Parser.is_keyword"(i64 %t105, i64 %t106)
  %t108 = icmp ne i64 %t107, 0
  br i1 %t108, label %then.109, label %else.110
then.109:
  %t112 = load i64, ptr %slot1
  %t113 = call i64 @"k.Parser.parse_theorem"(i64 %t112)
  ret i64 %t113
else.110:
  br label %end.111
end.111:
  %t114 = load i64, ptr %slot1
  %t115 = call i64 @"k.Parser.expect_ident"(i64 %t114)
  store i64 %t115, ptr %slot116
  %t117 = call i64 @kern_allocate(i64 8)
  %t118 = inttoptr i64 %t117 to ptr
  %t119 = getelementptr i64, ptr %t118, i64 0
  store i64 0, ptr %t119
  store i64 %t117, ptr %slot120
  %t121 = load i64, ptr %slot1
  %t122 = call i64 @kern_string_literal(ptr @.string.874, i64 1)
  %t123 = call i64 @"k.Parser.accept_op"(i64 %t121, i64 %t122)
  %t124 = icmp ne i64 %t123, 0
  br i1 %t124, label %then.125, label %else.126
then.125:
  %t128 = load i64, ptr %slot1
  %t129 = call i64 @"k.Parser.parse_type"(i64 %t128)
  %t130 = call i64 @kern_allocate(i64 16)
  %t131 = inttoptr i64 %t130 to ptr
  %t132 = getelementptr i64, ptr %t131, i64 0
  store i64 1, ptr %t132
  %t133 = inttoptr i64 %t130 to ptr
  %t134 = getelementptr i64, ptr %t133, i64 1
  store i64 %t129, ptr %t134
  store i64 %t130, ptr %slot120
  br label %end.127
else.126:
  br label %end.127
end.127:
  %t135 = load i64, ptr %slot1
  %t136 = call i64 @kern_string_literal(ptr @.string.875, i64 1)
  %t137 = call i64 @"k.Parser.expect_op"(i64 %t135, i64 %t136)
  %t138 = load i64, ptr %slot1
  %t139 = call i64 @"k.Parser.parse_expr"(i64 %t138)
  store i64 %t139, ptr %slot140
  %t141 = load i64, ptr %slot1
  %t142 = call i64 @"k.Parser.expect_newline"(i64 %t141)
  %t143 = load i64, ptr %slot116
  %t144 = load i64, ptr %slot120
  %t145 = load i64, ptr %slot140
  %t146 = load i64, ptr %slot4
  %t147 = call i64 @kern_allocate(i64 40)
  %t148 = inttoptr i64 %t147 to ptr
  %t149 = getelementptr i64, ptr %t148, i64 0
  store i64 5, ptr %t149
  %t150 = inttoptr i64 %t147 to ptr
  %t151 = getelementptr i64, ptr %t150, i64 1
  store i64 %t143, ptr %t151
  %t152 = inttoptr i64 %t147 to ptr
  %t153 = getelementptr i64, ptr %t152, i64 2
  store i64 %t144, ptr %t153
  %t154 = inttoptr i64 %t147 to ptr
  %t155 = getelementptr i64, ptr %t154, i64 3
  store i64 %t145, ptr %t155
  %t156 = inttoptr i64 %t147 to ptr
  %t157 = getelementptr i64, ptr %t156, i64 4
  store i64 %t146, ptr %t157
  ret i64 %t147
}

define internal i64 @"k.Parser.parse_theorem"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot20 = alloca i64
  %slot22 = alloca i64
  %slot26 = alloca i64
  %slot27 = alloca i64
  %slot93 = alloca i64
  %slot96 = alloca i64
  %slot102 = alloca i64
  %slot110 = alloca i64
  %slot131 = alloca i64
  %slot212 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.876, i64 7)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.877, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.expect_newline"(i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.878, i64 21)
  %t18 = call i64 @"k.Parser.expect_indent"(i64 %t16, i64 %t17)
  %t19 = call i64 @kern_list_new()
  store i64 %t19, ptr %slot20
  %t21 = call i64 @kern_list_new()
  store i64 %t21, ptr %slot22
  %t23 = call i64 @kern_allocate(i64 8)
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 0
  store i64 0, ptr %t25
  store i64 %t23, ptr %slot26
  store i64 0, ptr %slot27
  %t28 = load i64, ptr %slot1
  %t29 = call i64 @kern_string_literal(ptr @.string.879, i64 3)
  %t30 = call i64 @"k.Parser.accept_keyword"(i64 %t28, i64 %t29)
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %then.32, label %else.33
then.32:
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @"k.Parser.expect_ident"(i64 %t35)
  %t37 = call i64 @kern_string_literal(ptr @.string.880, i64 3)
  %t38 = call i64 @kern_string_compare(i64 %t36, i64 %t37)
  %t39 = icmp ne i64 %t38, 0
  %t40 = zext i1 %t39 to i64
  %t41 = icmp ne i64 %t40, 0
  br i1 %t41, label %then.42, label %else.43
then.42:
  %t45 = load i64, ptr %slot1
  %t46 = call i64 @kern_string_literal(ptr @.string.881, i64 18)
  %t47 = call i64 @"k.Parser.fail"(i64 %t45, i64 %t46)
  br label %end.44
else.43:
  br label %end.44
end.44:
  br label %while.48
while.48:
  %t51 = icmp ne i64 1, 0
  br i1 %t51, label %body.49, label %done.50
body.49:
  %t52 = load i64, ptr %slot20
  %t53 = load i64, ptr %slot1
  %t54 = call i64 @"k.Parser.expect_ident"(i64 %t53)
  call void @kern_list_append(i64 %t52, i64 %t54)
  %t55 = load i64, ptr %slot1
  %t56 = call i64 @kern_string_literal(ptr @.string.882, i64 1)
  %t57 = call i64 @"k.Parser.expect_op"(i64 %t55, i64 %t56)
  %t58 = load i64, ptr %slot22
  %t59 = load i64, ptr %slot1
  %t60 = call i64 @"k.Parser.parse_type"(i64 %t59)
  call void @kern_list_append(i64 %t58, i64 %t60)
  %t61 = load i64, ptr %slot1
  %t62 = call i64 @kern_string_literal(ptr @.string.883, i64 1)
  %t63 = call i64 @"k.Parser.accept_op"(i64 %t61, i64 %t62)
  %t64 = xor i64 %t63, 1
  %t65 = icmp ne i64 %t64, 0
  br i1 %t65, label %then.66, label %else.67
then.66:
  br label %done.50
else.67:
  br label %end.68
end.68:
  br label %while.48
done.50:
  %t69 = load i64, ptr %slot1
  %t70 = call i64 @kern_string_literal(ptr @.string.884, i64 4)
  %t71 = call i64 @"k.Parser.accept_keyword"(i64 %t69, i64 %t70)
  %t72 = icmp ne i64 %t71, 0
  br i1 %t72, label %then.73, label %else.74
then.73:
  %t76 = load i64, ptr %slot1
  %t77 = call i64 @"k.Parser.parse_expr"(i64 %t76)
  %t78 = call i64 @kern_allocate(i64 16)
  %t79 = inttoptr i64 %t78 to ptr
  %t80 = getelementptr i64, ptr %t79, i64 0
  store i64 1, ptr %t80
  %t81 = inttoptr i64 %t78 to ptr
  %t82 = getelementptr i64, ptr %t81, i64 1
  store i64 %t77, ptr %t82
  store i64 %t78, ptr %slot26
  br label %end.75
else.74:
  br label %end.75
end.75:
  %t83 = load i64, ptr %slot1
  %t84 = call i64 @kern_string_literal(ptr @.string.885, i64 1)
  %t85 = call i64 @"k.Parser.expect_op"(i64 %t83, i64 %t84)
  %t86 = load i64, ptr %slot1
  %t87 = call i64 @"k.Parser.expect_newline"(i64 %t86)
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @kern_string_literal(ptr @.string.886, i64 17)
  %t90 = call i64 @"k.Parser.expect_indent"(i64 %t88, i64 %t89)
  store i64 1, ptr %slot27
  br label %end.34
else.33:
  br label %end.34
end.34:
  %t91 = load i64, ptr %slot1
  %t92 = call i64 @"k.Parser.parse_claim"(i64 %t91)
  store i64 %t92, ptr %slot93
  %t94 = load i64, ptr %slot1
  %t95 = call i64 @"k.Parser.expect_newline"(i64 %t94)
  store i64 1, ptr %slot96
  %t97 = load i64, ptr %slot27
  %t98 = icmp ne i64 %t97, 0
  br i1 %t98, label %then.99, label %else.100
then.99:
  store i64 2, ptr %slot96
  br label %end.101
else.100:
  br label %end.101
end.101:
  %t103 = load i64, ptr %slot96
  store i64 0, ptr %slot102
  br label %for.104
for.104:
  %t108 = load i64, ptr %slot102
  %t109 = icmp slt i64 %t108, %t103
  br i1 %t109, label %body.105, label %done.107
body.105:
  store i64 %t108, ptr %slot110
  %t111 = load i64, ptr %slot1
  %t112 = call i64 @kern_string_literal(ptr @.string.887, i64 6)
  %t113 = call i64 @"k.Parser.is_kind"(i64 %t111, i64 %t112)
  %t114 = xor i64 %t113, 1
  %t115 = icmp ne i64 %t114, 0
  br i1 %t115, label %then.116, label %else.117
then.116:
  %t119 = load i64, ptr %slot1
  %t120 = call i64 @kern_string_literal(ptr @.string.888, i64 41)
  %t121 = call i64 @"k.Parser.fail"(i64 %t119, i64 %t120)
  br label %end.118
else.117:
  br label %end.118
end.118:
  %t122 = load i64, ptr %slot1
  %t123 = call i64 @"k.Parser.advance"(i64 %t122)
  br label %step.106
step.106:
  %t124 = load i64, ptr %slot102
  %t125 = add i64 %t124, 1
  store i64 %t125, ptr %slot102
  br label %for.104
done.107:
  %t126 = load i64, ptr %slot1
  %t127 = call i64 @"k.Parser.skip_newlines"(i64 %t126)
  %t128 = load i64, ptr %slot1
  %t129 = call i64 @kern_string_literal(ptr @.string.889, i64 5)
  %t130 = call i64 @"k.Parser.expect_keyword"(i64 %t128, i64 %t129)
  store i64 1, ptr %slot131
  %t132 = load i64, ptr %slot1
  %t133 = call i64 @kern_string_literal(ptr @.string.890, i64 1)
  %t134 = call i64 @"k.Parser.accept_op"(i64 %t132, i64 %t133)
  %t135 = icmp ne i64 %t134, 0
  br i1 %t135, label %then.136, label %else.137
then.136:
  store i64 0, ptr %slot131
  %t139 = load i64, ptr %slot1
  %t140 = call i64 @"k.Parser.expect_newline"(i64 %t139)
  %t141 = load i64, ptr %slot1
  %t142 = call i64 @kern_string_literal(ptr @.string.891, i64 20)
  %t143 = call i64 @"k.Parser.expect_indent"(i64 %t141, i64 %t142)
  br label %while.144
while.144:
  %t147 = icmp ne i64 1, 0
  br i1 %t147, label %body.145, label %done.146
body.145:
  %t148 = load i64, ptr %slot1
  %t149 = call i64 @"k.Parser.skip_newlines"(i64 %t148)
  %t150 = load i64, ptr %slot1
  %t151 = call i64 @"k.Parser.at_block_end"(i64 %t150)
  %t152 = icmp ne i64 %t151, 0
  br i1 %t152, label %then.153, label %else.154
then.153:
  %t156 = load i64, ptr %slot1
  %t157 = call i64 @"k.Parser.advance"(i64 %t156)
  br label %done.146
else.154:
  br label %end.155
end.155:
  %t158 = load i64, ptr %slot1
  %t159 = call i64 @"k.Parser.parse_claim"(i64 %t158)
  %t160 = load i64, ptr %slot1
  %t161 = call i64 @"k.Parser.expect_newline"(i64 %t160)
  br label %while.144
done.146:
  br label %end.138
else.137:
  %t162 = load i64, ptr %slot1
  %t163 = call i64 @"k.Parser.expect_ident"(i64 %t162)
  %t164 = call i64 @kern_string_literal(ptr @.string.892, i64 2)
  %t165 = call i64 @kern_string_compare(i64 %t163, i64 %t164)
  %t166 = icmp ne i64 %t165, 0
  %t167 = zext i1 %t166 to i64
  %t168 = icmp ne i64 %t167, 0
  br i1 %t168, label %then.169, label %else.170
then.169:
  %t172 = load i64, ptr %slot1
  %t173 = call i64 @kern_string_literal(ptr @.string.893, i64 42)
  %t174 = call i64 @"k.Parser.fail"(i64 %t172, i64 %t173)
  br label %end.171
else.170:
  br label %end.171
end.171:
  %t175 = load i64, ptr %slot1
  %t176 = call i64 @"k.Parser.expect_ident"(i64 %t175)
  %t177 = call i64 @kern_string_literal(ptr @.string.894, i64 10)
  %t178 = call i64 @kern_string_compare(i64 %t176, i64 %t177)
  %t179 = icmp ne i64 %t178, 0
  %t180 = zext i1 %t179 to i64
  %t181 = icmp ne i64 %t180, 0
  br i1 %t181, label %then.182, label %else.183
then.182:
  %t185 = load i64, ptr %slot1
  %t186 = call i64 @kern_string_literal(ptr @.string.895, i64 42)
  %t187 = call i64 @"k.Parser.fail"(i64 %t185, i64 %t186)
  br label %end.184
else.183:
  br label %end.184
end.184:
  %t188 = load i64, ptr %slot1
  %t189 = call i64 @"k.Parser.expect_newline"(i64 %t188)
  br label %end.138
end.138:
  %t190 = load i64, ptr %slot10
  %t191 = load i64, ptr %slot20
  %t192 = load i64, ptr %slot22
  %t193 = load i64, ptr %slot26
  %t194 = load i64, ptr %slot93
  %t195 = load i64, ptr %slot131
  %t196 = load i64, ptr %slot4
  %t197 = call i64 @kern_allocate(i64 56)
  %t198 = inttoptr i64 %t197 to ptr
  %t199 = getelementptr i64, ptr %t198, i64 0
  store i64 %t190, ptr %t199
  %t200 = inttoptr i64 %t197 to ptr
  %t201 = getelementptr i64, ptr %t200, i64 1
  store i64 %t191, ptr %t201
  %t202 = inttoptr i64 %t197 to ptr
  %t203 = getelementptr i64, ptr %t202, i64 2
  store i64 %t192, ptr %t203
  %t204 = inttoptr i64 %t197 to ptr
  %t205 = getelementptr i64, ptr %t204, i64 3
  store i64 %t193, ptr %t205
  %t206 = inttoptr i64 %t197 to ptr
  %t207 = getelementptr i64, ptr %t206, i64 4
  store i64 %t194, ptr %t207
  %t208 = inttoptr i64 %t197 to ptr
  %t209 = getelementptr i64, ptr %t208, i64 5
  store i64 %t195, ptr %t209
  %t210 = inttoptr i64 %t197 to ptr
  %t211 = getelementptr i64, ptr %t210, i64 6
  store i64 %t196, ptr %t211
  store i64 %t197, ptr %slot212
  %t213 = load i64, ptr %slot212
  %t214 = call i64 @kern_allocate(i64 16)
  %t215 = inttoptr i64 %t214 to ptr
  %t216 = getelementptr i64, ptr %t215, i64 0
  store i64 6, ptr %t216
  %t217 = inttoptr i64 %t214 to ptr
  %t218 = getelementptr i64, ptr %t217, i64 1
  store i64 %t213, ptr %t218
  ret i64 %t214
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
  %t6 = call i64 @kern_string_literal(ptr @.string.896, i64 1)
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
  %t20 = call i64 @kern_string_literal(ptr @.string.897, i64 1)
  %t21 = load i64, ptr %slot4
  %t22 = load i64, ptr %slot19
  %t23 = call i64 @kern_allocate(i64 32)
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 0
  store i64 8, ptr %t25
  %t26 = inttoptr i64 %t23 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 1
  store i64 %t20, ptr %t27
  %t28 = inttoptr i64 %t23 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 2
  store i64 %t21, ptr %t29
  %t30 = inttoptr i64 %t23 to ptr
  %t31 = getelementptr i64, ptr %t30, i64 3
  store i64 %t22, ptr %t31
  %t32 = load i64, ptr %slot14
  %t33 = call i64 @"k.expression"(i64 %t23, i64 %t32)
  ret i64 %t33
else.10:
  br label %end.11
end.11:
  %t34 = load i64, ptr %slot4
  ret i64 %t34
}

define internal i64 @"k.Parser.parse_type"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot6 = alloca i64
  %slot8 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.parse_dotted"(i64 %t2)
  %t4 = call i64 @kern_string_literal(ptr @.string.898, i64 1)
  %t5 = call i64 @kern_string_join(i64 %t3, i64 %t4)
  store i64 %t5, ptr %slot6
  %t7 = call i64 @kern_list_new()
  store i64 %t7, ptr %slot8
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @kern_string_literal(ptr @.string.899, i64 1)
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
  %t24 = call i64 @kern_string_literal(ptr @.string.900, i64 1)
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
  %t32 = call i64 @kern_string_literal(ptr @.string.901, i64 1)
  %t33 = call i64 @"k.Parser.expect_op"(i64 %t31, i64 %t32)
  br label %end.15
else.14:
  br label %end.15
end.15:
  %t34 = load i64, ptr %slot6
  %t35 = load i64, ptr %slot8
  %t36 = call i64 @kern_allocate(i64 16)
  %t37 = inttoptr i64 %t36 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 0
  store i64 %t34, ptr %t38
  %t39 = inttoptr i64 %t36 to ptr
  %t40 = getelementptr i64, ptr %t39, i64 1
  store i64 %t35, ptr %t40
  ret i64 %t36
}

define internal i64 @"k.Parser.parse_field"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot7 = alloca i64
  %slot13 = alloca i64
  %slot17 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.902, i64 7)
  %t4 = call i64 @"k.Parser.accept_keyword"(i64 %t2, i64 %t3)
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @"k.Parser.expect_ident"(i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @kern_string_literal(ptr @.string.903, i64 1)
  %t10 = call i64 @"k.Parser.expect_op"(i64 %t8, i64 %t9)
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @"k.Parser.parse_type"(i64 %t11)
  store i64 %t12, ptr %slot13
  %t14 = call i64 @kern_allocate(i64 8)
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 0
  store i64 0, ptr %t16
  store i64 %t14, ptr %slot17
  %t18 = load i64, ptr %slot1
  %t19 = call i64 @kern_string_literal(ptr @.string.904, i64 1)
  %t20 = call i64 @"k.Parser.accept_op"(i64 %t18, i64 %t19)
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %then.22, label %else.23
then.22:
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @"k.Parser.parse_expr"(i64 %t25)
  %t27 = call i64 @kern_allocate(i64 16)
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 0
  store i64 1, ptr %t29
  %t30 = inttoptr i64 %t27 to ptr
  %t31 = getelementptr i64, ptr %t30, i64 1
  store i64 %t26, ptr %t31
  store i64 %t27, ptr %slot17
  br label %end.24
else.23:
  br label %end.24
end.24:
  %t32 = load i64, ptr %slot7
  %t33 = load i64, ptr %slot13
  %t34 = load i64, ptr %slot17
  %t35 = call i64 @kern_allocate(i64 24)
  %t36 = inttoptr i64 %t35 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 0
  store i64 %t32, ptr %t37
  %t38 = inttoptr i64 %t35 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 1
  store i64 %t33, ptr %t39
  %t40 = inttoptr i64 %t35 to ptr
  %t41 = getelementptr i64, ptr %t40, i64 2
  store i64 %t34, ptr %t41
  ret i64 %t35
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
  %t6 = call i64 @kern_string_literal(ptr @.string.905, i64 6)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.906, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.expect_newline"(i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.907, i64 23)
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
  %t38 = call i64 @kern_string_literal(ptr @.string.908, i64 8)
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
  %t48 = call i64 @kern_string_literal(ptr @.string.909, i64 4)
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
  %t67 = getelementptr i64, ptr %t66, i64 0
  store i64 1, ptr %t67
  %t68 = inttoptr i64 %t65 to ptr
  %t69 = getelementptr i64, ptr %t68, i64 1
  store i64 %t61, ptr %t69
  %t70 = inttoptr i64 %t65 to ptr
  %t71 = getelementptr i64, ptr %t70, i64 2
  store i64 %t62, ptr %t71
  %t72 = inttoptr i64 %t65 to ptr
  %t73 = getelementptr i64, ptr %t72, i64 3
  store i64 %t63, ptr %t73
  %t74 = inttoptr i64 %t65 to ptr
  %t75 = getelementptr i64, ptr %t74, i64 4
  store i64 %t64, ptr %t75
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
  %t6 = call i64 @kern_string_literal(ptr @.string.910, i64 4)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.911, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = load i64, ptr %slot1
  %t15 = call i64 @"k.Parser.expect_newline"(i64 %t14)
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.912, i64 21)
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
  %t36 = call i64 @kern_string_literal(ptr @.string.913, i64 4)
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
  %t48 = call i64 @kern_string_literal(ptr @.string.914, i64 1)
  %t49 = call i64 @"k.Parser.accept_op"(i64 %t47, i64 %t48)
  %t50 = icmp ne i64 %t49, 0
  br i1 %t50, label %then.51, label %else.52
then.51:
  %t54 = load i64, ptr %slot1
  %t55 = call i64 @kern_string_literal(ptr @.string.915, i64 1)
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
  %t70 = call i64 @kern_string_literal(ptr @.string.916, i64 1)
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
  %t78 = call i64 @kern_string_literal(ptr @.string.917, i64 1)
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
  %t85 = getelementptr i64, ptr %t84, i64 0
  store i64 %t81, ptr %t85
  %t86 = inttoptr i64 %t83 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 1
  store i64 %t82, ptr %t87
  call void @kern_list_append(i64 %t80, i64 %t83)
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @kern_string_literal(ptr @.string.918, i64 1)
  %t90 = call i64 @"k.Parser.accept_op"(i64 %t88, i64 %t89)
  %t91 = xor i64 %t90, 1
  %t92 = icmp ne i64 %t91, 0
  br i1 %t92, label %then.93, label %else.94
then.93:
  br label %done.40
else.94:
  br label %end.95
end.95:
  br label %while.38
done.40:
  %t96 = load i64, ptr %slot1
  %t97 = call i64 @"k.Parser.expect_newline"(i64 %t96)
  br label %while.21
done.23:
  %t98 = load i64, ptr %slot10
  %t99 = load i64, ptr %slot20
  %t100 = load i64, ptr %slot4
  %t101 = call i64 @kern_allocate(i64 32)
  %t102 = inttoptr i64 %t101 to ptr
  %t103 = getelementptr i64, ptr %t102, i64 0
  store i64 2, ptr %t103
  %t104 = inttoptr i64 %t101 to ptr
  %t105 = getelementptr i64, ptr %t104, i64 1
  store i64 %t98, ptr %t105
  %t106 = inttoptr i64 %t101 to ptr
  %t107 = getelementptr i64, ptr %t106, i64 2
  store i64 %t99, ptr %t107
  %t108 = inttoptr i64 %t101 to ptr
  %t109 = getelementptr i64, ptr %t108, i64 3
  store i64 %t100, ptr %t109
  ret i64 %t101
}

define internal i64 @"k.Parser.parse_function_header"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot10 = alloca i64
  %slot15 = alloca i64
  %slot31 = alloca i64
  %slot37 = alloca i64
  %slot41 = alloca i64
  %slot59 = alloca i64
  %slot102 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.919, i64 8)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.expect_ident"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.920, i64 1)
  %t13 = call i64 @"k.Parser.expect_op"(i64 %t11, i64 %t12)
  %t14 = call i64 @kern_list_new()
  store i64 %t14, ptr %slot15
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.921, i64 1)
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
  %t29 = call i64 @kern_string_literal(ptr @.string.922, i64 7)
  %t30 = call i64 @"k.Parser.accept_keyword"(i64 %t28, i64 %t29)
  store i64 %t30, ptr %slot31
  %t32 = load i64, ptr %slot1
  %t33 = call i64 @kern_string_literal(ptr @.string.923, i64 5)
  %t34 = call i64 @"k.Parser.accept_keyword"(i64 %t32, i64 %t33)
  %t35 = load i64, ptr %slot1
  %t36 = call i64 @"k.Parser.expect_ident"(i64 %t35)
  store i64 %t36, ptr %slot37
  %t38 = call i64 @kern_allocate(i64 8)
  %t39 = inttoptr i64 %t38 to ptr
  %t40 = getelementptr i64, ptr %t39, i64 0
  store i64 0, ptr %t40
  store i64 %t38, ptr %slot41
  %t42 = load i64, ptr %slot1
  %t43 = call i64 @kern_string_literal(ptr @.string.924, i64 1)
  %t44 = call i64 @"k.Parser.accept_op"(i64 %t42, i64 %t43)
  %t45 = icmp ne i64 %t44, 0
  br i1 %t45, label %then.46, label %else.47
then.46:
  %t49 = load i64, ptr %slot1
  %t50 = call i64 @"k.Parser.parse_type"(i64 %t49)
  %t51 = call i64 @kern_allocate(i64 16)
  %t52 = inttoptr i64 %t51 to ptr
  %t53 = getelementptr i64, ptr %t52, i64 0
  store i64 1, ptr %t53
  %t54 = inttoptr i64 %t51 to ptr
  %t55 = getelementptr i64, ptr %t54, i64 1
  store i64 %t50, ptr %t55
  store i64 %t51, ptr %slot41
  br label %end.48
else.47:
  br label %end.48
end.48:
  %t56 = call i64 @kern_allocate(i64 8)
  %t57 = inttoptr i64 %t56 to ptr
  %t58 = getelementptr i64, ptr %t57, i64 0
  store i64 0, ptr %t58
  store i64 %t56, ptr %slot59
  %t60 = load i64, ptr %slot1
  %t61 = call i64 @kern_string_literal(ptr @.string.925, i64 1)
  %t62 = call i64 @"k.Parser.accept_op"(i64 %t60, i64 %t61)
  %t63 = icmp ne i64 %t62, 0
  br i1 %t63, label %then.64, label %else.65
then.64:
  %t67 = load i64, ptr %slot1
  %t68 = call i64 @"k.Parser.parse_expr"(i64 %t67)
  %t69 = call i64 @kern_allocate(i64 16)
  %t70 = inttoptr i64 %t69 to ptr
  %t71 = getelementptr i64, ptr %t70, i64 0
  store i64 1, ptr %t71
  %t72 = inttoptr i64 %t69 to ptr
  %t73 = getelementptr i64, ptr %t72, i64 1
  store i64 %t68, ptr %t73
  store i64 %t69, ptr %slot59
  br label %end.66
else.65:
  br label %end.66
end.66:
  %t74 = load i64, ptr %slot15
  %t75 = load i64, ptr %slot37
  %t76 = load i64, ptr %slot41
  %t77 = load i64, ptr %slot31
  %t78 = load i64, ptr %slot59
  %t79 = call i64 @kern_allocate(i64 32)
  %t80 = inttoptr i64 %t79 to ptr
  %t81 = getelementptr i64, ptr %t80, i64 0
  store i64 %t75, ptr %t81
  %t82 = inttoptr i64 %t79 to ptr
  %t83 = getelementptr i64, ptr %t82, i64 1
  store i64 %t76, ptr %t83
  %t84 = inttoptr i64 %t79 to ptr
  %t85 = getelementptr i64, ptr %t84, i64 2
  store i64 %t77, ptr %t85
  %t86 = inttoptr i64 %t79 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 3
  store i64 %t78, ptr %t87
  call void @kern_list_append(i64 %t74, i64 %t79)
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @kern_string_literal(ptr @.string.926, i64 1)
  %t90 = call i64 @"k.Parser.accept_op"(i64 %t88, i64 %t89)
  %t91 = xor i64 %t90, 1
  %t92 = icmp ne i64 %t91, 0
  br i1 %t92, label %then.93, label %else.94
then.93:
  br label %done.26
else.94:
  br label %end.95
end.95:
  br label %while.24
done.26:
  br label %end.23
else.22:
  br label %end.23
end.23:
  %t96 = load i64, ptr %slot1
  %t97 = call i64 @kern_string_literal(ptr @.string.927, i64 1)
  %t98 = call i64 @"k.Parser.expect_op"(i64 %t96, i64 %t97)
  %t99 = call i64 @kern_allocate(i64 8)
  %t100 = inttoptr i64 %t99 to ptr
  %t101 = getelementptr i64, ptr %t100, i64 0
  store i64 0, ptr %t101
  store i64 %t99, ptr %slot102
  %t103 = load i64, ptr %slot1
  %t104 = call i64 @kern_string_literal(ptr @.string.928, i64 2)
  %t105 = call i64 @"k.Parser.accept_op"(i64 %t103, i64 %t104)
  %t106 = icmp ne i64 %t105, 0
  br i1 %t106, label %then.107, label %else.108
then.107:
  %t110 = load i64, ptr %slot1
  %t111 = call i64 @"k.Parser.parse_type"(i64 %t110)
  %t112 = call i64 @kern_allocate(i64 16)
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr i64, ptr %t113, i64 0
  store i64 1, ptr %t114
  %t115 = inttoptr i64 %t112 to ptr
  %t116 = getelementptr i64, ptr %t115, i64 1
  store i64 %t111, ptr %t116
  store i64 %t112, ptr %slot102
  br label %end.109
else.108:
  br label %end.109
end.109:
  %t117 = load i64, ptr %slot10
  %t118 = load i64, ptr %slot15
  %t119 = load i64, ptr %slot102
  %t120 = call i64 @kern_list_new()
  %t121 = load i64, ptr %slot4
  %t122 = call i64 @kern_allocate(i64 40)
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr i64, ptr %t123, i64 0
  store i64 %t117, ptr %t124
  %t125 = inttoptr i64 %t122 to ptr
  %t126 = getelementptr i64, ptr %t125, i64 1
  store i64 %t118, ptr %t126
  %t127 = inttoptr i64 %t122 to ptr
  %t128 = getelementptr i64, ptr %t127, i64 2
  store i64 %t119, ptr %t128
  %t129 = inttoptr i64 %t122 to ptr
  %t130 = getelementptr i64, ptr %t129, i64 3
  store i64 %t120, ptr %t130
  %t131 = inttoptr i64 %t122 to ptr
  %t132 = getelementptr i64, ptr %t131, i64 4
  store i64 %t121, ptr %t132
  ret i64 %t122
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
  %t6 = call i64 @kern_string_literal(ptr @.string.929, i64 1)
  %t7 = call i64 @"k.Parser.expect_op"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.parse_block"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot4
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 0
  %t14 = load i64, ptr %t13
  %t15 = load i64, ptr %slot4
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 1
  %t18 = load i64, ptr %t17
  %t19 = load i64, ptr %slot4
  %t20 = inttoptr i64 %t19 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 2
  %t22 = load i64, ptr %t21
  %t23 = load i64, ptr %slot10
  %t24 = load i64, ptr %slot4
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 4
  %t27 = load i64, ptr %t26
  %t28 = call i64 @kern_allocate(i64 40)
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 0
  store i64 %t14, ptr %t30
  %t31 = inttoptr i64 %t28 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 1
  store i64 %t18, ptr %t32
  %t33 = inttoptr i64 %t28 to ptr
  %t34 = getelementptr i64, ptr %t33, i64 2
  store i64 %t22, ptr %t34
  %t35 = inttoptr i64 %t28 to ptr
  %t36 = getelementptr i64, ptr %t35, i64 3
  store i64 %t23, ptr %t36
  %t37 = inttoptr i64 %t28 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 4
  store i64 %t27, ptr %t38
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
  %t6 = call i64 @kern_string_literal(ptr @.string.930, i64 7)
  %t7 = call i64 @"k.Parser.is_kind"(i64 %t5, i64 %t6)
  store i64 %t7, ptr %slot4
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %right.9, label %logic.10
right.9:
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @"k.Parser.peek_at"(i64 %t11, i64 1)
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr i64, ptr %t13, i64 0
  %t15 = load i64, ptr %t14
  %t16 = call i64 @kern_string_literal(ptr @.string.931, i64 6)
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
  %t3 = call i64 @kern_string_literal(ptr @.string.932, i64 9)
  %t4 = call i64 @"k.Parser.accept_keyword"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.parse_statement"(i64 %t9)
  %t11 = call i64 @kern_allocate(i64 16)
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 0
  store i64 1, ptr %t13
  %t14 = inttoptr i64 %t11 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 1
  store i64 %t10, ptr %t15
  ret i64 %t11
else.7:
  br label %end.8
end.8:
  %t16 = call i64 @kern_allocate(i64 8)
  %t17 = inttoptr i64 %t16 to ptr
  %t18 = getelementptr i64, ptr %t17, i64 0
  store i64 0, ptr %t18
  ret i64 %t16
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
  %t14 = getelementptr i64, ptr %t13, i64 0
  %t15 = load i64, ptr %t14
  %t16 = xor i64 %t15, 1
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %then.18, label %else.19
then.18:
  %t21 = load i64, ptr %slot1
  %t22 = call i64 @"k.Parser.expect_newline"(i64 %t21)
  br label %end.20
else.19:
  br label %end.20
end.20:
  %t23 = load i64, ptr %slot2
  %t24 = load i64, ptr %slot3
  %t25 = load i64, ptr %slot4
  %t26 = load i64, ptr %slot8
  %t27 = load i64, ptr %slot11
  %t28 = call i64 @kern_allocate(i64 48)
  %t29 = inttoptr i64 %t28 to ptr
  %t30 = getelementptr i64, ptr %t29, i64 0
  store i64 0, ptr %t30
  %t31 = inttoptr i64 %t28 to ptr
  %t32 = getelementptr i64, ptr %t31, i64 1
  store i64 %t23, ptr %t32
  %t33 = inttoptr i64 %t28 to ptr
  %t34 = getelementptr i64, ptr %t33, i64 2
  store i64 %t24, ptr %t34
  %t35 = inttoptr i64 %t28 to ptr
  %t36 = getelementptr i64, ptr %t35, i64 3
  store i64 %t25, ptr %t36
  %t37 = inttoptr i64 %t28 to ptr
  %t38 = getelementptr i64, ptr %t37, i64 4
  store i64 %t26, ptr %t38
  %t39 = inttoptr i64 %t28 to ptr
  %t40 = getelementptr i64, ptr %t39, i64 5
  store i64 %t27, ptr %t40
  %t41 = load i64, ptr %slot5
  %t42 = call i64 @"k.statement"(i64 %t28, i64 %t41)
  ret i64 %t42
}

define internal i64 @"k.Parser.parse_statement"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot15 = alloca i64
  %slot16 = alloca i64
  %slot108 = alloca i64
  %slot133 = alloca i64
  %slot139 = alloca i64
  %slot177 = alloca i64
  %slot181 = alloca i64
  %slot204 = alloca i64
  %slot205 = alloca i64
  %slot244 = alloca i64
  %slot249 = alloca i64
  %slot265 = alloca i64
  %slot268 = alloca i64
  %slot269 = alloca i64
  %slot281 = alloca i64
  %slot282 = alloca i64
  %slot283 = alloca i64
  %slot284 = alloca i64
  %slot362 = alloca i64
  %slot387 = alloca i64
  %slot409 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.933, i64 6)
  %t7 = call i64 @"k.Parser.accept_keyword"(i64 %t5, i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %then.9, label %else.10
then.9:
  %t12 = call i64 @kern_allocate(i64 8)
  %t13 = inttoptr i64 %t12 to ptr
  %t14 = getelementptr i64, ptr %t13, i64 0
  store i64 0, ptr %t14
  store i64 %t12, ptr %slot15
  %t17 = load i64, ptr %slot1
  %t18 = call i64 @kern_string_literal(ptr @.string.934, i64 7)
  %t19 = call i64 @"k.Parser.is_kind"(i64 %t17, i64 %t18)
  store i64 %t19, ptr %slot16
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %logic.22, label %right.21
right.21:
  %t23 = load i64, ptr %slot1
  %t24 = call i64 @"k.Parser.at_block_end"(i64 %t23)
  store i64 %t24, ptr %slot16
  br label %logic.22
logic.22:
  %t25 = load i64, ptr %slot16
  %t26 = xor i64 %t25, 1
  %t27 = icmp ne i64 %t26, 0
  br i1 %t27, label %then.28, label %else.29
then.28:
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @"k.Parser.parse_expr"(i64 %t31)
  %t33 = call i64 @kern_allocate(i64 16)
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 0
  store i64 1, ptr %t35
  %t36 = inttoptr i64 %t33 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 1
  store i64 %t32, ptr %t37
  store i64 %t33, ptr %slot15
  br label %end.30
else.29:
  br label %end.30
end.30:
  %t38 = load i64, ptr %slot1
  %t39 = call i64 @"k.Parser.expect_newline"(i64 %t38)
  %t40 = load i64, ptr %slot15
  %t41 = call i64 @kern_allocate(i64 16)
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr i64, ptr %t42, i64 0
  store i64 3, ptr %t43
  %t44 = inttoptr i64 %t41 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  store i64 %t40, ptr %t45
  %t46 = load i64, ptr %slot4
  %t47 = call i64 @"k.statement"(i64 %t41, i64 %t46)
  ret i64 %t47
else.10:
  br label %end.11
end.11:
  %t48 = load i64, ptr %slot1
  %t49 = call i64 @kern_string_literal(ptr @.string.935, i64 5)
  %t50 = call i64 @"k.Parser.accept_keyword"(i64 %t48, i64 %t49)
  %t51 = icmp ne i64 %t50, 0
  br i1 %t51, label %then.52, label %else.53
then.52:
  %t55 = load i64, ptr %slot1
  %t56 = call i64 @"k.Parser.expect_newline"(i64 %t55)
  %t57 = call i64 @kern_allocate(i64 8)
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr i64, ptr %t58, i64 0
  store i64 8, ptr %t59
  %t60 = load i64, ptr %slot4
  %t61 = call i64 @"k.statement"(i64 %t57, i64 %t60)
  ret i64 %t61
else.53:
  br label %end.54
end.54:
  %t62 = load i64, ptr %slot1
  %t63 = call i64 @kern_string_literal(ptr @.string.936, i64 8)
  %t64 = call i64 @"k.Parser.accept_keyword"(i64 %t62, i64 %t63)
  %t65 = icmp ne i64 %t64, 0
  br i1 %t65, label %then.66, label %else.67
then.66:
  %t69 = load i64, ptr %slot1
  %t70 = call i64 @"k.Parser.expect_newline"(i64 %t69)
  %t71 = call i64 @kern_allocate(i64 8)
  %t72 = inttoptr i64 %t71 to ptr
  %t73 = getelementptr i64, ptr %t72, i64 0
  store i64 9, ptr %t73
  %t74 = load i64, ptr %slot4
  %t75 = call i64 @"k.statement"(i64 %t71, i64 %t74)
  ret i64 %t75
else.67:
  br label %end.68
end.68:
  %t76 = load i64, ptr %slot1
  %t77 = call i64 @kern_string_literal(ptr @.string.937, i64 4)
  %t78 = call i64 @"k.Parser.accept_keyword"(i64 %t76, i64 %t77)
  %t79 = icmp ne i64 %t78, 0
  br i1 %t79, label %then.80, label %else.81
then.80:
  %t83 = load i64, ptr %slot1
  %t84 = call i64 @"k.Parser.expect_newline"(i64 %t83)
  %t85 = call i64 @kern_allocate(i64 8)
  %t86 = inttoptr i64 %t85 to ptr
  %t87 = getelementptr i64, ptr %t86, i64 0
  store i64 10, ptr %t87
  %t88 = load i64, ptr %slot4
  %t89 = call i64 @"k.statement"(i64 %t85, i64 %t88)
  ret i64 %t89
else.81:
  br label %end.82
end.82:
  %t90 = load i64, ptr %slot1
  %t91 = call i64 @kern_string_literal(ptr @.string.938, i64 2)
  %t92 = call i64 @"k.Parser.is_keyword"(i64 %t90, i64 %t91)
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %then.94, label %else.95
then.94:
  %t97 = load i64, ptr %slot1
  %t98 = call i64 @"k.Parser.parse_if"(i64 %t97)
  ret i64 %t98
else.95:
  br label %end.96
end.96:
  %t99 = load i64, ptr %slot1
  %t100 = call i64 @kern_string_literal(ptr @.string.939, i64 5)
  %t101 = call i64 @"k.Parser.accept_keyword"(i64 %t99, i64 %t100)
  %t102 = icmp ne i64 %t101, 0
  br i1 %t102, label %then.103, label %else.104
then.103:
  %t106 = load i64, ptr %slot1
  %t107 = call i64 @"k.Parser.parse_expr"(i64 %t106)
  store i64 %t107, ptr %slot108
  %t109 = load i64, ptr %slot1
  %t110 = call i64 @kern_string_literal(ptr @.string.940, i64 1)
  %t111 = call i64 @"k.Parser.expect_op"(i64 %t109, i64 %t110)
  %t112 = load i64, ptr %slot108
  %t113 = load i64, ptr %slot1
  %t114 = call i64 @"k.Parser.parse_block"(i64 %t113)
  %t115 = call i64 @kern_allocate(i64 24)
  %t116 = inttoptr i64 %t115 to ptr
  %t117 = getelementptr i64, ptr %t116, i64 0
  store i64 5, ptr %t117
  %t118 = inttoptr i64 %t115 to ptr
  %t119 = getelementptr i64, ptr %t118, i64 1
  store i64 %t112, ptr %t119
  %t120 = inttoptr i64 %t115 to ptr
  %t121 = getelementptr i64, ptr %t120, i64 2
  store i64 %t114, ptr %t121
  %t122 = load i64, ptr %slot4
  %t123 = call i64 @"k.statement"(i64 %t115, i64 %t122)
  ret i64 %t123
else.104:
  br label %end.105
end.105:
  %t124 = load i64, ptr %slot1
  %t125 = call i64 @kern_string_literal(ptr @.string.941, i64 3)
  %t126 = call i64 @"k.Parser.accept_keyword"(i64 %t124, i64 %t125)
  %t127 = icmp ne i64 %t126, 0
  br i1 %t127, label %then.128, label %else.129
then.128:
  %t131 = load i64, ptr %slot1
  %t132 = call i64 @"k.Parser.expect_ident"(i64 %t131)
  store i64 %t132, ptr %slot133
  %t134 = load i64, ptr %slot1
  %t135 = call i64 @kern_string_literal(ptr @.string.942, i64 2)
  %t136 = call i64 @"k.Parser.expect_keyword"(i64 %t134, i64 %t135)
  %t137 = load i64, ptr %slot1
  %t138 = call i64 @"k.Parser.parse_expr"(i64 %t137)
  store i64 %t138, ptr %slot139
  %t140 = load i64, ptr %slot1
  %t141 = call i64 @kern_string_literal(ptr @.string.943, i64 1)
  %t142 = call i64 @"k.Parser.expect_op"(i64 %t140, i64 %t141)
  %t143 = load i64, ptr %slot133
  %t144 = load i64, ptr %slot139
  %t145 = load i64, ptr %slot1
  %t146 = call i64 @"k.Parser.parse_block"(i64 %t145)
  %t147 = call i64 @kern_allocate(i64 32)
  %t148 = inttoptr i64 %t147 to ptr
  %t149 = getelementptr i64, ptr %t148, i64 0
  store i64 6, ptr %t149
  %t150 = inttoptr i64 %t147 to ptr
  %t151 = getelementptr i64, ptr %t150, i64 1
  store i64 %t143, ptr %t151
  %t152 = inttoptr i64 %t147 to ptr
  %t153 = getelementptr i64, ptr %t152, i64 2
  store i64 %t144, ptr %t153
  %t154 = inttoptr i64 %t147 to ptr
  %t155 = getelementptr i64, ptr %t154, i64 3
  store i64 %t146, ptr %t155
  %t156 = load i64, ptr %slot4
  %t157 = call i64 @"k.statement"(i64 %t147, i64 %t156)
  ret i64 %t157
else.129:
  br label %end.130
end.130:
  %t158 = load i64, ptr %slot1
  %t159 = call i64 @kern_string_literal(ptr @.string.944, i64 5)
  %t160 = call i64 @"k.Parser.accept_keyword"(i64 %t158, i64 %t159)
  %t161 = icmp ne i64 %t160, 0
  br i1 %t161, label %then.162, label %else.163
then.162:
  %t165 = load i64, ptr %slot1
  %t166 = load i64, ptr %slot4
  %t167 = call i64 @"k.Parser.parse_match"(i64 %t165, i64 %t166)
  ret i64 %t167
else.163:
  br label %end.164
end.164:
  %t168 = load i64, ptr %slot1
  %t169 = call i64 @kern_string_literal(ptr @.string.945, i64 7)
  %t170 = call i64 @"k.Parser.accept_keyword"(i64 %t168, i64 %t169)
  %t171 = icmp ne i64 %t170, 0
  br i1 %t171, label %then.172, label %else.173
then.172:
  %t175 = load i64, ptr %slot1
  %t176 = call i64 @"k.Parser.expect_ident"(i64 %t175)
  store i64 %t176, ptr %slot177
  %t178 = call i64 @kern_allocate(i64 8)
  %t179 = inttoptr i64 %t178 to ptr
  %t180 = getelementptr i64, ptr %t179, i64 0
  store i64 0, ptr %t180
  store i64 %t178, ptr %slot181
  %t182 = load i64, ptr %slot1
  %t183 = call i64 @kern_string_literal(ptr @.string.946, i64 1)
  %t184 = call i64 @"k.Parser.accept_op"(i64 %t182, i64 %t183)
  %t185 = icmp ne i64 %t184, 0
  br i1 %t185, label %then.186, label %else.187
then.186:
  %t189 = load i64, ptr %slot1
  %t190 = call i64 @"k.Parser.parse_type"(i64 %t189)
  %t191 = call i64 @kern_allocate(i64 16)
  %t192 = inttoptr i64 %t191 to ptr
  %t193 = getelementptr i64, ptr %t192, i64 0
  store i64 1, ptr %t193
  %t194 = inttoptr i64 %t191 to ptr
  %t195 = getelementptr i64, ptr %t194, i64 1
  store i64 %t190, ptr %t195
  store i64 %t191, ptr %slot181
  br label %end.188
else.187:
  br label %end.188
end.188:
  %t196 = load i64, ptr %slot1
  %t197 = call i64 @kern_string_literal(ptr @.string.947, i64 1)
  %t198 = call i64 @"k.Parser.expect_op"(i64 %t196, i64 %t197)
  %t199 = load i64, ptr %slot1
  %t200 = load i64, ptr %slot177
  %t201 = load i64, ptr %slot181
  %t202 = load i64, ptr %slot4
  %t203 = call i64 @"k.Parser.finish_binding"(i64 %t199, i64 %t200, i64 1, i64 %t201, i64 %t202)
  ret i64 %t203
else.173:
  br label %end.174
end.174:
  %t206 = load i64, ptr %slot1
  %t207 = call i64 @kern_string_literal(ptr @.string.948, i64 10)
  %t208 = call i64 @"k.Parser.is_kind"(i64 %t206, i64 %t207)
  store i64 %t208, ptr %slot205
  %t209 = icmp ne i64 %t208, 0
  br i1 %t209, label %right.210, label %logic.211
right.210:
  %t212 = load i64, ptr %slot1
  %t213 = call i64 @"k.Parser.peek_at"(i64 %t212, i64 1)
  %t214 = inttoptr i64 %t213 to ptr
  %t215 = getelementptr i64, ptr %t214, i64 0
  %t216 = load i64, ptr %t215
  %t217 = call i64 @kern_string_literal(ptr @.string.949, i64 8)
  %t218 = call i64 @kern_string_compare(i64 %t216, i64 %t217)
  %t219 = icmp eq i64 %t218, 0
  %t220 = zext i1 %t219 to i64
  store i64 %t220, ptr %slot205
  br label %logic.211
logic.211:
  %t221 = load i64, ptr %slot205
  store i64 %t221, ptr %slot204
  %t222 = icmp ne i64 %t221, 0
  br i1 %t222, label %right.223, label %logic.224
right.223:
  %t225 = load i64, ptr %slot1
  %t226 = call i64 @"k.Parser.peek_at"(i64 %t225, i64 1)
  %t227 = inttoptr i64 %t226 to ptr
  %t228 = getelementptr i64, ptr %t227, i64 1
  %t229 = load i64, ptr %t228
  %t230 = call i64 @kern_string_literal(ptr @.string.950, i64 1)
  %t231 = call i64 @kern_string_compare(i64 %t229, i64 %t230)
  %t232 = icmp eq i64 %t231, 0
  %t233 = zext i1 %t232 to i64
  store i64 %t233, ptr %slot204
  br label %logic.224
logic.224:
  %t234 = load i64, ptr %slot204
  %t235 = icmp ne i64 %t234, 0
  br i1 %t235, label %then.236, label %else.237
then.236:
  %t239 = load i64, ptr %slot1
  %t240 = call i64 @"k.Parser.advance"(i64 %t239)
  %t241 = inttoptr i64 %t240 to ptr
  %t242 = getelementptr i64, ptr %t241, i64 1
  %t243 = load i64, ptr %t242
  store i64 %t243, ptr %slot244
  %t245 = load i64, ptr %slot1
  %t246 = call i64 @"k.Parser.advance"(i64 %t245)
  %t247 = load i64, ptr %slot1
  %t248 = call i64 @"k.Parser.parse_type"(i64 %t247)
  store i64 %t248, ptr %slot249
  %t250 = load i64, ptr %slot1
  %t251 = call i64 @kern_string_literal(ptr @.string.951, i64 1)
  %t252 = call i64 @"k.Parser.expect_op"(i64 %t250, i64 %t251)
  %t253 = load i64, ptr %slot1
  %t254 = load i64, ptr %slot244
  %t255 = load i64, ptr %slot249
  %t256 = call i64 @kern_allocate(i64 16)
  %t257 = inttoptr i64 %t256 to ptr
  %t258 = getelementptr i64, ptr %t257, i64 0
  store i64 1, ptr %t258
  %t259 = inttoptr i64 %t256 to ptr
  %t260 = getelementptr i64, ptr %t259, i64 1
  store i64 %t255, ptr %t260
  %t261 = load i64, ptr %slot4
  %t262 = call i64 @"k.Parser.finish_binding"(i64 %t253, i64 %t254, i64 0, i64 %t256, i64 %t261)
  ret i64 %t262
else.237:
  br label %end.238
end.238:
  %t263 = load i64, ptr %slot1
  %t264 = call i64 @"k.Parser.parse_expr"(i64 %t263)
  store i64 %t264, ptr %slot265
  %t266 = load i64, ptr %slot1
  %t267 = call i64 @"k.Parser.peek"(i64 %t266)
  store i64 %t267, ptr %slot268
  %t270 = load i64, ptr %slot268
  %t271 = inttoptr i64 %t270 to ptr
  %t272 = getelementptr i64, ptr %t271, i64 0
  %t273 = load i64, ptr %t272
  %t274 = call i64 @kern_string_literal(ptr @.string.952, i64 8)
  %t275 = call i64 @kern_string_compare(i64 %t273, i64 %t274)
  %t276 = icmp eq i64 %t275, 0
  %t277 = zext i1 %t276 to i64
  store i64 %t277, ptr %slot269
  %t278 = icmp ne i64 %t277, 0
  br i1 %t278, label %right.279, label %logic.280
right.279:
  %t285 = load i64, ptr %slot268
  %t286 = inttoptr i64 %t285 to ptr
  %t287 = getelementptr i64, ptr %t286, i64 1
  %t288 = load i64, ptr %t287
  %t289 = call i64 @kern_string_literal(ptr @.string.953, i64 1)
  %t290 = call i64 @kern_string_compare(i64 %t288, i64 %t289)
  %t291 = icmp eq i64 %t290, 0
  %t292 = zext i1 %t291 to i64
  store i64 %t292, ptr %slot284
  %t293 = icmp ne i64 %t292, 0
  br i1 %t293, label %logic.295, label %right.294
right.294:
  %t296 = load i64, ptr %slot268
  %t297 = inttoptr i64 %t296 to ptr
  %t298 = getelementptr i64, ptr %t297, i64 1
  %t299 = load i64, ptr %t298
  %t300 = call i64 @kern_string_literal(ptr @.string.954, i64 2)
  %t301 = call i64 @kern_string_compare(i64 %t299, i64 %t300)
  %t302 = icmp eq i64 %t301, 0
  %t303 = zext i1 %t302 to i64
  store i64 %t303, ptr %slot284
  br label %logic.295
logic.295:
  %t304 = load i64, ptr %slot284
  store i64 %t304, ptr %slot283
  %t305 = icmp ne i64 %t304, 0
  br i1 %t305, label %logic.307, label %right.306
right.306:
  %t308 = load i64, ptr %slot268
  %t309 = inttoptr i64 %t308 to ptr
  %t310 = getelementptr i64, ptr %t309, i64 1
  %t311 = load i64, ptr %t310
  %t312 = call i64 @kern_string_literal(ptr @.string.955, i64 2)
  %t313 = call i64 @kern_string_compare(i64 %t311, i64 %t312)
  %t314 = icmp eq i64 %t313, 0
  %t315 = zext i1 %t314 to i64
  store i64 %t315, ptr %slot283
  br label %logic.307
logic.307:
  %t316 = load i64, ptr %slot283
  store i64 %t316, ptr %slot282
  %t317 = icmp ne i64 %t316, 0
  br i1 %t317, label %logic.319, label %right.318
right.318:
  %t320 = load i64, ptr %slot268
  %t321 = inttoptr i64 %t320 to ptr
  %t322 = getelementptr i64, ptr %t321, i64 1
  %t323 = load i64, ptr %t322
  %t324 = call i64 @kern_string_literal(ptr @.string.956, i64 2)
  %t325 = call i64 @kern_string_compare(i64 %t323, i64 %t324)
  %t326 = icmp eq i64 %t325, 0
  %t327 = zext i1 %t326 to i64
  store i64 %t327, ptr %slot282
  br label %logic.319
logic.319:
  %t328 = load i64, ptr %slot282
  store i64 %t328, ptr %slot281
  %t329 = icmp ne i64 %t328, 0
  br i1 %t329, label %logic.331, label %right.330
right.330:
  %t332 = load i64, ptr %slot268
  %t333 = inttoptr i64 %t332 to ptr
  %t334 = getelementptr i64, ptr %t333, i64 1
  %t335 = load i64, ptr %t334
  %t336 = call i64 @kern_string_literal(ptr @.string.957, i64 2)
  %t337 = call i64 @kern_string_compare(i64 %t335, i64 %t336)
  %t338 = icmp eq i64 %t337, 0
  %t339 = zext i1 %t338 to i64
  store i64 %t339, ptr %slot281
  br label %logic.331
logic.331:
  %t340 = load i64, ptr %slot281
  store i64 %t340, ptr %slot269
  br label %logic.280
logic.280:
  %t341 = load i64, ptr %slot269
  %t342 = icmp ne i64 %t341, 0
  br i1 %t342, label %then.343, label %else.344
then.343:
  %t346 = load i64, ptr %slot1
  %t347 = call i64 @"k.Parser.advance"(i64 %t346)
  %t348 = load i64, ptr %slot265
  %t349 = inttoptr i64 %t348 to ptr
  %t350 = getelementptr i64, ptr %t349, i64 0
  %t351 = load i64, ptr %t350
  %t353 = inttoptr i64 %t351 to ptr
  %t354 = getelementptr i64, ptr %t353, i64 0
  %t355 = load i64, ptr %t354
  %t358 = icmp eq i64 %t355, 4
  br i1 %t358, label %case.356, label %next.357
case.356:
  %t359 = inttoptr i64 %t351 to ptr
  %t360 = getelementptr i64, ptr %t359, i64 1
  %t361 = load i64, ptr %t360
  store i64 %t361, ptr %slot362
  %t363 = load i64, ptr %slot268
  %t364 = inttoptr i64 %t363 to ptr
  %t365 = getelementptr i64, ptr %t364, i64 1
  %t366 = load i64, ptr %t365
  %t367 = call i64 @kern_string_literal(ptr @.string.958, i64 1)
  %t368 = call i64 @kern_string_compare(i64 %t366, i64 %t367)
  %t369 = icmp eq i64 %t368, 0
  %t370 = zext i1 %t369 to i64
  %t371 = icmp ne i64 %t370, 0
  br i1 %t371, label %then.372, label %else.373
then.372:
  %t375 = load i64, ptr %slot1
  %t376 = load i64, ptr %slot362
  %t377 = call i64 @kern_allocate(i64 8)
  %t378 = inttoptr i64 %t377 to ptr
  %t379 = getelementptr i64, ptr %t378, i64 0
  store i64 0, ptr %t379
  %t380 = load i64, ptr %slot4
  %t381 = call i64 @"k.Parser.finish_binding"(i64 %t375, i64 %t376, i64 0, i64 %t377, i64 %t380)
  ret i64 %t381
else.373:
  br label %end.374
end.374:
  br label %matched.352
next.357:
  br i1 true, label %case.382, label %next.383
case.382:
  br label %matched.352
next.383:
  %t384 = call i64 @kern_string_literal(ptr @.string.959, i64 15)
  call void @kern_panic(i64 %t384)
  unreachable
matched.352:
  %t385 = load i64, ptr %slot1
  %t386 = call i64 @"k.Parser.parse_expr"(i64 %t385)
  store i64 %t386, ptr %slot387
  %t388 = load i64, ptr %slot1
  %t389 = call i64 @"k.Parser.expect_newline"(i64 %t388)
  %t390 = load i64, ptr %slot265
  %t391 = load i64, ptr %slot268
  %t392 = inttoptr i64 %t391 to ptr
  %t393 = getelementptr i64, ptr %t392, i64 1
  %t394 = load i64, ptr %t393
  %t395 = load i64, ptr %slot387
  %t396 = call i64 @kern_allocate(i64 32)
  %t397 = inttoptr i64 %t396 to ptr
  %t398 = getelementptr i64, ptr %t397, i64 0
  store i64 1, ptr %t398
  %t399 = inttoptr i64 %t396 to ptr
  %t400 = getelementptr i64, ptr %t399, i64 1
  store i64 %t390, ptr %t400
  %t401 = inttoptr i64 %t396 to ptr
  %t402 = getelementptr i64, ptr %t401, i64 2
  store i64 %t394, ptr %t402
  %t403 = inttoptr i64 %t396 to ptr
  %t404 = getelementptr i64, ptr %t403, i64 3
  store i64 %t395, ptr %t404
  %t405 = load i64, ptr %slot4
  %t406 = call i64 @"k.statement"(i64 %t396, i64 %t405)
  ret i64 %t406
else.344:
  br label %end.345
end.345:
  %t407 = load i64, ptr %slot1
  %t408 = call i64 @"k.Parser.parse_fallback"(i64 %t407)
  store i64 %t408, ptr %slot409
  %t410 = load i64, ptr %slot409
  %t411 = inttoptr i64 %t410 to ptr
  %t412 = getelementptr i64, ptr %t411, i64 0
  %t413 = load i64, ptr %t412
  %t414 = xor i64 %t413, 1
  %t415 = icmp ne i64 %t414, 0
  br i1 %t415, label %then.416, label %else.417
then.416:
  %t419 = load i64, ptr %slot1
  %t420 = call i64 @"k.Parser.expect_newline"(i64 %t419)
  br label %end.418
else.417:
  br label %end.418
end.418:
  %t421 = load i64, ptr %slot265
  %t422 = load i64, ptr %slot409
  %t423 = call i64 @kern_allocate(i64 24)
  %t424 = inttoptr i64 %t423 to ptr
  %t425 = getelementptr i64, ptr %t424, i64 0
  store i64 2, ptr %t425
  %t426 = inttoptr i64 %t423 to ptr
  %t427 = getelementptr i64, ptr %t426, i64 1
  store i64 %t421, ptr %t427
  %t428 = inttoptr i64 %t423 to ptr
  %t429 = getelementptr i64, ptr %t428, i64 2
  store i64 %t422, ptr %t429
  %t430 = load i64, ptr %slot4
  %t431 = call i64 @"k.statement"(i64 %t423, i64 %t430)
  ret i64 %t431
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
  %t7 = call i64 @kern_string_literal(ptr @.string.960, i64 1)
  %t8 = call i64 @"k.Parser.expect_op"(i64 %t6, i64 %t7)
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.expect_newline"(i64 %t9)
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.961, i64 14)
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
  %t31 = call i64 @kern_string_literal(ptr @.string.962, i64 4)
  %t32 = call i64 @"k.Parser.expect_keyword"(i64 %t30, i64 %t31)
  %t33 = call i64 @kern_list_new()
  %t34 = load i64, ptr %slot1
  %t35 = call i64 @"k.Parser.parse_pattern"(i64 %t34)
  call void @kern_list_append(i64 %t33, i64 %t35)
  store i64 %t33, ptr %slot36
  br label %while.37
while.37:
  %t40 = load i64, ptr %slot1
  %t41 = call i64 @kern_string_literal(ptr @.string.963, i64 1)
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
  %t48 = call i64 @kern_string_literal(ptr @.string.964, i64 1)
  %t49 = call i64 @"k.Parser.expect_op"(i64 %t47, i64 %t48)
  %t50 = load i64, ptr %slot15
  %t51 = load i64, ptr %slot36
  %t52 = load i64, ptr %slot1
  %t53 = call i64 @"k.Parser.parse_block"(i64 %t52)
  %t54 = call i64 @kern_allocate(i64 16)
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 0
  store i64 %t51, ptr %t56
  %t57 = inttoptr i64 %t54 to ptr
  %t58 = getelementptr i64, ptr %t57, i64 1
  store i64 %t53, ptr %t58
  call void @kern_list_append(i64 %t50, i64 %t54)
  br label %while.16
done.18:
  %t59 = load i64, ptr %slot5
  %t60 = load i64, ptr %slot15
  %t61 = call i64 @kern_allocate(i64 24)
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr i64, ptr %t62, i64 0
  store i64 7, ptr %t63
  %t64 = inttoptr i64 %t61 to ptr
  %t65 = getelementptr i64, ptr %t64, i64 1
  store i64 %t59, ptr %t65
  %t66 = inttoptr i64 %t61 to ptr
  %t67 = getelementptr i64, ptr %t66, i64 2
  store i64 %t60, ptr %t67
  %t68 = load i64, ptr %slot2
  %t69 = call i64 @"k.statement"(i64 %t61, i64 %t68)
  ret i64 %t69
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
  %slot72 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @kern_string_literal(ptr @.string.965, i64 2)
  %t7 = call i64 @"k.Parser.expect_keyword"(i64 %t5, i64 %t6)
  %t8 = load i64, ptr %slot1
  %t9 = call i64 @"k.Parser.parse_expr"(i64 %t8)
  store i64 %t9, ptr %slot10
  %t11 = load i64, ptr %slot1
  %t12 = call i64 @kern_string_literal(ptr @.string.966, i64 1)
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
  %t25 = getelementptr i64, ptr %t24, i64 0
  %t26 = load i64, ptr %t25
  %t27 = call i64 @kern_string_literal(ptr @.string.967, i64 7)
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
  %t41 = getelementptr i64, ptr %t40, i64 0
  %t42 = load i64, ptr %t41
  %t43 = call i64 @kern_string_literal(ptr @.string.968, i64 7)
  %t44 = call i64 @kern_string_compare(i64 %t42, i64 %t43)
  %t45 = icmp eq i64 %t44, 0
  %t46 = zext i1 %t45 to i64
  store i64 %t46, ptr %slot38
  %t47 = icmp ne i64 %t46, 0
  br i1 %t47, label %right.48, label %logic.49
right.48:
  %t50 = load i64, ptr %slot37
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = getelementptr i64, ptr %t51, i64 1
  %t53 = load i64, ptr %t52
  %t54 = call i64 @kern_string_literal(ptr @.string.969, i64 4)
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
  %t66 = getelementptr i64, ptr %t65, i64 2
  %t67 = load i64, ptr %t66
  %t68 = add i64 %t67, %t63
  %t69 = inttoptr i64 %t64 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 2
  store i64 %t68, ptr %t70
  br label %end.62
else.61:
  br label %end.62
end.62:
  %t71 = call i64 @kern_list_new()
  store i64 %t71, ptr %slot72
  %t73 = load i64, ptr %slot1
  %t74 = call i64 @kern_string_literal(ptr @.string.970, i64 4)
  %t75 = call i64 @"k.Parser.accept_keyword"(i64 %t73, i64 %t74)
  %t76 = icmp ne i64 %t75, 0
  br i1 %t76, label %then.77, label %else.78
then.77:
  %t80 = load i64, ptr %slot1
  %t81 = call i64 @kern_string_literal(ptr @.string.971, i64 2)
  %t82 = call i64 @"k.Parser.is_keyword"(i64 %t80, i64 %t81)
  %t83 = icmp ne i64 %t82, 0
  br i1 %t83, label %then.84, label %else.85
then.84:
  %t87 = load i64, ptr %slot72
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @"k.Parser.parse_if"(i64 %t88)
  call void @kern_list_append(i64 %t87, i64 %t89)
  br label %end.86
else.85:
  %t90 = load i64, ptr %slot1
  %t91 = call i64 @kern_string_literal(ptr @.string.972, i64 1)
  %t92 = call i64 @"k.Parser.expect_op"(i64 %t90, i64 %t91)
  %t93 = load i64, ptr %slot1
  %t94 = call i64 @"k.Parser.parse_block"(i64 %t93)
  store i64 %t94, ptr %slot72
  br label %end.86
end.86:
  br label %end.79
else.78:
  br label %end.79
end.79:
  %t95 = load i64, ptr %slot10
  %t96 = load i64, ptr %slot16
  %t97 = load i64, ptr %slot72
  %t98 = call i64 @kern_allocate(i64 32)
  %t99 = inttoptr i64 %t98 to ptr
  %t100 = getelementptr i64, ptr %t99, i64 0
  store i64 4, ptr %t100
  %t101 = inttoptr i64 %t98 to ptr
  %t102 = getelementptr i64, ptr %t101, i64 1
  store i64 %t95, ptr %t102
  %t103 = inttoptr i64 %t98 to ptr
  %t104 = getelementptr i64, ptr %t103, i64 2
  store i64 %t96, ptr %t104
  %t105 = inttoptr i64 %t98 to ptr
  %t106 = getelementptr i64, ptr %t105, i64 3
  store i64 %t97, ptr %t106
  %t107 = load i64, ptr %slot4
  %t108 = call i64 @"k.statement"(i64 %t98, i64 %t107)
  ret i64 %t108
}

define internal i64 @"k.Parser.parse_pattern"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot5 = alloca i64
  %slot50 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.peek"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t6 = load i64, ptr %slot4
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = getelementptr i64, ptr %t7, i64 0
  %t9 = load i64, ptr %t8
  %t10 = call i64 @kern_string_literal(ptr @.string.973, i64 10)
  %t11 = call i64 @kern_string_compare(i64 %t9, i64 %t10)
  %t12 = icmp eq i64 %t11, 0
  %t13 = zext i1 %t12 to i64
  store i64 %t13, ptr %slot5
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %right.15, label %logic.16
right.15:
  %t17 = load i64, ptr %slot4
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 1
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_string_literal(ptr @.string.974, i64 1)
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
  %t34 = getelementptr i64, ptr %t33, i64 0
  store i64 0, ptr %t34
  ret i64 %t32
else.28:
  br label %end.29
end.29:
  %t35 = load i64, ptr %slot4
  %t36 = inttoptr i64 %t35 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 0
  %t38 = load i64, ptr %t37
  %t39 = call i64 @kern_string_literal(ptr @.string.975, i64 10)
  %t40 = call i64 @kern_string_compare(i64 %t38, i64 %t39)
  %t41 = icmp eq i64 %t40, 0
  %t42 = zext i1 %t41 to i64
  %t43 = icmp ne i64 %t42, 0
  br i1 %t43, label %then.44, label %else.45
then.44:
  %t47 = load i64, ptr %slot1
  %t48 = call i64 @"k.Parser.advance"(i64 %t47)
  %t49 = call i64 @kern_list_new()
  store i64 %t49, ptr %slot50
  %t51 = load i64, ptr %slot1
  %t52 = call i64 @kern_string_literal(ptr @.string.976, i64 1)
  %t53 = call i64 @"k.Parser.accept_op"(i64 %t51, i64 %t52)
  %t54 = icmp ne i64 %t53, 0
  br i1 %t54, label %then.55, label %else.56
then.55:
  %t58 = load i64, ptr %slot1
  %t59 = call i64 @kern_string_literal(ptr @.string.977, i64 1)
  %t60 = call i64 @"k.Parser.is_op"(i64 %t58, i64 %t59)
  %t61 = xor i64 %t60, 1
  %t62 = icmp ne i64 %t61, 0
  br i1 %t62, label %then.63, label %else.64
then.63:
  br label %while.66
while.66:
  %t69 = icmp ne i64 1, 0
  br i1 %t69, label %body.67, label %done.68
body.67:
  %t70 = load i64, ptr %slot50
  %t71 = load i64, ptr %slot1
  %t72 = call i64 @"k.Parser.expect_ident"(i64 %t71)
  call void @kern_list_append(i64 %t70, i64 %t72)
  %t73 = load i64, ptr %slot1
  %t74 = call i64 @kern_string_literal(ptr @.string.978, i64 1)
  %t75 = call i64 @"k.Parser.accept_op"(i64 %t73, i64 %t74)
  %t76 = xor i64 %t75, 1
  %t77 = icmp ne i64 %t76, 0
  br i1 %t77, label %then.78, label %else.79
then.78:
  br label %done.68
else.79:
  br label %end.80
end.80:
  br label %while.66
done.68:
  br label %end.65
else.64:
  br label %end.65
end.65:
  %t81 = load i64, ptr %slot1
  %t82 = call i64 @kern_string_literal(ptr @.string.979, i64 1)
  %t83 = call i64 @"k.Parser.expect_op"(i64 %t81, i64 %t82)
  br label %end.57
else.56:
  br label %end.57
end.57:
  %t84 = load i64, ptr %slot4
  %t85 = inttoptr i64 %t84 to ptr
  %t86 = getelementptr i64, ptr %t85, i64 1
  %t87 = load i64, ptr %t86
  %t88 = load i64, ptr %slot50
  %t89 = call i64 @kern_allocate(i64 24)
  %t90 = inttoptr i64 %t89 to ptr
  %t91 = getelementptr i64, ptr %t90, i64 0
  store i64 1, ptr %t91
  %t92 = inttoptr i64 %t89 to ptr
  %t93 = getelementptr i64, ptr %t92, i64 1
  store i64 %t87, ptr %t93
  %t94 = inttoptr i64 %t89 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 2
  store i64 %t88, ptr %t95
  ret i64 %t89
else.45:
  br label %end.46
end.46:
  %t96 = load i64, ptr %slot1
  %t97 = call i64 @"k.Parser.parse_unary"(i64 %t96)
  %t98 = call i64 @kern_allocate(i64 16)
  %t99 = inttoptr i64 %t98 to ptr
  %t100 = getelementptr i64, ptr %t99, i64 0
  store i64 2, ptr %t100
  %t101 = inttoptr i64 %t98 to ptr
  %t102 = getelementptr i64, ptr %t101, i64 1
  store i64 %t97, ptr %t102
  ret i64 %t98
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
  %t9 = call i64 @kern_string_literal(ptr @.string.980, i64 2)
  %t10 = call i64 @"k.Parser.is_keyword"(i64 %t8, i64 %t9)
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %body.6, label %done.7
body.6:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.line"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.advance"(i64 %t15)
  %t17 = call i64 @kern_string_literal(ptr @.string.981, i64 2)
  %t18 = load i64, ptr %slot4
  %t19 = load i64, ptr %slot1
  %t20 = call i64 @"k.Parser.parse_and"(i64 %t19)
  %t21 = call i64 @kern_allocate(i64 32)
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 0
  store i64 8, ptr %t23
  %t24 = inttoptr i64 %t21 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 1
  store i64 %t17, ptr %t25
  %t26 = inttoptr i64 %t21 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 2
  store i64 %t18, ptr %t27
  %t28 = inttoptr i64 %t21 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 3
  store i64 %t20, ptr %t29
  %t30 = load i64, ptr %slot14
  %t31 = call i64 @"k.expression"(i64 %t21, i64 %t30)
  store i64 %t31, ptr %slot4
  br label %while.5
done.7:
  %t32 = load i64, ptr %slot4
  ret i64 %t32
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
  %t9 = call i64 @kern_string_literal(ptr @.string.982, i64 3)
  %t10 = call i64 @"k.Parser.is_keyword"(i64 %t8, i64 %t9)
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %body.6, label %done.7
body.6:
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.line"(i64 %t12)
  store i64 %t13, ptr %slot14
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.advance"(i64 %t15)
  %t17 = call i64 @kern_string_literal(ptr @.string.983, i64 3)
  %t18 = load i64, ptr %slot4
  %t19 = load i64, ptr %slot1
  %t20 = call i64 @"k.Parser.parse_not"(i64 %t19)
  %t21 = call i64 @kern_allocate(i64 32)
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 0
  store i64 8, ptr %t23
  %t24 = inttoptr i64 %t21 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 1
  store i64 %t17, ptr %t25
  %t26 = inttoptr i64 %t21 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 2
  store i64 %t18, ptr %t27
  %t28 = inttoptr i64 %t21 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 3
  store i64 %t20, ptr %t29
  %t30 = load i64, ptr %slot14
  %t31 = call i64 @"k.expression"(i64 %t21, i64 %t30)
  store i64 %t31, ptr %slot4
  br label %while.5
done.7:
  %t32 = load i64, ptr %slot4
  ret i64 %t32
}

define internal i64 @"k.Parser.parse_not"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.984, i64 3)
  %t4 = call i64 @"k.Parser.is_keyword"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.line"(i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.advance"(i64 %t12)
  %t14 = call i64 @kern_string_literal(ptr @.string.985, i64 3)
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.parse_not"(i64 %t15)
  %t17 = call i64 @kern_allocate(i64 24)
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 0
  store i64 9, ptr %t19
  %t20 = inttoptr i64 %t17 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 1
  store i64 %t14, ptr %t21
  %t22 = inttoptr i64 %t17 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 2
  store i64 %t16, ptr %t23
  %t24 = load i64, ptr %slot11
  %t25 = call i64 @"k.expression"(i64 %t17, i64 %t24)
  ret i64 %t25
else.7:
  br label %end.8
end.8:
  %t26 = load i64, ptr %slot1
  %t27 = call i64 @"k.Parser.parse_comparison"(i64 %t26)
  ret i64 %t27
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
  %t10 = getelementptr i64, ptr %t9, i64 0
  %t11 = load i64, ptr %t10
  %t12 = call i64 @kern_string_literal(ptr @.string.986, i64 8)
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
  %t23 = getelementptr i64, ptr %t22, i64 1
  %t24 = load i64, ptr %t23
  store i64 %t24, ptr %slot25
  %t31 = load i64, ptr %slot25
  %t32 = call i64 @kern_string_literal(ptr @.string.987, i64 2)
  %t33 = call i64 @kern_string_compare(i64 %t31, i64 %t32)
  %t34 = icmp eq i64 %t33, 0
  %t35 = zext i1 %t34 to i64
  store i64 %t35, ptr %slot30
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %logic.38, label %right.37
right.37:
  %t39 = load i64, ptr %slot25
  %t40 = call i64 @kern_string_literal(ptr @.string.988, i64 2)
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
  %t49 = call i64 @kern_string_literal(ptr @.string.989, i64 1)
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
  %t58 = call i64 @kern_string_literal(ptr @.string.990, i64 2)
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
  %t67 = call i64 @kern_string_literal(ptr @.string.991, i64 1)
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
  %t76 = call i64 @kern_string_literal(ptr @.string.992, i64 2)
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
  %t96 = getelementptr i64, ptr %t95, i64 0
  store i64 8, ptr %t96
  %t97 = inttoptr i64 %t94 to ptr
  %t98 = getelementptr i64, ptr %t97, i64 1
  store i64 %t90, ptr %t98
  %t99 = inttoptr i64 %t94 to ptr
  %t100 = getelementptr i64, ptr %t99, i64 2
  store i64 %t91, ptr %t100
  %t101 = inttoptr i64 %t94 to ptr
  %t102 = getelementptr i64, ptr %t101, i64 3
  store i64 %t93, ptr %t102
  %t103 = load i64, ptr %slot87
  %t104 = call i64 @"k.expression"(i64 %t94, i64 %t103)
  ret i64 %t104
else.83:
  br label %end.84
end.84:
  %t105 = load i64, ptr %slot4
  ret i64 %t105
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
  %t7 = call i64 @kern_string_literal(ptr @.string.993, i64 7)
  %t8 = call i64 @"k.Parser.is_keyword"(i64 %t6, i64 %t7)
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  store i64 1, ptr %slot5
  br label %end.12
else.11:
  %t13 = load i64, ptr %slot1
  %t14 = call i64 @kern_string_literal(ptr @.string.994, i64 5)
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
  %t33 = getelementptr i64, ptr %t32, i64 0
  store i64 10, ptr %t33
  %t34 = inttoptr i64 %t31 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 1
  store i64 %t27, ptr %t35
  %t36 = inttoptr i64 %t31 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 2
  store i64 %t29, ptr %t37
  %t38 = inttoptr i64 %t31 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 3
  store i64 %t30, ptr %t39
  %t40 = load i64, ptr %slot24
  %t41 = call i64 @"k.expression"(i64 %t31, i64 %t40)
  ret i64 %t41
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
  %t10 = call i64 @kern_string_literal(ptr @.string.995, i64 1)
  %t11 = call i64 @"k.Parser.is_op"(i64 %t9, i64 %t10)
  store i64 %t11, ptr %slot8
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %logic.14, label %right.13
right.13:
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @kern_string_literal(ptr @.string.996, i64 1)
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
  %t26 = getelementptr i64, ptr %t25, i64 1
  %t27 = load i64, ptr %t26
  store i64 %t27, ptr %slot28
  %t29 = load i64, ptr %slot28
  %t30 = load i64, ptr %slot4
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @"k.Parser.parse_multiplicative"(i64 %t31)
  %t33 = call i64 @kern_allocate(i64 32)
  %t34 = inttoptr i64 %t33 to ptr
  %t35 = getelementptr i64, ptr %t34, i64 0
  store i64 8, ptr %t35
  %t36 = inttoptr i64 %t33 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 1
  store i64 %t29, ptr %t37
  %t38 = inttoptr i64 %t33 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 2
  store i64 %t30, ptr %t39
  %t40 = inttoptr i64 %t33 to ptr
  %t41 = getelementptr i64, ptr %t40, i64 3
  store i64 %t32, ptr %t41
  %t42 = load i64, ptr %slot22
  %t43 = call i64 @"k.expression"(i64 %t33, i64 %t42)
  store i64 %t43, ptr %slot4
  br label %while.5
done.7:
  %t44 = load i64, ptr %slot4
  ret i64 %t44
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
  %t11 = call i64 @kern_string_literal(ptr @.string.997, i64 1)
  %t12 = call i64 @"k.Parser.is_op"(i64 %t10, i64 %t11)
  store i64 %t12, ptr %slot9
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %logic.15, label %right.14
right.14:
  %t16 = load i64, ptr %slot1
  %t17 = call i64 @kern_string_literal(ptr @.string.998, i64 1)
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
  %t24 = call i64 @kern_string_literal(ptr @.string.999, i64 1)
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
  %t34 = getelementptr i64, ptr %t33, i64 1
  %t35 = load i64, ptr %t34
  store i64 %t35, ptr %slot36
  %t37 = load i64, ptr %slot36
  %t38 = load i64, ptr %slot4
  %t39 = load i64, ptr %slot1
  %t40 = call i64 @"k.Parser.parse_unary"(i64 %t39)
  %t41 = call i64 @kern_allocate(i64 32)
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr i64, ptr %t42, i64 0
  store i64 8, ptr %t43
  %t44 = inttoptr i64 %t41 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  store i64 %t37, ptr %t45
  %t46 = inttoptr i64 %t41 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 2
  store i64 %t38, ptr %t47
  %t48 = inttoptr i64 %t41 to ptr
  %t49 = getelementptr i64, ptr %t48, i64 3
  store i64 %t40, ptr %t49
  %t50 = load i64, ptr %slot30
  %t51 = call i64 @"k.expression"(i64 %t41, i64 %t50)
  store i64 %t51, ptr %slot4
  br label %while.5
done.7:
  %t52 = load i64, ptr %slot4
  ret i64 %t52
}

define internal i64 @"k.Parser.parse_unary"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot11 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @kern_string_literal(ptr @.string.1000, i64 1)
  %t4 = call i64 @"k.Parser.is_op"(i64 %t2, i64 %t3)
  %t5 = icmp ne i64 %t4, 0
  br i1 %t5, label %then.6, label %else.7
then.6:
  %t9 = load i64, ptr %slot1
  %t10 = call i64 @"k.Parser.line"(i64 %t9)
  store i64 %t10, ptr %slot11
  %t12 = load i64, ptr %slot1
  %t13 = call i64 @"k.Parser.advance"(i64 %t12)
  %t14 = call i64 @kern_string_literal(ptr @.string.1001, i64 1)
  %t15 = load i64, ptr %slot1
  %t16 = call i64 @"k.Parser.parse_unary"(i64 %t15)
  %t17 = call i64 @kern_allocate(i64 24)
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 0
  store i64 9, ptr %t19
  %t20 = inttoptr i64 %t17 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 1
  store i64 %t14, ptr %t21
  %t22 = inttoptr i64 %t17 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 2
  store i64 %t16, ptr %t23
  %t24 = load i64, ptr %slot11
  %t25 = call i64 @"k.expression"(i64 %t17, i64 %t24)
  ret i64 %t25
else.7:
  br label %end.8
end.8:
  %t26 = load i64, ptr %slot1
  %t27 = call i64 @"k.Parser.parse_postfix"(i64 %t26)
  ret i64 %t27
}

define internal i64 @"k.Parser.parse_arguments"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot3 = alloca i64
  %slot19 = alloca i64
  %slot22 = alloca i64
  %slot23 = alloca i64
  %slot24 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = call i64 @kern_list_new()
  store i64 %t2, ptr %slot3
  %t4 = load i64, ptr %slot1
  %t5 = call i64 @kern_string_literal(ptr @.string.1002, i64 1)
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
  %t18 = getelementptr i64, ptr %t17, i64 0
  store i64 0, ptr %t18
  store i64 %t16, ptr %slot19
  %t20 = load i64, ptr %slot1
  %t21 = call i64 @"k.Parser.peek_at"(i64 %t20, i64 1)
  store i64 %t21, ptr %slot22
  %t25 = load i64, ptr %slot1
  %t26 = call i64 @kern_string_literal(ptr @.string.1003, i64 10)
  %t27 = call i64 @"k.Parser.is_kind"(i64 %t25, i64 %t26)
  store i64 %t27, ptr %slot24
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %right.29, label %logic.30
right.29:
  %t31 = load i64, ptr %slot22
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 0
  %t34 = load i64, ptr %t33
  %t35 = call i64 @kern_string_literal(ptr @.string.1004, i64 8)
  %t36 = call i64 @kern_string_compare(i64 %t34, i64 %t35)
  %t37 = icmp eq i64 %t36, 0
  %t38 = zext i1 %t37 to i64
  store i64 %t38, ptr %slot24
  br label %logic.30
logic.30:
  %t39 = load i64, ptr %slot24
  store i64 %t39, ptr %slot23
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %right.41, label %logic.42
right.41:
  %t43 = load i64, ptr %slot22
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  %t46 = load i64, ptr %t45
  %t47 = call i64 @kern_string_literal(ptr @.string.1005, i64 1)
  %t48 = call i64 @kern_string_compare(i64 %t46, i64 %t47)
  %t49 = icmp eq i64 %t48, 0
  %t50 = zext i1 %t49 to i64
  store i64 %t50, ptr %slot23
  br label %logic.42
logic.42:
  %t51 = load i64, ptr %slot23
  %t52 = icmp ne i64 %t51, 0
  br i1 %t52, label %then.53, label %else.54
then.53:
  %t56 = load i64, ptr %slot1
  %t57 = call i64 @"k.Parser.advance"(i64 %t56)
  %t58 = inttoptr i64 %t57 to ptr
  %t59 = getelementptr i64, ptr %t58, i64 1
  %t60 = load i64, ptr %t59
  %t61 = call i64 @kern_allocate(i64 16)
  %t62 = inttoptr i64 %t61 to ptr
  %t63 = getelementptr i64, ptr %t62, i64 0
  store i64 1, ptr %t63
  %t64 = inttoptr i64 %t61 to ptr
  %t65 = getelementptr i64, ptr %t64, i64 1
  store i64 %t60, ptr %t65
  store i64 %t61, ptr %slot19
  %t66 = load i64, ptr %slot1
  %t67 = call i64 @"k.Parser.advance"(i64 %t66)
  br label %end.55
else.54:
  br label %end.55
end.55:
  %t68 = load i64, ptr %slot1
  %t69 = call i64 @kern_string_literal(ptr @.string.1006, i64 7)
  %t70 = call i64 @"k.Parser.accept_keyword"(i64 %t68, i64 %t69)
  %t71 = load i64, ptr %slot3
  %t72 = load i64, ptr %slot19
  %t73 = load i64, ptr %slot1
  %t74 = call i64 @"k.Parser.parse_expr"(i64 %t73)
  %t75 = call i64 @kern_allocate(i64 16)
  %t76 = inttoptr i64 %t75 to ptr
  %t77 = getelementptr i64, ptr %t76, i64 0
  store i64 %t72, ptr %t77
  %t78 = inttoptr i64 %t75 to ptr
  %t79 = getelementptr i64, ptr %t78, i64 1
  store i64 %t74, ptr %t79
  call void @kern_list_append(i64 %t71, i64 %t75)
  %t80 = load i64, ptr %slot1
  %t81 = call i64 @kern_string_literal(ptr @.string.1007, i64 1)
  %t82 = call i64 @"k.Parser.accept_op"(i64 %t80, i64 %t81)
  %t83 = xor i64 %t82, 1
  %t84 = icmp ne i64 %t83, 0
  br i1 %t84, label %then.85, label %else.86
then.85:
  br label %done.14
else.86:
  br label %end.87
end.87:
  br label %while.12
done.14:
  br label %end.11
else.10:
  br label %end.11
end.11:
  %t88 = load i64, ptr %slot1
  %t89 = call i64 @kern_string_literal(ptr @.string.1008, i64 1)
  %t90 = call i64 @"k.Parser.expect_op"(i64 %t88, i64 %t89)
  %t91 = load i64, ptr %slot3
  ret i64 %t91
}

define internal i64 @"k.Parser.parse_postfix"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot11 = alloca i64
  %slot57 = alloca i64
  %slot72 = alloca i64
  %slot75 = alloca i64
  %slot76 = alloca i64
  %slot100 = alloca i64
  %slot127 = alloca i64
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
  %t13 = call i64 @kern_string_literal(ptr @.string.1009, i64 1)
  %t14 = call i64 @"k.Parser.accept_op"(i64 %t12, i64 %t13)
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %then.16, label %else.17
then.16:
  %t19 = load i64, ptr %slot4
  %t20 = load i64, ptr %slot1
  %t21 = call i64 @"k.Parser.parse_arguments"(i64 %t20)
  %t22 = call i64 @kern_allocate(i64 24)
  %t23 = inttoptr i64 %t22 to ptr
  %t24 = getelementptr i64, ptr %t23, i64 0
  store i64 7, ptr %t24
  %t25 = inttoptr i64 %t22 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 1
  store i64 %t19, ptr %t26
  %t27 = inttoptr i64 %t22 to ptr
  %t28 = getelementptr i64, ptr %t27, i64 2
  store i64 %t21, ptr %t28
  %t29 = load i64, ptr %slot11
  %t30 = call i64 @"k.expression"(i64 %t22, i64 %t29)
  store i64 %t30, ptr %slot4
  br label %end.18
else.17:
  %t31 = load i64, ptr %slot1
  %t32 = call i64 @kern_string_literal(ptr @.string.1010, i64 1)
  %t33 = call i64 @"k.Parser.accept_op"(i64 %t31, i64 %t32)
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %then.35, label %else.36
then.35:
  %t38 = load i64, ptr %slot4
  %t39 = load i64, ptr %slot1
  %t40 = call i64 @"k.Parser.expect_ident"(i64 %t39)
  %t41 = call i64 @kern_allocate(i64 24)
  %t42 = inttoptr i64 %t41 to ptr
  %t43 = getelementptr i64, ptr %t42, i64 0
  store i64 5, ptr %t43
  %t44 = inttoptr i64 %t41 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 1
  store i64 %t38, ptr %t45
  %t46 = inttoptr i64 %t41 to ptr
  %t47 = getelementptr i64, ptr %t46, i64 2
  store i64 %t40, ptr %t47
  %t48 = load i64, ptr %slot11
  %t49 = call i64 @"k.expression"(i64 %t41, i64 %t48)
  store i64 %t49, ptr %slot4
  br label %end.37
else.36:
  %t50 = load i64, ptr %slot1
  %t51 = call i64 @kern_string_literal(ptr @.string.1011, i64 1)
  %t52 = call i64 @"k.Parser.is_op"(i64 %t50, i64 %t51)
  %t53 = icmp ne i64 %t52, 0
  br i1 %t53, label %then.54, label %else.55
then.54:
  store i64 0, ptr %slot57
  %t58 = load i64, ptr %slot4
  %t59 = inttoptr i64 %t58 to ptr
  %t60 = getelementptr i64, ptr %t59, i64 0
  %t61 = load i64, ptr %t60
  %t63 = inttoptr i64 %t61 to ptr
  %t64 = getelementptr i64, ptr %t63, i64 0
  %t65 = load i64, ptr %t64
  %t68 = icmp eq i64 %t65, 4
  br i1 %t68, label %case.66, label %next.67
case.66:
  %t69 = inttoptr i64 %t61 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 1
  %t71 = load i64, ptr %t70
  store i64 %t71, ptr %slot72
  %t73 = load i64, ptr %slot72
  %t74 = call i64 @kern_string_byte(i64 %t73, i64 0)
  store i64 %t74, ptr %slot75
  %t77 = load i64, ptr %slot75
  %t78 = icmp sge i64 %t77, 65
  %t79 = zext i1 %t78 to i64
  store i64 %t79, ptr %slot76
  %t80 = icmp ne i64 %t79, 0
  br i1 %t80, label %right.81, label %logic.82
right.81:
  %t83 = load i64, ptr %slot75
  %t84 = icmp sle i64 %t83, 90
  %t85 = zext i1 %t84 to i64
  store i64 %t85, ptr %slot76
  br label %logic.82
logic.82:
  %t86 = load i64, ptr %slot76
  store i64 %t86, ptr %slot57
  br label %matched.62
next.67:
  br i1 true, label %case.87, label %next.88
case.87:
  br label %matched.62
next.88:
  %t89 = call i64 @kern_string_literal(ptr @.string.1012, i64 15)
  call void @kern_panic(i64 %t89)
  unreachable
matched.62:
  %t90 = load i64, ptr %slot1
  %t91 = call i64 @"k.Parser.advance"(i64 %t90)
  %t92 = load i64, ptr %slot57
  %t93 = icmp ne i64 %t92, 0
  br i1 %t93, label %then.94, label %else.95
then.94:
  %t97 = call i64 @kern_list_new()
  %t98 = load i64, ptr %slot1
  %t99 = call i64 @"k.Parser.parse_type"(i64 %t98)
  call void @kern_list_append(i64 %t97, i64 %t99)
  store i64 %t97, ptr %slot100
  br label %while.101
while.101:
  %t104 = load i64, ptr %slot1
  %t105 = call i64 @kern_string_literal(ptr @.string.1013, i64 1)
  %t106 = call i64 @"k.Parser.accept_op"(i64 %t104, i64 %t105)
  %t107 = icmp ne i64 %t106, 0
  br i1 %t107, label %body.102, label %done.103
body.102:
  %t108 = load i64, ptr %slot100
  %t109 = load i64, ptr %slot1
  %t110 = call i64 @"k.Parser.parse_type"(i64 %t109)
  call void @kern_list_append(i64 %t108, i64 %t110)
  br label %while.101
done.103:
  %t111 = load i64, ptr %slot1
  %t112 = call i64 @kern_string_literal(ptr @.string.1014, i64 1)
  %t113 = call i64 @"k.Parser.expect_op"(i64 %t111, i64 %t112)
  %t114 = load i64, ptr %slot4
  %t115 = load i64, ptr %slot100
  %t116 = call i64 @kern_allocate(i64 24)
  %t117 = inttoptr i64 %t116 to ptr
  %t118 = getelementptr i64, ptr %t117, i64 0
  store i64 11, ptr %t118
  %t119 = inttoptr i64 %t116 to ptr
  %t120 = getelementptr i64, ptr %t119, i64 1
  store i64 %t114, ptr %t120
  %t121 = inttoptr i64 %t116 to ptr
  %t122 = getelementptr i64, ptr %t121, i64 2
  store i64 %t115, ptr %t122
  %t123 = load i64, ptr %slot11
  %t124 = call i64 @"k.expression"(i64 %t116, i64 %t123)
  store i64 %t124, ptr %slot4
  br label %end.96
else.95:
  %t125 = load i64, ptr %slot1
  %t126 = call i64 @"k.Parser.parse_expr"(i64 %t125)
  store i64 %t126, ptr %slot127
  %t128 = load i64, ptr %slot1
  %t129 = call i64 @kern_string_literal(ptr @.string.1015, i64 1)
  %t130 = call i64 @"k.Parser.expect_op"(i64 %t128, i64 %t129)
  %t131 = load i64, ptr %slot4
  %t132 = load i64, ptr %slot127
  %t133 = call i64 @kern_allocate(i64 24)
  %t134 = inttoptr i64 %t133 to ptr
  %t135 = getelementptr i64, ptr %t134, i64 0
  store i64 6, ptr %t135
  %t136 = inttoptr i64 %t133 to ptr
  %t137 = getelementptr i64, ptr %t136, i64 1
  store i64 %t131, ptr %t137
  %t138 = inttoptr i64 %t133 to ptr
  %t139 = getelementptr i64, ptr %t138, i64 2
  store i64 %t132, ptr %t139
  %t140 = load i64, ptr %slot11
  %t141 = call i64 @"k.expression"(i64 %t133, i64 %t140)
  store i64 %t141, ptr %slot4
  br label %end.96
end.96:
  br label %end.56
else.55:
  %t142 = load i64, ptr %slot4
  ret i64 %t142
end.56:
  br label %end.37
end.37:
  br label %end.18
end.18:
  br label %while.5
done.7:
  %t143 = load i64, ptr %slot4
  ret i64 %t143
}

define internal i64 @"k.Parser.parse_primary"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot4 = alloca i64
  %slot7 = alloca i64
  %slot100 = alloca i64
  %slot132 = alloca i64
  %slot164 = alloca i64
  %slot191 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = call i64 @"k.Parser.line"(i64 %t2)
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = call i64 @"k.Parser.advance"(i64 %t5)
  store i64 %t6, ptr %slot7
  %t8 = load i64, ptr %slot7
  %t9 = inttoptr i64 %t8 to ptr
  %t10 = getelementptr i64, ptr %t9, i64 0
  %t11 = load i64, ptr %t10
  %t12 = call i64 @kern_string_literal(ptr @.string.1016, i64 7)
  %t13 = call i64 @kern_string_compare(i64 %t11, i64 %t12)
  %t14 = icmp eq i64 %t13, 0
  %t15 = zext i1 %t14 to i64
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %then.17, label %else.18
then.17:
  %t20 = load i64, ptr %slot7
  %t21 = inttoptr i64 %t20 to ptr
  %t22 = getelementptr i64, ptr %t21, i64 2
  %t23 = load i64, ptr %t22
  %t24 = call i64 @kern_allocate(i64 16)
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 0
  store i64 0, ptr %t26
  %t27 = inttoptr i64 %t24 to ptr
  %t28 = getelementptr i64, ptr %t27, i64 1
  store i64 %t23, ptr %t28
  %t29 = load i64, ptr %slot4
  %t30 = call i64 @"k.expression"(i64 %t24, i64 %t29)
  ret i64 %t30
else.18:
  br label %end.19
end.19:
  %t31 = load i64, ptr %slot7
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 0
  %t34 = load i64, ptr %t33
  %t35 = call i64 @kern_string_literal(ptr @.string.1017, i64 5)
  %t36 = call i64 @kern_string_compare(i64 %t34, i64 %t35)
  %t37 = icmp eq i64 %t36, 0
  %t38 = zext i1 %t37 to i64
  %t39 = icmp ne i64 %t38, 0
  br i1 %t39, label %then.40, label %else.41
then.40:
  %t43 = load i64, ptr %slot7
  %t44 = inttoptr i64 %t43 to ptr
  %t45 = getelementptr i64, ptr %t44, i64 3
  %t46 = load i64, ptr %t45
  %t47 = call i64 @kern_allocate(i64 16)
  %t48 = inttoptr i64 %t47 to ptr
  %t49 = getelementptr i64, ptr %t48, i64 0
  store i64 1, ptr %t49
  %t50 = inttoptr i64 %t47 to ptr
  %t51 = getelementptr i64, ptr %t50, i64 1
  store i64 %t46, ptr %t51
  %t52 = load i64, ptr %slot4
  %t53 = call i64 @"k.expression"(i64 %t47, i64 %t52)
  ret i64 %t53
else.41:
  br label %end.42
end.42:
  %t54 = load i64, ptr %slot7
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 0
  %t57 = load i64, ptr %t56
  %t58 = call i64 @kern_string_literal(ptr @.string.1018, i64 4)
  %t59 = call i64 @kern_string_compare(i64 %t57, i64 %t58)
  %t60 = icmp eq i64 %t59, 0
  %t61 = zext i1 %t60 to i64
  %t62 = icmp ne i64 %t61, 0
  br i1 %t62, label %then.63, label %else.64
then.63:
  %t66 = load i64, ptr %slot7
  %t67 = inttoptr i64 %t66 to ptr
  %t68 = getelementptr i64, ptr %t67, i64 1
  %t69 = load i64, ptr %t68
  %t70 = call i64 @kern_allocate(i64 16)
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = getelementptr i64, ptr %t71, i64 0
  store i64 2, ptr %t72
  %t73 = inttoptr i64 %t70 to ptr
  %t74 = getelementptr i64, ptr %t73, i64 1
  store i64 %t69, ptr %t74
  %t75 = load i64, ptr %slot4
  %t76 = call i64 @"k.expression"(i64 %t70, i64 %t75)
  ret i64 %t76
else.64:
  br label %end.65
end.65:
  %t77 = load i64, ptr %slot7
  %t78 = inttoptr i64 %t77 to ptr
  %t79 = getelementptr i64, ptr %t78, i64 0
  %t80 = load i64, ptr %t79
  %t81 = call i64 @kern_string_literal(ptr @.string.1019, i64 10)
  %t82 = call i64 @kern_string_compare(i64 %t80, i64 %t81)
  %t83 = icmp eq i64 %t82, 0
  %t84 = zext i1 %t83 to i64
  %t85 = icmp ne i64 %t84, 0
  br i1 %t85, label %then.86, label %else.87
then.86:
  %t89 = load i64, ptr %slot7
  %t90 = inttoptr i64 %t89 to ptr
  %t91 = getelementptr i64, ptr %t90, i64 1
  %t92 = load i64, ptr %t91
  %t93 = call i64 @kern_allocate(i64 16)
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 0
  store i64 4, ptr %t95
  %t96 = inttoptr i64 %t93 to ptr
  %t97 = getelementptr i64, ptr %t96, i64 1
  store i64 %t92, ptr %t97
  %t98 = load i64, ptr %slot4
  %t99 = call i64 @"k.expression"(i64 %t93, i64 %t98)
  ret i64 %t99
else.87:
  br label %end.88
end.88:
  %t101 = load i64, ptr %slot7
  %t102 = inttoptr i64 %t101 to ptr
  %t103 = getelementptr i64, ptr %t102, i64 0
  %t104 = load i64, ptr %t103
  %t105 = call i64 @kern_string_literal(ptr @.string.1020, i64 7)
  %t106 = call i64 @kern_string_compare(i64 %t104, i64 %t105)
  %t107 = icmp eq i64 %t106, 0
  %t108 = zext i1 %t107 to i64
  store i64 %t108, ptr %slot100
  %t109 = icmp ne i64 %t108, 0
  br i1 %t109, label %right.110, label %logic.111
right.110:
  %t112 = load i64, ptr %slot7
  %t113 = inttoptr i64 %t112 to ptr
  %t114 = getelementptr i64, ptr %t113, i64 1
  %t115 = load i64, ptr %t114
  %t116 = call i64 @kern_string_literal(ptr @.string.1021, i64 4)
  %t117 = call i64 @kern_string_compare(i64 %t115, i64 %t116)
  %t118 = icmp eq i64 %t117, 0
  %t119 = zext i1 %t118 to i64
  store i64 %t119, ptr %slot100
  br label %logic.111
logic.111:
  %t120 = load i64, ptr %slot100
  %t121 = icmp ne i64 %t120, 0
  br i1 %t121, label %then.122, label %else.123
then.122:
  %t125 = call i64 @kern_allocate(i64 16)
  %t126 = inttoptr i64 %t125 to ptr
  %t127 = getelementptr i64, ptr %t126, i64 0
  store i64 3, ptr %t127
  %t128 = inttoptr i64 %t125 to ptr
  %t129 = getelementptr i64, ptr %t128, i64 1
  store i64 1, ptr %t129
  %t130 = load i64, ptr %slot4
  %t131 = call i64 @"k.expression"(i64 %t125, i64 %t130)
  ret i64 %t131
else.123:
  br label %end.124
end.124:
  %t133 = load i64, ptr %slot7
  %t134 = inttoptr i64 %t133 to ptr
  %t135 = getelementptr i64, ptr %t134, i64 0
  %t136 = load i64, ptr %t135
  %t137 = call i64 @kern_string_literal(ptr @.string.1022, i64 7)
  %t138 = call i64 @kern_string_compare(i64 %t136, i64 %t137)
  %t139 = icmp eq i64 %t138, 0
  %t140 = zext i1 %t139 to i64
  store i64 %t140, ptr %slot132
  %t141 = icmp ne i64 %t140, 0
  br i1 %t141, label %right.142, label %logic.143
right.142:
  %t144 = load i64, ptr %slot7
  %t145 = inttoptr i64 %t144 to ptr
  %t146 = getelementptr i64, ptr %t145, i64 1
  %t147 = load i64, ptr %t146
  %t148 = call i64 @kern_string_literal(ptr @.string.1023, i64 5)
  %t149 = call i64 @kern_string_compare(i64 %t147, i64 %t148)
  %t150 = icmp eq i64 %t149, 0
  %t151 = zext i1 %t150 to i64
  store i64 %t151, ptr %slot132
  br label %logic.143
logic.143:
  %t152 = load i64, ptr %slot132
  %t153 = icmp ne i64 %t152, 0
  br i1 %t153, label %then.154, label %else.155
then.154:
  %t157 = call i64 @kern_allocate(i64 16)
  %t158 = inttoptr i64 %t157 to ptr
  %t159 = getelementptr i64, ptr %t158, i64 0
  store i64 3, ptr %t159
  %t160 = inttoptr i64 %t157 to ptr
  %t161 = getelementptr i64, ptr %t160, i64 1
  store i64 0, ptr %t161
  %t162 = load i64, ptr %slot4
  %t163 = call i64 @"k.expression"(i64 %t157, i64 %t162)
  ret i64 %t163
else.155:
  br label %end.156
end.156:
  %t165 = load i64, ptr %slot7
  %t166 = inttoptr i64 %t165 to ptr
  %t167 = getelementptr i64, ptr %t166, i64 0
  %t168 = load i64, ptr %t167
  %t169 = call i64 @kern_string_literal(ptr @.string.1024, i64 8)
  %t170 = call i64 @kern_string_compare(i64 %t168, i64 %t169)
  %t171 = icmp eq i64 %t170, 0
  %t172 = zext i1 %t171 to i64
  store i64 %t172, ptr %slot164
  %t173 = icmp ne i64 %t172, 0
  br i1 %t173, label %right.174, label %logic.175
right.174:
  %t176 = load i64, ptr %slot7
  %t177 = inttoptr i64 %t176 to ptr
  %t178 = getelementptr i64, ptr %t177, i64 1
  %t179 = load i64, ptr %t178
  %t180 = call i64 @kern_string_literal(ptr @.string.1025, i64 1)
  %t181 = call i64 @kern_string_compare(i64 %t179, i64 %t180)
  %t182 = icmp eq i64 %t181, 0
  %t183 = zext i1 %t182 to i64
  store i64 %t183, ptr %slot164
  br label %logic.175
logic.175:
  %t184 = load i64, ptr %slot164
  %t185 = icmp ne i64 %t184, 0
  br i1 %t185, label %then.186, label %else.187
then.186:
  %t189 = load i64, ptr %slot1
  %t190 = call i64 @"k.Parser.parse_expr"(i64 %t189)
  store i64 %t190, ptr %slot191
  %t192 = load i64, ptr %slot1
  %t193 = call i64 @kern_string_literal(ptr @.string.1026, i64 1)
  %t194 = call i64 @"k.Parser.expect_op"(i64 %t192, i64 %t193)
  %t195 = load i64, ptr %slot191
  ret i64 %t195
else.187:
  br label %end.188
end.188:
  %t196 = load i64, ptr %slot1
  %t197 = inttoptr i64 %t196 to ptr
  %t198 = getelementptr i64, ptr %t197, i64 2
  %t199 = load i64, ptr %t198
  %t200 = sub i64 %t199, 1
  %t201 = inttoptr i64 %t196 to ptr
  %t202 = getelementptr i64, ptr %t201, i64 2
  store i64 %t200, ptr %t202
  %t203 = load i64, ptr %slot1
  %t204 = call i64 @kern_string_literal(ptr @.string.1027, i64 22)
  %t205 = call i64 @"k.Parser.fail"(i64 %t203, i64 %t204)
  %t206 = call i64 @kern_allocate(i64 16)
  %t207 = inttoptr i64 %t206 to ptr
  %t208 = getelementptr i64, ptr %t207, i64 0
  store i64 0, ptr %t208
  %t209 = inttoptr i64 %t206 to ptr
  %t210 = getelementptr i64, ptr %t209, i64 1
  store i64 0, ptr %t210
  %t211 = load i64, ptr %slot4
  %t212 = call i64 @"k.expression"(i64 %t206, i64 %t211)
  ret i64 %t212
}

define internal i64 @"k.parse"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot12 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_allocate(i64 24)
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr i64, ptr %t6, i64 0
  store i64 %t3, ptr %t7
  %t8 = inttoptr i64 %t5 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 1
  store i64 %t4, ptr %t9
  %t10 = inttoptr i64 %t5 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 2
  store i64 0, ptr %t11
  store i64 %t5, ptr %slot12
  %t13 = load i64, ptr %slot12
  %t14 = call i64 @"k.Parser.parse_file"(i64 %t13)
  ret i64 %t14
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
  %t6 = getelementptr i64, ptr %t5, i64 1
  %t7 = load i64, ptr %t6
  %t8 = call i64 @kern_string_literal(ptr @.string.1028, i64 1)
  %t9 = call i64 @kern_string_concat(i64 %t7, i64 %t8)
  %t10 = load i64, ptr %slot1
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 6
  %t13 = load i64, ptr %t12
  %t14 = call i64 @kern_string_from_int(i64 %t13)
  %t15 = call i64 @kern_string_concat(i64 %t9, i64 %t14)
  %t16 = call i64 @kern_string_literal(ptr @.string.1029, i64 1)
  %t17 = call i64 @kern_string_concat(i64 %t15, i64 %t16)
  %t18 = load i64, ptr %slot2
  %t19 = call i64 @kern_string_from_int(i64 %t18)
  %t20 = call i64 @kern_string_concat(i64 %t17, i64 %t19)
  %t21 = call i64 @kern_string_literal(ptr @.string.1030, i64 2)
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
  %t6 = getelementptr i64, ptr %t5, i64 2
  %t7 = load i64, ptr %t6
  %t8 = load i64, ptr %slot2
  %t9 = call i64 @kern_string_literal(ptr @.string.1031, i64 0)
  %t10 = load i64, ptr %slot1
  %t11 = inttoptr i64 %t10 to ptr
  %t12 = getelementptr i64, ptr %t11, i64 6
  %t13 = load i64, ptr %t12
  %t14 = load i64, ptr %slot3
  %t15 = call i64 @kern_allocate(i64 48)
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 0
  store i64 %t8, ptr %t17
  %t18 = inttoptr i64 %t15 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 1
  store i64 %t9, ptr %t19
  %t20 = inttoptr i64 %t15 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 2
  store i64 0, ptr %t21
  %t22 = inttoptr i64 %t15 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 3
  store i64 0, ptr %t23
  %t24 = inttoptr i64 %t15 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 4
  store i64 %t13, ptr %t25
  %t26 = inttoptr i64 %t15 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 5
  store i64 %t14, ptr %t27
  call void @kern_list_append(i64 %t7, i64 %t15)
  ret i64 0
}

define internal i64 @"k.Lexer.last_kind"(i64 %p0) {
entry:
  %slot1 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr i64, ptr %t3, i64 2
  %t5 = load i64, ptr %t4
  %t6 = call i64 @kern_list_length(i64 %t5)
  %t7 = icmp eq i64 %t6, 0
  %t8 = zext i1 %t7 to i64
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %then.10, label %else.11
then.10:
  %t13 = call i64 @kern_string_literal(ptr @.string.1032, i64 0)
  ret i64 %t13
else.11:
  br label %end.12
end.12:
  %t14 = load i64, ptr %slot1
  %t15 = inttoptr i64 %t14 to ptr
  %t16 = getelementptr i64, ptr %t15, i64 2
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot1
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 2
  %t21 = load i64, ptr %t20
  %t22 = call i64 @kern_list_length(i64 %t21)
  %t23 = sub i64 %t22, 1
  %t24 = call i64 @kern_list_get(i64 %t17, i64 %t23)
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 0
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
  %t4 = getelementptr i64, ptr %t3, i64 2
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
  %t15 = getelementptr i64, ptr %t14, i64 2
  %t16 = load i64, ptr %t15
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 2
  %t20 = load i64, ptr %t19
  %t21 = call i64 @kern_list_length(i64 %t20)
  %t22 = sub i64 %t21, 1
  %t23 = call i64 @kern_list_get(i64 %t16, i64 %t22)
  store i64 %t23, ptr %slot24
  %t26 = load i64, ptr %slot24
  %t27 = inttoptr i64 %t26 to ptr
  %t28 = getelementptr i64, ptr %t27, i64 0
  %t29 = load i64, ptr %t28
  %t30 = call i64 @kern_string_literal(ptr @.string.1033, i64 8)
  %t31 = call i64 @kern_string_compare(i64 %t29, i64 %t30)
  %t32 = icmp eq i64 %t31, 0
  %t33 = zext i1 %t32 to i64
  store i64 %t33, ptr %slot25
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %right.35, label %logic.36
right.35:
  %t37 = load i64, ptr %slot24
  %t38 = inttoptr i64 %t37 to ptr
  %t39 = getelementptr i64, ptr %t38, i64 1
  %t40 = load i64, ptr %t39
  %t41 = call i64 @kern_string_literal(ptr @.string.1034, i64 1)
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
  %t6 = getelementptr i64, ptr %t5, i64 0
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
  %t17 = getelementptr i64, ptr %t16, i64 0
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
  %slot166 = alloca i64
  %slot192 = alloca i64
  %slot195 = alloca i64
  %slot244 = alloca i64
  %slot245 = alloca i64
  %slot246 = alloca i64
  %slot247 = alloca i64
  store i64 %p0, ptr %slot1
  %t2 = load i64, ptr %slot1
  %t3 = inttoptr i64 %t2 to ptr
  %t4 = getelementptr i64, ptr %t3, i64 5
  %t5 = load i64, ptr %t4
  store i64 %t5, ptr %slot6
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 0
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
  %t26 = getelementptr i64, ptr %t25, i64 0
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
  %t46 = getelementptr i64, ptr %t45, i64 0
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
  %t61 = getelementptr i64, ptr %t60, i64 7
  %t62 = load i64, ptr %t61
  %t63 = sub i64 %t58, %t62
  %t64 = add i64 %t63, 1
  %t65 = call i64 @kern_string_literal(ptr @.string.1035, i64 36)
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
  %t78 = getelementptr i64, ptr %t77, i64 0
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
  %t90 = getelementptr i64, ptr %t89, i64 0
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
  %t125 = getelementptr i64, ptr %t124, i64 0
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
  %t147 = getelementptr i64, ptr %t146, i64 6
  %t148 = load i64, ptr %t147
  %t149 = add i64 %t148, 1
  %t150 = inttoptr i64 %t145 to ptr
  %t151 = getelementptr i64, ptr %t150, i64 6
  store i64 %t149, ptr %t151
  %t152 = load i64, ptr %slot6
  %t153 = load i64, ptr %slot1
  %t154 = inttoptr i64 %t153 to ptr
  %t155 = getelementptr i64, ptr %t154, i64 7
  %t156 = load i64, ptr %t155
  %t157 = inttoptr i64 %t153 to ptr
  %t158 = getelementptr i64, ptr %t157, i64 7
  store i64 %t152, ptr %t158
  br label %end.142
else.141:
  br label %end.142
end.142:
  %t159 = load i64, ptr %slot6
  %t160 = load i64, ptr %slot1
  %t161 = inttoptr i64 %t160 to ptr
  %t162 = getelementptr i64, ptr %t161, i64 5
  %t163 = load i64, ptr %t162
  %t164 = inttoptr i64 %t160 to ptr
  %t165 = getelementptr i64, ptr %t164, i64 5
  store i64 %t159, ptr %t165
  ret i64 1
else.110:
  br label %end.111
end.111:
  store i64 0, ptr %slot166
  %t167 = load i64, ptr %slot6
  %t168 = load i64, ptr %slot12
  %t169 = icmp slt i64 %t167, %t168
  %t170 = zext i1 %t169 to i64
  %t171 = icmp ne i64 %t170, 0
  br i1 %t171, label %then.172, label %else.173
then.172:
  %t175 = load i64, ptr %slot6
  %t176 = load i64, ptr %slot1
  %t177 = inttoptr i64 %t176 to ptr
  %t178 = getelementptr i64, ptr %t177, i64 7
  %t179 = load i64, ptr %t178
  %t180 = sub i64 %t175, %t179
  store i64 %t180, ptr %slot166
  br label %end.174
else.173:
  br label %end.174
end.174:
  %t181 = load i64, ptr %slot1
  %t182 = inttoptr i64 %t181 to ptr
  %t183 = getelementptr i64, ptr %t182, i64 3
  %t184 = load i64, ptr %t183
  %t185 = load i64, ptr %slot1
  %t186 = inttoptr i64 %t185 to ptr
  %t187 = getelementptr i64, ptr %t186, i64 3
  %t188 = load i64, ptr %t187
  %t189 = call i64 @kern_list_length(i64 %t188)
  %t190 = sub i64 %t189, 1
  %t191 = call i64 @kern_list_get(i64 %t184, i64 %t190)
  store i64 %t191, ptr %slot192
  %t193 = load i64, ptr %slot166
  %t194 = add i64 %t193, 1
  store i64 %t194, ptr %slot195
  %t196 = load i64, ptr %slot166
  %t197 = load i64, ptr %slot192
  %t198 = icmp sgt i64 %t196, %t197
  %t199 = zext i1 %t198 to i64
  %t200 = icmp ne i64 %t199, 0
  br i1 %t200, label %then.201, label %else.202
then.201:
  %t204 = load i64, ptr %slot1
  %t205 = call i64 @"k.Lexer.last_is_colon"(i64 %t204)
  %t206 = icmp ne i64 %t205, 0
  br i1 %t206, label %then.207, label %else.208
then.207:
  %t210 = load i64, ptr %slot1
  %t211 = inttoptr i64 %t210 to ptr
  %t212 = getelementptr i64, ptr %t211, i64 3
  %t213 = load i64, ptr %t212
  %t214 = load i64, ptr %slot166
  call void @kern_list_append(i64 %t213, i64 %t214)
  %t215 = load i64, ptr %slot1
  %t216 = inttoptr i64 %t215 to ptr
  %t217 = getelementptr i64, ptr %t216, i64 2
  %t218 = load i64, ptr %t217
  %t219 = call i64 @kern_string_literal(ptr @.string.1036, i64 7)
  %t220 = call i64 @kern_string_literal(ptr @.string.1037, i64 0)
  %t221 = load i64, ptr %slot1
  %t222 = inttoptr i64 %t221 to ptr
  %t223 = getelementptr i64, ptr %t222, i64 6
  %t224 = load i64, ptr %t223
  %t225 = call i64 @kern_allocate(i64 48)
  %t226 = inttoptr i64 %t225 to ptr
  %t227 = getelementptr i64, ptr %t226, i64 0
  store i64 %t219, ptr %t227
  %t228 = inttoptr i64 %t225 to ptr
  %t229 = getelementptr i64, ptr %t228, i64 1
  store i64 %t220, ptr %t229
  %t230 = inttoptr i64 %t225 to ptr
  %t231 = getelementptr i64, ptr %t230, i64 2
  store i64 0, ptr %t231
  %t232 = inttoptr i64 %t225 to ptr
  %t233 = getelementptr i64, ptr %t232, i64 3
  store i64 0, ptr %t233
  %t234 = inttoptr i64 %t225 to ptr
  %t235 = getelementptr i64, ptr %t234, i64 4
  store i64 %t224, ptr %t235
  %t236 = inttoptr i64 %t225 to ptr
  %t237 = getelementptr i64, ptr %t236, i64 5
  store i64 1, ptr %t237
  call void @kern_list_append(i64 %t218, i64 %t225)
  %t238 = load i64, ptr %slot1
  %t239 = call i64 @kern_string_literal(ptr @.string.1038, i64 6)
  %t240 = load i64, ptr %slot195
  %t241 = call i64 @"k.Lexer.add"(i64 %t238, i64 %t239, i64 %t240)
  br label %end.209
else.208:
  br label %end.209
end.209:
  br label %end.203
else.202:
  %t242 = load i64, ptr %slot1
  %t243 = call i64 @"k.Lexer.last_kind"(i64 %t242)
  store i64 %t243, ptr %slot244
  %t248 = load i64, ptr %slot1
  %t249 = inttoptr i64 %t248 to ptr
  %t250 = getelementptr i64, ptr %t249, i64 2
  %t251 = load i64, ptr %t250
  %t252 = call i64 @kern_list_length(i64 %t251)
  %t253 = icmp sgt i64 %t252, 0
  %t254 = zext i1 %t253 to i64
  store i64 %t254, ptr %slot247
  %t255 = icmp ne i64 %t254, 0
  br i1 %t255, label %right.256, label %logic.257
right.256:
  %t258 = load i64, ptr %slot244
  %t259 = call i64 @kern_string_literal(ptr @.string.1039, i64 7)
  %t260 = call i64 @kern_string_compare(i64 %t258, i64 %t259)
  %t261 = icmp ne i64 %t260, 0
  %t262 = zext i1 %t261 to i64
  store i64 %t262, ptr %slot247
  br label %logic.257
logic.257:
  %t263 = load i64, ptr %slot247
  store i64 %t263, ptr %slot246
  %t264 = icmp ne i64 %t263, 0
  br i1 %t264, label %right.265, label %logic.266
right.265:
  %t267 = load i64, ptr %slot244
  %t268 = call i64 @kern_string_literal(ptr @.string.1040, i64 6)
  %t269 = call i64 @kern_string_compare(i64 %t267, i64 %t268)
  %t270 = icmp ne i64 %t269, 0
  %t271 = zext i1 %t270 to i64
  store i64 %t271, ptr %slot246
  br label %logic.266
logic.266:
  %t272 = load i64, ptr %slot246
  store i64 %t272, ptr %slot245
  %t273 = icmp ne i64 %t272, 0
  br i1 %t273, label %right.274, label %logic.275
right.274:
  %t276 = load i64, ptr %slot244
  %t277 = call i64 @kern_string_literal(ptr @.string.1041, i64 6)
  %t278 = call i64 @kern_string_compare(i64 %t276, i64 %t277)
  %t279 = icmp ne i64 %t278, 0
  %t280 = zext i1 %t279 to i64
  store i64 %t280, ptr %slot245
  br label %logic.275
logic.275:
  %t281 = load i64, ptr %slot245
  %t282 = icmp ne i64 %t281, 0
  br i1 %t282, label %then.283, label %else.284
then.283:
  %t286 = load i64, ptr %slot1
  %t287 = inttoptr i64 %t286 to ptr
  %t288 = getelementptr i64, ptr %t287, i64 2
  %t289 = load i64, ptr %t288
  %t290 = call i64 @kern_string_literal(ptr @.string.1042, i64 7)
  %t291 = call i64 @kern_string_literal(ptr @.string.1043, i64 0)
  %t292 = load i64, ptr %slot1
  %t293 = inttoptr i64 %t292 to ptr
  %t294 = getelementptr i64, ptr %t293, i64 6
  %t295 = load i64, ptr %t294
  %t296 = call i64 @kern_allocate(i64 48)
  %t297 = inttoptr i64 %t296 to ptr
  %t298 = getelementptr i64, ptr %t297, i64 0
  store i64 %t290, ptr %t298
  %t299 = inttoptr i64 %t296 to ptr
  %t300 = getelementptr i64, ptr %t299, i64 1
  store i64 %t291, ptr %t300
  %t301 = inttoptr i64 %t296 to ptr
  %t302 = getelementptr i64, ptr %t301, i64 2
  store i64 0, ptr %t302
  %t303 = inttoptr i64 %t296 to ptr
  %t304 = getelementptr i64, ptr %t303, i64 3
  store i64 0, ptr %t304
  %t305 = inttoptr i64 %t296 to ptr
  %t306 = getelementptr i64, ptr %t305, i64 4
  store i64 %t295, ptr %t306
  %t307 = inttoptr i64 %t296 to ptr
  %t308 = getelementptr i64, ptr %t307, i64 5
  store i64 1, ptr %t308
  call void @kern_list_append(i64 %t289, i64 %t296)
  br label %end.285
else.284:
  br label %end.285
end.285:
  br label %while.309
while.309:
  %t312 = load i64, ptr %slot166
  %t313 = load i64, ptr %slot1
  %t314 = inttoptr i64 %t313 to ptr
  %t315 = getelementptr i64, ptr %t314, i64 3
  %t316 = load i64, ptr %t315
  %t317 = load i64, ptr %slot1
  %t318 = inttoptr i64 %t317 to ptr
  %t319 = getelementptr i64, ptr %t318, i64 3
  %t320 = load i64, ptr %t319
  %t321 = call i64 @kern_list_length(i64 %t320)
  %t322 = sub i64 %t321, 1
  %t323 = call i64 @kern_list_get(i64 %t316, i64 %t322)
  %t324 = icmp slt i64 %t312, %t323
  %t325 = zext i1 %t324 to i64
  %t326 = icmp ne i64 %t325, 0
  br i1 %t326, label %body.310, label %done.311
body.310:
  %t327 = load i64, ptr %slot1
  %t328 = inttoptr i64 %t327 to ptr
  %t329 = getelementptr i64, ptr %t328, i64 3
  %t330 = load i64, ptr %t329
  %t331 = call i64 @kern_list_pop(i64 %t330)
  %t332 = load i64, ptr %slot1
  %t333 = call i64 @kern_string_literal(ptr @.string.1044, i64 6)
  %t334 = load i64, ptr %slot195
  %t335 = call i64 @"k.Lexer.add"(i64 %t332, i64 %t333, i64 %t334)
  br label %while.309
done.311:
  %t336 = load i64, ptr %slot166
  %t337 = load i64, ptr %slot1
  %t338 = inttoptr i64 %t337 to ptr
  %t339 = getelementptr i64, ptr %t338, i64 3
  %t340 = load i64, ptr %t339
  %t341 = load i64, ptr %slot1
  %t342 = inttoptr i64 %t341 to ptr
  %t343 = getelementptr i64, ptr %t342, i64 3
  %t344 = load i64, ptr %t343
  %t345 = call i64 @kern_list_length(i64 %t344)
  %t346 = sub i64 %t345, 1
  %t347 = call i64 @kern_list_get(i64 %t340, i64 %t346)
  %t348 = icmp ne i64 %t336, %t347
  %t349 = zext i1 %t348 to i64
  %t350 = icmp ne i64 %t349, 0
  br i1 %t350, label %then.351, label %else.352
then.351:
  %t354 = load i64, ptr %slot1
  %t355 = load i64, ptr %slot195
  %t356 = call i64 @kern_string_literal(ptr @.string.1045, i64 46)
  %t357 = call i64 @"k.Lexer.fail"(i64 %t354, i64 %t355, i64 %t356)
  br label %end.353
else.352:
  br label %end.353
end.353:
  br label %end.203
end.203:
  %t358 = load i64, ptr %slot1
  %t359 = inttoptr i64 %t358 to ptr
  %t360 = getelementptr i64, ptr %t359, i64 8
  %t361 = load i64, ptr %t360
  %t362 = inttoptr i64 %t358 to ptr
  %t363 = getelementptr i64, ptr %t362, i64 8
  store i64 0, ptr %t363
  %t364 = load i64, ptr %slot6
  %t365 = load i64, ptr %slot1
  %t366 = inttoptr i64 %t365 to ptr
  %t367 = getelementptr i64, ptr %t366, i64 5
  %t368 = load i64, ptr %t367
  %t369 = inttoptr i64 %t365 to ptr
  %t370 = getelementptr i64, ptr %t369, i64 5
  store i64 %t364, ptr %t370
  %t371 = load i64, ptr %slot6
  %t372 = load i64, ptr %slot12
  %t373 = icmp slt i64 %t371, %t372
  %t374 = zext i1 %t373 to i64
  ret i64 %t374
}

define internal i64 @"k.Lexer.string_literal"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot4 = alloca i64
  %slot16 = alloca i64
  %slot60 = alloca i64
  %slot95 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = call i64 @kern_list_new()
  store i64 %t3, ptr %slot4
  %t5 = load i64, ptr %slot1
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr i64, ptr %t6, i64 5
  %t8 = load i64, ptr %t7
  %t9 = add i64 %t8, 1
  %t10 = inttoptr i64 %t5 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 5
  store i64 %t9, ptr %t11
  br label %while.12
while.12:
  %t15 = icmp ne i64 1, 0
  br i1 %t15, label %body.13, label %done.14
body.13:
  %t17 = load i64, ptr %slot1
  %t18 = inttoptr i64 %t17 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 5
  %t20 = load i64, ptr %t19
  %t21 = load i64, ptr %slot1
  %t22 = inttoptr i64 %t21 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 0
  %t24 = load i64, ptr %t23
  %t25 = call i64 @kern_string_length(i64 %t24)
  %t26 = icmp sge i64 %t20, %t25
  %t27 = zext i1 %t26 to i64
  store i64 %t27, ptr %slot16
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %logic.30, label %right.29
right.29:
  %t31 = load i64, ptr %slot1
  %t32 = inttoptr i64 %t31 to ptr
  %t33 = getelementptr i64, ptr %t32, i64 0
  %t34 = load i64, ptr %t33
  %t35 = load i64, ptr %slot1
  %t36 = inttoptr i64 %t35 to ptr
  %t37 = getelementptr i64, ptr %t36, i64 5
  %t38 = load i64, ptr %t37
  %t39 = call i64 @kern_string_byte(i64 %t34, i64 %t38)
  %t40 = icmp eq i64 %t39, 10
  %t41 = zext i1 %t40 to i64
  store i64 %t41, ptr %slot16
  br label %logic.30
logic.30:
  %t42 = load i64, ptr %slot16
  %t43 = icmp ne i64 %t42, 0
  br i1 %t43, label %then.44, label %else.45
then.44:
  %t47 = load i64, ptr %slot1
  %t48 = load i64, ptr %slot2
  %t49 = call i64 @kern_string_literal(ptr @.string.1046, i64 19)
  %t50 = call i64 @"k.Lexer.fail"(i64 %t47, i64 %t48, i64 %t49)
  br label %end.46
else.45:
  br label %end.46
end.46:
  %t51 = load i64, ptr %slot1
  %t52 = inttoptr i64 %t51 to ptr
  %t53 = getelementptr i64, ptr %t52, i64 0
  %t54 = load i64, ptr %t53
  %t55 = load i64, ptr %slot1
  %t56 = inttoptr i64 %t55 to ptr
  %t57 = getelementptr i64, ptr %t56, i64 5
  %t58 = load i64, ptr %t57
  %t59 = call i64 @kern_string_byte(i64 %t54, i64 %t58)
  store i64 %t59, ptr %slot60
  %t61 = load i64, ptr %slot60
  %t62 = icmp eq i64 %t61, 34
  %t63 = zext i1 %t62 to i64
  %t64 = icmp ne i64 %t63, 0
  br i1 %t64, label %then.65, label %else.66
then.65:
  %t68 = load i64, ptr %slot1
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 5
  %t71 = load i64, ptr %t70
  %t72 = add i64 %t71, 1
  %t73 = inttoptr i64 %t68 to ptr
  %t74 = getelementptr i64, ptr %t73, i64 5
  store i64 %t72, ptr %t74
  br label %done.14
else.66:
  br label %end.67
end.67:
  %t75 = load i64, ptr %slot60
  %t76 = icmp eq i64 %t75, 92
  %t77 = zext i1 %t76 to i64
  %t78 = icmp ne i64 %t77, 0
  br i1 %t78, label %then.79, label %else.80
then.79:
  %t82 = load i64, ptr %slot1
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = getelementptr i64, ptr %t83, i64 5
  %t85 = load i64, ptr %t84
  %t86 = add i64 %t85, 1
  %t87 = inttoptr i64 %t82 to ptr
  %t88 = getelementptr i64, ptr %t87, i64 5
  store i64 %t86, ptr %t88
  %t89 = load i64, ptr %slot1
  %t90 = load i64, ptr %slot1
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr i64, ptr %t91, i64 5
  %t93 = load i64, ptr %t92
  %t94 = call i64 @"k.Lexer.byte_at"(i64 %t89, i64 %t93)
  store i64 %t94, ptr %slot95
  %t96 = load i64, ptr %slot95
  %t97 = icmp eq i64 %t96, 110
  %t98 = zext i1 %t97 to i64
  %t99 = icmp ne i64 %t98, 0
  br i1 %t99, label %then.100, label %else.101
then.100:
  %t103 = load i64, ptr %slot4
  %t104 = call i64 @kern_character(i64 10)
  call void @kern_list_append(i64 %t103, i64 %t104)
  br label %end.102
else.101:
  %t105 = load i64, ptr %slot95
  %t106 = icmp eq i64 %t105, 116
  %t107 = zext i1 %t106 to i64
  %t108 = icmp ne i64 %t107, 0
  br i1 %t108, label %then.109, label %else.110
then.109:
  %t112 = load i64, ptr %slot4
  %t113 = call i64 @kern_character(i64 9)
  call void @kern_list_append(i64 %t112, i64 %t113)
  br label %end.111
else.110:
  %t114 = load i64, ptr %slot95
  %t115 = icmp eq i64 %t114, 92
  %t116 = zext i1 %t115 to i64
  %t117 = icmp ne i64 %t116, 0
  br i1 %t117, label %then.118, label %else.119
then.118:
  %t121 = load i64, ptr %slot4
  %t122 = call i64 @kern_string_literal(ptr @.string.1047, i64 1)
  call void @kern_list_append(i64 %t121, i64 %t122)
  br label %end.120
else.119:
  %t123 = load i64, ptr %slot95
  %t124 = icmp eq i64 %t123, 34
  %t125 = zext i1 %t124 to i64
  %t126 = icmp ne i64 %t125, 0
  br i1 %t126, label %then.127, label %else.128
then.127:
  %t130 = load i64, ptr %slot4
  %t131 = call i64 @kern_string_literal(ptr @.string.1048, i64 1)
  call void @kern_list_append(i64 %t130, i64 %t131)
  br label %end.129
else.128:
  %t132 = load i64, ptr %slot95
  %t133 = icmp eq i64 %t132, 48
  %t134 = zext i1 %t133 to i64
  %t135 = icmp ne i64 %t134, 0
  br i1 %t135, label %then.136, label %else.137
then.136:
  %t139 = load i64, ptr %slot4
  %t140 = call i64 @kern_character(i64 0)
  call void @kern_list_append(i64 %t139, i64 %t140)
  br label %end.138
else.137:
  %t141 = load i64, ptr %slot1
  %t142 = load i64, ptr %slot1
  %t143 = inttoptr i64 %t142 to ptr
  %t144 = getelementptr i64, ptr %t143, i64 5
  %t145 = load i64, ptr %t144
  %t146 = load i64, ptr %slot1
  %t147 = inttoptr i64 %t146 to ptr
  %t148 = getelementptr i64, ptr %t147, i64 7
  %t149 = load i64, ptr %t148
  %t150 = sub i64 %t145, %t149
  %t151 = add i64 %t150, 1
  %t152 = call i64 @kern_string_literal(ptr @.string.1049, i64 14)
  %t153 = call i64 @"k.Lexer.fail"(i64 %t141, i64 %t151, i64 %t152)
  br label %end.138
end.138:
  br label %end.129
end.129:
  br label %end.120
end.120:
  br label %end.111
end.111:
  br label %end.102
end.102:
  br label %end.81
else.80:
  %t154 = load i64, ptr %slot4
  %t155 = load i64, ptr %slot60
  %t156 = call i64 @kern_character(i64 %t155)
  call void @kern_list_append(i64 %t154, i64 %t156)
  br label %end.81
end.81:
  %t157 = load i64, ptr %slot1
  %t158 = inttoptr i64 %t157 to ptr
  %t159 = getelementptr i64, ptr %t158, i64 5
  %t160 = load i64, ptr %t159
  %t161 = add i64 %t160, 1
  %t162 = inttoptr i64 %t157 to ptr
  %t163 = getelementptr i64, ptr %t162, i64 5
  store i64 %t161, ptr %t163
  br label %while.12
done.14:
  %t164 = load i64, ptr %slot1
  %t165 = inttoptr i64 %t164 to ptr
  %t166 = getelementptr i64, ptr %t165, i64 2
  %t167 = load i64, ptr %t166
  %t168 = call i64 @kern_string_literal(ptr @.string.1050, i64 4)
  %t169 = load i64, ptr %slot4
  %t170 = call i64 @kern_string_literal(ptr @.string.1051, i64 0)
  %t171 = call i64 @kern_string_join(i64 %t169, i64 %t170)
  %t172 = load i64, ptr %slot1
  %t173 = inttoptr i64 %t172 to ptr
  %t174 = getelementptr i64, ptr %t173, i64 6
  %t175 = load i64, ptr %t174
  %t176 = load i64, ptr %slot2
  %t177 = call i64 @kern_allocate(i64 48)
  %t178 = inttoptr i64 %t177 to ptr
  %t179 = getelementptr i64, ptr %t178, i64 0
  store i64 %t168, ptr %t179
  %t180 = inttoptr i64 %t177 to ptr
  %t181 = getelementptr i64, ptr %t180, i64 1
  store i64 %t171, ptr %t181
  %t182 = inttoptr i64 %t177 to ptr
  %t183 = getelementptr i64, ptr %t182, i64 2
  store i64 0, ptr %t183
  %t184 = inttoptr i64 %t177 to ptr
  %t185 = getelementptr i64, ptr %t184, i64 3
  store i64 0, ptr %t185
  %t186 = inttoptr i64 %t177 to ptr
  %t187 = getelementptr i64, ptr %t186, i64 4
  store i64 %t175, ptr %t187
  %t188 = inttoptr i64 %t177 to ptr
  %t189 = getelementptr i64, ptr %t188, i64 5
  store i64 %t176, ptr %t189
  call void @kern_list_append(i64 %t167, i64 %t177)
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
  %slot63 = alloca i64
  %slot64 = alloca i64
  %slot66 = alloca i64
  %slot91 = alloca i64
  %slot99 = alloca i64
  %slot133 = alloca i64
  %slot134 = alloca i64
  %slot135 = alloca i64
  %slot171 = alloca i64
  %slot172 = alloca i64
  %slot179 = alloca i64
  %slot194 = alloca i64
  %slot195 = alloca i64
  %slot232 = alloca i64
  %slot264 = alloca i64
  %slot265 = alloca i64
  %slot274 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr i64, ptr %t4, i64 0
  %t6 = load i64, ptr %t5
  %t7 = load i64, ptr %slot1
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 5
  %t10 = load i64, ptr %t9
  %t11 = call i64 @kern_string_byte(i64 %t6, i64 %t10)
  store i64 %t11, ptr %slot12
  store i64 10, ptr %slot13
  %t14 = load i64, ptr %slot1
  %t15 = load i64, ptr %slot1
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 5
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
  %t54 = getelementptr i64, ptr %t53, i64 5
  %t55 = load i64, ptr %t54
  %t56 = add i64 %t55, 2
  %t57 = inttoptr i64 %t52 to ptr
  %t58 = getelementptr i64, ptr %t57, i64 5
  store i64 %t56, ptr %t58
  br label %end.44
else.43:
  br label %end.44
end.44:
  %t59 = load i64, ptr %slot1
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr i64, ptr %t60, i64 5
  %t62 = load i64, ptr %t61
  store i64 %t62, ptr %slot63
  store i64 0, ptr %slot64
  %t65 = call i64 @kern_list_new()
  store i64 %t65, ptr %slot66
  br label %while.67
while.67:
  %t70 = load i64, ptr %slot1
  %t71 = inttoptr i64 %t70 to ptr
  %t72 = getelementptr i64, ptr %t71, i64 5
  %t73 = load i64, ptr %t72
  %t74 = load i64, ptr %slot1
  %t75 = inttoptr i64 %t74 to ptr
  %t76 = getelementptr i64, ptr %t75, i64 0
  %t77 = load i64, ptr %t76
  %t78 = call i64 @kern_string_length(i64 %t77)
  %t79 = icmp slt i64 %t73, %t78
  %t80 = zext i1 %t79 to i64
  %t81 = icmp ne i64 %t80, 0
  br i1 %t81, label %body.68, label %done.69
body.68:
  %t82 = load i64, ptr %slot1
  %t83 = inttoptr i64 %t82 to ptr
  %t84 = getelementptr i64, ptr %t83, i64 0
  %t85 = load i64, ptr %t84
  %t86 = load i64, ptr %slot1
  %t87 = inttoptr i64 %t86 to ptr
  %t88 = getelementptr i64, ptr %t87, i64 5
  %t89 = load i64, ptr %t88
  %t90 = call i64 @kern_string_byte(i64 %t85, i64 %t89)
  store i64 %t90, ptr %slot91
  %t92 = load i64, ptr %slot1
  %t93 = load i64, ptr %slot1
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 5
  %t96 = load i64, ptr %t95
  %t97 = add i64 %t96, 1
  %t98 = call i64 @"k.Lexer.byte_at"(i64 %t92, i64 %t97)
  store i64 %t98, ptr %slot99
  %t100 = load i64, ptr %slot91
  %t101 = icmp eq i64 %t100, 95
  %t102 = zext i1 %t101 to i64
  %t103 = icmp ne i64 %t102, 0
  br i1 %t103, label %then.104, label %else.105
then.104:
  %t107 = load i64, ptr %slot1
  %t108 = inttoptr i64 %t107 to ptr
  %t109 = getelementptr i64, ptr %t108, i64 5
  %t110 = load i64, ptr %t109
  %t111 = add i64 %t110, 1
  %t112 = inttoptr i64 %t107 to ptr
  %t113 = getelementptr i64, ptr %t112, i64 5
  store i64 %t111, ptr %t113
  br label %end.106
else.105:
  %t114 = load i64, ptr %slot91
  %t115 = call i64 @"k.digit_value"(i64 %t114)
  %t116 = load i64, ptr %slot13
  %t117 = icmp slt i64 %t115, %t116
  %t118 = zext i1 %t117 to i64
  %t119 = icmp ne i64 %t118, 0
  br i1 %t119, label %then.120, label %else.121
then.120:
  %t123 = load i64, ptr %slot66
  %t124 = load i64, ptr %slot91
  %t125 = call i64 @kern_character(i64 %t124)
  call void @kern_list_append(i64 %t123, i64 %t125)
  %t126 = load i64, ptr %slot1
  %t127 = inttoptr i64 %t126 to ptr
  %t128 = getelementptr i64, ptr %t127, i64 5
  %t129 = load i64, ptr %t128
  %t130 = add i64 %t129, 1
  %t131 = inttoptr i64 %t126 to ptr
  %t132 = getelementptr i64, ptr %t131, i64 5
  store i64 %t130, ptr %t132
  br label %end.122
else.121:
  %t136 = load i64, ptr %slot13
  %t137 = icmp eq i64 %t136, 10
  %t138 = zext i1 %t137 to i64
  store i64 %t138, ptr %slot135
  %t139 = icmp ne i64 %t138, 0
  br i1 %t139, label %right.140, label %logic.141
right.140:
  %t142 = load i64, ptr %slot91
  %t143 = icmp eq i64 %t142, 46
  %t144 = zext i1 %t143 to i64
  store i64 %t144, ptr %slot135
  br label %logic.141
logic.141:
  %t145 = load i64, ptr %slot135
  store i64 %t145, ptr %slot134
  %t146 = icmp ne i64 %t145, 0
  br i1 %t146, label %right.147, label %logic.148
right.147:
  %t149 = load i64, ptr %slot64
  %t150 = xor i64 %t149, 1
  store i64 %t150, ptr %slot134
  br label %logic.148
logic.148:
  %t151 = load i64, ptr %slot134
  store i64 %t151, ptr %slot133
  %t152 = icmp ne i64 %t151, 0
  br i1 %t152, label %right.153, label %logic.154
right.153:
  %t155 = load i64, ptr %slot99
  %t156 = call i64 @"k.is_digit"(i64 %t155)
  store i64 %t156, ptr %slot133
  br label %logic.154
logic.154:
  %t157 = load i64, ptr %slot133
  %t158 = icmp ne i64 %t157, 0
  br i1 %t158, label %then.159, label %else.160
then.159:
  store i64 1, ptr %slot64
  %t162 = load i64, ptr %slot66
  %t163 = call i64 @kern_string_literal(ptr @.string.1052, i64 1)
  call void @kern_list_append(i64 %t162, i64 %t163)
  %t164 = load i64, ptr %slot1
  %t165 = inttoptr i64 %t164 to ptr
  %t166 = getelementptr i64, ptr %t165, i64 5
  %t167 = load i64, ptr %t166
  %t168 = add i64 %t167, 1
  %t169 = inttoptr i64 %t164 to ptr
  %t170 = getelementptr i64, ptr %t169, i64 5
  store i64 %t168, ptr %t170
  br label %end.161
else.160:
  %t173 = load i64, ptr %slot13
  %t174 = icmp eq i64 %t173, 10
  %t175 = zext i1 %t174 to i64
  store i64 %t175, ptr %slot172
  %t176 = icmp ne i64 %t175, 0
  br i1 %t176, label %right.177, label %logic.178
right.177:
  %t180 = load i64, ptr %slot91
  %t181 = icmp eq i64 %t180, 101
  %t182 = zext i1 %t181 to i64
  store i64 %t182, ptr %slot179
  %t183 = icmp ne i64 %t182, 0
  br i1 %t183, label %logic.185, label %right.184
right.184:
  %t186 = load i64, ptr %slot91
  %t187 = icmp eq i64 %t186, 69
  %t188 = zext i1 %t187 to i64
  store i64 %t188, ptr %slot179
  br label %logic.185
logic.185:
  %t189 = load i64, ptr %slot179
  store i64 %t189, ptr %slot172
  br label %logic.178
logic.178:
  %t190 = load i64, ptr %slot172
  store i64 %t190, ptr %slot171
  %t191 = icmp ne i64 %t190, 0
  br i1 %t191, label %right.192, label %logic.193
right.192:
  %t196 = load i64, ptr %slot99
  %t197 = call i64 @"k.is_digit"(i64 %t196)
  store i64 %t197, ptr %slot195
  %t198 = icmp ne i64 %t197, 0
  br i1 %t198, label %logic.200, label %right.199
right.199:
  %t201 = load i64, ptr %slot99
  %t202 = icmp eq i64 %t201, 45
  %t203 = zext i1 %t202 to i64
  store i64 %t203, ptr %slot195
  br label %logic.200
logic.200:
  %t204 = load i64, ptr %slot195
  store i64 %t204, ptr %slot194
  %t205 = icmp ne i64 %t204, 0
  br i1 %t205, label %logic.207, label %right.206
right.206:
  %t208 = load i64, ptr %slot99
  %t209 = icmp eq i64 %t208, 43
  %t210 = zext i1 %t209 to i64
  store i64 %t210, ptr %slot194
  br label %logic.207
logic.207:
  %t211 = load i64, ptr %slot194
  store i64 %t211, ptr %slot171
  br label %logic.193
logic.193:
  %t212 = load i64, ptr %slot171
  %t213 = icmp ne i64 %t212, 0
  br i1 %t213, label %then.214, label %else.215
then.214:
  store i64 1, ptr %slot64
  %t217 = load i64, ptr %slot66
  %t218 = call i64 @kern_string_literal(ptr @.string.1053, i64 1)
  call void @kern_list_append(i64 %t217, i64 %t218)
  %t219 = load i64, ptr %slot66
  %t220 = load i64, ptr %slot99
  %t221 = call i64 @kern_character(i64 %t220)
  call void @kern_list_append(i64 %t219, i64 %t221)
  %t222 = load i64, ptr %slot1
  %t223 = inttoptr i64 %t222 to ptr
  %t224 = getelementptr i64, ptr %t223, i64 5
  %t225 = load i64, ptr %t224
  %t226 = add i64 %t225, 2
  %t227 = inttoptr i64 %t222 to ptr
  %t228 = getelementptr i64, ptr %t227, i64 5
  store i64 %t226, ptr %t228
  br label %end.216
else.215:
  br label %done.69
end.216:
  br label %end.161
end.161:
  br label %end.122
end.122:
  br label %end.106
end.106:
  br label %while.67
done.69:
  %t229 = load i64, ptr %slot66
  %t230 = call i64 @kern_string_literal(ptr @.string.1054, i64 0)
  %t231 = call i64 @kern_string_join(i64 %t229, i64 %t230)
  store i64 %t231, ptr %slot232
  %t233 = load i64, ptr %slot64
  %t234 = icmp ne i64 %t233, 0
  br i1 %t234, label %then.235, label %else.236
then.235:
  %t238 = load i64, ptr %slot1
  %t239 = inttoptr i64 %t238 to ptr
  %t240 = getelementptr i64, ptr %t239, i64 2
  %t241 = load i64, ptr %t240
  %t242 = call i64 @kern_string_literal(ptr @.string.1055, i64 5)
  %t243 = call i64 @kern_string_literal(ptr @.string.1056, i64 0)
  %t244 = load i64, ptr %slot232
  %t245 = call i64 @kern_parse_float(i64 %t244)
  %t246 = load i64, ptr %slot1
  %t247 = inttoptr i64 %t246 to ptr
  %t248 = getelementptr i64, ptr %t247, i64 6
  %t249 = load i64, ptr %t248
  %t250 = load i64, ptr %slot2
  %t251 = call i64 @kern_allocate(i64 48)
  %t252 = inttoptr i64 %t251 to ptr
  %t253 = getelementptr i64, ptr %t252, i64 0
  store i64 %t242, ptr %t253
  %t254 = inttoptr i64 %t251 to ptr
  %t255 = getelementptr i64, ptr %t254, i64 1
  store i64 %t243, ptr %t255
  %t256 = inttoptr i64 %t251 to ptr
  %t257 = getelementptr i64, ptr %t256, i64 2
  store i64 0, ptr %t257
  %t258 = inttoptr i64 %t251 to ptr
  %t259 = getelementptr i64, ptr %t258, i64 3
  store i64 %t245, ptr %t259
  %t260 = inttoptr i64 %t251 to ptr
  %t261 = getelementptr i64, ptr %t260, i64 4
  store i64 %t249, ptr %t261
  %t262 = inttoptr i64 %t251 to ptr
  %t263 = getelementptr i64, ptr %t262, i64 5
  store i64 %t250, ptr %t263
  call void @kern_list_append(i64 %t241, i64 %t251)
  ret i64 0
else.236:
  br label %end.237
end.237:
  store i64 0, ptr %slot264
  %t266 = load i64, ptr %slot232
  %t267 = call i64 @kern_string_length(i64 %t266)
  store i64 0, ptr %slot265
  br label %for.268
for.268:
  %t272 = load i64, ptr %slot265
  %t273 = icmp slt i64 %t272, %t267
  br i1 %t273, label %body.269, label %done.271
body.269:
  store i64 %t272, ptr %slot274
  %t275 = load i64, ptr %slot264
  %t276 = load i64, ptr %slot13
  %t277 = mul i64 %t275, %t276
  %t278 = load i64, ptr %slot232
  %t279 = load i64, ptr %slot274
  %t280 = call i64 @kern_string_byte(i64 %t278, i64 %t279)
  %t281 = call i64 @"k.digit_value"(i64 %t280)
  %t282 = add i64 %t277, %t281
  store i64 %t282, ptr %slot264
  br label %step.270
step.270:
  %t283 = load i64, ptr %slot265
  %t284 = add i64 %t283, 1
  store i64 %t284, ptr %slot265
  br label %for.268
done.271:
  %t285 = load i64, ptr %slot1
  %t286 = inttoptr i64 %t285 to ptr
  %t287 = getelementptr i64, ptr %t286, i64 2
  %t288 = load i64, ptr %t287
  %t289 = call i64 @kern_string_literal(ptr @.string.1057, i64 7)
  %t290 = call i64 @kern_string_literal(ptr @.string.1058, i64 0)
  %t291 = load i64, ptr %slot264
  %t292 = load i64, ptr %slot1
  %t293 = inttoptr i64 %t292 to ptr
  %t294 = getelementptr i64, ptr %t293, i64 6
  %t295 = load i64, ptr %t294
  %t296 = load i64, ptr %slot2
  %t297 = call i64 @kern_allocate(i64 48)
  %t298 = inttoptr i64 %t297 to ptr
  %t299 = getelementptr i64, ptr %t298, i64 0
  store i64 %t289, ptr %t299
  %t300 = inttoptr i64 %t297 to ptr
  %t301 = getelementptr i64, ptr %t300, i64 1
  store i64 %t290, ptr %t301
  %t302 = inttoptr i64 %t297 to ptr
  %t303 = getelementptr i64, ptr %t302, i64 2
  store i64 %t291, ptr %t303
  %t304 = inttoptr i64 %t297 to ptr
  %t305 = getelementptr i64, ptr %t304, i64 3
  store i64 0, ptr %t305
  %t306 = inttoptr i64 %t297 to ptr
  %t307 = getelementptr i64, ptr %t306, i64 4
  store i64 %t295, ptr %t307
  %t308 = inttoptr i64 %t297 to ptr
  %t309 = getelementptr i64, ptr %t308, i64 5
  store i64 %t296, ptr %t309
  call void @kern_list_append(i64 %t288, i64 %t297)
  ret i64 0
}

define internal i64 @"k.Lexer.word"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot7 = alloca i64
  %slot32 = alloca i64
  %slot33 = alloca i64
  %slot64 = alloca i64
  %slot66 = alloca i64
  %slot67 = alloca i64
  %slot77 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = getelementptr i64, ptr %t4, i64 5
  %t6 = load i64, ptr %t5
  store i64 %t6, ptr %slot7
  br label %while.8
while.8:
  %t11 = load i64, ptr %slot1
  %t12 = inttoptr i64 %t11 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 5
  %t14 = load i64, ptr %t13
  %t15 = load i64, ptr %slot1
  %t16 = inttoptr i64 %t15 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 0
  %t18 = load i64, ptr %t17
  %t19 = call i64 @kern_string_length(i64 %t18)
  %t20 = icmp slt i64 %t14, %t19
  %t21 = zext i1 %t20 to i64
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %body.9, label %done.10
body.9:
  %t23 = load i64, ptr %slot1
  %t24 = inttoptr i64 %t23 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 0
  %t26 = load i64, ptr %t25
  %t27 = load i64, ptr %slot1
  %t28 = inttoptr i64 %t27 to ptr
  %t29 = getelementptr i64, ptr %t28, i64 5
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
  %t49 = getelementptr i64, ptr %t48, i64 5
  %t50 = load i64, ptr %t49
  %t51 = add i64 %t50, 1
  %t52 = inttoptr i64 %t47 to ptr
  %t53 = getelementptr i64, ptr %t52, i64 5
  store i64 %t51, ptr %t53
  br label %while.8
done.10:
  %t54 = load i64, ptr %slot1
  %t55 = inttoptr i64 %t54 to ptr
  %t56 = getelementptr i64, ptr %t55, i64 0
  %t57 = load i64, ptr %t56
  %t58 = load i64, ptr %slot7
  %t59 = load i64, ptr %slot1
  %t60 = inttoptr i64 %t59 to ptr
  %t61 = getelementptr i64, ptr %t60, i64 5
  %t62 = load i64, ptr %t61
  %t63 = call i64 @kern_string_slice(i64 %t57, i64 %t58, i64 %t62)
  store i64 %t63, ptr %slot64
  %t65 = call i64 @kern_string_literal(ptr @.string.1059, i64 10)
  store i64 %t65, ptr %slot66
  %t68 = load i64, ptr @"constant.keywords"
  store i64 0, ptr %slot67
  %t69 = call i64 @kern_list_length(i64 %t68)
  br label %for.70
for.70:
  %t74 = load i64, ptr %slot67
  %t75 = icmp slt i64 %t74, %t69
  br i1 %t75, label %body.71, label %done.73
body.71:
  %t76 = call i64 @kern_list_get(i64 %t68, i64 %t74)
  store i64 %t76, ptr %slot77
  %t78 = load i64, ptr %slot77
  %t79 = load i64, ptr %slot64
  %t80 = call i64 @kern_string_compare(i64 %t78, i64 %t79)
  %t81 = icmp eq i64 %t80, 0
  %t82 = zext i1 %t81 to i64
  %t83 = icmp ne i64 %t82, 0
  br i1 %t83, label %then.84, label %else.85
then.84:
  %t87 = call i64 @kern_string_literal(ptr @.string.1060, i64 7)
  store i64 %t87, ptr %slot66
  br label %end.86
else.85:
  br label %end.86
end.86:
  br label %step.72
step.72:
  %t88 = load i64, ptr %slot67
  %t89 = add i64 %t88, 1
  store i64 %t89, ptr %slot67
  br label %for.70
done.73:
  %t90 = load i64, ptr %slot1
  %t91 = inttoptr i64 %t90 to ptr
  %t92 = getelementptr i64, ptr %t91, i64 2
  %t93 = load i64, ptr %t92
  %t94 = load i64, ptr %slot66
  %t95 = load i64, ptr %slot64
  %t96 = load i64, ptr %slot1
  %t97 = inttoptr i64 %t96 to ptr
  %t98 = getelementptr i64, ptr %t97, i64 6
  %t99 = load i64, ptr %t98
  %t100 = load i64, ptr %slot2
  %t101 = call i64 @kern_allocate(i64 48)
  %t102 = inttoptr i64 %t101 to ptr
  %t103 = getelementptr i64, ptr %t102, i64 0
  store i64 %t94, ptr %t103
  %t104 = inttoptr i64 %t101 to ptr
  %t105 = getelementptr i64, ptr %t104, i64 1
  store i64 %t95, ptr %t105
  %t106 = inttoptr i64 %t101 to ptr
  %t107 = getelementptr i64, ptr %t106, i64 2
  store i64 0, ptr %t107
  %t108 = inttoptr i64 %t101 to ptr
  %t109 = getelementptr i64, ptr %t108, i64 3
  store i64 0, ptr %t109
  %t110 = inttoptr i64 %t101 to ptr
  %t111 = getelementptr i64, ptr %t110, i64 4
  store i64 %t99, ptr %t111
  %t112 = inttoptr i64 %t101 to ptr
  %t113 = getelementptr i64, ptr %t112, i64 5
  store i64 %t100, ptr %t113
  call void @kern_list_append(i64 %t93, i64 %t101)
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
  %slot79 = alloca i64
  %slot80 = alloca i64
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
  %t16 = getelementptr i64, ptr %t15, i64 5
  %t17 = load i64, ptr %t16
  %t18 = load i64, ptr %slot13
  %t19 = call i64 @kern_string_length(i64 %t18)
  %t20 = add i64 %t17, %t19
  store i64 %t20, ptr %slot21
  %t23 = load i64, ptr %slot21
  %t24 = load i64, ptr %slot1
  %t25 = inttoptr i64 %t24 to ptr
  %t26 = getelementptr i64, ptr %t25, i64 0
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
  %t36 = getelementptr i64, ptr %t35, i64 0
  %t37 = load i64, ptr %t36
  %t38 = load i64, ptr %slot1
  %t39 = inttoptr i64 %t38 to ptr
  %t40 = getelementptr i64, ptr %t39, i64 5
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
  %t55 = call i64 @kern_string_literal(ptr @.string.1061, i64 1)
  %t56 = call i64 @kern_string_compare(i64 %t54, i64 %t55)
  %t57 = icmp eq i64 %t56, 0
  %t58 = zext i1 %t57 to i64
  store i64 %t58, ptr %slot53
  %t59 = icmp ne i64 %t58, 0
  br i1 %t59, label %logic.61, label %right.60
right.60:
  %t62 = load i64, ptr %slot13
  %t63 = call i64 @kern_string_literal(ptr @.string.1062, i64 1)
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
  %t74 = getelementptr i64, ptr %t73, i64 4
  %t75 = load i64, ptr %t74
  %t76 = add i64 %t75, 1
  %t77 = inttoptr i64 %t72 to ptr
  %t78 = getelementptr i64, ptr %t77, i64 4
  store i64 %t76, ptr %t78
  br label %end.71
else.70:
  br label %end.71
end.71:
  %t81 = load i64, ptr %slot13
  %t82 = call i64 @kern_string_literal(ptr @.string.1063, i64 1)
  %t83 = call i64 @kern_string_compare(i64 %t81, i64 %t82)
  %t84 = icmp eq i64 %t83, 0
  %t85 = zext i1 %t84 to i64
  store i64 %t85, ptr %slot80
  %t86 = icmp ne i64 %t85, 0
  br i1 %t86, label %logic.88, label %right.87
right.87:
  %t89 = load i64, ptr %slot13
  %t90 = call i64 @kern_string_literal(ptr @.string.1064, i64 1)
  %t91 = call i64 @kern_string_compare(i64 %t89, i64 %t90)
  %t92 = icmp eq i64 %t91, 0
  %t93 = zext i1 %t92 to i64
  store i64 %t93, ptr %slot80
  br label %logic.88
logic.88:
  %t94 = load i64, ptr %slot80
  store i64 %t94, ptr %slot79
  %t95 = icmp ne i64 %t94, 0
  br i1 %t95, label %right.96, label %logic.97
right.96:
  %t98 = load i64, ptr %slot1
  %t99 = inttoptr i64 %t98 to ptr
  %t100 = getelementptr i64, ptr %t99, i64 4
  %t101 = load i64, ptr %t100
  %t102 = icmp sgt i64 %t101, 0
  %t103 = zext i1 %t102 to i64
  store i64 %t103, ptr %slot79
  br label %logic.97
logic.97:
  %t104 = load i64, ptr %slot79
  %t105 = icmp ne i64 %t104, 0
  br i1 %t105, label %then.106, label %else.107
then.106:
  %t109 = load i64, ptr %slot1
  %t110 = inttoptr i64 %t109 to ptr
  %t111 = getelementptr i64, ptr %t110, i64 4
  %t112 = load i64, ptr %t111
  %t113 = sub i64 %t112, 1
  %t114 = inttoptr i64 %t109 to ptr
  %t115 = getelementptr i64, ptr %t114, i64 4
  store i64 %t113, ptr %t115
  br label %end.108
else.107:
  br label %end.108
end.108:
  %t116 = load i64, ptr %slot1
  %t117 = inttoptr i64 %t116 to ptr
  %t118 = getelementptr i64, ptr %t117, i64 2
  %t119 = load i64, ptr %t118
  %t120 = call i64 @kern_string_literal(ptr @.string.1065, i64 8)
  %t121 = load i64, ptr %slot13
  %t122 = load i64, ptr %slot1
  %t123 = inttoptr i64 %t122 to ptr
  %t124 = getelementptr i64, ptr %t123, i64 6
  %t125 = load i64, ptr %t124
  %t126 = load i64, ptr %slot2
  %t127 = call i64 @kern_allocate(i64 48)
  %t128 = inttoptr i64 %t127 to ptr
  %t129 = getelementptr i64, ptr %t128, i64 0
  store i64 %t120, ptr %t129
  %t130 = inttoptr i64 %t127 to ptr
  %t131 = getelementptr i64, ptr %t130, i64 1
  store i64 %t121, ptr %t131
  %t132 = inttoptr i64 %t127 to ptr
  %t133 = getelementptr i64, ptr %t132, i64 2
  store i64 0, ptr %t133
  %t134 = inttoptr i64 %t127 to ptr
  %t135 = getelementptr i64, ptr %t134, i64 3
  store i64 0, ptr %t135
  %t136 = inttoptr i64 %t127 to ptr
  %t137 = getelementptr i64, ptr %t136, i64 4
  store i64 %t125, ptr %t137
  %t138 = inttoptr i64 %t127 to ptr
  %t139 = getelementptr i64, ptr %t138, i64 5
  store i64 %t126, ptr %t139
  call void @kern_list_append(i64 %t119, i64 %t127)
  %t140 = load i64, ptr %slot21
  %t141 = load i64, ptr %slot1
  %t142 = inttoptr i64 %t141 to ptr
  %t143 = getelementptr i64, ptr %t142, i64 5
  %t144 = load i64, ptr %t143
  %t145 = inttoptr i64 %t141 to ptr
  %t146 = getelementptr i64, ptr %t145, i64 5
  store i64 %t140, ptr %t146
  ret i64 0
else.51:
  br label %end.52
end.52:
  br label %step.8
step.8:
  %t147 = load i64, ptr %slot3
  %t148 = add i64 %t147, 1
  store i64 %t148, ptr %slot3
  br label %for.6
done.9:
  %t149 = load i64, ptr %slot1
  %t150 = load i64, ptr %slot2
  %t151 = call i64 @kern_string_literal(ptr @.string.1066, i64 22)
  %t152 = load i64, ptr %slot1
  %t153 = inttoptr i64 %t152 to ptr
  %t154 = getelementptr i64, ptr %t153, i64 0
  %t155 = load i64, ptr %t154
  %t156 = load i64, ptr %slot1
  %t157 = inttoptr i64 %t156 to ptr
  %t158 = getelementptr i64, ptr %t157, i64 5
  %t159 = load i64, ptr %t158
  %t160 = call i64 @kern_string_byte(i64 %t155, i64 %t159)
  %t161 = call i64 @kern_character(i64 %t160)
  %t162 = call i64 @kern_string_concat(i64 %t151, i64 %t161)
  %t163 = call i64 @kern_string_literal(ptr @.string.1067, i64 1)
  %t164 = call i64 @kern_string_concat(i64 %t162, i64 %t163)
  %t165 = call i64 @"k.Lexer.fail"(i64 %t149, i64 %t150, i64 %t164)
  ret i64 0
}

define internal i64 @"k.Lexer.run"(i64 %p0) {
entry:
  %slot1 = alloca i64
  %slot17 = alloca i64
  %slot67 = alloca i64
  %slot78 = alloca i64
  %slot116 = alloca i64
  %slot148 = alloca i64
  %slot216 = alloca i64
  %slot217 = alloca i64
  %slot218 = alloca i64
  store i64 %p0, ptr %slot1
  br label %while.2
while.2:
  %t5 = load i64, ptr %slot1
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = getelementptr i64, ptr %t6, i64 5
  %t8 = load i64, ptr %t7
  %t9 = load i64, ptr %slot1
  %t10 = inttoptr i64 %t9 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 0
  %t12 = load i64, ptr %t11
  %t13 = call i64 @kern_string_length(i64 %t12)
  %t14 = icmp sle i64 %t8, %t13
  %t15 = zext i1 %t14 to i64
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %body.3, label %done.4
body.3:
  %t18 = load i64, ptr %slot1
  %t19 = inttoptr i64 %t18 to ptr
  %t20 = getelementptr i64, ptr %t19, i64 8
  %t21 = load i64, ptr %t20
  store i64 %t21, ptr %slot17
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %right.23, label %logic.24
right.23:
  %t25 = load i64, ptr %slot1
  %t26 = inttoptr i64 %t25 to ptr
  %t27 = getelementptr i64, ptr %t26, i64 4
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
  %t45 = getelementptr i64, ptr %t44, i64 5
  %t46 = load i64, ptr %t45
  %t47 = load i64, ptr %slot1
  %t48 = inttoptr i64 %t47 to ptr
  %t49 = getelementptr i64, ptr %t48, i64 0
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
  %t60 = getelementptr i64, ptr %t59, i64 0
  %t61 = load i64, ptr %t60
  %t62 = load i64, ptr %slot1
  %t63 = inttoptr i64 %t62 to ptr
  %t64 = getelementptr i64, ptr %t63, i64 5
  %t65 = load i64, ptr %t64
  %t66 = call i64 @kern_string_byte(i64 %t61, i64 %t65)
  store i64 %t66, ptr %slot67
  %t68 = load i64, ptr %slot1
  %t69 = inttoptr i64 %t68 to ptr
  %t70 = getelementptr i64, ptr %t69, i64 5
  %t71 = load i64, ptr %t70
  %t72 = load i64, ptr %slot1
  %t73 = inttoptr i64 %t72 to ptr
  %t74 = getelementptr i64, ptr %t73, i64 7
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
  %t88 = getelementptr i64, ptr %t87, i64 5
  %t89 = load i64, ptr %t88
  %t90 = add i64 %t89, 1
  %t91 = inttoptr i64 %t86 to ptr
  %t92 = getelementptr i64, ptr %t91, i64 5
  store i64 %t90, ptr %t92
  %t93 = load i64, ptr %slot1
  %t94 = inttoptr i64 %t93 to ptr
  %t95 = getelementptr i64, ptr %t94, i64 6
  %t96 = load i64, ptr %t95
  %t97 = add i64 %t96, 1
  %t98 = inttoptr i64 %t93 to ptr
  %t99 = getelementptr i64, ptr %t98, i64 6
  store i64 %t97, ptr %t99
  %t100 = load i64, ptr %slot1
  %t101 = inttoptr i64 %t100 to ptr
  %t102 = getelementptr i64, ptr %t101, i64 5
  %t103 = load i64, ptr %t102
  %t104 = load i64, ptr %slot1
  %t105 = inttoptr i64 %t104 to ptr
  %t106 = getelementptr i64, ptr %t105, i64 7
  %t107 = load i64, ptr %t106
  %t108 = inttoptr i64 %t104 to ptr
  %t109 = getelementptr i64, ptr %t108, i64 7
  store i64 %t103, ptr %t109
  %t110 = load i64, ptr %slot1
  %t111 = inttoptr i64 %t110 to ptr
  %t112 = getelementptr i64, ptr %t111, i64 8
  %t113 = load i64, ptr %t112
  %t114 = inttoptr i64 %t110 to ptr
  %t115 = getelementptr i64, ptr %t114, i64 8
  store i64 1, ptr %t115
  br label %end.85
else.84:
  %t117 = load i64, ptr %slot67
  %t118 = icmp eq i64 %t117, 32
  %t119 = zext i1 %t118 to i64
  store i64 %t119, ptr %slot116
  %t120 = icmp ne i64 %t119, 0
  br i1 %t120, label %logic.122, label %right.121
right.121:
  %t123 = load i64, ptr %slot67
  %t124 = icmp eq i64 %t123, 13
  %t125 = zext i1 %t124 to i64
  store i64 %t125, ptr %slot116
  br label %logic.122
logic.122:
  %t126 = load i64, ptr %slot116
  %t127 = icmp ne i64 %t126, 0
  br i1 %t127, label %then.128, label %else.129
then.128:
  %t131 = load i64, ptr %slot1
  %t132 = inttoptr i64 %t131 to ptr
  %t133 = getelementptr i64, ptr %t132, i64 5
  %t134 = load i64, ptr %t133
  %t135 = add i64 %t134, 1
  %t136 = inttoptr i64 %t131 to ptr
  %t137 = getelementptr i64, ptr %t136, i64 5
  store i64 %t135, ptr %t137
  br label %end.130
else.129:
  %t138 = load i64, ptr %slot67
  %t139 = icmp eq i64 %t138, 35
  %t140 = zext i1 %t139 to i64
  %t141 = icmp ne i64 %t140, 0
  br i1 %t141, label %then.142, label %else.143
then.142:
  br label %while.145
while.145:
  %t149 = load i64, ptr %slot1
  %t150 = inttoptr i64 %t149 to ptr
  %t151 = getelementptr i64, ptr %t150, i64 5
  %t152 = load i64, ptr %t151
  %t153 = load i64, ptr %slot1
  %t154 = inttoptr i64 %t153 to ptr
  %t155 = getelementptr i64, ptr %t154, i64 0
  %t156 = load i64, ptr %t155
  %t157 = call i64 @kern_string_length(i64 %t156)
  %t158 = icmp slt i64 %t152, %t157
  %t159 = zext i1 %t158 to i64
  store i64 %t159, ptr %slot148
  %t160 = icmp ne i64 %t159, 0
  br i1 %t160, label %right.161, label %logic.162
right.161:
  %t163 = load i64, ptr %slot1
  %t164 = inttoptr i64 %t163 to ptr
  %t165 = getelementptr i64, ptr %t164, i64 0
  %t166 = load i64, ptr %t165
  %t167 = load i64, ptr %slot1
  %t168 = inttoptr i64 %t167 to ptr
  %t169 = getelementptr i64, ptr %t168, i64 5
  %t170 = load i64, ptr %t169
  %t171 = call i64 @kern_string_byte(i64 %t166, i64 %t170)
  %t172 = icmp ne i64 %t171, 10
  %t173 = zext i1 %t172 to i64
  store i64 %t173, ptr %slot148
  br label %logic.162
logic.162:
  %t174 = load i64, ptr %slot148
  %t175 = icmp ne i64 %t174, 0
  br i1 %t175, label %body.146, label %done.147
body.146:
  %t176 = load i64, ptr %slot1
  %t177 = inttoptr i64 %t176 to ptr
  %t178 = getelementptr i64, ptr %t177, i64 5
  %t179 = load i64, ptr %t178
  %t180 = add i64 %t179, 1
  %t181 = inttoptr i64 %t176 to ptr
  %t182 = getelementptr i64, ptr %t181, i64 5
  store i64 %t180, ptr %t182
  br label %while.145
done.147:
  br label %end.144
else.143:
  %t183 = load i64, ptr %slot67
  %t184 = icmp eq i64 %t183, 34
  %t185 = zext i1 %t184 to i64
  %t186 = icmp ne i64 %t185, 0
  br i1 %t186, label %then.187, label %else.188
then.187:
  %t190 = load i64, ptr %slot1
  %t191 = load i64, ptr %slot78
  %t192 = call i64 @"k.Lexer.string_literal"(i64 %t190, i64 %t191)
  br label %end.189
else.188:
  %t193 = load i64, ptr %slot67
  %t194 = call i64 @"k.is_digit"(i64 %t193)
  %t195 = icmp ne i64 %t194, 0
  br i1 %t195, label %then.196, label %else.197
then.196:
  %t199 = load i64, ptr %slot1
  %t200 = load i64, ptr %slot78
  %t201 = call i64 @"k.Lexer.number"(i64 %t199, i64 %t200)
  br label %end.198
else.197:
  %t202 = load i64, ptr %slot67
  %t203 = call i64 @"k.is_letter"(i64 %t202)
  %t204 = icmp ne i64 %t203, 0
  br i1 %t204, label %then.205, label %else.206
then.205:
  %t208 = load i64, ptr %slot1
  %t209 = load i64, ptr %slot78
  %t210 = call i64 @"k.Lexer.word"(i64 %t208, i64 %t209)
  br label %end.207
else.206:
  %t211 = load i64, ptr %slot1
  %t212 = load i64, ptr %slot78
  %t213 = call i64 @"k.Lexer.operator"(i64 %t211, i64 %t212)
  br label %end.207
end.207:
  br label %end.198
end.198:
  br label %end.189
end.189:
  br label %end.144
end.144:
  br label %end.130
end.130:
  br label %end.85
end.85:
  br label %while.2
done.4:
  %t214 = load i64, ptr %slot1
  %t215 = call i64 @"k.Lexer.last_kind"(i64 %t214)
  store i64 %t215, ptr %slot216
  %t219 = load i64, ptr %slot1
  %t220 = inttoptr i64 %t219 to ptr
  %t221 = getelementptr i64, ptr %t220, i64 2
  %t222 = load i64, ptr %t221
  %t223 = call i64 @kern_list_length(i64 %t222)
  %t224 = icmp sgt i64 %t223, 0
  %t225 = zext i1 %t224 to i64
  store i64 %t225, ptr %slot218
  %t226 = icmp ne i64 %t225, 0
  br i1 %t226, label %right.227, label %logic.228
right.227:
  %t229 = load i64, ptr %slot216
  %t230 = call i64 @kern_string_literal(ptr @.string.1068, i64 7)
  %t231 = call i64 @kern_string_compare(i64 %t229, i64 %t230)
  %t232 = icmp ne i64 %t231, 0
  %t233 = zext i1 %t232 to i64
  store i64 %t233, ptr %slot218
  br label %logic.228
logic.228:
  %t234 = load i64, ptr %slot218
  store i64 %t234, ptr %slot217
  %t235 = icmp ne i64 %t234, 0
  br i1 %t235, label %right.236, label %logic.237
right.236:
  %t238 = load i64, ptr %slot216
  %t239 = call i64 @kern_string_literal(ptr @.string.1069, i64 6)
  %t240 = call i64 @kern_string_compare(i64 %t238, i64 %t239)
  %t241 = icmp ne i64 %t240, 0
  %t242 = zext i1 %t241 to i64
  store i64 %t242, ptr %slot217
  br label %logic.237
logic.237:
  %t243 = load i64, ptr %slot217
  %t244 = icmp ne i64 %t243, 0
  br i1 %t244, label %then.245, label %else.246
then.245:
  %t248 = load i64, ptr %slot1
  %t249 = inttoptr i64 %t248 to ptr
  %t250 = getelementptr i64, ptr %t249, i64 2
  %t251 = load i64, ptr %t250
  %t252 = call i64 @kern_string_literal(ptr @.string.1070, i64 7)
  %t253 = call i64 @kern_string_literal(ptr @.string.1071, i64 0)
  %t254 = load i64, ptr %slot1
  %t255 = inttoptr i64 %t254 to ptr
  %t256 = getelementptr i64, ptr %t255, i64 6
  %t257 = load i64, ptr %t256
  %t258 = call i64 @kern_allocate(i64 48)
  %t259 = inttoptr i64 %t258 to ptr
  %t260 = getelementptr i64, ptr %t259, i64 0
  store i64 %t252, ptr %t260
  %t261 = inttoptr i64 %t258 to ptr
  %t262 = getelementptr i64, ptr %t261, i64 1
  store i64 %t253, ptr %t262
  %t263 = inttoptr i64 %t258 to ptr
  %t264 = getelementptr i64, ptr %t263, i64 2
  store i64 0, ptr %t264
  %t265 = inttoptr i64 %t258 to ptr
  %t266 = getelementptr i64, ptr %t265, i64 3
  store i64 0, ptr %t266
  %t267 = inttoptr i64 %t258 to ptr
  %t268 = getelementptr i64, ptr %t267, i64 4
  store i64 %t257, ptr %t268
  %t269 = inttoptr i64 %t258 to ptr
  %t270 = getelementptr i64, ptr %t269, i64 5
  store i64 1, ptr %t270
  call void @kern_list_append(i64 %t251, i64 %t258)
  br label %end.247
else.246:
  br label %end.247
end.247:
  br label %while.271
while.271:
  %t274 = load i64, ptr %slot1
  %t275 = inttoptr i64 %t274 to ptr
  %t276 = getelementptr i64, ptr %t275, i64 3
  %t277 = load i64, ptr %t276
  %t278 = call i64 @kern_list_length(i64 %t277)
  %t279 = icmp sgt i64 %t278, 1
  %t280 = zext i1 %t279 to i64
  %t281 = icmp ne i64 %t280, 0
  br i1 %t281, label %body.272, label %done.273
body.272:
  %t282 = load i64, ptr %slot1
  %t283 = inttoptr i64 %t282 to ptr
  %t284 = getelementptr i64, ptr %t283, i64 3
  %t285 = load i64, ptr %t284
  %t286 = call i64 @kern_list_pop(i64 %t285)
  %t287 = load i64, ptr %slot1
  %t288 = call i64 @kern_string_literal(ptr @.string.1072, i64 6)
  %t289 = call i64 @"k.Lexer.add"(i64 %t287, i64 %t288, i64 1)
  br label %while.271
done.273:
  %t290 = load i64, ptr %slot1
  %t291 = call i64 @kern_string_literal(ptr @.string.1073, i64 3)
  %t292 = call i64 @"k.Lexer.add"(i64 %t290, i64 %t291, i64 1)
  ret i64 0
}

define internal i64 @"k.tokenize"(i64 %p0, i64 %p1) {
entry:
  %slot1 = alloca i64
  %slot2 = alloca i64
  %slot26 = alloca i64
  store i64 %p0, ptr %slot1
  store i64 %p1, ptr %slot2
  %t3 = load i64, ptr %slot1
  %t4 = load i64, ptr %slot2
  %t5 = call i64 @kern_list_new()
  %t6 = call i64 @kern_list_new()
  call void @kern_list_append(i64 %t6, i64 0)
  %t7 = call i64 @kern_allocate(i64 72)
  %t8 = inttoptr i64 %t7 to ptr
  %t9 = getelementptr i64, ptr %t8, i64 0
  store i64 %t3, ptr %t9
  %t10 = inttoptr i64 %t7 to ptr
  %t11 = getelementptr i64, ptr %t10, i64 1
  store i64 %t4, ptr %t11
  %t12 = inttoptr i64 %t7 to ptr
  %t13 = getelementptr i64, ptr %t12, i64 2
  store i64 %t5, ptr %t13
  %t14 = inttoptr i64 %t7 to ptr
  %t15 = getelementptr i64, ptr %t14, i64 3
  store i64 %t6, ptr %t15
  %t16 = inttoptr i64 %t7 to ptr
  %t17 = getelementptr i64, ptr %t16, i64 4
  store i64 0, ptr %t17
  %t18 = inttoptr i64 %t7 to ptr
  %t19 = getelementptr i64, ptr %t18, i64 5
  store i64 0, ptr %t19
  %t20 = inttoptr i64 %t7 to ptr
  %t21 = getelementptr i64, ptr %t20, i64 6
  store i64 1, ptr %t21
  %t22 = inttoptr i64 %t7 to ptr
  %t23 = getelementptr i64, ptr %t22, i64 7
  store i64 0, ptr %t23
  %t24 = inttoptr i64 %t7 to ptr
  %t25 = getelementptr i64, ptr %t24, i64 8
  store i64 1, ptr %t25
  store i64 %t7, ptr %slot26
  %t27 = load i64, ptr %slot26
  %t28 = call i64 @"k.Lexer.run"(i64 %t27)
  %t29 = load i64, ptr %slot26
  %t30 = inttoptr i64 %t29 to ptr
  %t31 = getelementptr i64, ptr %t30, i64 2
  %t32 = load i64, ptr %t31
  ret i64 %t32
}

define i64 @kern_main(i64 %arguments) {
entry:
  call void @kern_initialise()
  %code = call i64 @"k.main"(i64 %arguments)
  ret i64 %code
}
