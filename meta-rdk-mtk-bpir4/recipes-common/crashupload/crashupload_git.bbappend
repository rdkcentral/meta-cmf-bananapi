FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-bpi-support-crashupload.patch"

do_install:append () {
	sed -i '/After=network-online.target/d' ${D}${systemd_unitdir}/system/coredump-upload.path
	sed -i '/Requires=network-online.target/d' ${D}${systemd_unitdir}/system/coredump-upload.path
}

CFLAGS:append += " -D_PLATFORM_BANANAPI_R4_ "
