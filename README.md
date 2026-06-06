# MikroTik Site-to-Site IPsec VPN Lab

A lab demonstrating Site-to-Site IPsec VPN connectivity between two remote LANs using MikroTik RouterOS.

## Topology

![Topology](topology.png)

## Network Diagram

Dhaka LAN <---> R1 <---> R2 <---> R3 <---> London LAN

### Addressing Plan

| Device    | Interface | IP Address     |
| --------- | --------- | -------------- |
| R1        | ether1    | 10.10.10.1/30  |
| R2        | ether3    | 10.10.10.2/30  |
| R2        | ether2    | 10.10.20.2/30  |
| R3        | ether1    | 10.10.20.1/30  |
| R1        | ether2    | 192.168.0.1/24 |
| R3        | ether2    | 192.168.1.1/24 |
| Dhaka PC  | eth0      | 192.168.0.2    |
| London PC | eth0      | 192.168.1.2    |

## Objective

Establish a secure IPsec tunnel between:

- 192.168.0.0/24 (Dhaka)
- 192.168.1.0/24 (London)

so hosts on both LANs can communicate securely across the transit network.

## Technologies Used

- MikroTik RouterOS
- IPsec Site-to-Site VPN
- Static Routing
- GNS3 / EVE-NG / CHR Lab Environment

## Configuration Files

| Router | File           |
| ------ | -------------- |
| R1     | configs/R1.rsc |
| R2     | configs/R2.rsc |
| R3     | configs/R3.rsc |

## Verification

### Check IPsec Peers

```routeros
/ip ipsec active-peers print
```

### Check Installed SAs

```routeros
/ip ipsec installed-sa print
```

### Ping Test

From Dhaka:

```bash
ping 192.168.1.2
```

Expected Result:

```text
Reply from 192.168.1.2
```

## Skills Demonstrated

- MikroTik RouterOS Administration
- IPsec VPN Deployment
- Routing Fundamentals
- Network Troubleshooting
- Secure Site-to-Site Connectivity

## Author

Tarek Rahman

Networking & System Administration Labs
