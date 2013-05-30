# JSON Serialization/Deserialization

BtrPlace provides by default a serialization from/to JSON for every basic components.
This page describes their format.

## Generalities

In practice, VMs and nodes are stored as a simple integer
that is unique among all the elements of a same type. It is then fine to have a VM and a node with the identifier `1`.

## Serialization/Deserialization of a Model

This is available through a [ModelConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/model/ModelConverter.html)

### JSON format for constraints

#### Among
```json
{
"id":"among",
"continuous":false,
"nodes":[[0,1],[4],[2,3]],
"vms":[0,1,2]
}
```

#### Ban
```json
{
"id":"ban",
"nodes":[0,1],
"vms":[0,1]
}
```

#### CumulatedResourceCapacity
```json
{
"amount":5,
"id":"cumulatedResourceCapacity",
"continuous":false,
"rcId":"cpu",
"nodes":[0,1,2]
}
```
#### SingleResourceCapacity
```json
{
"amount":5,
"id":"cumulatedRunningCapacity",
"continuous":false,
"nodes":[0,1,2]
}
```
#### Fence
```json
{
"id":"fence",
"nodes":[0,1],
"vms":[0,1]
}
```

#### Gather
```json
{
"id":"gather",
"continuous":false,
"vms":[0,1]
}
```
####Killed
```json
{
"id":"killed",
"vms":[0,1]
}
```
####Lonely
```json
{
"id":"lonely",
"continuous":false,
"vms":[0,1]
}
```
####Offline
```json
{
"id":"offline",
"nodes":[0,1,2]
}
```
#### Online
```json
{
"id":"online",
"nodes":[0,1,2]
}
```
####Overbook
```json
{
"id":"overbook",
"continuous":true,
"rcId":"foo",
"ratio":1.4,
"nodes":[0,1,2]
}
```
#### Preserve
```json
{
"amount":5,
"id":"preserve",
"rcId":"cpu",
"vms":[0,1]
}
```
####Quarantine
```json
{
"id":"quarantine",
"nodes":[0,1,2]
}
```
####Ready
```json
{
"id":"ready",
"vms":[0,1]
}
```
####Root
```json
{
"id":"root",
"vms":[0,1]
}
```

#### Running
```json
{
"id":"running",
"vms":[0,1]
}
```
####SequentialVMTransitions
```json
{
"id":"sequentialVMTransitions",
"vms":[0,1,2]
}
```
####SingleResourceCapacity
```json
{
"amount":5,
"id":"singleResourceCapacity",
"continuous":false,
"rcId":"cpu",
"nodes":[0,1,2]
}
```
####SingleRunningCapacity
```json
{
"amount":5,
"id":"singleRunningCapacity",
"continuous":false,
"nodes":[0,1,2]
}
```

####Sleeping
```json
{
"id":"sleeping",
"vms":[0,1]
}
```

#### SplitAmong
```json
{
"id":"splitAmong",
"continuous":false,
"nodes":[[0,1],[4],[2,3]],
"vms":[[0,1,2],[3,4,5],[6,7]]
}
```

#### Split
```json
{
"id":"split",
"continuous":false,
"vms":[[0,1],[4],[2,3]]
}
```

#### Spread
A sample message for a spread constraint with a continuous restriction and a focus on 2 VMs having 5 and 7 as identifiers.

```json
{
"id":"spread",
"continuous":true,
"vms":[5,7]
}
```

## Serialization/Deserialization of a ReconfigurationPlan

This is available through a [ReconfigurationPlanConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/plan/ReconfigurationPlanConverter.html)
