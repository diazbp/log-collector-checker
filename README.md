# Log Collector Checker

This is a tool to quickly analyze a log bundle produced by the following script: [Log Collector Script](https://github.com/rancherlabs/support-tools/tree/master/collection/rancher/v2.x/logs-collector)

It is specifically aimed for RKE2 clusters, although it might be used for K3s.

The script checks for known issues and gives a summary of the cluster state

The current list of topics it goes over is depicted below::

- The /etc/hosts file is not empty

TODO:
- tx-checksum-offload
- net.ipv4.forward disabled
- sysctl params
- node health
- core components health
- weird cluster/pod cidr
- conntrack insert failures
