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
"continuous":false,
"vms":[5,7]
}
```

## Serialization/Deserialization of a ReconfigurationPlan

This is available through a [ReconfigurationPlanConverter](http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/index.html?btrplace/json/plan/ReconfigurationPlanConverter.html)
