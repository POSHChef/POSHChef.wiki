# POSHChef Plugins

POSHChef plugins mimic the information that comes from Ohai in Chef and create similar attributes for the node.  There are two plugins that ship with POSHChef.

|     Name     |                   Description                    | Status |
|--------------|--------------------------------------------------|--------|
| [[network]]  | Returns network card information for the machine | stable |
| [[platform]] | Retuns OS information, uptime, service packs etc | stable |

Additional plugins can be written and added to the plugins directory in the ```basedir``` for POSHChef.  Please refer to the [[Custom Plugins]] section for more information.