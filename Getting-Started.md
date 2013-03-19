# Getting started #


Btrplace is a flexible algorithm to place Virtual Machines (VMs) on servers in a hosting platforms.
Basically, it manages VMs according to constraints that control their management. As a user of the algorithm, you only have to declare the constraints you want to have satisfied. Btrplace will then compute a viable placement, and a schedule of actions to reach it by itself. This tutorial presents the fundaments of BtrPlace.

* [Associated source code] (https://github.com/fhermeni/btrplace-solver/blob/develop/examples/src/main/java/btrplace/examples/GettingStarted.java)
* [Get the tutorials launcher]()

BtrPlace is articulated around 4 primitives:

* The [model](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Model.html) depicts the current state of a virtualized hosting platforms. It is usually generated from monitoring data

* A [reconfiguration plan](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/ReconfigurationPlan.html). A plan consists of a scheduled set of actions to execute. A plan allows to transit from a source model to a destination model.

* A set of [Satisfaction Oriented Constraints ( SatConstraints)](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/SatConstraint.html). A SatConstraint imposes a restriction on a model or a reconfiguration. On a model, it provides a _discrete_ restriction. On a plan, it imposes a _continuous_ restriction. Basically, it allows to control the state of the elements (VMs, servers), the resource allocation, the VMs placement, ...

* A [reconfiguration algorithm](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/ReconfigurationAlgorithm.html) is an algorithm that takes a model and a set of constraints as a parameter. It checks if the model is consistent with regards to the states constraints. If not, it computes a plan to reach a model that satisfies all the constraints simultaneously.


## Defining a model ##

A [model](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Model.html) is composed of several elements, that are required or optional:

* The [mapping](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Mapping.html) (required) declares the current servers states and the current VMs states and placement.

* a serie of [views] (http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/ModelView.html) (optional) to declare domain-specific informations about the elements, such as their resources consumptions.

* some [attributes] (http://btrp.inria.fr:8080/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/ModelView.html) (optional that indicate options for certain elements.

In this tutorial, we will reproduce the model that is depicted by the following figure.

[[img/gettingStarted/source.svg|frame|alt="The source model"|float=left]]


### The mapping###

In Btrplace, as in many hypervisors, elements such as servers and VMs are identified by a UUID.

```java
UUID n1 = UUID.randomUUID();
UUID n2 = UUID.randomUUID();
UUID n3 = UUID.randomUUID();
UUID n4 = UUID.randomUUID();

Mapping m = new DefaultMapping();
//4 online nodes        
map.addOnlineNode(n1);
map.addOnlineNode(n2);
map.addOnlineNode(n3);
map.addOnlineNode(n4);

//The 6 running VMs
map.addRunningVM(vm3, n1); //vm3 runs on n1
map.addRunningVM(vm2, n1);

map.addRunningVM(vm1, n3);
map.addRunningVM(vm5, n3);
map.addRunningVM(vm4, n3);

map.addRunningVM(vm6, n4);
```

### Describing the current resource usage ##

In Btrplace, a resource is defined using a special view called [ShareableResource](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/btrplace/model/view/ShareableResource.html). This allows to specify
the *physical resource capacity* of the nodes and the *virtual resource usage* of the VMs.

Below is the code to use to declare a "cpu" resource.For this example, it will indicates the amount of physical CPUs available on the nodes, and the amount of virtual CPUs that are allocated to the VMs.

```java
        ShareableResource rcCPU = new ShareableResource("cpu");
        //Each of the node has 8 pCPUs
        rcCPU.set(n1, 8);
        rcCPU.set(n2, 8);
        rcCPU.set(n3, 8);
        rcCPU.set(n4, 8);

        //VMs uses between 2 and 5 vCPUs
        rcCPU.set(vm1, 2);
        rcCPU.set(vm2, 3);
        rcCPU.set(vm3, 4);
        rcCPU.set(vm4, 3);
        rcCPU.set(vm5, 3);
        rcCPU.set(vm6, 5);
```

### Building the resulting model ###
```java

Model mo = new DefaultModel(map);
mo.attach(rcCPU);
```

## Stating constraints ##

Constraints are independant elements that impose
a restriction on a model. Typically, it may restrict the VMs placement, their state, their resource allocation, ...

The following code creates a set of 5 constraints

```java
  Set<SatConstraint> cstrs = new HashSet<SatConstraint>();

  //We disallow CPU overbooking, so each unit of
  //virtual resource consumes one unit of physical
  //resource on every nodes
  Set<UUID> allNodes = new HashSet<UUID>(Arrays.asList(n1, n2, n3, n4));
  cstrs.add(new Overbook(allNodes, "cpu", 1));      

  //VM2 and VM3 must be running on distinct nodes
  cstrs.add(new Spread(new HashSet<UUID>(Arrays.asList(vm2, vm3))));

  //VM1 must have at least 3 virtual CPU dedicated to it
  cstrs.add(new Preserve(Collections.singleton(vm1), "cpu", 3));

  //node N4 must be offline
  cstrs.add(new Offline(Collections.singleton(n4)));
```
