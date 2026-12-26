# dodge 6.12 modules shim: only sun perf is built
la_variants = ["perf"]
targets = ["sun"]
def get_all_la_variants():
    return [("sun", "perf")]
def get_all_le_variants():
    return []
def get_all_vm_variants():
    return []
def get_all_non_la_variants():
    return []
def get_all_variants():
    return get_all_la_variants()
