project('dpdk-l2fwd-lab', 'c')

dpdk = dependency('libdpdk')

sources = files('main.c')

executable('l2fwd-app',
           sources,
           dependencies: dpdk)
