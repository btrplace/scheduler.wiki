# Attributes #

This page declares the attributes that are currently supported by a [ChocoReconfigurationAlgorithm](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/ChocoReconfigurationAlgorithm.html).

## VM attributes ##

| Name           | Type     | Description
|----------------|-----------|---------------
|template       | String     | The VM template to use to forge a VM. Required for being able to set a VM in the `Ready` state and to re-instantiate a VM
|clone            | Boolean | *true* to indicate a VM can be re-instantiated
|boot             | Integer | Estimated duration of a [BootVM] (http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootVM.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|shutdown             | Integer | Estimated duration of a [ShutdownVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownVM.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|forge             | Integer | Estimated duration of a [ForgeVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ForgeVM.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|migrate             | Integer | Estimated duration of a [MigrateVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/MigrateVM.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|suspend             | Integer | Estimated duration of a [SuspendVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/SuspendVM.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|resume             | Integer | Estimated duration of a [ResumeVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ResumeVM.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|kill             | Integer | Estimated duration of a [KillVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/KillVM.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|allocate             | Integer | Estimated duration of a [Allocate](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/Allocate.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)

## Node attributes ##

| Name           | Type     | Description
|----------------|-----------|---------------
|boot             | Integer | Estimated duration of a [BootNode](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootNode.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|shutdown             | Integer | Estimated duration of a [ShutdownNode](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownNode.html) action (in seconds) with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
