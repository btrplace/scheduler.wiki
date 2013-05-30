# JSON Serialization/Deserialization

BtrPlace provides by default a serialization from/to [JSON](http://json.org/) for every basic components.
This page describes their format.

## Generalities

In practice, VMs and nodes are stored as a simple integer
that is unique among all the elements of a same type. It is then fine to have a VM and a node with the identifier `1`.

## Serialization/Deserialization of a Model

This is available through a [ModelConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/model/ModelConverter.html)

```json
{
"views":[...]
"mapping":{
  "onlineNodes":{
    "0":{
      "runningVMs":[],
      "sleepingVMs":[]}
     },
  "offlineNodes":[],
  "readyVMs":[0]
},
"attributes": ...
```
### JSON format for attributes
```json
{"nodes":{"0":{"type":"xen"}},"vms":{"0":{"boot":5}}}}
```
```json
{
"nodes":{
"1":{"ba":1.34},
"0":{"foo":false}
},
"vms":{
"2":{"baz":"zab"},
"1":{"bar":5},
"0":{"foo":true}
}
}
```


### JSON format for views

#### ShareableResources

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
## JSON format for constraints

Each message is a JSON object with at least an `id` attribute to provide the constraint name. See the apidoc of each constraint for an description of the attributes.

##### [Among](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Among.html):
```json
{
"id":"among",
"continuous":false,
"nodes":[[0,1],[4],[2,3]],
"vms":[0,1,2]}`
}
```

##### [Ban](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Ban.html):
```json
{
"id":"ban",
"nodes":[0,1],
"vms":[0,1]}
}
```
##### [CumulatedResourceCapacity](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/CumulatedResourceCapacity.html):
```json
{
"amount":5,
"id":"cumulatedResourceCapacity",
"continuous":false,
"rcId":"cpu",
"nodes":[0,1,2]}
````
##### [SingleResourceCapacity](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SingleResourceCapacity.html):
```json
{
"amount":5,
"id":"cumulatedRunningCapacity",
"continuous":false,
"nodes":[0,1,2]
}
```

##### [Fence](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Fence.html):
```json
{
"id":"fence",
"nodes":[0,1],
"vms":[0,1]
}
```

##### [Gather](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Gather.html):
```json
{
"id":"gather",
"continuous":false,
"vms":[0,1]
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
"continuous":true,
"vms":[0,1]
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
"continuous":true,
"rcId":"foo",
"ratio":1.4,
"nodes":[0,1,2]
}
```
#####[Preserve](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Preserve.html):
```json
{
"amount":5,
"id":"preserve",
"rcId":"cpu",
"vms":[0,1]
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
"amount":5,
"id":"singleResourceCapacity",
"continuous":false,
"rcId":"cpu",
"nodes":[0,1,2]
}
```
#####[SingleRunningCapacity](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SingleRunningCapacity.html):
```json
{
"amount":5,
"id":"singleRunningCapacity",
"continuous":false,
"nodes":[0,1,2]
}
```

#####[Sleeping](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Sleeping.html):
```json
{
"id":"sleeping",
"vms":[0,1]
}
```

#####[SplitAmong](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/SplitAmong.html):
```json
{
"id":"splitAmong",
"continuous":false,
"nodes":[[0,1],[4],[2,3]],
"vms":[[0,1,2],[3,4,5],[6,7]]
}
```

#####[Split](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Split.html):
```json
{
"id":"split",
"continuous":false,
"vms":[[0,1],[4],[2,3]]
}
```

#####[Spread](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/model/constraint/Spread.html):
```json
{
"id":"spread",
"continuous":true,
"vms":[5,7]
}
```

## Serialization/Deserialization of a ReconfigurationPlan

This is available through a [ReconfigurationPlanConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/plan/ReconfigurationPlanConverter.html)