# Glasmio migration implementation plan

1. Switch imports from the removed local backdrop package to Glasmio `glass.render`.
2. Add Glasmio Maven dependencies and remove `:backdrop` from settings.
3. Replace the private AGSL effect graph with `blur`, `lens` and `vibrancy`.
4. Host settings switches and sliders in `GlasmioTheme`; call `GlasmioSwitch` and `GlasmioSlider` through existing module APIs.
5. Preserve snapping, change callbacks, completion callbacks and the current settings backdrop.
6. Bump the application to `0.5.0.0` / `161`, update Release identity checks and third-party notices.
7. Validate debug assembly, unit tests, Release packaging, signature, ABI, R8 report and APK metadata.
