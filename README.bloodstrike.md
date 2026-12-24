# xan!Proton

Experimental native Wayland compatibility tool for Blood Strike (Steam AppID 3199170). This branch is based on GloriousEggroll/proton-ge-custom at bf0cffa53bc45e1130cd0423236a01974c3bb470. The distribution uses the name xan!Proton. The development build with shared completion replies is called SHM2.

## Build from source

Use a dedicated, fresh checkout on x86-64 Linux. You need Git, Python 3, GNU Make, Podman, flock and the usual Proton build prerequisites. The preparation script resets and cleans component repositories, including untracked files. Keep your own changes outside the checkout before preparing it.

```sh
git clone --branch bloodstrike https://github.com/xan-Proton/Proton.git xan-proton
cd xan-proton
git submodule update --init --recursive $(git config -f .gitmodules --get-regexp 'submodule.*.path' | awk '$2 != "vkd3d-proton" {print $2}')
bash bloodstrike/build.sh
```

The controller uses the pinned Steam Runtime 4 SDK. It writes to a sibling directory named xan-proton-build and defaults to eight jobs. Set XAN_BUILD_JOBS to change parallelism. Start with a new output directory when changing revisions. Building does not install a Steam tool. The integrated clean build and SHM2 gameplay still need verification. Component tests used incremental builds.

## Components

- **xan!Wine** uses Valve Wine plus GE preparation and two local patches applied in the staged Wine source. The Wayland patch removes X11 driver selection. The SHM2 patch adds the x64 opt-in tracer, supported Intel hybrid CPU placement for wineserver and negotiated shared replies for completion port posting and removal. Each busy posting thread can request a 4 KiB page. The server still validates requests and preserves ordering. A short bounded spin trades CPU time for lower latency. Standard pipes remain available for startup and incompatible peers.
- **xan!DXVK** uses the pinned DXVK submodule. Preparation applies GE changes followed by cache-reads, cache-tail, trace and compact patches. The build controller prunes application profiles. State comparison and compact buffer-range commands are included. Keep generic CPU tuning for distribution. The earlier Alder Lake tuning experiment was machine-specific and is excluded.
- **Proton** packages the launcher and its scheduler, scene and trace helpers. Native Wayland is required. Steam overlay injection is disabled. Intel and AMD are the intended graphics targets. The build omits VR, FEX, Discord RPC, NVAPI, FFmpeg, GStreamer, Mono, Gecko, D7VK, cnc-ddraw and the general game-fix database. Missing components may affect media playback, controllers and other applications. Steam client integration and Windows audio remain.
- **VKD3D-Proton** is omitted from preparation, compilation and DLL installation. DXVK provides DirectX 11 for the tested game path. Wine vkd3d and vkd3d-shader remain as Wine shader compiler dependencies. The low latency layer keeps its pinned source and GE preparation.

Do not apply prepared submodule snapshots on top of these patches. Review the Wine request layout, reply padding and synchronization on each rebase. Upstream licenses and attribution remain applicable.

## Running and diagnostics

No extra launch flags are required for shared replies. Use XAN_SERVER_PCORES=0 to disable the server placement policy before starting Wine. For a diagnostic run use the following Steam launch options and exit the game normally to save the Wine trace.

```text
XAN_TRACE=1 XAN_WINE_TRACE=1 %command%
```

Tracing adds overhead. Local frame and thread diagnostics go under the game's Steam compatibility data directory in xan-traces. Do not publish raw traces without checking their contents.

## Launcher tests

```sh
python3 -B bloodstrike/test_scheduler.py
python3 -B bloodstrike/test_scene.py
```

Offline completion, graphics and presentation tests are useful for regression testing. They do not establish a gameplay FPS gain.

See [component forks and exact revisions](bloodstrike/COMPONENTS.md) for the prepared Wine, DXVK and low latency layer sources.

[Zig build entry points and migration status](bloodstrike/BUILD-ZIG.md) are available for all four repositories.
