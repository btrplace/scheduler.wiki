# Basic tuning of the reconfiguration algorithm #

[Associated source code] (https://github.com/fhermeni/btrplace-solver/blob/develop/examples/src/main/java/btrplace/examples/BasicTuning.java)


The [ChocoReconfigurationAlgorithm](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/ChocoReconfigurationAlgorithm.html) provides a couple of getters/setters allows to tune basic parameters.

## Optimizing the computed solution##

By default, Btrplace stops once a solution has been found. However, it might be worthy to let it try to
improve the solution if a [ReconfigurationObjective](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/objective/ReconfigurationObjective.html) has been set to optimize a solution to the possible.

* `ChocoReconfigurationAlgorihm.doOptimize(boolean)` tells BtrPlace if it can continue searching
once a first solution has been computed

* `ChocoReconfigurationAlgorihm.setObjective(boolean)` declares the [ReconfigurationObjective](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/objective/ReconfigurationObjective.html) to consider when solving a problem. By default, it is [MinMTTR](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/objective/minMTTR/MinMTTR.html) which tries to make reconfiguration plan as small and fast as possible.

## Setting a timeout ##

By default, BtrPlace stops the solving process until a solution has been found. Solving big or hard problems may then take a non-reasonnable time (from milliseconds to hours or even days). `ChocoReconfigurationAlgorihm.setTimeLimit(int)` specifies a timeout value. This timeout must be set carefully. If the value is too big, BtrPlace may waste some time at trying to improve a solution. If the value is too short, BtrPlace may not have enough time to compute a single solution.

## Repair mode ##

By default, BtrPlace considers every VMs when it solves a model. This may lead to a non-reasonnable solving process duration when a few number of constraints are violated. The _repair_ approach addresses that problem by trying to reduce as possible the number of VMs to consider in the model. The downside is that in some corner cases, it may not be able to compute a solution. 

`ChocoReconfigurationAlgorihm.doRepair(boolean)` allows to enable/disable the repair approach

## Customizing the estimated action duration ##

By default, BtrPlace estimates an action takes 1 second to complete. This can be changed to reflect your
infrastructure more properly.

The action duration is estimated from the [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/0.29/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html) associated to the `ChocoReconfigurationAlgorithm`. A default one is provided but it can be accessed/changed from a getter/setter.

The `DurationEvaluators` allows to register one [DurationEvaluator (http://btrp.inria.fr/apidocs/releases/btrplace/solver/0.29/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluator.html) per action. Such an evaluator will be used automatically by the reconfiguration algorithm to get the estimated duration of an action on a given VM.

There is only a few [implementations](http://btrp.inria.fr/apidocs/releases/btrplace/solver/0.29/index.html?btrplace/solver/choco/durationEvaluator/package-summary.html) of `DurationEvaluator` and these may not cover all your needs. If you need to develop your own, just make a new implementation and register it inside the `DurationEvaluators` associated to the reconfiguration algorithm.

```java
    /**
     * We customize the estimate duration of the VM migration action
     * to be equals to 1 second per GB of memory plus 3 seconds     
     */
    private void customizeMigrationDuration(ChocoReconfigurationAlgorithm cra) {
        DurationEvaluators devs = cra.getDurationEvaluators();

        DurationEvaluator ev = new DurationEvaluator() {
            @Override
            public int evaluate(UUID e) {
                return rcMem.get(e) + 3;
            }
        };
        devs.register(MigrateVM.class, ev);
    }
```