# Customizing a Model #

## Custom estimated action duration ##

By default, BtrPlace estimates an action takes 1 second to complete. This can be changed to reflect your
infrastructure more properly.

For each kind of action, a [DurationEvaluator](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluator.html) estimates its duration. These evaluators are accessiblefrom the [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html) associated to the `ChocoReconfigurationAlgorithm`. A default one is provided but it can be accessed/changed from a getter/setter. using [pre-defined](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/package-summary.html) or a custom implementations of `DurationEvaluator`.

The following snipped makes a new evaluator and associates it to the action of VM live-migration. This evaluator states the action duration equals the amount of memory allocated to the VMs plus 3 seconds (see method `customizeMigrationDution` in the tutorial source code):

```java
  ChocoReconfigurationAlgorithm cra = ...
  ...
  DurationEvaluators devs = cra.getDurationEvaluators();

  DurationEvaluator ev = new DurationEvaluator() {
    @Override
    public int evaluate(UUID e) {
      return rcMem.get(e) + 3;
    }
  };
  //Associate the evaluator to an action.
  devs.register(MigrateVM.class, ev);
```

## Element attributes ##

[Attributes](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Attributes.html) allow to provide additional informations
about given elements in a model. The page [[Attributes]] describes the support attributes.

As an example, it is possible to indicat a VM can be relocate using either live-migration or re-instantiation. This possibility is given to the reconfiguration algorithm using two VM attributes: `clone` to indicate the VM can be re-instantiated, and `template` to indicate thetemplate to use to re-instantiate a new VM if needed.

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