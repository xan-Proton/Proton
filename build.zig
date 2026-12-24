const std = @import("std");
pub fn build(b: *std.Build) void {
    const jobs = b.option(u32, "jobs", "Build parallelism") orelse 4;
    const compile = b.addSystemCommand(&.{ "bash", b.pathResolve(&.{"bloodstrike/build.sh"}) });
    compile.setCwd(b.path(""));
    compile.setEnvironmentVariable("XAN_BUILD_JOBS", b.fmt("{d}", .{jobs}));
    const all = b.step("build", "Prepare and compile Proton in the pinned SDK using the existing controller");
    all.dependOn(&compile.step);
    b.default_step = all;
    const package = b.addSystemCommand(&.{ "bash", b.pathResolve(&.{"bloodstrike/build.sh"}) });
    package.setCwd(b.path(""));
    package.setEnvironmentVariable("XAN_PACKAGE_ONLY", "1");
    b.step("package", "Package an existing completed build").dependOn(&package.step);
    const test_step = b.step("test", "Run the scheduler and launch profile tests");
    const first = b.addSystemCommand(&.{ "python3", "-B", b.pathResolve(&.{"bloodstrike/test_scheduler.py"}) });
    const second = b.addSystemCommand(&.{ "python3", "-B", b.pathResolve(&.{"bloodstrike/test_scene.py"}) });
    second.step.dependOn(&first.step);
    test_step.dependOn(&second.step);
    const component = b.option([]const u8, "layer-source", "Path to the low latency layer fork with its native Zig build");
    if (component) |path| {
        const layer = b.addSystemCommand(&.{ b.graph.zig_exe, "build", "--release=fast" });
        layer.setCwd(.{ .cwd_relative = b.pathResolve(&.{path}) });
        b.step("layer", "Compile and install the layer using native Zig steps").dependOn(&layer.step);
    }
}
