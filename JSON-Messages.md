# JSON Messages

BtrPlace provides by default a serialization from/to [JSON](http://json.org/) messages for every basic components. This page describes their format.

## JSON format for nodes and VMs

VMS and nodes are stored as simple integer that is unique among all the element having the same type.
It is then correct to have both a VM and a node with the identifier `1`.

## JSON format of a Model

This is available through a [ModelConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/model/ModelConverter.html)

```json
{
"views":[...],
"mapping":{
  "onlineNodes":{
    "0":{
      "runningVMs":[...],
      "sleepingVMs":[...]
    },
    ...
  },
  "offlineNodes":[...],
  "readyVMs":[...]
},
"attributes": ...
```
the key `mapping` contains the current state and placement of the VMs (see the [Mapping](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Mapping.html) object).
Keys for the object at `onlineNodes` are the nodes identifiers.

Next is the description for the attributes and the views.

### JSON format for attributes

The following snippet is a sample message for [Attributes](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Attributes.html).

Elements are grouped in by their type and accessed by their identifiers. An attribute key must be a string. An Attribute value can be an integer, a double, a string, or a boolean. Below is an example:

```json
{
 "nodes":{
  "0":{
    "boot":7,
  }
 },
 "vms":{
   "0":{
    "template": "xen",
    "forge":3
   },
   "3":{
     "template":"kvm",
     "clone":true,
     "foo":1.3
   }
  }
 }
}
```

### JSON format for views
A message for a view necessarily provides a key `id` to indicate the view identifier.
Next is the default views available in BtrPlace. See their apidoc for a better explanation of their parameters.

##### [ShareableResources](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/view/ShareableResource.html)
```json
{
"id":"shareableResource",
"rcId":"foo",
"nodes":{
 "1":6,
 "0":5
},
"vms":{
  "1":4,
  "0":3
},
"defCapacity":3,
"defConsumption":8
}
```
In this message, `nodes` and `vms` are regular JSON objects where each key is an element identifier and
its associated value its capacity/consumption, depending on the element type.

## JSON format for constraints

Each message is a JSON object with at least an `id` attribute to provide the constraint name. Below are sample JSON messages for each of the constraints in BtrPlace. See the apidoc of each constraint for a complete description of the message attributes.

### Satisfaction-oriented Constraints ([SatConstraints](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SatConstraint.html))

##### [Among](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Among.html):
```json
{
"id":"among",
"vms":[0,1,2],
"parts":[[0,1],[4],[2,3]],
"continuous":false
}
```
##### [Ban](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Ban.html):
```json
{
"id":"ban",
"vms":[0,1],
"nodes":[0,1]
}
```
##### [CumulatedResourceCapacity](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/CumulatedResourceCapacity.html):
```json
{
"id":"cumulatedResourceCapacity",
"nodes":[0,1,2],
"rc":"cpu",
"amount":5,
"continuous":false
```
##### [CumulatedRunningCapacity](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/CumulatedRunningCapacity.html):
```json
{
"id":"cumulatedRunningCapacity",
"nodes":[0,1,2],
"amount":5,
"continuous":false
}
```
##### [Fence](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Fence.html):
```json
{
"id":"fence",
"vms":[0,1],
"nodes":[0,1]
}
```

##### [Gather](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Gather.html):
```json
{
"id":"gather",
"vms":[0,1],
"continuous":false
}
```
#####[Killed]((http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Killed.html):
```json
{
"id":"killed",
"vms":[0,1]
}
```
#####[Lonely](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Lonely.html):
```json
{
"id":"lonely",
"vms":[0,1],
"continuous":true
}
```

#####[MaxOnline](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/MaxOnline.html) (since version `0.31`):
```json
{
"id":"maxOnline",
"nodes":[0,1],
"continuous":true
}
```
#####[Offline](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Offline.html):
```json
{
"id":"offline",
"nodes":[0,1,2]
}
```
#####[Online](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Online.html):
```json
{
"id":"online",
"nodes":[0,1,2]
}
```
#####[Overbook](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Overbook.html):
```json
{
"id":"overbook",
"nodes":[0,1,2],
"rc":"foo",
"ratio":1.4,
"continuous":true
}
```
#####[Preserve](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Preserve.html):
```json
{
"id":"preserve",
"vms":[0,1],
"rc":"cpu",
"amount":5
}
```
#####[Quarantine](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Quarantine.html):
```json
{
"id":"quarantine",
"nodes":[0,1,2]
}
```
#####[Ready](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Ready.html):
```json
{
"id":"ready",
"vms":[0,1]
}
```
#####[Root](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Root.html):
```json
{
"id":"root",
"vms":[0,1]
}
```

#####[Running](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Running.html):
```json
{
"id":"running",
"vms":[0,1]
}
```
#####[SequentialVMTransitions](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SequentialVMTransitions.html):
```json
{
"id":"sequentialVMTransitions",
"vms":[0,1,2]
}
```
#####[SingleResourceCapacity](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SingleResourceCapacity.html):
```json
{
"id":"singleResourceCapacity",
"nodes":[0,1,2],
"rc":"cpu",
"amount":5,
"continuous":false
}
```
#####[SingleRunningCapacity](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SingleRunningCapacity.html):
```json
{
"id":"singleRunningCapacity",
"nodes":[0,1,2],
"amount":5,
"continuous":false
}
```

#####[Sleeping](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Sleeping.html):
```json
{
"id":"sleeping",
"vms":[0,1]
}
```
#####[Split](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Split.html):
```json
{
"id":"split",
"parts":[[0,1],[4],[2,3]],
"continuous":false
}
```
#####[SplitAmong](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SplitAmong.html):
```json
{
"id":"splitAmong",
"vParts":[[0,1,2],[3,4,5],[6,7]],
"pParts":[[0,1],[4],[2,3]],
"continuous":false
}
```
#####[Spread](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Spread.html):
```json
{
"id":"spread",
"vms":[5,7],
"continuous":true
}
```

### Optimization Constraints ([OptConstraints](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/OptConstraint.html))

#####[MinMTTR](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/MinMTTR.html) (since version `0.31`)
```json
{
"id":"minimizeMTTR"
}
```

## JSON format of an [Instance](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/Instance.html) (since version `0.31`)

This is available through an [InstanceConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/model/InstanceConverter.html)

An instance is an object to define a complete problem to solve. It contains the following keys

* `model` : a JSON-formatted model
* `objective` : one JSON-formatted optimization constraint
* `constraints` : an array of JSON-formatted satisfaction-oriented constraints

```json
{
  "model":...,
  "objective":...,
  "constraints":[...]
}
```


## JSON format of a [ReconfigurationPlan](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/ReconfigurationPlan.html)

This is available through a [ReconfigurationPlanConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/plan/ReconfigurationPlanConverter.html).

A message describing a plan is an object with two keys:
* `origin` contains a JSON-formatted model.
* `actions` contains an array of JSON-formatted actions.

```json
{
 "origin": ...,
 "actions":[...]
}
```

Any message describing an actions must contains at least:
* a `id` key to indicate its type.
* a `start` and `end` key to indicate the actions bounds
* a `hook` with two sub-keys `pre` and `post` to list the events attached to the `pre` and the `post` hooks.

Below are sample messages for each supported action and event. See their apidoc for a description of their parameters.

##### [Allocate Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/Allocate.html)
```json
{
"id":"allocate",
"vm":0,
"on":0,
"rc":"mem",
"amount":4,
"start":3,
"end":5,
"hooks":{"pre":[...],"post":[...]}
}
```

##### [BootNode Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootNode.html)
```json
{
 "id":"bootNode",
 "node":0, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```

##### [BootVM Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/BootVM.html)
```json
{
 "id":"bootVM",
 "vm":0,
 "to":0, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```
##### [ForgeVM Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ForgeVM.html)
```json
{
 "id":"forgeVM",
 "vm":0, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```
##### [KillVM Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/KillVM.html)
```json
{
 "id":"killVM",
 "vm":0,
 "on":0, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```
##### [ShutdownNode Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownNode.html)
```json
{
 "id":"shutdownNode",
 "node":1, 
 "start":0,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```
##### [ShutdownVM Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ShutdownVM.html)
```json
{
 "id":"shutdownVM",
 "vm":0,
 "on":0, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```
##### [MigrateVM Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/MigrateVM.html)
```json
{
 "id":"migrateVM",
 "vm":0,
 "from":0,
 "to":1, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```

##### [ResumeVM Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/ResumeVM.html)
```json
{
 "id":"resumeVM",
 "vm":0,
 "from":0,
 "to":1, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```
##### [SuspendVM Action](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/SuspendVM.html)
```json
{
 "id":"suspendVM",
 "vm":0,
 "from":0,
 "to":1, 
 "start":3,
 "end":5,
 "hooks":{"pre":[...],"post":[...]}
}
```

##### [Allocate Event](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/AllocateEvent.html)

```json
{
"id":"allocate",
"vm":1,
"rc":"cpu",
"amount":5
}
```

##### [SubstitutedVM Event](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/plan/event/SubstitutedVM.html)

```json
{
"id":"substitutedVM",
"vm":1,
"newvm":2
}