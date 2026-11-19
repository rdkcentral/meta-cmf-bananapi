
do_install_append () {
	sed -i '/After=network-online.target/d' ${D}${systemd_unitdir}/system/coredump-upload.path
	sed -i '/Requires=network-online.target/d' ${D}${systemd_unitdir}/system/coredump-upload.path
	${@bb.utils.contains('DISTRO_FEATURES', 'em_extender', "sed -i 's/^WantedBy=.*/WantedBy=multi-user.target/' ${D}${systemd_unitdir}/system/coredump-upload.path", '', d)}
}
