# Basic tuning of the reconfiguration algorithm #

[Associated source code] (https://github.com/fhermeni/btrplace-solver/blob/develop/examples/src/main/java/btrplace/examples/SolverTuning.java).

The [ChocoReconfigurationAlgorithm](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/ChocoReconfigurationAlgorithm.html) provides a couple of getters/setters allows to tune basic parameters. In this tutorial, we create a model involving 100 nodes and 600 VMs. VMs consume a different amount of memory and 2GB of network bandwidth. The stated constraints makes some of the VMs ask for a 4GB bandwidth. Btrplace must then compute a plan that relocate of them VMs to satisfy the constraints.  By tuning the reconfiguration algorithm, we can control the quality of the computed solutions and the solving duration.

## Optimizing the computed solution##

By default, Btrplace stops once a solution has been found. However, it might be worthy to let it try to
improve the solution if a [ReconfigurationObjective](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/objective/ReconfigurationObjective.html) has been set to optimize a solution to the possible.

* `ChocoReconfigurationAlgorihm.doOptimize(boolean)` tells BtrPlace if it can continue searching
once a first solution has been computed

* `ChocoReconfigurationAlgorihm.setObjective(boolean)` declares the [ReconfigurationObjective](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/objective/ReconfigurationObjective.html) to consider when solving a problem. By default, it is [MinMTTR](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/objective/minMTTR/MinMTTR.html) which tries to make reconfiguration plan as small and fast as possible.

The following output is the statistics related to the solving process of our sample model. The statistics were obtained using `ChocoReconfigurationAlgorithm.getSolvingStatistics()`. As the solving process is not deterministic, so the results may differ on your machine:

```
100 node(s); 600 VM(s); 20 constraint(s); optimize; timeout: 5s
Building duration: 618ms (core-RP) + 20ms (specialization)
After 5027ms of search (timeout): 2139 opened search node(s), 1419 backtrack(s), 2 solution(s):
	1) at 1204ms: 812 node(s), 15 backtrack(s), objective: 252
	2) at 2007ms: 1624 node(s), 26 backtrack(s), objective: 140
```

## Setting a timeout ##

By default, BtrPlace stops the solving process until a solution has been found. Solving big or hard problems may then take a non-reasonnable time (from milliseconds to hours or even days). `ChocoReconfigurationAlgorihm.setTimeLimit(int)` specifies a timeout value. This timeout must be set carefully. If the value is too big, BtrPlace may waste some time at trying to improve a solution. If the value is too short, BtrPlace may not have enough time to compute a single solution.

## Repair mode ##

By default, BtrPlace considers every VMs when it solves a model. This may lead to a non-reasonnable solving process duration when a few number of constraints are violated. The _repair_ approach addresses that problem by trying to reduce as possible the number of VMs to consider in the model. The downside is that in some corner cases, it may not be able to compute a solution. 

`ChocoReconfigurationAlgorihm.doRepair(boolean)` allows to enable/disable the repair approach.

The following output shows the statistics about the resolution of our sample problem using the repair mode. With regards to the previous resolution, BtrPlace only focuses on 20 VMs instead of 600 VMs and required less than 90ms to compute a reconfiguration plan having the same quality (ie. the same objective value).

```
100 node(s); 600 VM(s) (20 managed); 20 constraint(s); optimize; timeout: 5s
Building duration: 86ms (core-RP) + 4ms (specialization)
After 5091ms of search (timeout): 896 opened search node(s), 36044 backtrack(s), 1 solution(s):
	1) at 0ms: 232 node(s), 14 backtrack(s), objective: 140
```