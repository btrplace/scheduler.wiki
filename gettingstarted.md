# Getting started #

Btrplace is a flexible algorithm to place Virtual Machines (VMs) on servers in a hosting platforms.
Basically, it will manage VMs according to stated constraints. As a user of the algorithm, you only
have to declare the constraints you want to have satisfied. Btrplace will then compute a viable placement, and
a schedule of actions to reach it by itself.

This tutorial presents how to use Btrplace to solve
a basic placement problems. The complete source code of this tutorial can be found [there](http://GettingStarted.java).

## Defining a model ##

A [model](http://btrp.inria.fr:8080/apidocs/releases/btrplace/solver/last/btrplace/model/Model.html) depicts a consistent view of a virtualized hosting platforms. It is composed of

* a [mapping](http://btrp.inria.fr:8080/apidocs/releases/btrplace/solver/last/btrplace/model/Mapping.html) to declare the element states and current VMs placement.

* a serie of [views] (http://btrp.inria.fr:8080/apidocs/releases/btrplace/solver/last/btrplace/model/ModelView.html) to declare domain-specific informations about the elements, such as their resources consumptions.

* some [attributes] (http://btrp.inria.fr:8080/apidocs/releases/btrplace/solver/last/btrplace/model/ModelView.html) that indicate options for certain elements.

Elements are identified by a UUID. Below is the java code
to create a sample model

```java
UUID n1 = UUID.randomUUID();
UUID n2 = UUID.randomUUID();
UUID n3 = UUID.randomUUID();
UUID n4 = UUID.randomUUID();

Mapping m = new DefaultMapping();
```
