# Attributes #

This page declares the attributes that are currently supported by a [ChocoScheduler](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/ChocoScheduler.html).

## VM attributes ##

| Name           | Type     | Description
|----------------|-----------|---------------
|template       | String     | The VM template to use to forge a VM. Required for being able to set a VM in the `Ready` state and to re-instantiate a VM
|clone            | Boolean | *true* to indicate a VM can be re-instantiated
|boot             | Integer | Estimated duration of a [BootVM] (http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/BootVM.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|shutdown             | Integer | Estimated duration of a [ShutdownVM](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/ShutdownVM.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|forge             | Integer | Estimated duration of a [ForgeVM](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/ForgeVM.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|migrate             | Integer | Estimated duration of a [MigrateVM](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/MigrateVM.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|suspend             | Integer | Estimated duration of a [SuspendVM](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/SuspendVM.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|resume             | Integer | Estimated duration of a [ResumeVM](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/ResumeVM.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|kill             | Integer | Estimated duration of a [KillVM](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/KillVM.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|allocate             | Integer | Estimated duration of a [Allocate](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/Allocate.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|memUsed|Integer|The real memory used by the VM in MiB.
|hotDirtySize|Integer|The total size in MiB of the VM's memory pages that are rewritten very quickly (hot pages).
|hotDirtyDuration|Integer|The duration necessary to generate all the 'hot pages' represented by `hotDirtySize`
|coldDirtyRate|Double|Represent the supposed linear progression of dirty memory pages after the generation of the hot pages, in MiB/sec.

## Node attributes ##

| Name           | Type     | Description
|----------------|-----------|---------------
|boot             | Integer | Estimated duration of a [BootNode](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/BootNode.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
|shutdown             | Integer | Estimated duration of a [ShutdownNode](http://www.btrplace.org/apidocs/index.html?org/btrplace/plan/event/ShutdownNode.html) action (in seconds) with the default [DurationEvaluators](http://www.btrplace.org/apidocs/index.html?org/btrplace/scheduler/choco/duration/DurationEvaluators.html)
