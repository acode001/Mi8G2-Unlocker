
#!/bin/bash

# 定义颜色变量，用于美化输出

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================"
echo "🌐 GitHub Actions Network Connectivity Test"
echo "========================================"
echo "Start Time: $(date)"
echo ""

# 定义要测试的目标列表 (域名: 描述)

declare -A targets=(
    ["www.baidu.com"]="Baidu (China Mainland)"
    ["www.google.com"]="Google (Global)"
    ["www.youtube.com"]="YouTube (Video)"
    ["github.com"]="GitHub (Code Host)"
    ["duckdns.org"]="DuckDNS (Dynamic DNS)"
)

# 遍历每个目标进行 Ping 测试

for domain in "${!targets[@]}"; do
    description="${targets[$domain]}"
    
    echo -e "${YELLOW}Testing: ${description} (${domain})${NC}"
    
    # 执行 ping 命令
    # -c 4: 发送4个包
    # -W 5: 超时时间5秒
    # 使用 tail -1 获取统计摘要行
    ping_output=$(ping -c 4 -W 5 "$domain" 2>&1)
    ping_exit_code=$?
    
    if [ $ping_exit_code -eq 0 ]; then
        # 提取平均延迟 (avg)
        # ping 输出格式通常为: rtt min/avg/max/mdev = 0.000/0.000/0.000/0.000 ms
        avg_latency=$(echo "$ping_output" | grep "rtt" | awk -F'/' '{print $5}' | cut -d' ' -f1)
        
        # 如果 awk 没抓到 rtt 行，尝试另一种常见格式 (macOS/BSD 有时不同，但 Linux runner 通常是 rtt)
        if [ -z "$avg_latency" ]; then
            avg_latency=$(echo "$ping_output" | grep "average" | awk -F'/' '{print $5}')
        fi
        
        if [ -n "$avg_latency" ]; then
            echo -e "  ✅ Status: ${GREEN}Online${NC}"
            echo -e "  ⏱️  Avg Latency: ${avg_latency} ms"
        else
            echo -e "  ✅ Status: ${GREEN}Online${NC} (Latency info parsed failed)"
        fi
    else
        echo -e "  ❌ Status: ${RED}Offline/Unreachable${NC}"
        # 可选：打印最后几行错误信息以便调试
        # echo "$ping_output" | tail -n 2
    fi
    
    echo "----------------------------------------"
done

echo ""
echo "✅ Network test completed."
