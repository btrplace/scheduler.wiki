# Attributes #

This page declares the attributes that are currently supported by the ChocoReconfigurationAlgorithm.

## VM attributes ##

| Name           | Type     | Description
|----------------|-----------|---------------
|template       | String     | The VM template to use to forge a VM. Required for being able to set a VM in the `Ready` state and to re-instantiate a VM
|----------------|-----------|---------------
|clone            | Boolean | *true* to indicate a VM can be re-instantiated

## Node attributes ##