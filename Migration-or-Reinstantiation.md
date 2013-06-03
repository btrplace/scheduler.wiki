# Relocation methods for a VM #

BtrPlace suppors two relocation method for a VM. The migration and the re-instantation.

## Migration based relocation ##

Using a migration, a VM is moved from one node to another one. Hypervisors usually support cold and live migration. The following figure depicts the migration process. During a migration, the VM is running on its original nodes but resources are book on the destination node. the VM state and associated data are then copied on the destination node. Once the migration process terminated, resources on the source node are liberated and the VM is set running on the destination node. 

[[img/migration.png|frame|title="migration-based relocation"]]
## Re-instantiation based relocation ##

Contrary to the migration, the re-instantiation does not copy the VM. A new VM having the same characteristics is forged then booted on the destination node. Once booted, the VM on the source node is shutdown. The following figure depicts a relocation process. This method is not suitable for a VM that have a particular state and identity, such as a desktop VM. It is however useful for a VM hosting a service replica.

[[img/reinstantiation.png|frame|title="re-instantiation based relocation"]]