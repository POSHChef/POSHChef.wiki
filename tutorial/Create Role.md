## Create Role

The next stage is to create a role that will hold the runlist that needs to be executed on the server.  This is not strictly necessary as it is possible to just add the recipes that are required directly to the node, however using a role gives some additional flexibility.

### Role text

A role is a JSON file that contains a structure that is understood by the Chef server.  It is possible to specify attributes and different environment run lists, however for this tutorial a very simple role will be created.

Copy or write the following text to the file 'c:\chef-repo\roles\trainee.json'

```json
{
  "name": "trainee",
  "description": "Role created int he POSHChef tutorial",
  "chef_type": "role",
  "json_class": "Chef::Role",
  "default_attributes": {

  },
  "run_list": [
    "recipe[trainee]"
  ]
}
```

If the tests should be run as well the Pester and Chocolatey cookbooks are required. Chocolatey is a dependency for Pester and does not have to be included in the run list, however the default recipe for Pester should be included so that Pester itself is installed.  Additionally POSHChef must be told that tests are enabled.

The modified role would now look like:

```json
{
  "name": "trainee",
  "description": "Role created int he POSHChef tutorial",
  "chef_type": "role",
  "json_class": "Chef::Role",
  "default_attributes": {
    "tests": {
      "enabled": true
    }
  },
  "run_list": [
    "recipe[Pester]",
    "recipe[trainee]"
  ]
}
```
