# Notifications

One of the most attractive features of Chef is its ability to notifiy services, and other resources, when a file or template has been modified.  This is an extremely important feature as it is allows modifications to be made to critical system files by Chef and only if a change has been made for the depdendant service to be restarted.

This is also extremely helpful in ensuring that the configuration is as is stated in Chef and not as someone may have decided the file should look like.  In this case the file would be reverted back to how the configuration states it should be the next time POSHchef runs.

This feature has been incorporated into POSHChef.  It is only possible to notify services to be restarted at the end of the POSHChef run and not immediately.  This is because there is no way to call other resources within a DSC resource which means that a resource cannot directly call for the service to be restarted, unless it has been programmed into the recipe.

## How do Notifications work?

Resources that are notification aware have two extra parameters that can be specified:

1.  Notifications - this is an array of services that need to be notified of a change
2.  NotifiesServicePath - this is the path to the services file

So when a resource needs to restart a service on a change the Notification array needs to be specified, e.g.

```
    Template "App Configuration" {
        Ensure = "Present"
        Source = "app.config"
        Target = "C:\Inetpub\wwwroot\app.config"
        Notifies = @("W3SVC")
    }
```

In this example the W3SVC service will be notified if the 'app.config' file changes.

During the DSC run the service name will be added to the service notification service file, which by default is

    C:\POSHChef\notifications\service.txt

After the DSC run has complete POSHChef will analyse this file and determine which services need to be restarted, this is done in the order that the services are listed.  It is important to note that if the service has been specified multiple times, only the first instance of the the name will acted upon.  So take the fololowing services file:

    W3SVC
    DNSServer
    W3SVC

So in this case the W3SVC service will be restarted and then the DNSServer service.

## Why is this being done outside DSC?

Desired State Configuration is about how the machine should be configured at this point in time.  So there maybe a recipe that states the ```W3SVC``` service should be running.  This means that DSC will start the service if it is stopped, but there is not mechanism to restart the service on an event.

POSHChef uses the servcies file to determine what ones should be restarted.  This does not change the ethos behind DSC as the service should be running again afterwards.  If the service does not start then there is a problem with the configuration the service is dependant upon which means that DSC would not able to start the service either.