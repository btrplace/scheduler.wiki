# Tutorials #

This page summarizes the tutorials related to the usage or the extension of BtrPlace. Each page provides a tutorial and the associated source code. The [examples module](https://github.com/btrplace/scheduler/tree/master/examples) aggregates all the tutorials. Each example can be launched as a unit test from an IDE (see ExamplesIntegration in the `test` folder).

## [Install BtrPlace](https://github.com/btrplace/scheduler/blob/master/README.md) ##

Not really a tutorial. This just explains how to download, integrate or compile BtrPlace.

**Keywords:** maven; git; java

## [[Getting Started]] ##
This tutorial presents how to solve a simple problem using BtrPlace.

**Keywords:** VM and node lifecycle; Model; Mapping; View; Reconfiguration algorithm; Reconfiguration Plan; Actions; Satisfaction constraints; Spread; Preserve; Offline; Ready; Running

## [[Customizing a model]]
This tutorial presents how to customize a model using
attributes and specific evaluators to estimate the actions duration.

**Keywords:** Attributes; DurationEvaluator; Cloneable VM; re-instantiation; live-migration; Split; Gather; SingleRunningCapacity.

## [[Tuning the Reconfiguration Algorithm]] ##
This tutorial presents how to tune a reconfiguration algorithm to speed it up or increase the quality of the computed solutions.

**Keywords:** Optimisation; Timeout; Repair mode, Overbook.

## [[Custom Duration Evaluators]] ##
This tutorial presents how to create your own
evaluators to estimate the duration of actions.

**Keyword:** Actions duration.

## [[Network and migrations scheduling]] ##

This tutorial presents how to define network views and set VMs memory usage parameters to let BtrPlace estimate precisely the migrations duration and take wise scheduling decisions.

**Keywords:** Network view; Migrations duration.

## [[Advanced migrations scheduling]] ##

This tutorial presents how to deal with advanced migrations scheduling scenarios including custom network view, nodes resources limitation, VMs memory activity, and scheduling constraints.

**Keywords:** Migrations scheduling; Scheduling constraints.

## Custom Satisfaction Constraint ##

Soon come ...

## Custom View ##

Soon come ...

## Custom Optimization Constraint ##

Soon come ...
