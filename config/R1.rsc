# 2026-06-06 13:25:14 by RouterOS 7.20.8
# system id = Zpdc++FHbKJ
#
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
/ip ipsec profile
add dh-group=modp1024 enc-algorithm=aes-128 name="For London"
/ip ipsec peer
add address=10.10.20.1/32 name=peer1 profile="For London"
/ip ipsec proposal
add enc-algorithms=aes-128-cbc lifetime=1d name=proposal1 pfs-group=none
/port
set 0 name=serial0
/ip address
add address=10.10.10.1/30 interface=ether1 network=10.10.10.0
add address=192.168.0.1/24 interface=ether2 network=192.168.0.0
/ip dhcp-client
add interface=ether1
/ip firewall nat
add action=accept chain=srcnat dst-address=192.168.1.0/24 src-address=\
    192.168.0.0/24
add action=masquerade chain=srcnat src-address=192.168.0.0/24 to-addresses=\
    10.10.10.1
/ip ipsec identity
add peer=peer1
/ip ipsec policy
add dst-address=192.168.1.0/24 peer=peer1 proposal=proposal1 src-address=\
    192.168.0.0/24 tunnel=yes
/ip route
add disabled=no distance=1 dst-address=0.0.0.0/0 gateway=10.10.10.2 \
    routing-table=main scope=30 suppress-hw-offload=no target-scope=10
/system identity
set name=R1
