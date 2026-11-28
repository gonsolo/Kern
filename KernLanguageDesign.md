# Kern: Language Design

*Draft, 28 November 2026*

## 1. Overview and goals

Kern is a systems language for GPU computing that reads like text, manages memory through ownership, differentiates programs automatically, and lets programmers prove properties that a small trusted kernel checks. It targets rendering, simulation and machine learning, where speed and correctness both matter, and the whole stack beneath them: one language for scene descriptions (§15), renderers such as path tracing, BDPT, VCM and SPPM on CPU and GPU, the user-space and kernel drivers (§12), and the GPU hardware itself (§11).

Goals:

- **Readable:** source code reads like text, with words instead of symbols and no cryptic abbreviations.
- **Fast:** compiles to native GPU code with no garbage collector and no hidden copies.
- **Safe:** ownership rules out memory errors and data races, including on the GPU.
- **Differentiable:** gradients of ordinary functions, with the core transformation proven correct once for the whole language.
- **Provable:** routine properties are checked automatically; deep properties are proven and machine-checked.
- **Small:** the language provides mechanisms; everything else is library code (§2).
- **One stack:** a register map or data format is defined once and shared by hardware, drivers and renderer (§13).
- **Checkable:** most code will be written by AI and reviewed by people. Types, effects and specifications make that code cheap to check.

Non-goals: Python compatibility (the syntax looks like Python, the semantics do not), dynamic typing, and a garbage collector.

## 2. Design principles

1. **Source code reads like text.** Keywords are whole words: `function`, `mutable`, `move`, `uses`. No `fn`, `mut`, `^` or `!`, and no braces: indentation shows structure, as in Python.
2. **The common case needs no annotation.** Parameters are read-only by default; types are inferred inside functions; most functions carry no proofs.
3. **Square brackets mean compile time.** Anything in `[ ]` is known when compiling and costs nothing at runtime: `Film[width, height]`, `Pdf[SolidAngle]`.
4. **Mechanisms in the language, concepts in libraries.** The language provides ownership, effects, dependent types, autodiff and verified transformations. Measures, units, coordinate spaces, schedule vocabularies and hardware construction are ordinary library code.
5. **Layers are optional.** Specifications, proofs and schedules are added where they pay off, never required.
6. **Trust a small kernel, not the tools.** Tactics, solvers, optimisers and AI-written proofs may be wrong; they are checked by the proof kernel. Everything else that is trusted is listed and named (§7).
7. **Written by machines, read by people.** The checker, not the reader, catches mistakes. Public signatures are written out in full, with their effects and specifications, so a reviewer can judge a function without reading its body. There is one way to write each thing, holes in unfinished code are explained by the compiler (§7), and diagnostics are structured data (§17).

**What the language itself contains:** structs, enums and traits; closures; ownership and the argument conventions; compile-time parameters, dependent types and compile-time execution; effects and handlers; builder blocks; specifications and proofs; autodiff; kernels and the memory model; the mechanism for schedules; data layout; and modules as order-independent declaration blocks for hardware. Everything else, including `Optional`, `Result`, tensors, `parallel`, random number generators, measures and units, signals and registers, driver effects and register maps, is library code built on these.

## 3. Syntax basics

Kern looks like Python: a colon and indentation open a block, there are no braces or semicolons, and comments start with `#`. Type names are capitalised and keywords are whole words.

```kern
from kern.geometry import Point, World

struct Camera:
    mutable position: Point[World]
    field_of_view: Float32

function area(width: Float32, height: Float32) -> Float32:
    return width * height

count = 0               # immutable
mutable total = 0.0     # mutable variable
total = total + area(2, 3)
```

- **Bindings:** `name = value` introduces an immutable name; `mutable name = value` one that can change. Assigning to an immutable name again is an error, not a new variable.
- **Long lines** continue inside open parentheses, or on an indented next line that starts with `.` (a method call on the line before), starts with `otherwise`, or follows a line ending in `do`.
- **Clauses** that describe a function (`requires`, `ensures`, `decreasing`, `derivative`) are the first lines of its body; `uses` stays in the signature, because it is part of the type.
- **Short blocks** may stay on one line: `if done: return result`.

**Loops** name what they do, so it is always clear whether the end is included:

| Form | Meaning |
| --- | --- |
| `for i in 0 until n` | 0, 1, …, n − 1 (end excluded, for indices) |
| `for i in 1 through 8` | 1, 2, …, 8 (end included) |
| `repeat 8 times` | no counter needed |
| `for i in film.pixels.indices` | all valid indices |

**Enums** carry data in each case, and `match` must cover every case (as in Rust):

```kern
enum Interaction:
    case miss
    case surface(hit: Hit)
    case volume(medium: Medium, distance: Float32)

match scene.interaction(ray):
    case miss:                       return scene.sky(ray.direction)
    case surface(hit):               return shade(hit)
    case volume(medium, distance):   return medium.scatter(ray, distance)
```

`Optional[T]` and `Result[T, E]` are library enums. Errors that callers handle are `Result` values; `Panic` is for bugs.

**`otherwise`** handles a value that may be missing, then guarantees it afterwards. It works on any type that implements the library trait `Unwrap`, such as `Optional` and `Result`:

```kern
hit = scene.intersect(ray)
    otherwise return scene.sky(ray.direction)
# from here on, hit is a real intersection
```

Inside a function that returns a `Result`, `otherwise fail` passes the failure on to the caller.

**Functions as values.** `function(hit): shade(hit)` is an anonymous function. A call can also end with `as` and the block's parameters, followed by an indented block: the block is passed as the last argument (as trailing closures are in Kotlin and Swift). Control structures can then be library functions:

```kern
colors = hits.map(function(hit): shade(hit))

film.pixels.parallel() as pixel:
    pixel.color = Color.black
```

`for`, `parallel for`, `repeat` and `with` are written like keywords but are short forms for library calls with a block: `parallel for pixel in film.pixels:` means `film.pixels.parallel() as pixel:`. An effect handler takes a block, `with random_seed(42):`, or a single expression, `with random_seed(42) do render(scene)`.

**Builder blocks** (as Swift's result builders). A parameter declared `collected` takes a block whose expressions are gathered into a list, in order; `if` and `for` inside the block add values conditionally or repeatedly. A scene is then a list of what it contains, without `add` calls:

```kern
function Scene(width: Natural, height: Natural, collected objects: List[SceneObject]) -> Scene: ...

Scene(width: 256, height: 256):
    PerspectiveCamera(field_of_view: degrees(39.3))
        .placed(at: Point(278, 273, -800), looking_at: Point(278, 273, 0), up: up)
    Sphere(radius: 3).diffuse(white).moved(to: Point(150, 120, 20))
    for i in 0 until 10:
        Sphere(radius: 1).diffuse(red).moved(to: Point(10 * i, 0, 0))
``` Race freedom needs no special rule: each iteration gets an exclusive borrow of its own element, and the block may capture everything else only as a read-only borrow (§4).

Names use whole words: `Float32`, `Natural`, `Color`. Established terms such as `GPU` stay.

## 4. Ownership and borrowing

Every value has one owner; parameters say in a word how a function uses each argument, so most functions need no lifetime annotations.

| Convention | Meaning | Model |
| --- | --- | --- |
| (none) | read-only borrow, the default | Mojo `read` |
| `mutable` | exclusive borrow; the function may change it | Mojo `mut`, Rust `&mut` |
| `owned` | the function takes ownership | Mojo `owned` |
| `move x` | hand ownership over at the call site; `x` is dead afterwards | Mojo `^`, Rust move |

```kern
function tonemap(film: Film, mutable out: Image[sRGB]): ...
function upload(owned film: Film) -> GPUFilm: ...

gpu_film = upload(move film)
```

- **Destruction at last use**, not at the end of the scope (from Mojo). Memory is freed earlier and borrows conflict less often.
- **Copies are explicit** for types that are expensive to copy: `film.copy()`. Small types such as `Float32` and `Point` implement the library trait `ImplicitCopy` and copy silently (as in Mojo). This keeps the "no hidden copies" goal checkable.
- **Linear types** cannot be dropped silently: a `linear struct` must be consumed. A GPU job must be awaited, an error flag must be read.
- **In-place updates of pure code:** when a value has multiplicity 1, a pure update reuses its memory (Koka's "functional but in place"). The pure semantics costs no speed.
- **Lifetimes** are written only where a struct stores a reference; everywhere else the compiler infers them.
- **`unsafe` blocks** exist as an escape hatch, but each produces proof obligations that must be discharged.
- **Internally**, ownership uses quantitative type theory (as in Idris 2): each value has a multiplicity of 0 (compile time only), 1 (owned, used once) or many (freely copied). Programmers never write multiplicities; the conventions above express them.
- **Why ownership helps proofs:** without aliasing, imperative code translates mechanically into pure functional code (as Aeneas does for Rust). Kern defines its semantics by that translation, and proofs work on the pure version.
- **Why ownership helps gradients:** the ownership facts (which arguments a call reads, which it overwrites) are passed to the autodiff engine (§8).

## 5. Types and compile-time code

Parameters in square brackets are known at compile time. They can be types, numbers or any other value, and types may depend on them.

```kern
struct Film[width: Natural, height: Natural]:
    pixels: Buffer[Color, width * height]

struct Normal[space: Space]:
    x: Float32
    y: Float32
    z: Float32

n: Normal[Object] = mesh.normal(hit)
m: Normal[World]  = object_to_world.transform(n)    # ok
shade_with(n)    # error: expected Normal[World], found Normal[Object]
```

- Compile-time parameters are erased after checking and cost nothing at runtime.
- They also drive specialisation: tile sizes, vector widths and loop bounds known at compile time produce specialised code, as Mojo parameters do.
- Libraries can attach **custom error messages** to type-level rules, so a mismatch reads as "cannot add Pdf[Area] and Pdf[SolidAngle]" instead of a wall of type terms.

**Traits** describe what a type can do; generic functions name the traits they need, and are checked when they are written:

```kern
trait Shape:
    function intersect(self, ray: Ray) -> Optional[Hit]

function closest[S: Shape](shapes: List[S], ray: Ray) -> Optional[Hit]: ...
```

Generic code is specialised for each type, so calls are static. The GPU has no function pointers; a closed set of alternatives is an enum and a `match`.

**Opaque types** are zero-cost wrappers (as in Scala 3). Inside their module they are the underlying type; outside, they are a distinct type with only the operations the module exports:

```kern
opaque type Pdf[measure: Measure] = Float32
```

This is how `Pdf`, units and colour spaces stay library code with no runtime cost.

**Compile-time execution.** Any pure function can run inside `[ ]` while compiling, for example to compute a lookup table or a tile size (as in Mojo and Zig). Compile-time reflection over a type's fields lets libraries generate code, such as the `Differentiable` implementation of a struct (§8). There is no separate macro language.

## 6. Effects

A signature says what goes in, what comes out, and, with `uses`, what the function does to or with the outside world.

```kern
function shade(hit: Hit, outgoing: Vector[World]) -> Radiance        # pure
function trace(scene: Scene, ray: Ray) -> Radiance uses Random
function main() uses Files, Console, Submit: ...
```

| Effect | Meaning |
| --- | --- |
| (none) | pure: the same inputs always give the same result |
| `Random` | draws random numbers |
| `Files`, `Console` | input and output |
| `Submit` | launches work on a device such as the GPU |
| `Diverge` | may run forever |
| `Panic` | may stop with an error |

- **Where code runs is not an effect.** A pure function such as `shade` runs on the host and on the GPU alike. Code that only runs on the GPU says so with `on GPU` or `kernel` (§9); the host side that launches it uses `Submit`.
- **Libraries define effects.** The table lists the standard ones; drivers add `Sleep`, `Allocate[…]` and `Mmio` (§12). A signature or a block can exclude an effect, as an interrupt handler excludes `Sleep`.
- **For the reader:** the signature shows what a function does without reading its body.
- **For the compiler:** only pure functions can be proven or freely parallelised. Differentiation also accepts `Random`, under fixed randomness (§8).
- **Handlers** decide where an effect comes from. A fixed seed makes a render reproducible:

```kern
image = with random_seed(42) do render(scene)
```

- A random number generator is an owned resource, so the same samples cannot be reused by accident.
- **Meaning for proofs:** a program that `uses Random` denotes a distribution. Its expectation is an integral over [0, 1]ⁿ, so unbiasedness is a theorem of the form E[estimator] = integral. Radiance-like values live in the extended non-negative reals ℝ≥0∞, which removes every "radiance is finite" hypothesis. Sampler failure (a rejected sample, a direction below the horizon) has an explicit representation in the distribution.
- **Independence is assumed:** a deterministic generator such as splitmix64 can be proved to have its range, bijectivity and uniform counts per period, but not to produce independent numbers. "Independent uniforms" is an assumption in the trusted base (§7).

## 7. Specifications and proofs

Kern has two tiers of verification.

**Automatic, via an SMT solver** (as in Verus and Dafny): array bounds, integer overflow, and simple conditions written with `requires` and `ensures`.

```kern
function power_heuristic(a: Pdf[M], b: Pdf[M]) -> Float32:
    requires a > 0 or b > 0
    ensures 0 <= result <= 1
    return a² / (a² + b²)
```

**Interactive, for deep properties**, written as readable equation chains. Steps the machine can check alone need no justification; only the non-obvious step gets a reason.

```kern
theorem power_heuristic_sums_to_one:
    for all a, b: Pdf[M] with a > 0 or b > 0:
        power_heuristic(a, b) + power_heuristic(b, a) = 1
proof:
    a² / (a² + b²) + b² / (a² + b²)
        = (a² + b²) / (a² + b²)
        = 1                           since a² + b² > 0
```

Where nobody needs to read the steps, `proof by automation` is enough.

- **Equality:** inside `theorem` blocks, `=` is mathematical equality; `==` stays the Boolean test everywhere.
- **Coverage:** the condition `a > 0 or b > 0` says that at least one strategy can produce the sample. Wrong coverage assumptions are where bugs in multiple importance sampling hide.

**Trusted base.** Tactics, solvers and AI-written proofs are checked, not trusted. What is trusted is listed, and each item is named in the theorems that depend on it:

- the proof kernel and the specifications;
- the floating-point model: Float32 approximates ℝ on the operations used;
- independence of the random number generator's output (§6);
- facts about input data that no checker verifies;
- custom derivatives such as `trace_replay` (§8);
- the code generator, MLIR and LLVM, and the GPU driver.

**Floats versus reals.** One program has both meanings:

- Code is written once over a scalar type class. Proofs interpret it at ℝ, execution at Float32, and the code generator emits that same term. Tests compare the generated GPU code bit for bit against a reference Float32 evaluation on random inputs.
- Literals, `absolute`, `floor` and division have defined Float32 semantics, tested against both interpretations. Bugs live in this gap: a code generator that turns every negative literal into −0 leaves the ℝ meaning correct and the GPU wrong, and no proof notices.
- A floating-point error bound is a separate, optional proof where it matters.
- No reassociation or contraction into fused multiply-add happens unless a schedule asks for it (§10).

**Measurability.** Every function in an expectation needs a measurability proof, including loops, BVH traversal and texture lookups with `floor`. The pure fragment is measurable by construction: the compiler emits a closure lemma for each construct, so `proof by automation` does not drown in these obligations.

**Checked hypotheses about input data.** Theorems need facts about data from the host: BVH layout, boxes that contain their triangles, CDF tables that are monotone and end at 1, index ranges.

```kern
hypothesis BvhOk(mesh) checked by bvh_check
```

- `bvh_check` returns a Boolean. The compiler generates the soundness obligation (`bvh_check(mesh) == true` implies `BvhOk(mesh)`) and calls the checker at startup, so corrupted data fails the check instead of breaking the theorem.
- Checkers that only compare stored values are exact in Float32. Where a check needs arithmetic (instance transforms), boxes are padded by a margin, and "Float32 error below the margin" is a named assumption.

**Termination.** Functions used in proofs must terminate. Most kernel code uses bounded loops, which are total for free and suit GPUs. Recursive code shows termination with a `decreasing` measure. Functions that may run forever carry the `Diverge` effect and cannot appear in proofs.

```kern
repeat at most node_count + triangle_count + 1 times: ...   # BVH traversal

function depth(node: Bvh) -> Natural:
    decreasing node.size
    ...

function render_loop() uses Console, Submit, Diverge:
    repeat forever: ...
```

A bounded loop may come with a proof that its bound suffices; without one, running out of iterations is a defined result, not an error.

- **Ghost code** (specification-only variables and loop invariants) is erased at runtime.
- **Property-based testing** comes before proving: random tests and counterexample search find false claims in seconds. Examples in documentation run as tests.

**Typed holes.** `?name` can stand for any missing expression or proof step (as in Idris 2). The program still checks; the compiler reports the type each hole needs and what is in scope there. Holes are how an AI and a person work on unfinished code: one writes the specification, the other fills the holes, and the kernel checks the result.

```kern
theorem estimator_is_unbiased:
    for all scene: Scene with SceneOk(scene):
        expected(trace(scene, ray)) = radiance_integral(scene, ray)
proof:
    ?unbiased        # goal and context reported by the compiler
```

## 8. Automatic differentiation

Which inputs are differentiable is part of the function's declaration; the gradient is taken of an ordinary call.

```kern
function loss(differentiable material: Material, target: Image) -> Float32: ...

slope = gradient of loss(material, target)
slope = gradient of loss(material, target) with respect to target
error, slope = value and gradient of loss(material, target)
```

- **One engine:** forward mode is a transformation on the typed core, after ownership checking and before lowering. Its linear part is extracted ("linearize") and transposed to get reverse mode, as in Dex and JAX. Linearize and transpose are the specification of what a gradient means; there is no second engine to keep in step with it.
- **Why linearity matters:** transposition is only valid for linear functions, and multiplicity 1 in the type system guarantees it.
- **What is proven:** the core transformation is proven correct once, over the real numbers, for all programs, and each primitive's derivative rule is proven in Lean. Floating-point behaviour and custom derivatives are not covered by that proof. The engine is also tested against finite differences with property-based tests (§7).
- **Ownership feeds the engine:** the ownership checker tells the engine which arguments a call reads and which it overwrites. Tapes stay small, and calls through functions that touch memory, the weak spot of Enzyme-style autodiff, are handled precisely.
- **Non-smooth functions** (branches, `max`, visibility) use an "almost everywhere" semantics. The null sets are stated explicitly, with the inputs and the measure they refer to; these arguments are real work, not boilerplate. Edge sampling and reparametrisation for rendering belong in libraries.

**Differentiable types.** The `Differentiable` trait has an associated `Tangent` type. A library derivation generates it for structs by compile-time reflection (§5); fields whose types are not differentiable are left out of the tangent.

```kern
struct Material derives Differentiable:
    albedo: Color
    roughness: Float32
    layer_count: Natural      # not in Material.Tangent
```

Generic definitions are checked when they are written, not when they are instantiated. The front-end checker for generic code and the engine on instantiated code share one table of derivative rules, so the two cannot drift apart.

**Custom derivatives** are part of the declaration:

```kern
function trace(differentiable scene: Scene, first_ray: Ray) -> Color uses Random:
    derivative trace_replay
    ...
```

- Rendering needs them: path replay backpropagation is the integrator's hand-written adjoint, and a tape for a real image does not fit in memory.
- Because the derivative is declared with the function, the compiler instantiates both together, generic code included. A derivative that is only referenced from an annotation elsewhere is never instantiated for generic code; Mojo showed this.
- Custom derivatives are trusted, not proven; property-based tests check them against finite differences.

**Detached values.** `detach x` gives a `Detached[T]`: usable wherever a `T` is, but without a tangent. Sampling decisions must not be differentiated, only their weights, so `material.sample` returns its direction as `Detached[Vector[World]]` by type.

**Randomness.** A function that `uses Random` is differentiated under fixed randomness: the gradient is the derivative for one fixed sequence of random numbers.

```kern
slope = with random_seed(s) do gradient of render_loss(scene, target)
```

The squared error of a noisy render is a biased loss: the gradient of E[(I − T)²] contains Var[I], which pulls the optimisation toward dark images. The standard library provides `decorrelated_squared_error`, which takes the residual and the gradient from two independent renders.

**Parallel loops.** In reverse mode, a read of shared data inside `parallel for` becomes a concurrent write to its gradient. The engine emits these adjoints as reductions, so the reverse sweep stays race-free (§9). By default the reduction is deterministic: per-thread partial sums combined in a fixed-order tree, so a fixed seed still gives the same gradient bit for bit. Atomics are faster but nondeterministic in floating point; a schedule opts into them.

**Checkpointing.** The default tape grows with the length of the computation, per thread: for a path tracer, with path length. A schedule (§10) trades memory for recomputation.

## 9. GPU programming

Kern has two levels of GPU code.

**Data-parallel loops**, race-free by construction (as in Futhark). Most code lives here.

```kern
function accumulate(samples: Tensor[Color, n], mutable film: Tensor[Color, n]) on GPU:
    parallel for i in 0 until n:
        film[i] += samples[i]
```

The compiler proves that each iteration writes only its own element.

**Explicit kernels** with thread indices, shared memory and barriers (as in Mojo and CUDA):

```kern
kernel function blur(source: Image[Float32], mutable destination: Image[Float32]):
    requires destination.width % 16 == 0 and destination.height % 16 == 0
    grid (destination.width / 16, destination.height / 16)
    block (16, 16)
    shared tile: Array[Array[Float32, 18], 18]
    for cell in tile.cells.partition(threads):      # 324 cells split over 256 threads
        tile[cell] = source.clamped(block_origin() + cell - (1, 1))
    barrier[Workgroup]                               # tile becomes readable by all threads
    destination[global_index()] = tile.box_filter(local_index())
```

- **Race freedom through ownership:** each thread owns a disjoint part of the output, and `partition` makes the split of the tile explicit. Shared memory changes state at each barrier, so reading the tile before the barrier is a type error. The research language Descend showed this approach works.
- **Grids divide evenly:** the `requires` clause rules out a grid that silently drops the last partial block; without it, the kernel needs a bounds guard.
- **Race freedom in gradients:** in reverse mode, a shared read becomes a write to a shared gradient. The autodiff engine emits these as reductions (§8), so the guarantee also holds in the reverse sweep.

**Memory model.** Barriers and atomics carry a scope and an ordering as compile-time parameters, following the Vulkan memory model:

```kern
barrier[Workgroup]
atomic.add[Device, Release](counter, 1)
```

Scopes are `Subgroup`, `Workgroup`, `Device` and `QueueFamily`; orderings are `Relaxed`, `Acquire`, `Release` and `AcquireRelease`. A barrier is an ownership transfer: before it, each thread owns its own cells of the tile; after it, all threads may read the whole tile.

**Uniformity.** A barrier in divergent control flow is undefined behaviour. Texture sampling with implicit level of detail and screen-space derivatives need the whole 2×2 quad of threads active, and subgroup operations need all their threads. Kern tracks uniformity in the types (`Uniform[T]`) and rejects `barrier`, implicit-derivative `sample` and subgroup operations under a branch on a non-uniform value.

**Host and device.** Submitting work is an ownership transfer:

```kern
function main() uses Files, Console, Submit:
    job = gpu.submit(render_frame, move buffers)
    ...                                  # buffers cannot be touched here
    buffers = await job
```

- The job owns the buffers until `await` hands them back, so the host cannot use memory a running job uses, and nobody writes fences by hand.
- Mapped memory is a borrow that lasts until unmap or flush.

**Graphics resources.** Textures and samplers are typed resources, such as `Texture[Color[sRGB], 2D]` and `Sampler[Linear, Repeat]`. Sampling follows the uniformity rules above. The descriptor and binding layout is derived from the function signature instead of written by hand.

**Restrictions on the GPU:**
- **No recursion:** GPU shaders have no stack. A recursive function such as `depth` (§7) is rejected in GPU code, or lowered to a loop with an explicit stack whose size is bounded by the `decreasing` measure.
- **No `Diverge`:** an endless loop trips the watchdog, so `Diverge` is rejected in GPU code.
- **`Panic` becomes an error flag:** there is no unwinding on the GPU, and a trap loses the device. A panic sets a flag that the host reads when the job finishes.

**Floating point per backend.** Each backend states what Kern guarantees about denormals, rounding mode and fused multiply-add, using Vulkan float controls on SPIR-V. Without this, property tests (§7) disagree between CPU and GPU.

**Backends** through MLIR: Vulkan (SPIR-V) first, because it is portable, has open drivers that can be debugged, and has a conformance suite. NVIDIA (NVVM) and AMD (ROCDL) come later.

## 10. Schedules

What a function computes and how it runs are written separately. A schedule is a sequence of program transformations, each proven to preserve meaning over the real numbers, so a schedule can make code faster but never change what it computes. In floating point, reordering a reduction or contracting into fused multiply-add changes the bits, so these transformations are opt-in, with an optional proof that bounds the floating-point error (§7).

```kern
function blur3(image: Image[Float32]) -> Image[Float32]:
    return image.map_neighbourhood(3, average)

schedule blur3 for GPU:
    tile(x, y, 16, 16)
    map_to_threads()
    stage(input, shared)
```

Gradients are scheduled the same way, for example to bound the tape by recomputing parts of the forward pass:

```kern
schedule gradient of trace:
    checkpoint every 4
```

A schedule can leave choices open for the compiler to measure, since every option preserves meaning:

```kern
schedule blur3 for GPU:
    tile(x, y, choose 8 or 16 or 32, choose 8 or 16)
    map_to_threads()
```

- **In the language:** four built-in, verified transformations first: `tile`, `map_to_threads`, `stage` and `checkpoint`. A mechanism for user-defined, verified transformations (as in Exo, and like MLIR's Transform dialect) may follow later.
- **In libraries, later:** schedule vocabularies such as image-processing schedules (Halide-style), tensor layouts (CuTe-style) and ray-tracing data layouts.
- Proofs apply to the algorithm; the schedule cannot invalidate them.

## 11. Hardware

Hardware is a library, the way Chisel is a Scala library, not a second language inside Kern. Elaboration is ordinary compile-time Kern code that builds a circuit value. The language adds only what turns Chisel's silent mistakes into type errors.

```kern
module Counter[width: Natural, domain: Clock]:
    input enable: Signal[Bool, domain]
    output count: Signal[UInt[width], domain]

    count = state                                # order does not matter
    state = register(initial: UInt[width](0), domain)
    state.next = select(enable, state.wrapping_add(1), state)
```

**In the language:**
- **Elaboration values and circuit values are different types.** `UInt[8]` is a number at compile time; `Signal[UInt[8], domain]` is a wire in the circuit. Multiplicity 0 (§4) already separates the two. `if` needs a `Bool`, so `if enable` on a `Signal[Bool]` is a type error: use `select` or `when`. Equality on signals returns a `Signal[Bool]`, so the same rule catches `==` written for Chisel's `===`. An `if` on an elaboration value is generate-time branching.
- **Widths are dependent types:** `UInt[log2(depth)]`. `+` only applies where the result provably fits; otherwise the code says `widening_add` or `wrapping_add` by name, instead of Chisel's easily confused `+` and `+&`.
- **Every output is driven exactly once:** outputs are linear values, checked where the module is defined, instead of Chisel's last-connect-wins and a late "not fully initialized" error.
- **A module body is a declaration block:** a module is a graph, not a sequence, so names resolve regardless of order. This avoids Chisel's errors from using a signal before its `val`, which come from running a Scala class body top to bottom.
- **Clock and reset domains are in the type:** `Signal[T, domain]`. Crossing domains goes through library synchronisers (asynchronous FIFO, two-flop synchroniser); anything else is a type error. Clock-domain crossings and reset trees cause the hardest tapeout problems.

**In libraries:** `register`, wires, `when`, `Decoupled[T]` ready/valid interfaces with a protocol specification, queues, arbiters, state machines, memories, register maps (§13) and generators parameterised at compile time. Memories state their read-during-write and reset behaviour explicitly, because FPGA block-RAM inference otherwise fails silently.

**Backend:** CIRCT (its HW, Comb, Seq and FIRRTL dialects) through MLIR, the same infrastructure as the GPU path, never Verilog directly. That gives Verilog through firtool, fast compiled simulation through arcilator, and Verilator. Trace ports are first-class outputs, because some flows strip debug prints and assertions.

**Testing and proofs:**
- **The golden model is the specification:** `fma(a, b, c)` is a pure Kern function, and the pipelined hardware FMA is checked against it, by property tests in simulation and by bounded model checking (SymbiYosys or CIRCT's verification dialects). Today this needs a separate C++ simulator.
- **Interface contracts** are `requires` and `ensures` on ports, such as "valid stays high until ready". They become assertions in simulation and properties for formal verification.
- **Pipelining is a schedule (§10):** `schedule fma for Hardware: pipeline(stages: 4)` gives a circuit proven equivalent to `fma`, with latency 4. Plain construction of registers and wires stays the base, because a GPU needs exact control over cycles. High-level synthesis is deferred.
- **Few configurations:** each configuration flag multiplies the testing; one design is the goal.

**First target:** Borg, an open GPU whose whole stack, from compiler to RTL, is visible, today written in Chisel.

## 12. Drivers

Kern replaces C and Rust in drivers through its existing mechanisms: effects for execution context, ownership for buffers that move between CPU and device, and linear types for locks. The driver effects (`Sleep`, `Allocate[…]`, `Mmio`) are library-defined (§6).

**Linux kernel driver:**
- **No runtime and no allocator by default.** Allocation is an effect that says its context: `uses Allocate[Atomic]` or `uses Allocate[Sleepable]`, the kernel's GFP flags.
- **Execution context is checked when compiling.** An interrupt handler's signature leaves out `Sleep`, so calling anything that sleeps is an effect error; a spinlock's block may not use `Sleep` either. This is `might_sleep` and lockdep, before the code runs. Lock guards are linear values.
- **dma_fence signalling sections** forbid allocation and waiting on other fences while signalling. GPU drivers get this wrong often; as an effect restriction, it is checked.
- **MMIO:** `Mmio[Map]` with volatile `read` and `write`. Ordering is explicit: `write` and `write_relaxed` are different operations, and barriers are named.
- **DMA as ownership typestate:**

```kern
buffer: DmaBuffer[Commands, CpuOwned] = device.allocate_streaming(count: 256)
buffer.write(commands)
on_device = buffer.sync_for_device()          # moves: the CPU can no longer touch it
device.registers.ring_start.write(on_device.address)
...
buffer = on_device.sync_for_cpu()             # back to the CPU
```

  Coherent and streaming mappings are separate types. This is the same idea as GPU job submission owning its buffers (§9).
- **UAPI structs** use `layout C` with explicit padding and are shared with user space (§13).
- **No unwinding:** `Panic` becomes a `WARN` or an error return.
- **Mainline Linux accepts only C and Rust.** A Kern kernel driver either stays out of tree, or Kern emits C or Rust for that target. Importing kernel headers, with their macros and static inline functions, is the hardest part; Rust for Linux needs C helper shims for it.

**Mesa user-space Vulkan driver:**
- **C ABI in both directions.** The `vk*` entry points are generated from `vk.xml` by compile-time reflection (§5), where Mesa uses Python scripts. Mesa's runtime structs (`vk_device`, `vk_queue`, `vk_image`) are embedded as the first field of the driver's structs; Kern checks the way back to the containing struct (`container_of`), which is a raw cast in C and Rust drivers today. Callbacks are function pointers with the C ABI.
- **Vulkan's threading rules become borrow rules.** "Externally synchronized" parameters are `mutable` borrows: recording a command buffer is an exclusive borrow, and submitting it to a queue is a move. Rules the specification states only in prose are checked.
- **Shader compiler:** either use NIR through its C API, to keep Mesa's library of compiler passes, or take SPIR-V directly into Kern's own IR.
- **Build:** Mesa uses meson, so Kern emits static libraries and C headers, or provides a meson language module.

## 13. Shared definitions for hardware and software

One Kern definition of each register map and data format generates the hardware, the kernel driver and the user-space code, so they cannot disagree. Borg already does a weaker form of this: SystemRDL generates the MMIO registers for Chisel and a C header, which removed a whole class of bugs.

```kern
struct BorgRegisters layout(registers):
    seq_trigger: Strobe at 0x40
    seq_busy: ReadOnly[Bool] at 0x40
    desc_flush: Strobe at 0x48                   # clears the sampler's descriptor caches
    framebuffer_origin: Register[Origin] at 0x50

struct Origin layout(bits: 32):
    x: UInt[16]
    y: UInt[16]

struct TextureDescriptor layout(words: 16, align: 64):
    base: DeviceAddress
    width_minus_one: UInt[16]
    height_minus_one: UInt[12]
    type: TextureType
    levels_minus_one: UInt[4] at word 2 bits 10
    level_offsets: Array[UInt[32], 12] at word 4
```

Library code, run at compile time over these definitions, generates:

- the hardware register file, with strobes and decoded fields as `Signal`s;
- typed accessors for the kernel and user space: `registers.framebuffer_origin.write(x: 3, y: 4)`;
- an allocator that hands out only `Aligned[64]` addresses for tables of `TextureDescriptor`;
- the documentation;
- while the rest of the stack has not moved to Kern, Chisel, Rust and C code from the same source.

**Why alignment belongs in the definition:** Borg's texture-descriptor cache tags entries by 64-byte line, so descriptors must be 64-byte aligned. That contract lived only in the RTL. The driver allocated descriptor tables with 4-byte alignment, two descriptors in one line read as the same one, and the intermittent failure on the board took a day to find. With `align: 64` in the shared definition, the driver's allocation is a type error.

Command formats, draw lists, state blocks and descriptor tables belong in the same scheme; they are where hardware and driver disagree most often. The language provides only `layout` (bit positions, words, alignment and C layout) and compile-time reflection; `Strobe`, `ReadOnly`, `Register` and all generators are library code.

## 14. Standard library

These concepts are ordinary library code, built on the language's mechanisms.

| Area | Examples | What the types catch |
| --- | --- | --- |
| Measures and probability | `Pdf[SolidAngle]`, `Pdf[Area]`, `to_area` | adding pdfs in different measures; a missing Jacobian |
| Samplers | `Sampler[M]`: a program, its density against measure `M`, and an `IsSampler` proof | a density that does not match what the program samples |
| Multiple importance sampling | `mis(strategies)`, weights computed from the strategies that run | a weight that names a strategy that is not run |
| Coordinate spaces | `Point[World]`, `Vector[Object]`, `Normal[Tangent]` | mixing spaces; transforming normals like points |
| Units | metres, seconds, radiance, irradiance | adding quantities of different dimensions |
| Colour | `Color[Linear]`, `Color[sRGB]` | blending in the wrong colour space |
| Numbers | `Float16`, `BFloat16`, `Float32`, fixed-point, `UInt[7]`, intervals, `Integer[0 until 256]` | narrowing without a conversion; values out of range |
| Vectors | `SIMD[Float32, 8]`, with the width as a compile-time parameter | width mismatches |
| Tensors | `Tensor[Color, height, width]` with named axes | transposed or mismatched axes; wrong broadcasting |
| Control and errors | `Optional`, `Result`, `parallel`, `map`, ranges | missing cases, through `match` |

Measure types alone are not enough. In a study of 23 real bugs in multiple importance sampling in pbrt, Mitsuba, MoonRay and other renderers, measure types excluded 3; computing the weights from the list of strategies actually run excluded 4 more. Hence the sampler and MIS types.

A measure mismatch is reported in plain words:

```
let weight = light_pdf + material_pdf
             ^^^^^^^^^^^^^^^^^^^^^^^^ error: cannot add Pdf[Area] and Pdf[SolidAngle]
                                      help: convert with to_area(material_pdf, geometry)
```

## 15. Scene descriptions

A scene is Kern code: a function that returns a `Scene`, built from library types with a builder block (§3). pbrt-v4's scene format maps onto ordinary language features:

| pbrt-v4 | Kern |
| --- | --- |
| `AttributeBegin` … `AttributeEnd`, the transform stack | `Group(transform: …):` with an indented block of objects |
| `MakeNamedMaterial`, `Texture`, `MakeNamedMedium` | named values: `gold = CoatedConductor(…)` |
| `ObjectBegin` … `ObjectEnd`, `ObjectInstance` | one named value placed several times |
| `Include`, `Import` | `import` of a module |
| `"float fov" [ 39 ]`: typed parameter lists | labelled arguments, checked against the constructor |
| `"spectrum eta" "metal-Cu-eta"` | named library values: `Spectra.copper.eta` |

The `killeroo-simple` scene from the pbrt-v4 scenes, shortened (its floor and wall are left out):

```kern
import geometry.killeroo          # pbrt: Include "geometry/killeroo.pbrt"

function killeroo_simple() -> Scene uses Files:
    killeroo = geometry.killeroo.shape    # LoopSubdivision(levels: 1, mesh: PlyMesh(…))

    return Scene(width: 700, height: 700, samples_per_pixel: 256, sampler: Halton,
                 output: "killeroo-simple.exr"):
        PerspectiveCamera(field_of_view: degrees(39))
            .placed(at: Point(400, 20, 30), looking_at: Point(0, 63, -110), up: Vector(0, 0, 1))
        Sphere(radius: 3)
            .diffuse(Color[sRGB](0, 0, 0))
            .emitting(Color[sRGB](2000, 2000, 2000))
            .moved(to: Point(150, 120, 20))
        Group(transform: scaling(0.5) * rotation(degrees(-60), around: Vector(0, 0, 1))):
            killeroo
                .material(CoatedDiffuse(roughness: 0.025, reflectance: Color[sRGB](0.4, 0.2, 0.2)))
                .moved(to: Point(100, 200, -140))
            killeroo
                .material(CoatedDiffuse(roughness: 0.15, reflectance: Color[sRGB](0.4, 0.5, 0.4)))
                .moved(to: Point(-100, 200, -140))
```

- **Mistakes found before rendering:** a misspelled or mistyped parameter, a missing one, an angle in the wrong unit, a colour in an unstated colour space, a point where a normal belongs. pbrt reports some of these at load time and silently ignores others.
- **Instancing is sharing:** `killeroo` is one immutable value placed twice; nothing is copied (§4). The 225,000 `ObjectInstance` lines in the pbrt-v4 scenes become reuse of a name.
- **Bulk data stays binary.** The pbrt-v4 scenes take 21 GB, almost all geometry: 75,000 `plymesh` shapes and 5.9 million `curve` shapes written out as text. In Kern, meshes and curves are loaded from binary files, or generated by Kern code: fur grown by a function instead of written out curve by curve.
- **Scenes load without a compile step.** A scene runs in the reference interpreter (§17), or is compiled once and cached by content hash. It is pure except for `uses Files`, so loading is reproducible and can run in parallel.
- **Scenes are differentiable.** A scene parameter can be `differentiable`, so inverse rendering optimises roughness, colours or positions of the scene description itself (§8).
- **Converter:** a `pbrt-to-kern` tool translates pbrt-v4 files mechanically, writing inline geometry out as PLY. The pbrt-v4 scenes then serve as a test corpus: render each scene with pbrt and with the Kern renderer, and compare.

## 16. Worked example: a path tracer

```kern
function render(scene: Scene, camera: Camera, mutable film: Film) uses Random on GPU:
    parallel for pixel in film.pixels:
        ray = camera.ray(through: pixel.position + random_offset())
        pixel.color += trace(scene, ray) / film.samples_per_pixel

function trace(differentiable scene: Scene, first_ray: Ray) -> Color uses Random:
    derivative trace_replay
    mutable radiance = Color.black
    mutable throughput = Color.white
    mutable ray = first_ray
    repeat 8 times:
        hit = scene.intersect(ray)
            otherwise return radiance + throughput * scene.sky(ray.direction)
        radiance += throughput * hit.material.emission
        sample = hit.material.sample(outgoing: ray.direction.reversed, normal: hit.normal)
        throughput *= sample.value * absolute_cosine(sample.direction, hit.normal) / sample.pdf
        survival = minimum(1, detach throughput.maximum)
        if random_number() >= survival: return radiance
        throughput /= survival
        ray = Ray(from: hit.position, toward: sample.direction)
    return radiance
```

- `parallel for` runs one pixel per GPU thread; each thread touches only its own pixel, so no data race is possible.
- `uses Random` is required because `trace` draws random numbers; forgetting it is a compile error. `on GPU` says where `render` runs; `trace` names no target, so it runs wherever its caller does.
- `hit.normal` is a `Normal[World]` and `sample.pdf` a `Pdf[SolidAngle]`. Adding light sampling with a `Pdf[Area]` later without conversion is rejected.
- Only `film` is `mutable`; everything else is read-only by default.
- `sample.direction` is detached by its type, so only the weight `value · cosine / pdf` carries gradients, not the choice of direction.
- Russian roulette stops paths with low throughput. The survival probability is computed from detached throughput, so dividing by it changes the estimate's variance but adds no gradient.
- `trace_replay` is the custom derivative: path replay backpropagation, which retraces each path with the same random numbers instead of storing a tape.

## 17. Implementation strategy and prior art

The compiler has one front end and four outputs: proofs, gradients, CPU and GPU code, and hardware.

```
            Kern source
                 │
        parse, type-check, ownership check
                 │
      core language (quantitative types)
        │                 │                │
   translation       autodiff          lowering
   to pure code      (linearize,       to MLIR
        │            transpose)            │
   Lean 4 kernel          │          CPU (LLVM), GPU
   checks proofs     back into core   (Vulkan first),
                                      hardware (CIRCT)
```

- **Reference semantics as a test oracle:** the translation to pure code gives an executable reference interpreter for free. Every kernel runs both on the GPU and in the interpreter, and the outputs are compared. Most driver bugs are found this way, so the test harness comes before the optimiser.
- **Diagnostics as data:** errors, hole goals and proof states come out as structured data with suggested fixes, not only as text, so AI agents and editors use the same interface.
- **Content-addressed definitions** (as in Unison): each definition is identified by a hash of its contents. A proof is re-checked only when something it depends on changes, and an AI's edit invalidates only what it touched.
- **Validated lowering:** the code generator is not trusted as a whole. The core is lowered to a small typed IR whose denotation is checked against the core by the Lean kernel, function by function; only a small printer from that IR to MLIR remains trusted. This is translation validation for lowering, unrelated to the second autodiff engine that §8 rules out.

- **Structured control flow in the core:** loops and branches stay structured, and each structured operation has a reverse rule from the start.
- **One exit decision per loop:** a core invariant; `break`, `continue` and early `return` are normalised into exit flags before autodiff. In the Mojo compiler, functions in a single block plus `break` and `continue` needed the largest piece of glue code for Enzyme-MLIR, about 630 lines.

Most parts exist and can be reused:

| Part | Reuse | Role in Kern |
| --- | --- | --- |
| Proof kernel and libraries | Lean 4, Mathlib | trusted kernel, tactics, mathematics |
| Ownership to pure code | Aeneas (Rust to Lean) | semantics of mutable code |
| Automatic verification | Verus, Dafny, Z3 | `requires` and `ensures` |
| Safe GPU kernels | Descend | race freedom through ownership |
| Data-parallel core and autodiff | Futhark, Dex, JAX | `parallel for`, linearize and transpose |
| Autodiff in shaders | Slang | graphics-oriented autodiff design |
| Reverse mode on MLIR | Enzyme-MLIR | prior art for tapes and caching; ownership replaces its alias analysis |
| Code generation | MLIR | GPU backends, Transform dialect |
| Verified schedules | Exo, Halide | `schedule` blocks |
| Argument conventions, compile-time parameters | Mojo | `mutable`, `owned`, square brackets |
| Effects | Koka | `uses` and handlers |
| Multiplicities, typed holes | Idris 2 | internal ownership model, holes in code and proofs |
| Enums, `match`, traits, editions | Rust | data types, generic code, language evolution |
| Opaque types | Scala 3 | zero-cost library types such as `Pdf` |
| Trailing blocks | Kotlin, Swift | control structures as library functions |
| Builder blocks | Swift result builders | scenes as lists of objects |
| Compile-time execution | Mojo, Zig | code generation without macros |
| In-place reuse | Koka | pure updates without copies |
| Content-addressed code | Unison | proof caching |
| Hardware as a library | Chisel on Scala | elaboration as compile-time code |
| Hardware IR and simulation | CIRCT, firtool, arcilator, Verilator | hardware backend |
| Register maps | SystemRDL, PeakRDL | shared definitions (§13) |
| Kernel drivers | Rust for Linux | bindings, helper shims, safe abstractions |
| User-space driver | Mesa, NIR | Vulkan runtime, shader compiler passes |

**Related work: hardware and software in one language.**

| Paper | What Kern takes from it |
| --- | --- |
| Bjesse, Claessen, Sheeran, Singh: *Lava: Hardware Design in Haskell*, ICFP 1998 | circuits as values in a functional language |
| Bachrach et al.: *Chisel: Constructing Hardware in a Scala Embedded Language*, DAC 2012 | hardware as a library, elaboration as ordinary code |
| Baaij, Kooijman, Kuper, Boeijink, Gerards: *CλaSH: Structural Descriptions of Synchronous Hardware using Haskell*, DSD 2010 | functions compiled directly to circuits, as `lift` does |
| Lockhart, Zibrat, Batten: *PyMTL: A Unified Framework for Vertically Integrated Computer Architecture Research*, MICRO 2014 | functional model, cycle model and RTL in one language |
| Auerbach, Bacon, Cheng, Rabbah: *Lime: a Java-Compatible and Synthesizable Language for Heterogeneous Architectures*, OOPSLA 2010 | one program for CPU and FPGA; isolation through sole references |
| Greaves, Singh: *Kiwi: Synthesis of FPGA Circuits from Parallel Programs*, FCCM 2008 | parallel software compiled to circuits |
| Nikhil: *Bluespec SystemVerilog: Efficient, Correct RTL from High-Level Specifications*, MEMOCODE 2004 | guarded atomic actions as a hardware semantics |
| Koeplinger et al.: *Spatial: A Language and Compiler for Application Accelerators*, PLDI 2018; Lai et al.: *HeteroCL*, FPGA 2019 | algorithm and hardware schedule written separately (§10) |
| Nigam et al.: *Predictable Accelerator Design with Time-Sensitive Affine Types* (Dahlia), PLDI 2020 | affine types, close to ownership, rule out hardware conflicts |
| Nigam et al.: *Modular Hardware Design with Timeline Types* (Filament), PLDI 2023 | types that say when a signal is valid |
| Nigam, Thomas, Li, Sampson: *A Compiler Infrastructure for Accelerator Generators* (Calyx), ASPLOS 2021; Schuiki et al.: *LLHD*, PLDI 2020 | intermediate representations for hardware compilers, next to CIRCT |
| Choi et al.: *Kami*, ICFP 2017; Bourgeat et al.: *The Essence of Bluespec* (Kôika), PLDI 2020 | hardware with a formal semantics in a proof assistant |
| Erbsen, Gruetter, Choi, Wood, Chlipala: *Integration Verification across Software and Hardware for a Simple Embedded System*, PLDI 2021 | application, drivers, compiler and RISC-V processor verified as one object in Coq: the whole-stack goal, done for a small system |

None of these combines a GPU, a differentiable renderer, drivers and hardware; Kern's contribution would be that combination with one checker for all of it.

**Suggested first step:** a prototype as a Lean 4 domain-specific language covering `Pdf` measure types, the power heuristic and its theorem. Then a small path tracer that compiles to the GPU through MLIR and SPIR-V.

## 18. Open questions and next steps

- **Name:** "Kern" is a working name. "Kerning" in typography and existing projects with similar names may collide.
- **Division by zero:** Lean gives 1 / 0 = 0, Float32 gives ∞. Either division is partial and every division carries a proof obligation, or the real semantics models ∞ explicitly. A BVH slab test is correct in Float32 but needs an almost-everywhere argument over ℝ (axis-parallel rays form a null set).
- **One verification tier first:** proofs embedded in Lean plus decision procedures may be enough for v1. A separate SMT tier doubles the semantics work.
- **User-defined schedules:** are user-defined, verified transformations needed in v1, or are the built-in ones enough?
- **Graphics stages:** what form vertex, fragment and ray-tracing stages take, next to `kernel`.
- **Effects as capabilities:** implement `uses` through ownership of capability values (as Scala 3's capture checking does) instead of a separate effect system? A `Random` generator is already an owned resource; this would remove one mechanism from the language.
- **Evolution:** editions as in Rust, so syntax can change without breaking old code, and packages from different editions link together.
- **Floating-point proofs:** which automation (interval arithmetic, FPTaylor-style bounds) should the standard library offer?
- **Interoperability:** C ABI first, then calls into CUDA and C++ libraries.
- **Kernel driver route:** stay out of tree, or emit C or Rust so a driver can go into mainline Linux? And how to import kernel headers with their macros and static inline functions?
- **Mesa shader compiler:** build on NIR through its C API, or compile SPIR-V with Kern's own IR?
- **Tooling:** reproducible package manager, language server, formatter, GPU debugger, fast incremental compilation with proof caching.

Deferred past v1:

- High-level synthesis; hardware is built from registers and wires, plus pipelining schedules (§11).
- The NVIDIA and AMD backends.
- Schedule vocabularies in libraries.
- A `Network` effect, which the target domains do not need.
- Python bindings.

Next steps:

1. Write the Lean 4 prototype for measures and the power heuristic.
2. Specify the ownership rules precisely and their translation to pure code.
3. Define Borg's register maps and data formats in Kern (§13) and generate Chisel, Rust and C from them. This pays off at once, while the hardware stays in Chisel and the drivers in Rust.
4. Build the differential test harness: reference interpreter against GPU.
5. Prototype `parallel for` lowering through MLIR to SPIR-V.
6. Port a small part of Gonzales as the first real program.
7. After the GPU compute path works: the hardware library, a pbrt-to-kern converter, then the drivers.
