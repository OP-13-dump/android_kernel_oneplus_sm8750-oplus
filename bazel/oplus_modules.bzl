# OnePlus modules that soc-repo modules link against. The rest are built from
# their own packages.
_sun_modules = [
    "//vendor/oplus/kernel/boot:oplusboot",
    "//vendor/oplus/kernel/boot:buildvariant",
    "//vendor/oplus/kernel/boot:oplus_bsp_boot_projectinfo",
    "//vendor/oplus/kernel/device_info/device_info:device_info",
    "//vendor/oplus/kernel/charger:oplus_chg_v2",
    "//vendor/oplus/kernel/multimedia/feedback:oplus_mm_kevent_fb",
    "//vendor/oplus/kernel/storage/storage_feature_in_module/common/ufs_oplus_dbg:ufs-oplus-dbg",
]

def get_oplus_ddk_modules_list(target_variant):
    if target_variant == "sun_perf":
        return _sun_modules
    return []
