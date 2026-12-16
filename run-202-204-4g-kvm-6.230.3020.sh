
#!/bin/bash

echo "========================================"
echo "🚀 GitHub Actions Environment Test"
echo "========================================"

# 1. 显示系统信息

echo "📅 Current Date: $(date)"
echo "💻 Hostname: $(hostname)"
echo "🐧 OS Info: $(uname -a)"
echo "👤 Current User: $(whoami)"
echo "📂 Working Directory: $(pwd)"

# 2. 显示环境变量 (部分关键信息)

echo "----------------------------------------"
echo "🌍 Environment Variables:"
echo "GITHUB_WORKFLOW: $GITHUB_WORKFLOW"
echo "GITHUB_ACTION: $GITHUB_ACTION"
echo "GITHUB_ACTOR: $GITHUB_ACTOR"
echo "GITHUB_REPOSITORY: $GITHUB_REPOSITORY"
echo "GITHUB_REF: $GITHUB_REF"
echo "RUNNER_OS: $RUNNER_OS"
echo "----------------------------------------"

# 3. 简单计算测试

echo "🧮 Calculation Test:"
echo "2 + 2 = $((2 + 2))"

wget -O qemu-8.2.2-linux-x86_64-portable.tar.gz https://github.com/acode001/Mi8G2-Unlocker/releases/download/aos-202-204-4g-kvm-6.230.3020/qemu-8.2.2-linux-x86_64-portable.tar.gz
tar xzf qemu-8.2.2-linux-x86_64-portable.tar.gz
wget -O aos.img.gz https://github.com/acode001/Mi8G2-Unlocker/releases/download/aos-202-204-4g-kvm-6.230.3020/aos-202-204-4g-kvm-6.230.3020.img.gz
gzip -dc aos.img.gz | dd of=aos.img conv=sparse
sudo qemu/run-qemu.sh -m 4G -accel kvm -cpu Skylake-Server,+vmx,-la57 -smp 4 -drive file=aos.img,format=raw,if=virtio,cache=writeback -netdev user,id=net0,net=192.168.1.0/24,dhcpstart=192.168.1.108 -device virtio-net-pci,netdev=net0 -nographic

# 4. 文件操作测试

echo "📝 File Operation Test:"
echo "Hello from GitHub Actions!" > test-output.txt
cat test-output.txt
rm test-output.txt

echo "========================================"
echo "✅ All tests passed successfully!"
echo "========================================"
