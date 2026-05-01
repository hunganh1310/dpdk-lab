import pty
import os
import sys
import subprocess

def get_host_ip():
    try:
        with open('/etc/resolv.conf', 'r') as f:
            for line in f:
                if line.startswith('nameserver'):
                    return line.split()[1]
    except Exception:
        pass
    return '127.0.0.1'

def run_ssh_cmd(cmd, password):
    host_ip = get_host_ip()
    pid, fd = pty.fork()
    if pid == 0:
        os.execvp('ssh', ['ssh', '-o', 'StrictHostKeyChecking=no', '-p', '2222', f'vboxuser@{host_ip}', cmd])
    else:
        output = b''
        while True:
            try:
                data = os.read(fd, 1024)
                output += data
                if b'password:' in data.lower():
                    os.write(fd, password.encode() + b'\n')
            except OSError:
                break
        os.waitpid(pid, 0)
        return output.decode('utf-8', errors='ignore')

if __name__ == '__main__':
    cmd = sys.argv[1]
    res = run_ssh_cmd(cmd, '1')
    print(res)
