include meta-rdk-mtk-bpir4/recipes-ccsp/ccsp/ccsp_common_bananapi.inc

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
SRC_URI += "file://service_bridge_bpi.sh"

CFLAGS:append  = " ${@bb.utils.contains('DISTRO_FEATURES', 'matter', ' -DFEATURE_MATTER_ENABLED', '', d)}"
CFLAGS:append = "${@bb.utils.contains('DISTRO_FEATURES', 'vlan_manager' , ' -DFEATURE_RDKB_VLAN_MANAGER ','', d)}"

do_install:append() {

install -d ${D}${sysconfdir}/
install -d ${D}${sysconfdir}/utopia/
install -d -m 0777 ${D}/minidumps
install -m 644 ${S}/source/scripts/init/syslog_conf/syslog.conf_default ${D}${sysconfdir}/
DISTRO_WAN_ENABLED="${@bb.utils.contains('DISTRO_FEATURES','rdkb_wan_manager','true','false',d)}"
if [ $DISTRO_WAN_ENABLED = 'true' ]; then

sed -i '/\/tmp\/dibbler/d' ${D}${sysconfdir}/utopia/utopia_init.sh
sed -i '/ip_forward/a \
rm -f \/etc\/dibbler\/server.pid \
ln -s \/etc\/dibbler \/tmp \
touch \/etc\/dibbler\/radvd.conf ' ${D}${sysconfdir}/utopia/utopia_init.sh
fi

#Adding telemetry defaults
    echo "#UniqueTelemetryId default values
\$unique_telemetry_enable=false
\$unique_telemetry_tag=
\$unique_telemetry_interval=0

#TR181 Telemetry Support via MessageBusSource
\$MessageBusSource=true

#Defaults for Telemetry T2 Enable
\$T2Enable=true
\$T2Version=2.0.1
\$T2ConfigURL=https://xconf.rdkcentral.com/loguploader/getT2Settings"  >> ${D}${sysconfdir}/utopia/system_defaults

#lan0 used for WAN Connectivity
sed -i "s/\$\$lan_ethernet_physical_ifnames=lan0 lan1 lan2 lan3 lan4/\$\$lan_ethernet_physical_ifnames=lan1 lan2 lan3 lan4/g" ${D}${sysconfdir}/utopia/system_defaults

#Bridge-mode virtual interface net0 instead of lan0
sed -i "s/\$\$cmdiag_ifname=lan0$/\$\$cmdiag_ifname=net0/g" ${D}${sysconfdir}/utopia/system_defaults

#Port Triggering feature has to be disabled by default
sed -i 's/^$CosaNAT::port_trigger_enabled=1/$CosaNAT::port_trigger_enabled=0/' ${D}${sysconfdir}/utopia/system_defaults


sed -i 's/\$\$wan_physical_ifname=erouter0/\$\$wan_physical_ifname=erouter1/' ${D}${sysconfdir}/utopia/system_defaults
sed -i 's/\$\$ecm_wan_ifname=erouter0/\$\$ecm_wan_ifname=erouter1/' ${D}${sysconfdir}/utopia/system_defaults

#Script for enabling bridge mode in BPIR4.
#Renaming 6G interface name for WifiAgent
if [ "${@bb.utils.contains('DISTRO_FEATURES', 'OneWifi', 'true', 'false', d)}" == "false" ]; then
    sed -i "s/wifi2/wifi16/g" ${UNPACKDIR}/service_bridge_bpi.sh
fi
install -m 755 ${UNPACKDIR}/service_bridge_bpi.sh ${D}${sysconfdir}/utopia/service.d/
install -m 755 ${UNPACKDIR}/service_bridge_bpi.sh ${D}${sysconfdir}/utopia/service.d/service_bridge.sh

sed -i '/^#TOT_MSG_MAX=\$/s/^#//' ${D}${sysconfdir}/utopia/utopia_init.sh

sed -i '/DEVICETYPE_MIGRATE="$(syscfg get devicetype_migrate)"/i\
# devicetype_migrate is empty by default, causing DeviceType=DEV on BPI to be overridden to PROD.\
if [ "$BOX_TYPE" = "bpi" ]; then\
    syscfg set devicetype_migrate "0"\
    syscfg commit\
fi\
' ${D}${sysconfdir}/utopia/utopia_init.sh

#Adding self heal defaults
echo "#SelfHeal
\$ConnTest_PingInterval=60
\$ConnTest_NumPingsPerServer=3
\$ConnTest_MinNumPingServer=1
\$ConnTest_PingRespWaitTime=1000
\$ConnTest_CorrectiveAction=false
\$Ipv4PingServer_Count=0
\$Ipv6PingServer_Count=0
\$resource_monitor_interval=15
\$avg_cpu_threshold=100
\$avg_memory_threshold=100
\$selfheal_enable=true
\$max_reboot_count=3
\$max_reset_count=3
\$todays_reboot_count=0
\$todays_reset_count=0
\$lastActiontakentime=0
\$process_memory_log_count=0
\$todays_atom_reboot_count=0
\$selfheal_dns_pingtest_enable=false
\$selfheal_dns_pingtest_url=www.google.com
\$highloadavg_reboot_count=0
\$selfheal_ping_DataBlockSize=56
\$Selfheal_DiagnosticMode=false
\$diagMode_LogUploadFrequency=1440
\$router_reboot_Interval=28800
\$last_router_reboot_time=0
\$AggressiveInterval=5

#TR069support
\$EnableTR69Binary=true

#bridgeUtils support
\$bridge_util_enable=true

#Enablemaptconfig
\@mapt_config_flag=set

#Custom Data Model
\$custom_data_model_enabled=0
\$custom_data_model_file_name=/usr/ccsp/tr069pa/custom_mapper.xml 
\$FW_LOG_FILE_PATH=/nvram/log/firewall
\@FW_LOG_FILE_PATH_V2=/nvram/log/firewall
\$RemoteDebuggerEnabled=true
\$AutoReboot=true
\$DeviceType=DEV" >> ${D}${sysconfdir}/utopia/system_defaults

#Remote management
sed -i 's/^\(\$mgmt_wan_httpsaccess=\)0/\11/' ${D}${sysconfdir}/utopia/system_defaults
sed -i 's/^\(\$mgmt_wan_httpaccess=\)1/\10/' ${D}${sysconfdir}/utopia/system_defaults
sed -i 's/^\(\$mgmt_wan_httpsport=\)443/\18181/' ${D}${sysconfdir}/utopia/system_defaults
sed -i '/mgmt_wan_httpaccess/i \$mgmt_wan_httpaccess_ert=1' ${D}${sysconfdir}/utopia/system_defaults


install -d ${D}${sysconfdir}/utopia/service.d/service_syslog
install -m 755 ${S}/source/scripts/init/service.d/service_syslog/*.sh ${D}${sysconfdir}/utopia/service.d/service_syslog
install -m 644 ${S}/source/scripts/init/syslog_conf/syslog.conf_default ${D}${sysconfdir}/
install -D -m 644 ${S}/source/scripts/init/syslog_conf/syslog.conf_default ${D}/fss/gw/${sysconfdir}/syslog.conf.${BPN}
install -m 755 ${S}/source/scripts/init/syslog_conf/log_start.sh ${D}${sbindir}/
install -m 755 ${S}/source/scripts/init/syslog_conf/log_handle.sh ${D}${sbindir}/
install -m 755 ${S}/source/scripts/init/syslog_conf/syslog_conf_tool.sh ${D}${sbindir}/
install -m 644 ${S}/source/scripts/init/service.d/event_flags ${D}${sysconfdir}/utopia/service.d/
install -m 644 ${S}/source/scripts/init/service.d/rt_tables ${D}${sysconfdir}/utopia/service.d/rt_tables
ln -sf /usr/sbin/log_start.sh ${D}/fss/gw/usr/sbin/log_start.sh
ln -sf /usr/sbin/log_handle.sh ${D}/fss/gw/usr/sbin/log_handle.sh


#Mounting nvram
sed -i '/Before=CcspPandMSsp.service/a Requires=mount-nvram.service' ${D}${systemd_unitdir}/system/ApplySystemDefaults.service
}

FILES:${PN} += " \
                /minidumps/ \
"
