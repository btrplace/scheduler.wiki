# Custom Duration Evaluators #

There is only a few [implementations](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/package-summary.html) of `DurationEvaluator`. If you need to develop your own, just make a new implementation and register it inside the `DurationEvaluators` associated to the reconfiguration algorithm.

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