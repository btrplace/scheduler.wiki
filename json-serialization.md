# JSON Serialization

By default, Btrplace is bundled with a module named 'solver-json'. This module provides tools to serialize and un-serialize models, constraints and reconfiguration plans from/to JSON strings.

## Read/Write JSON from/to a file ##

The [[JSONUtils]] class provides the _readObject()_ methods to read a JSONObject from a stream or a string, respectively. This object can then be used to extract btrplace components


## Extracting a model ##

See the [[JSONModelConverter]] class to read/write a model. This converter automatically integrate a converter for the attributes. As ModelView are independent objects, a converter for each of the possible view must be declared and implemented if needed. By default, the con






