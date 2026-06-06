# 2026-06-06 13:27:45 by RouterOS 7.20.8
# system id = SDeA3+qFDLA
#
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
/port
set 0 name=serial0
/ip address
add address=10.10.10.2/30 interface=ether3 network=10.10.10.0
add address=10.10.20.2/30 interface=ether2 network=10.10.20.0
/ip dhcp-client
add default-route-tables=main disabled=yes interface=ether1
/system identity
set name=R2
/tool romon
set enabled=yes
