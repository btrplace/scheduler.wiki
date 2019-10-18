# Basic tuning of the reconfiguration algorithm #

[Associated source code] (https://github.com/fhermeni/btrplace-solver/blob/develop/examples/src/main/java/btrplace/examples/SolverTuning.java).

The [ChocoReconfigurationAlgorithm](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/ChocoReconfigurationAlgorithm.html) provides a couple of getters/setters allows to tune basic parameters. In this tutorial, we create a model involving 100 nodes and 600 VMs. VMs consume a different amount of memory and 1GB of network bandwidth. The stated constraints makes some of the VMs ask for a 4GB bandwidth. Btrplace must then compute a plan that relocate of them VMs to satisfy the constraints.  By tuning the reconfiguration algorithm, we can control the quality of the computed solutions and the solving duration.

## Optimizing the computed solution ##

By default, Btrplace stops once a solution has been found. However, it might be worthy to rely
on the [OptConstraint](http://btrp.inria.fr/apidocs/snapshots/btrplace/solver/index.html?btrplace/model/constraint/OptConstraint.html) passed as a parameter to make it try to improve the solution if possible.
The default OptConstraint is [MinMTTR](http://btrp.inria.fr/apidocs/snapshots/btrplace/solver/index.html?btrplace/model/constraint/MinMTTR.html) which tries to make reconfiguration plan as small and fast as possible but it can be changed easily by giving another constraint as a parameter of the `ChocoReconfigurationAlgorihm.solve()` method.


* `ChocoReconfigurationAlgorihm.doOptimize(boolean)` tells BtrPlace if it can continue searching
once a first solution has been computed

The following output is the statistics related to the solving process of our sample model. The statistics were obtained using `ChocoReconfigurationAlgorithm.getStatistics()`. As the solving process is not deterministic, the results may differ on your machine:

```
100 node(s); 600 VM(s); 120 constraint(s); optimize; timeout: 5s
Building duration: 536ms (core-RP) + 23ms (specialization)
After 5001ms of search (terminated): 1240 opened search node(s), 1617 backtrack(s), 2 solution(s):
  1) at 2313ms: 703 node(s), 0 backtrack(s), objective: 140
  2) at 4272ms: 1225 node(s), 1007 backtrack(s), objective: 138
```

## Setting a timeout ##

By default, BtrPlace stops the solving process until a solution has been found. Solving big or hard problems may then take a non-reasonnable time (from milliseconds to hours or even days). `ChocoReconfigurationAlgorihm.setTimeLimit(int)` specifies a timeout value. This timeout must be set carefully. If the value is too big, BtrPlace may waste some time at trying to improve a solution. If the value is too short, BtrPlace may not have enough time to compute a single solution.

## Repair mode ##

By default, BtrPlace considers every VMs when it solves a model. This may lead to a non-reasonnable solving process duration when a few number of constraints are violated. The _repair_ approach addresses that problem by trying to reduce as possible the number of VMs to consider in the model. The downside is that in some corner cases, it may not be able to compute a solution. 

`ChocoReconfigurationAlgorihm.doRepair(boolean)` allows to enable/disable the repair approach.

The following output shows the statistics about the resolution of our sample problem using the repair mode. With regards to the previous resolution, BtrPlace only focuses on 20 VMs instead of 600 VMs and required less than time to compute a reconfiguration plan having the same quality (ie. the same objective value).

```
100 node(s); 600 VM(s) (20 managed); 120 constraint(s); optimize; timeout: 5s
Building duration: 52ms (core-RP) + 5ms (specialization)
After 5001ms of search (terminated): 1235 opened search node(s), 2107 backtrack(s), 2 solution(s):
  1) at 254ms: 123 node(s), 0 backtrack(s), objective: 140
  2) at 541ms: 259 node(s), 227 backtrack(s), objective: 138
```
