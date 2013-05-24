# Customizing a Model #

## Custom estimated action duration ##

By default, BtrPlace estimates an action takes 1 second to complete. This can be changed to reflect your
infrastructure more properly.

For each kind of action, a [DurationEvaluator](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluator.html) estimates its duration. These evaluators are accessiblefrom the [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html) associated to the `ChocoReconfigurationAlgorithm`. A default one is provided but it can be accessed/changed from a getter/setter. using [pre-defined](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/package-summary.html) or a custom implementations of `DurationEvaluator`.

The following snipped makes a new evaluator. This evaluator states the action duration equals two times the amount of memory allocated to the VMs plus 3 seconds:

```java
class MyMigrationEvaluator implements DurationEvaluator {

  ShareableResource rc;

  MyMigrationEvaluator(ShareableResource rcMem) {
    rc = rcMem;
  }

  @Override
  public int evaluate(UUID e) {
    return rc.get(e) * 2 + 3;
  }
}    
```

This evaluator is associate to the `MigrateVM` action as following:

```java
DurationEvaluators dev = cra.getDurationEvaluators();
dev.register(MigrateVM.class,
  new MyMigrationEvaluator((ShareableResource) mo.getView(ShareableResource.VIEW_ID_BASE + "mem")));
```

## Element attributes ##

[Attributes](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Attributes.html) allow to provide additional informations
about given elements in a model. The supported attributs are described [[here|Attributes]].

As an example, it is possible to indicat a VM can be relocate using either live-migration or re-instantiation. This possibility is given to the reconfiguration algorithm using two VM attributes: `clone` to indicate the VM can be re-instantiated, and `template` to indicate the template to use to re-instantiate a new VM if needed.

The following snipped set the template for all the VMs by alternating *small* and *large* templates. In addition, the *clone* attribute is set to `true` for every VM to allow their re-instantiation.

```java
Attributes attrs = mo.getAttributes();

for (UUID vm : mo.getMapping().getAllVMs()) {
  long i = vm.getLeastSignificantBits();
  attrs.put(vm, "template", i % 2 == 0 ? "small" : "large");
  attrs.put(vm , "clone", true);
}        
```


| Schedule     | Action             |
|--------------|-------------------
| 0:00 to 0:01 | boot vm10 on n1
| 0:00 to 0:02 | forge vm6' 
| 0:00 to 0:07 | migrate vm5 from n1 to n2
| 0:02 to 0:03 | boot vm6' on n1
| 0:03 to 0:04 | shutdown vm6

## Conclusion ##

In this tutorial, we saw how to customize a model using attributes how to change the estimated actions duration.
Have a look to the complete list of [[supported attributes|Attributes]] for more informations about the attributes.
The [[next tutorial|Basic Tuning]] is about the tuning of a reconfiguration algorithm to control the solving duration and the quality of the computed plans.