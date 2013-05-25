# Attributes #

This page declares the attributes that are currently supported by a [ChocoReconfigurationAlgorithm](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/ChocoReconfigurationAlgorithm.html).

## VM attributes ##

| Name           | Type     | Description
|----------------|-----------|---------------
|template       | String     | The VM template to use to forge a VM. Required for being able to set a VM in the `Ready` state and to re-instantiate a VM
|clone            | Boolean | *true* to indicate a VM can be re-instantiated
|boot             | integer | estimated duration of a [BootVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootVM.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|shutdown             | integer | estimated duration of a [ShutdownVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownVM.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|forge             | integer | estimated duration of a [ForgeVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ForgeVM.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|migrate             | integer | estimated duration of a [MigrateVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/MigrateVM.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|suspend             | integer | estimated duration of a [SuspendVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/SuspendVM.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|resume             | integer | estimated duration of a [ResumeVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ResumeVM.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|kill             | integer | estimated duration of a [KillVM](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/KillVM.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|allocate             | integer | estimated duration of a [Allocate](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/Allocate.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)

## Node attributes ##

| Name           | Type     | Description
|----------------|-----------|---------------
|boot             | integer | estimated duration of a [BootNode](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootNode.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)
|shutdown             | integer | estimated duration of a [ShutdownNode](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownNode.html) action with the default [DurationEvaluators](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/solver/choco/durationEvaluator/DurationEvaluators.html)