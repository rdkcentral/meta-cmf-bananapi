# Add this new section
do_install:append() {
    install -m 0755 ${B}/tools/btattach ${D}${bindir}
}

SRC_URI:remove = "file://Bluetooth_service_dependency_broadband.patch \
                  file://0001-bluetooth_service_in_generic.patch"

ERROR_QA:remove = "patch-fuzz"
WARN_QA:append = " patch-fuzz"

