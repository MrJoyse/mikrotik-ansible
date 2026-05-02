# may/02/2026 21:53:50 by RouterOS 6.48.6
# software id = J43C-3VMP
#
# model = RB952Ui-5ac2nD
# serial number = HCN08A83FTM
/interface bridge
add name=bridge-lan
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
add authentication-types=wpa2-psk mode=dynamic-keys name=home-auth \
    supplicant-identity=MikroTik wpa2-pre-shared-key=A4HQMmGr
add authentication-types=wpa2-psk group-ciphers=tkip,aes-ccm mode=\
    dynamic-keys name=uplink-auth supplicant-identity=MikroTik \
    unicast-ciphers=tkip,aes-ccm wpa-pre-shared-key=DPDPC56CC2D0 \
    wpa2-pre-shared-key=DPDPC56CC2D0
/interface wireless
set [ find default-name=wlan1 ] disabled=no mode=ap-bridge security-profile=\
    home-auth ssid=Mikrotik-181
set [ find default-name=wlan2 ] band=5ghz-a/n/ac channel-width=\
    20/40/80mhz-eeeC country=belarus disabled=no frequency=5240 \
    security-profile=uplink-auth ssid=WLAN_5G_C2D0
/ip pool
add name=lan-pool ranges=192.168.2.100-192.168.2.199
/ip dhcp-server
add address-pool=lan-pool disabled=no interface=bridge-lan name=dhcp-lan
/interface bridge port
add bridge=bridge-lan interface=ether1
add bridge=bridge-lan interface=wlan1
/ip address
add address=192.168.2.1/24 interface=bridge-lan network=192.168.2.0
/ip dhcp-client
add disabled=no interface=wlan2
/ip dhcp-server network
add address=192.168.2.0/24 dns-server=1.1.1.1,8.8.8.8 gateway=192.168.2.1
/ip firewall filter
add action=accept chain=input connection-state=established,related
add action=accept chain=forward connection-state=established,related
add action=drop chain=input connection-state=invalid
add action=drop chain=forward connection-state=invalid
add action=accept chain=input in-interface=bridge-lan
add action=accept chain=forward in-interface=bridge-lan out-interface=wlan2
add action=drop chain=input
add action=drop chain=forward
/ip firewall nat
add action=masquerade chain=srcnat out-interface=wlan2
/system clock
set time-zone-name=Europe/Minsk
/system identity
set name=MT-HOME