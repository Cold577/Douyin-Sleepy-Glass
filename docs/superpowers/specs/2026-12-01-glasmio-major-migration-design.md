# Glasmio 0.1.4 major migration design

## Objective

Move SleepyLiquid's rendering foundation and reusable controls to Glasmio 0.1.4 while keeping the Douyin adapter behavior intact. The release is `0.5.0.0` / code `161`.

## Scope

- Use `io.github.neoruaa.glasmio:glasmio-glass` for capture, blur, lens refraction, vibrancy and runtime-shader lifecycle.
- Use Glasmio switch and slider controls in module settings through the existing `SleepyToggle` and `ModuleGlassSlider` APIs.
- Remove the local `:backdrop` project and the private Sleepy AGSL effect graph.
- Preserve Douyin-specific frame sampling, view/resource discovery, lifecycle restoration, hiding controls, action forwarding, badges, settings persistence and LSPosed scope.
- Keep custom shapes and host material parameters in the adapter; no forked or vendored Glasmio source.
- Continue strict release packaging: R8, resource shrinking, arm64-v8a only, V2 signing, minimal permissions and precise LSPosed metadata.

## Compatibility decisions

The legacy material API remains internal to `runtime` so call sites do not need a simultaneous rewrite. Its implementation now maps material style fields to Glasmio public effects. Local LayerBackdrop names map directly to Glasmio's compatible public APIs. The old renderer is not retained as a parallel path.
