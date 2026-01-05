#!/bin/bash
# 验证所有功能

echo "=== 系统验证 ==="
echo ""

echo "1. Docker版本:"
docker --version
echo ""

echo "2. 镜像列表:"
docker images --format "table {{.Repository}}\t{{.Tag}}\t{{.Size}}" | grep -E "(basic|optimized)"
echo ""

echo "3. 运行容器验证:"
for port in 8080 8081 8082 8083 8084; do
  echo "检查端口 $port:"
  if curl -s http://localhost:$port/health > /dev/null; then
    echo "  ✓ 服务正常"
  else
    echo "  ✗ 服务异常"
  fi
done
echo ""

echo "4. 容器状态:"
docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo ""

echo "5. 镜像大小对比报告:"
echo "基础镜像大小:"
docker images basic-webapp:latest --format "{{.Size}}"
echo "优化镜像大小:"
docker images optimized-webapp:latest --format "{{.Size}}"
echo ""

echo "6. 卷挂载验证:"
echo "查看挂载的日志文件:"
ls -la ./app-logs/* 2>/dev/null || echo "未找到日志文件"
echo ""

echo "=== 验证完成 ==="