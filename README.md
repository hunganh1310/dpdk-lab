# DPDK L2 Forwarding Lab

This repository contains a high-performance Data Plane Development Kit (DPDK) L2 forwarding application. The application intercepts packets on a designated ingress port, swaps the Ethernet Source and Destination MAC addresses in-place, and forwards the modified packets out through a designated egress port.

## Prerequisites

- **OS:** Ubuntu 22.04 LTS (or compatible Linux distribution)
- **DPDK version:** 22.11 LTS or later
- **Build Tools:** `meson`, `ninja`, `gcc`, `build-essential`

## Setup & Environment Configuration

Before running the application, your environment must be properly configured for DPDK:

1. **Allocate Hugepages:**
   DPDK requires hugepages for efficient memory management.
   ```bash
   echo 1024 | sudo tee /sys/kernel/mm/hugepages/hugepages-2048kB/nr_hugepages
   ```

2. **Bind Network Interfaces:**
   Ensure your target NICs are unbound from the kernel driver and bound to a DPDK-compatible UIO driver (e.g., `uio_pci_generic` or `vfio-pci`).
   ```bash
   sudo modprobe uio_pci_generic
   sudo dpdk-devbind.py -b uio_pci_generic <port0_pci_address> <port1_pci_address>
   ```
   Check status with `dpdk-devbind.py -s`.

## Compilation

This project uses the Meson build system. To compile:

```bash
# Setup the build directory
meson setup build

# Compile the application
ninja -C build
```

## Running the Application

Run the application with `sudo` (required for hardware and hugepage access). Pass DPDK Environment Abstraction Layer (EAL) arguments, followed by any application-specific arguments.

```bash
sudo ./build/l2fwd-app -l 0-1 -n 4
```

- `-l 0-1`: Use lcores 0 and 1.
- `-n 4`: Number of memory channels.

The application will automatically detect all available DPDK-bound ports and begin polling and forwarding packets between them. Press `Ctrl+C` to terminate the application.
