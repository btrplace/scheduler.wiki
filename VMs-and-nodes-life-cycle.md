# Life cycle of the VMs and the servers #

This document presents the possible state for a VM or a node. This states are specified to BtrPlace through the [Mapping]((http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Mapping.html) embedded in the [Model](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Model.html).


## Lifecycle of a VM##


The following finite-state automaton depicts the lifecycle of a VM inside BtrPlace. The possible states are ``Init``, ``Ready``, ``Running``, ``Sleeping``, ``Killed``. The state of a VM is changed using an [action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/Action.html) on it.

[[img/lifeCycle/VMlifeCycle.png|float]]

* ``Init``: depicts a VM that is unknown by BtrPlace. Typically, a new VM that is even not configured.

* ``Ready``: the VM has been configured through the [``forgeVM``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ForgeVM.html) action. The VM is now ready to be boot on a node using the [``bootVM``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootVM.html) action.

* ``Running``: the VM is running on a node. Using the [``shutdownVM``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownVM.html) action, it will be set back to the ``Ready`` state. Using the [``suspendVM``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/SuspendVM.html) action, it will be setto the ``Sleeping`` state. The ``relocateVM`` action is an abstract action. There is currently two possible approach to relocate a VM. First, using a [``migration``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/MigrateVM.html), second using a *re-instantiation** that is a composition of a ``forgeVM``, ``bootVM`` and ``shutdownVM`` actions (see [[Migration or Re-Instantiation||Migration or Reinstantiation]]).

* ``Sleeping``: the VM is has been *suspended on a node disk*. The [``resumeVM``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ResumeVM.html) set the VM back to the ``Running`` state

* ``Killed``: the VM has been destroyed. It will no longer be referenced inside BtrPlace. This state can be obtained from any other state using the [``killVM``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/KillVM.html) action

When BtrPlace solves a problem, it considers the state of the VMs stays unchanged expect if constraints forces the change. BtrPlace only allows one state transition per VM. In a single computed reconfiguration plan, It is then not possible to have a VM in the ``Running`` state and to re-locate it twice Or to have a VM in the ``Ready`` state, and asks for BtrPlace to put it in the ``Sleeping`` state.

## Lifecycle of a node ##

The following finite-state automaton depicts the lifecycle of a node inside BtrPlace. The possible states are ``Offline``, and ``Online``. The state of a node is changed using an [action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/Action.html) on it.

[[img/lifeCycle/nodeLifeCycle.png|float]]

* ``Offline``: the node  is not powered. It can not host any VMs. The [``bootNode``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootNode.html) action makes it ``Online``.

* ``Online``: the node is powered up and can be used to host ``Running`` or ``Sleeping`` VMs. The action [``shutdownNode``](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownNode.html) turns it off and set it back to the ``Offline`` state.

When BtrPlace solves a problem, it automatically infers the resulting state of the nodes depending on the constraints. However, BtrPlace only allows one state transition per node. In a single computed reconfiguration plan, it is then not possible to have an offline node being booted then shutted down.
