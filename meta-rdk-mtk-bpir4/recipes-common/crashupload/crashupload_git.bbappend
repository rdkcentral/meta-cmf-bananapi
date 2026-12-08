
do_install:append () {
	sed -i '/After=network-online.target/d' ${D}${systemd_unitdir}/system/coredump-upload.path
	sed -i '/Requires=network-online.target/d' ${D}${systemd_unitdir}/system/coredump-upload.path
}

CFLAGS_append += " -D_PLATFORM_BANANAPI_R4_ "
