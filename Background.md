# Background

POSHChef has been developed at ASOS.  It is used by the DevOps ALM (Application Lifecycle Management) team to ensure that Windows machines are configured correctly so that the ASOS software can be installed.  Currently this is just for DEV and TEST environments but the plan is for it to configure other environments such as PreProd and eventually maybe even Production.

POSHChef is one of the technologies that is being used to automatically create environments.  The goal of this is to be able to tear down and rebuild environments on request at much greater speed than has been possible before.

The process of building up environments is as follows:

<img src="../wiki/images/create_environment.png" alt="Create Environment" />

As can be seen POSHChef is used once the machine has been created and it has been powered on.  

POSHChef has been in development for over a year and in that time it has gone through a lot of modifications, but it has had a lot of testing and it is now being used in anger at ASOS.  We have our first two teams lined up to use the newly created environments.

At ASOS we hope to have all our DEV and TEST environments running in vCloud and using POSHChef for their configuration.  This will consist of about 160 evironments and roughly 900 machines!  This was the main driver behind the development as it was getting difficult to manage so many machines by hand.

## Why did we do it?

About 18 months ago there was a requirement to build and automated provisioning system.  There were a few technologies on the table but the two that were most popular where:

  1. Chef
  2. DSC

At first glance these seemed to be destined never to work together, although Opscode was working with Mircosoft at the time to bring DSC integration with Chef but this had not been released.

In the end both were chosen but there was resistance to adding another scripting language to Windows as well as the fact that ASOS uses .NET as its development platform which meant people maybe uncomfortable with learning another language.

The idea to create a PowerShell based Chef client was appealing.  It would fit in with they way the deployment systems worked, as these were written in PowerShell.  Therefore the ALM team were happy with PowerShell so introducing a configuration management system that used PowerShell would help garner confidence and usage.

Finally as the Chef Server API is well documented and PowerShell has good support for REST interfaces it was decided that writing such a client was worth it.

By using DSC it is possible to download and use third party and community resources (although at the moment the wrapper to enable the seemless integration is still being worked on) which again would help adoption and assist rapid provisioning of new technologies as and when it was required.

It has been an interesting time but a fun one and we are now getting to the point of reaping the benefits of all the work.  We hope that the project is useful to others as well.
