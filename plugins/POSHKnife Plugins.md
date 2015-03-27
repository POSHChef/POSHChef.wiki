# Knife Plugins

There are a number of plugins that ship with POSHChef for use with POSHKnife.  Most of them are modeled on the plugins that are available in Chef.

The following is a list of the plugins that are available:

| Name                   | Description                                                             | Status |
|:-----------------------|:------------------------------------------------------------------------|:-------|
| [[client_create]]      | Create a new client on the server. This returns the keys for the client | stable |
| [[client_delete]]      | Remove a client from the chef server                                    | stable |
| [[client_list]]        | List all the clients registered on the chef server                      | stable |
| [[cookbook_create]]    | Create a new cookbook in the cookbook path                              | stable |
| [[cookbook_download]]  | Download and extend a community cookbook                                | stable |
| [[cookbook_delete]]    | Delete a cookbook from the chef server                                  | stable |
| [[cookbook_extend]]    | Extend a community cookbook to support POSHChef                         | stable |
| [[cookbook_files]]     | List the files in a cookbook from the chef server                       | stable |
| [[cookbook_list]]]     | List cookbooks that are on the Chef server                              | stable |
| [[cookbook_upload]]    | Upload a cookbook to the chef server                                    | stable |
| [[databag_create]]     | Create a new databag on the chef server                                 | stable |
| [[databag_delete]]     | Remove a databag or databag items from a databag                        | stable |
| [[databag_get]]        | Get an item from a databag                                              | stable |
| [[databag_item]]       | Upload an item into a specific databag                                  | stable |
| [[databag_list]]       | List all the databags on the chef server                                | stable |
| [[environment_create]] | Create a new environment on the server with a JSON file                 | stable |
| [[environment_delete]] | Remove an environment from the chef server                              | stable |
| [[environment_list]]   | List all the environments on the chef server                            | stable |
| [[environment_nodes]]  | List all the nodes that are assigned to an environment                  | stable |
| [[environment_show]]   | Display the object for a specific environment                           | stable |
| [[environment_upload]] | Upload a JSON file to create a new environment on the chef server       | stable |
| [[node_create]]        | Create a new node, with an optional runlist, on the chef server         | stable |
| [[node_delete]]        | Remove a node or nodes from the chef server                             | stable |
| [[node_edit]]          | Edit a node on the chef server with a JSON file                         | stable |
| [[node_environment]]   | Set the environment for a specified node                                | stable |
| [[node_list]]          | Show all the nodes registered with the chef server                      | stable |
| [[node_runlist]]       | Set the run list items for a node                                       | stable |
| [[node_show]]          | Display information about a specific node                               | stable |
| [[plugin_help]]        | Display the help for a specific plugin                                  | stable |
| [[plugin_install]]     | Install a custom plugin to your configured plugins directory            | beta   |
| [[role_delete]]        | Remove a role from the chef server                                      | stable |
| [[role_list]]          | List roles that are registered on the server                            | stable |
| [[role_show]]          | Display a specific node on the Chef server                              | stable |
| [[role_upload]]        | Upload a role to the chef server                                        | stable |
| [[search]]             | Search the chef server with a lucene query                              | stable |
| [[user_create]]        | Create a new user on the chef server.  Returns the keys for access      | stable |
| [[user_delete]]        | Remove a user or users from teh chef server                             | stable |
| [[user_list]]          | List all the users registered on the chef-server                        | stable |

Additional plugins can be written and added to the plugins directory in the ```basedir``` for POSHChef.  Please refer to the [[Custom Plugins]] section for more information.
