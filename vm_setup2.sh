#!/bin/bash
echo 1 | sudo -S bash -c "echo 1024 > /sys/kernel/mm/hugepages/hugepages-2048kB/nr_hugepages"
echo 1 | sudo -S modprobe uio_pci_generic
echo 1 | sudo -S dpdk-devbind.py -b uio_pci_generic enp0s8 enp0s9
dpdk-devbind.py -s
