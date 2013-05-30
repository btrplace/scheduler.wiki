# JSON Serialization/Deserialization

BtrPlace provides by default a serialization from/to JSON for every basic components.
This page describes their format.

## Serialization/Deserialization of a Model

This is available through a [ModelConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/model/ModelConverter.html)

```json
{

}
```

### JSON format for constraints

#### Spread
A sample message for a spread constraint with a continuous restriction and a focus on 2 VMs having 5 and 7 as identifiers.

```json
{
"id":"spread",
"continuous":true,
"vms":[5,7]
}
```
#### Among
```json
{"id":"among","continuous":false,"nodes":[[0,1],[4],[2,3]],"vms":[0,1,2]}
```
#### Ban
{"id":"ban","nodes":[0,1],"vms":[0,1]}

{"amount":5,"id":"cumulatedResourceCapacity","continuous":false,"rcId":"cpu","nodes":[0,1,2]}

{"amount":5,"id":"cumulatedRunningCapacity","continuous":false,"nodes":[0,1,2]}

{"id":"fence","nodes":[0,1],"vms":[0,1]}

{"id":"gather","continuous":false,"vms":[0,1]}

{"id":"killed","vms":[0,1]}

{"id":"lonely","continuous":false,"vms":[0,1]}

{"id":"offline","nodes":[0,1,2]}

{"id":"online","nodes":[0,1,2]}

{"id":"overbook","continuous":true,"rcId":"foo","ratio":1.4,"nodes":[0,1,2]}

{"amount":5,"id":"preserve","rcId":"cpu","vms":[0,1]}

{"id":"quarantine","nodes":[0,1,2]}

{"id":"ready","vms":[0,1]}

{"id":"root","vms":[0,1]}

{"id":"running","vms":[0,1]}

## Serialization/Deserialization of a ReconfigurationPlan

This is available through a [ReconfigurationPlanConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/plan/ReconfigurationPlanConverter.html)
