# xan!Proton component forks

These branches preserve the prepared component sources for the Blood Strike build. The preparation steps in this Proton repository still start from the pinned upstream submodules and apply the patches. Use a fresh checkout for that build route. Applying preparation to the component branches duplicates their changes.

| Project | Branch | Commit |
|---|---|---|
| wine | [bloodstrike](https://github.com/xan-Proton/wine/tree/bloodstrike) | [45665f8c9d](https://github.com/xan-Proton/wine/commit/45665f8c9df279afb2983dee12cf8d13b401362a) |
| dxvk | [bloodstrike](https://github.com/xan-Proton/dxvk/tree/bloodstrike) | [3bc2395331](https://github.com/xan-Proton/dxvk/commit/3bc23953318d05b5f81b7a918bbd401e2e776665) |
| low_latency_layer | [bloodstrike](https://github.com/xan-Proton/low_latency_layer/tree/bloodstrike) | [0765fce55f](https://github.com/xan-Proton/low_latency_layer/commit/0765fce55fec233f6a0c289c7df0b0d0ae5642d5) |

Wine includes native Wayland selection and the SHM2 completion reply changes. DXVK includes the prepared cache, tracing, state and command changes. The low latency layer contains inherited GE preparation with no additional Blood Strike performance claim.

VKD3D-Proton is excluded. Wine vkd3d-shader remains a separate build dependency. A full clean integrated build and SHM2 gameplay validation remain outstanding.
