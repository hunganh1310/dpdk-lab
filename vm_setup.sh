#!/bin/bash
echo 1 | sudo -S apt-get update
echo 1 | sudo -S DEBIAN_FRONTEND=noninteractive apt-get install -y dpdk dpdk-dev libdpdk-dev meson ninja-build git build-essential python3-pyelftools linux-modules-extra-$(uname -r)
echo 1 | sudo -S tee /sys/kernel/mm/hugepages/hugepages-2048kB/nr_hugepages <<< 1024
echo 1 | sudo -S modprobe uio_pci_generic
echo 1 | sudo -S dpdk-devbind.py -b uio_pci_generic enp0s8 enp0s9
dpdk-devbind.py -s
