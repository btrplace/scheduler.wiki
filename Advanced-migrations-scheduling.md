# Advanced migrations scheduling

[Associated source code] (https://github.com/btrplace/scheduler/blob/master/examples/src/main/java/org/btrplace/examples/migration/AdvancedMigScheduling.java)

In this tutorial, we present how to deal with advanced migrations scheduling scenarios including custom network view, nodes resources limitation, VMs memory activity, and scheduling constraints.

On the sample associated to this tutorial, we use BtrPlace to compute the reconfiguration plan of a small-scale decommissioning scenario in a well known environment (including nodes resources, VMs workloads, network bandwidth and topology). We first compute the plan with placement constraints only and then with a set of migrations scheduling constraints.

## Create the environment

Let's create a new environment including 4 sources nodes, each one hosting a single VM, and two destination nodes initially turned off:

``` java
    // New default model
    Model mo = new DefaultModel();
    Mapping ma = mo.getMapping();

    // Create and boot 4 source nodes and 2 destination nodes
    Node srcNode1 = mo.newNode(), srcNode2 = mo.newNode(), srcNode3 = mo.newNode(), srcNode4 = mo.newNode();
    Node dstNode1 = mo.newNode(), dstNode2 = mo.newNode();
    ma.addOnlineNode(srcNode1);
    ma.addOnlineNode(srcNode2);
    ma.addOnlineNode(srcNode3);
    ma.addOnlineNode(srcNode4);
    ma.addOfflineNode(dstNode1);
    ma.addOfflineNode(dstNode2);

    // Create and host 1 VM per source node
    VM vm0 = mo.newVM(), vm1 = mo.newVM(), vm2 = mo.newVM(), vm3 = mo.newVM();
    ma.addRunningVM(vm0, srcNode1);
    ma.addRunningVM(vm1, srcNode2);
    ma.addRunningVM(vm2, srcNode3);
    ma.addRunningVM(vm3, srcNode4);
```

## Resources limitation

Now we can define hosting limitations by specifying nodes resources capacity and VMs resources consumption. 

The purpose here is to configure destination nodes with twice the resources (CPU + RAM) of the source nodes and set the VMs consumption such as each source node can only host a single VM against two VMs for each destination node: 

``` java
    // Create, define, and attach CPU and Memory resource views for nodes and VMs
    int mem_vm = 8, cpu_vm = 4, mem_src = 8, cpu_src = 4, mem_dst = 16, cpu_dst = 8;
    ShareableResource rcMem = new ShareableResource("mem", 0, 0), rcCPU = new ShareableResource("cpu", 0, 0);

    // VMs resources consumption
    rcMem.setConsumption(vm0, mem_vm)
         .setConsumption(vm1, mem_vm)
         .setConsumption(vm2, mem_vm)
         .setConsumption(vm3, mem_vm);
    rcCPU.setConsumption(vm0, cpu_vm)
         .setConsumption(vm1, cpu_vm)
         .setConsumption(vm2, cpu_vm)
         .setConsumption(vm3, cpu_vm);

    // Nodes resources capacity
    rcMem.setCapacity(srcNode1, mem_src)
         .setCapacity(srcNode2, mem_src)
         .setCapacity(srcNode3, mem_src)
         .setCapacity(srcNode4, mem_src)
         .setCapacity(dstNode1, mem_dst)
         .setCapacity(dstNode2, mem_dst);
    rcCPU.setCapacity(srcNode1, cpu_src)
         .setCapacity(srcNode2, cpu_src)
         .setCapacity(srcNode3, cpu_src)
         .setCapacity(srcNode4, cpu_src)
         .setCapacity(dstNode1, cpu_dst)
         .setCapacity(dstNode2, cpu_dst);

    // Attach resources views
    mo.attach(rcMem);
    mo.attach(rcCPU);
```

## VMs memory activity

Then we define a different memory activity on each VM:

``` java
    // Set VM attributes 'hot dirty page size', 'hot dirty page duration', and 'cold dirty pages rate'
    // to simulate a memory intensive workload equivalent to "stress --vm 1000 --bytes 50K"
    int vm_hds = 56, vm_hdd = 2; double vm_cdr = 22.6;

    // vm0 is an 'idle' VM (with no special memory activity) but still consumes 2 GiB of memory
    mo.getAttributes().put(vm0, "memUsed", 2000);

    // vm1 is an 'idle' VM (with no special memory activity) but still consumes 3 GiB of memory
    mo.getAttributes().put(vm1, "memUsed", 3000);

    // vm2 consumes 4 GiB memory and has a memory intensive workload
    mo.getAttributes().put(vm2, "memUsed", 4000);
    mo.getAttributes().put(vm2, "hotDirtySize", vm_hds);
    mo.getAttributes().put(vm2, "hotDirtyDuration", vm_hdd);
    mo.getAttributes().put(vm2, "coldDirtyRate", vm_cdr);

    // vm3 consumes 5 GiB memory and has a memory intensive workload
    mo.getAttributes().put(vm3, "memUsed", 5000);
    mo.getAttributes().put(vm3, "hotDirtySize", vm_hds);
    mo.getAttributes().put(vm3, "hotDirtyDuration", vm_hdd);
    mo.getAttributes().put(vm3, "coldDirtyRate", vm_cdr);
```

## Network view

Here we define a custom network with a 30 Gbit/sec. blocking central switch, the source nodes are connected with 10 Gbit/sec. link and destination nodes are connected through a 20 Gbit/sec. (Infiniband) network:

``` java
    // Create and attach new network view
    Network net = new Network();
    mo.attach(net);

    // Add a main blocking switch with a limited 30 Gbit/sec. capacity
    Switch swMain = net.newSwitch(30000);

    // Source nodes have 10 Gbit/sec. links 
    net.connect(10000, swMain, srcNode1, srcNode2, srcNode3, srcNode4);

    // The destination nodes are connected using Infiniband @ 20 Gbit/sec.
    net.connect(20000, swMain, dstNode1, dstNode2);
```

## Placement constraints

A decommissioning scenario typically consists to:

1. Boot the destination nodes
2. Migrate the VMs from source to destination nodes
3. Shutdown the source nodes when their VMs are migrated.

So, we add `Online` constraints on destination nodes and `Offline` constraints on source nodes:

``` java
    List<SatConstraint> cstrs = new ArrayList<>();

    // We want to boot the destination nodes
    cstrs.add(new Online(dstNode1));
    cstrs.add(new Online(dstNode2));

    // We want to shutdown the source nodes
    cstrs.add(new Offline(srcNode1));
    cstrs.add(new Offline(srcNode2));
    cstrs.add(new Offline(srcNode3));
    cstrs.add(new Offline(srcNode4));
```

## Solve without scheduling constraints

We first solve as is to see what happens by default without any migration scheduling constraint : 

``` java
    // Try to solve as is, and show the computed plan
    try {
        ReconfigurationPlan p = new DefaultChocoScheduler().solve(mo, cstrs);
        System.out.println(p);
        System.out.flush();
    } catch (SchedulerException e) {
        e.printStackTrace();
    }
```

There is the list of scheduled actions:

* 0:1 {action=boot(node=node#4)}
* 0:1 {action=boot(node=node#5)}
* 1:4 {action=migrate(vm=vm#1, from=node#1, to=node#5, bw=10000)}
* 1:5 {action=migrate(vm=vm#2, from=node#2, to=node#4, bw=10000)}
* 1:6 {action=migrate(vm=vm#3, from=node#3, to=node#4, bw=10000)}
* 4:5 {action=shutdown(node=node#1)}
* 4:6 {action=migrate(vm=vm#0, from=node#0, to=node#5, bw=10000)}
* 5:6 {action=shutdown(node=node#2)}
* 6:7 {action=shutdown(node=node#3)}
* 6:7 {action=shutdown(node=node#0)}

First, the destination nodes are booted in parallel during the first second.

The maximal bandwidth per migration is bounded by the 10 Gbit/sec. source nodes' link, so the allocated  bandwidth for all migrations is set to 10 Gbit/sec (`bw=10000`).

Then we observe that three VMs are migrated in parallel (`vm#1`, `vm#2`, and `vm#3`). The destination nodes can theoretically receive two migrations at a time each as they are connected with 20 Gbit/sec. links, but we observe that only `node#4` receives its 2 VMs in parallel.

Indeed, the bottleneck comes from the 30 Gbit/sec. blocking switch that restricts the number of concurrent migrations to 3. Thus, only one destination node can receive its two migrations concurrently, while the other one will receive them sequentially. 

## Migrations scheduling constraints

Now, we can play with the migrations scheduling oriented constraints.

There is currently 4 scheduling constraints (`Sync`, `Serialize`, `Precedence`, and `Deadline`) available. In this example we create one constraint of each type to see why they are designed for and how to use them:

``` java
    // We want vm0 and vm1 migrations to terminate at the same time
    cstrs.add(new Sync(vm0, vm1));

    // We want to serialize the migrations of vm1, vm2, and vm3
    cstrs.add(new Serialize(vm1, vm2, vm3));
      
    // We want vm1 migration terminate before vm2 start to migrate
    cstrs.add(new Precedence(vm1, vm2));

    // We want vm3 migration terminate before 10s
    cstrs.add(new Deadline(vm3, "+0:0:10"));
```

There is the list of scheduled actions:

* 0:1 {action=boot(node=node#4)}
* 0:1 {action=boot(node=node#5)}
* 1:6 {action=migrate(vm=vm#3, from=node#3, to=node#4, bw=10000)}
* 6:7 {action=shutdown(node=node#3)}
* 6:9 {action=migrate(vm=vm#1, from=node#1, to=node#4, bw=10000)}
* 7:9 {action=migrate(vm=vm#0, from=node#0, to=node#5, bw=10000)}
* 9:10 {action=shutdown(node=node#0)}
* 9:10 {action=shutdown(node=node#1)}
* 9:13 {action=migrate(vm=vm#2, from=node#2, to=node#5, bw=10000)}
* 13:14 {action=shutdown(node=node#2)}

As we can see all the constraints are satisfied:

1. `vm#0` and `vm#1` terminate to migrate at the same time `t=9`.
2. `vm#1` terminates to migrate before `vm#2` (`[6:9] -> [9:13]`).
3. `vm#1`, `vm#2`, and `vm#3` are migrated sequentially (`[1:6]; [6:9], [9:13]`).
4. `vm#3` migration has been scheduled first, in prior to all other migrations to be able to complete before the 10 sec. deadline (`[1:6]`).

**Note**: The `Sync` constraint is a bit restrictive, it forces its two involved migrations to have their destination node already defined/known. Typically, it consists to add a `Fence` constraint for each involved VM to the node we want to migrate it. Thereby, to overcome this, BtrPlace first computes a placement for all the VMs to migrate while ignoring scheduling constraints (1st pass). Then it adds the missing/forgotten `Fence` constraints automagically and compute the final reconfiguration plan with all constraints (2nd and last pass). That being said, we recommend to add Fence constraints manually for all VMs' destination node to avoid any random placement issues. 

## Decommissioning heuristic

In case of large decommissioning scenarios involving hundreds of nodes and thousands VMs, the default MinMTTR objective can be inefficient and may take a while to find a solution and prove its optimality.

To manage such large scenarios with short computation time, we thus created a new MinMTTR objective that include a decommissioning oriented heuristic, it is available here [CMinMTTRMig] (http://www.btrplace.org/apidocs/org/btrplace/scheduler/choco/constraint/migration/CMinMTTRMig.html).

There is how to use it:

``` java
    ReconfigurationPlan p = new DefaultChocoScheduler().solve(mo, cstrs, new MinMTTRMig());
```

**Note:** The environment described in this howto is not large enough to actually produce differences between the default and the decommissioning heuristics whether in terms of actions schedule or computation time.