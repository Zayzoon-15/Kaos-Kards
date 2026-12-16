//Do Action
if instance_exists(parent) {
    with parent {
        method_call(other.action,other.args);
    }
} else method_call(action,args);

//Destroy
instance_destroy();