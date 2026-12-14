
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

# 4. 文件操作测试

echo "📝 File Operation Test:"
echo "Hello from GitHub Actions!" > test-output.txt
cat test-output.txt
rm test-output.txt

echo "========================================"
echo "✅ All tests passed successfully!"
echo "========================================"
