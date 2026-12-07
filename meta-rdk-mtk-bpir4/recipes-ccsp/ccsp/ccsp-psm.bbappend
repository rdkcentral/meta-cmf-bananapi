include ccsp_common_bananapi.inc

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " file://bbhm_def_cfg_banana.xml"

do_install:append() {
    if ${@bb.utils.contains('DISTRO_FEATURES','feature_mape','true','false',d)}; then
#        sed -i "/dmsb.wanmanager.if.1.VirtualInterface.1.IP.Mode/ a/   <Record name="dmsb.wanmanager.if.1.VirtualInterface.1.IP.PreferredMode" type="astr">3</Record>/" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.wanmanager.if.1.VirtualInterface.1.IP.PreferredMode/ s/></>3</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.Client.1.ReqOptionNoOfEntries/ s/>0</>2</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.SentOptNoOfEntries/ s/>3</>2</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.SentOption.1.Alias/ s/>.*</>hostname</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.SentOption.1.Tag/ s/>.*</>12</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.SentOption.1.Value/ s/>.*</>4641535435333836</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.SentOption.2.Alias/ s/>.*</>userclass</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.SentOption.2.Tag/ s/>.*</>77</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.SentOption.2.Value/ s/>.*</>534743</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.ReqAddr/ s/>TRUE</>FALSE</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.RapidCommit/ s/></>FALSE</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.T1/ s/></>0</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.T2/ s/></>0</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
        sed -i "/dmsb.dhcpmanager.dhcpv6.Client.1.RequestedOptions/ s/> 23 , 24 , 95 </>3,23,24,25,94</" ${UNPACKDIR}/bbhm_def_cfg_banana.xml
    fi
    # Config files and scripts
    install -d ${D}/usr/ccsp/config
    install -m 644 ${UNPACKDIR}/bbhm_def_cfg_banana.xml ${D}/usr/ccsp/config/bbhm_def_cfg.xml
}


