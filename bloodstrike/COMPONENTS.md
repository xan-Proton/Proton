# xan!Proton component forks

These branches preserve the prepared component sources for the Blood Strike build. The preparation steps in this Proton repository still start from the pinned upstream submodules and apply the patches. Use a fresh checkout for that build route. Applying preparation to the component branches duplicates their changes.

| Project | Branch | Commit |
|---|---|---|
| wine | [bloodstrike](https://github.com/xan-Proton/wine/tree/bloodstrike) | [a5b06eb69d](https://github.com/xan-Proton/wine/commit/a5b06eb69dbec4d16b95fb54861b533521db1bcf) |
| dxvk | [bloodstrike](https://github.com/xan-Proton/dxvk/tree/bloodstrike) | [d1361e1b7a](https://github.com/xan-Proton/dxvk/commit/d1361e1b7a0642331686e541bc9eb47162fbb65e) |
| low_latency_layer | [bloodstrike](https://github.com/xan-Proton/low_latency_layer/tree/bloodstrike) | [ecbd01abbd](https://github.com/xan-Proton/low_latency_layer/commit/ecbd01abbd2c45ca0b1ac7bc7291a2ec0599f2d2) |

Wine includes native Wayland selection and the SHM2 completion reply changes. DXVK includes the prepared cache, tracing, state and command changes. The low latency layer contains inherited GE preparation with no additional Blood Strike performance claim.

VKD3D-Proton is excluded. Wine vkd3d-shader remains a separate build dependency. A full clean integrated build and SHM2 gameplay validation remain outstanding.
