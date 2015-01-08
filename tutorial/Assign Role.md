## Assign Role

POSHKnife does not yet have the core plugins to be able to manipulate the run list assigned to a node from the command line, like 'knife' does.  This is on the [[ToDo]] list of things to be done.

So this has to be done using the Chef web interface.  Assuming that the node is registered with the Chef server, go to the node and then select edit.  In the following screen drag the new role to the run list of the server.

<img src="../wiki/images/chef_assign_role.png" alt="Assign Role in Chef">

NOTE:  This is a screen shot from the Open Source version of chef.

Once this has been done save the node configuration.
