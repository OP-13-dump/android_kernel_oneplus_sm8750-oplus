"""copy_to_dist_dir() for the 6.12 techpack build files, on top of rules_pkg."""

load("@rules_pkg//pkg:install.bzl", "pkg_install")
load("@rules_pkg//pkg:mappings.bzl", "pkg_attributes", "pkg_files", "strip_prefix")

# buildifier: disable=unused-variable
def copy_to_dist_dir(name, data, dist_dir = None, flat = True, wipe_dist_dir = False, allow_duplicate_filenames = False, mode_overrides = None, log = None):
    pkg_files(
        name = name + "_files",
        srcs = data,
        attributes = pkg_attributes(mode = "0644"),
        strip_prefix = strip_prefix.files_only(),
        visibility = ["//visibility:private"],
    )
    pkg_install(
        name = name,
        srcs = [name + "_files"],
        destdir = dist_dir,
    )
