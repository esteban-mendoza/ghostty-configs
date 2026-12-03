# Shaders

`dim-inactive.glsl` dims unfocused panes. Ghostty runs the shader on each
split, and the `iFocus` value tells the shader if the split has focus.

Unfocused panes keep 55% of their brightness (`INACTIVE_DIM`) and 75% of their
saturation (`INACTIVE_SATURATION`). Hue does not change.

When Ghostty is not the active app, no split has focus. As a result, the
shader dims all panes.
