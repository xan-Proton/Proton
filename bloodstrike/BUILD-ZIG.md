# Zig build migration

Requires Zig 0.17.1.

```sh
zig build -Djobs=4
zig build package
zig build test
zig build layer -Dlayer-source=../xan-component-releases/low_latency_layer
```

The build step uses the pinned SDK controller. Run it in a dedicated checkout with initialized submodules. The existing preparation script resets component source and removes untracked component files. Package uses a completed build. Test executes the eight scheduler and scene tests. Layer invokes the supplied fork's native Zig build.

| Component | Current implementation |
|---|---|
| Proton | Zig dispatches preparation, SDK build, package and tests through the existing controller |
| Wine | Zig interface for configure, Make, tests and installation |
| DXVK | Zig interface for Meson setup, compilation, tests and installation |
| Low latency layer | Direct Zig C++ compilation, including VulkanSafeStruct, with hashed archive dependencies |

Only the layer currently replaces its underlying build system and submodule dependency needs. Proton's existing submodules and Make graph remain necessary. Do not remove them yet. The eventual native Wine and DXVK builds must reproduce generated sources, DLL exports, resource handling and cross-architecture outputs before the old generators can be retired.

Validated all four build configurations, eight launcher tests through zig build test, and the layer release build, cached rebuild and Vulkan loader smoke test. A full Proton build, standalone Wine build and DXVK DLL build through the new interfaces remain unverified. No installed game runtime was replaced.
