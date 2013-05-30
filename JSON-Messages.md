# JSON Serialization/Deserialization

BtrPlace provides by default a serialization from/to JSON for every basic components.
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

##### Among
```json
{
"id":"among",
"continuous":false,
"nodes":[[0,1],[4],[2,3]],
"vms":[0,1,2]}`
}
```

##### Ban:
```json
{
"id":"ban",
"nodes":[0,1],
"vms":[0,1]}
}
```
##### CumulatedResourceCapacity
```json
{
"amount":5,
"id":"cumulatedResourceCapacity",
"continuous":false,
"rcId":"cpu",
"nodes":[0,1,2]}
````
##### SingleResourceCapacity:
```json
{
"amount":5,
"id":"cumulatedRunningCapacity",
"continuous":false,
"nodes":[0,1,2]
}
```

##### Fence
```json
{
"id":"fence",
"nodes":[0,1],
"vms":[0,1]
}
```

##### Gather
A message for a gather constraint with a discrete restriction and focus on 2 nodes. 
```json
{
"id":"gather",
"continuous":false,
"vms":[0,1]
}
```
#####Killed
A message for a killed constraint with a focus on 2 VMs. 
```json
{
"id":"killed",
"vms":[0,1]
}
```
#####Lonely
A message for a lonely constraint with a continuous restriction and a focus on 2 VMs. 
```json
{
"id":"lonely",
"continuous":true,
"vms":[0,1]
}
```
#####Offline
A message for a offline constraint with a focus on 3 nodes. 
```json
{
"id":"offline",
"nodes":[0,1,2]
}
```
##### Online
A message for a online constraint with a focus on 3 nodes. 
```json
{
"id":"online",
"nodes":[0,1,2]
}
```
#####Overbook
```json
{
"id":"overbook",
"continuous":true,
"rcId":"foo",
"ratio":1.4,
"nodes":[0,1,2]
}
```
##### Preserve
```json
{
"amount":5,
"id":"preserve",
"rcId":"cpu",
"vms":[0,1]
}
```
#####Quarantine
A message for a quarantine constraint with a focus on 3 nodes. 
```json
{
"id":"quarantine",
"nodes":[0,1,2]
}
```
#####Ready
A message for a ready constraint with a focus on 2 VMs. 
```json
{
"id":"ready",
"vms":[0,1]
}
```
#####Root
A message for a root constraint with a focus on 2 VMs. 
```json
{
"id":"root",
"vms":[0,1]
}
```

#####Running
A message for a running constraint with a focus on 2 VMs. 
```json
{
"id":"running",
"vms":[0,1]
}
```
#####SequentialVMTransitions
A message for a sequentialVMTransitions constraint with a focus on 3 VMs.
```json
{
"id":"sequentialVMTransitions",
"vms":[0,1,2]
}
```
##### SingleResourceCapacity
A message for a singleRunningCapacity constraint with a discrete restriction, a focus on 3 nodes and
a maximum hosting capacity of 3 virtual CPU units
```json
{
"amount":5,
"id":"singleResourceCapacity",
"continuous":false,
"rcId":"cpu",
"nodes":[0,1,2]
}
```
#####SingleRunningCapacity
A message for a singleRunningCapacity constraint with a discrete restriction and a focus on 3 nodes.
```json
{
"amount":5,
"id":"singleRunningCapacity",
"continuous":false,
"nodes":[0,1,2]
}
```

##### Sleeping
A message for a sleeping constraint with a focus on 2 VMs. 
```json
{
"id":"sleeping",
"vms":[0,1]
}
```

##### SplitAmong
A message for a splitAmong constraint with a discrete restriction and a focus on 3 groups of up to two VMs each and 3 groups of at least 2 nodes each. Groups must be disjoint.
```json
{
"id":"splitAmong",
"continuous":false,
"nodes":[[0,1],[4],[2,3]],
"vms":[[0,1,2],[3,4,5],[6,7]]
}
```

##### Split
A message for a split constraint with a discrete restriction and a focus on 3 groups of up to two VMs each. Groups must be disjoint.
```json
{
"id":"split",
"continuous":false,
"vms":[[0,1],[4],[2,3]]
}
```

##### Spread
A message for a spread constraint with a continuous restriction and a focus on 2 VMs.

```json
{
"id":"spread",
"continuous":true,
"vms":[5,7]
}
```

## Serialization/Deserialization of a ReconfigurationPlan

This is available through a [ReconfigurationPlanConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/plan/ReconfigurationPlanConverter.html)