## Network Route Resource

Full Name: POSHChef_NetworkRouteResource
Friendly Name: NetworkRoute

### Synopsis

Manage network routes on a machine

### Parameters

| Name        | Description                                   | Type    | Permitted Values | Mandatory |
|:------------|:----------------------------------------------|:--------|:-----------------|:----------|
| Destination | Destination network                           | String  |                  | Yes       |
| Description | A brief description of the route              | String  |                  | No        |
| Mask        | Subnet mask of the destination                | String  |                  | No        |
| Gateway     | Gateway to use to get to the destination      | String  |                  | No        |
| Metric      | Metric associated with the route              | String  |                  | No        |
| Persistent  | Whether the route should be persistent or not | Boolean |                  | No        |
| Name        | Name of the route                             | String  |                  | Non       |
| Ensure      | Specify if should exist or not                | String  | Present, Absent  | No        |

### Description

This resource allows network routes to be added to the machine using recipes.

The resource uses WMI to determine if the route exists or not.  If result of the test is false and the route has to be added or removed the built in ```route.exe``` command is used to perform the action.

Unless otherwise stated routes are assumed to be persistent.

### Examples

#### Add a simple route

```PowerShell
NetworkRoute "VPN" {
  Destination = "192.168.122.0"
  Mask = "255.255.255.0"
  Gateway = "10.120.1.1"
  Description = "Allow access to VPN network"
  Name = "VPN Network"
}
```

This example would result in the following command being run on the machine if the route did not already exist.

```route add 192.168.122.0 mask 255.255.255.0 10.120.1.1```
