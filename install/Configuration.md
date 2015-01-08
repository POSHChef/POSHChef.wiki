# Configuration

Once POSHChef has been installed it needs to be configured to communicate with the Chef server.

There are two functions that need to be configured 'POSHChef' and 'POSHKnife'.  Each one has its own, very similar, configuration file which can be created manually or automatically using some built in cmdlets.

[[POSHChef Configuration]] - follow the instructions here to configure a node to run POSHChef
[[POSHKnife Configuration]] - follow the steps on this page to configure a workstation to be able to administer a Chef server

Both of the configuration pages will require a client key that has been generated on the Chef server before hand.  The private key for the node should be copied securely, especially if it refers to an admin account on the Chef server.
