# Kern examples: a Cornell box through the whole stack

Sketches of what Kern code will look like. Nothing here compiles yet; the language and its
libraries do not exist. The files follow `../KernLanguageDesign.md`.

| Part | Files | Shows |
| --- | --- | --- |
| a) Scene | `scene/cornell_box.kern` | a scene as a pure function; the five wall colours as differentiable parameters |
| b) Path tracer | `render/path_tracer.kern` | next-event estimation with MIS, detached sampling and Russian roulette, path replay as `trace`'s custom derivative; runs on CPU or GPU |
| c) Inverse rendering | `test/optimize_wall.kern`, `test/gradient_check.kern` | recover a changed wall colour with Adam and decorrelated renders; check gradients against finite differences and a full tape |
| d) Hardware | `hardware/*.kern`, `sim/testbench.kern` | a 4-thread barrel core (RV32I + Zfinx + Zmmul), FMA generated from its golden model, a job state machine, simulated in arcilator or Verilator |
| e) User-space driver | `driver/user.kern` | DRM ioctls, buffer objects, the tracer compiled at build time for the tiny GPU |
| f) Fake kernel driver | `driver/kernel_shim.kern`, `driver/uapi.kern` | a drm-shim style LD_PRELOAD "kernel": ioctl table, buffers owned by jobs, interrupt handler without `Sleep` |
| Whole stack | `test/reference_compare.kern` | CPU result against simulator, and against user driver → shim → simulator |

Shared definitions: `hardware/registers.kern` (registers, job format, memory layout) and
`driver/uapi.kern` (ioctls) are each read by every side that needs them.

The shape of the hardware, simulator and drivers follows Borg (Chisel GPU, arcilator and
Verilator testbench, drm-shim). The inverse-rendering test follows a working Mojo version:
Adam at rate 0.03 with decay 0.98, 200 steps, 64×64 at 4 samples per pixel, depth 5, target at
256 samples per pixel, a new seed pair per step, 5 % tolerance.

## Used here but not yet in the design document

- `otherwise fail`: pass a `Result`'s failure on to the caller.
- Default argument values and struct field defaults.
- `lift(f)`: a pure function applied to signals becomes combinational logic (`decode`, `next_state`).
- `gradient of … ignoring derivative trace`: use the engine's own reverse mode instead of a custom derivative.
- A scalar type parameter, `cornell_box[scalar: Float64]`, defaulting to `Float32`.
- `layout(registers)` and `layout(regions)` next to `layout(C)` and `layout(bits: …)`.
- Tests are functions named `test_…` under `test/`, using the library's `expect`.
- Marking constant tables (lookup tables, spectral uplift) so they get no tangent without `detach` at every call.
