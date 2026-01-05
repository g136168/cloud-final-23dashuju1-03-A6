#!/bin/bash
# Docker运行参数演示

echo "=== Docker运行参数演示 ==="
echo ""

# 停止并删除之前的容器
docker stop basic-app optimized-app 2>/dev/null
docker rm basic-app optimized-app 2>/dev/null

echo "1. 基本运行（端口映射）"
echo "命令: docker run -d -p 8080:5000 --name basic-app basic-webapp:latest"
docker run -d -p 8080:5000 --name basic-app basic-webapp:latest
sleep 2
echo "访问: http://localhost:8080"
curl -s http://localhost:8080 | jq .
echo ""

echo "2. 环境变量设置"
echo "命令: docker run -d -p 8081:5000 --name basic-app-env -e APP_ENV=staging -e APP_VERSION=2.0.0 -e CONFIG_VALUE=custom_value basic-webapp:latest"
docker run -d -p 8081:5000 --name basic-app-env -e APP_ENV=staging -e APP_VERSION=2.0.0 -e CONFIG_VALUE=custom_value basic-webapp:latest
sleep 2
echo "访问: http://localhost:8081/config"
curl -s http://localhost:8081/config | jq .
echo ""

echo "3. 卷挂载（数据持久化）"
mkdir -p ./app-logs ./app-data
echo "命令: docker run -d -p 8082:5000 --name basic-app-volume -v $(pwd)/app-logs:/app/logs -v $(pwd)/app-data:/app/data basic-webapp:latest"
docker run -d -p 8082:5000 --name basic-app-volume -v $(pwd)/app-logs:/app/logs -v $(pwd)/app-data:/app/data basic-webapp:latest
sleep 2
echo "查看挂载的日志文件:"
ls -la ./app-logs/
echo ""

echo "4. 优化镜像运行"
echo "命令: docker run -d -p 8083:5000 --name optimized-app -e APP_ENV=production optimized-webapp:latest"
docker run -d -p 8083:5000 --name optimized-app -e APP_ENV=production optimized-webapp:latest
sleep 2
echo "访问: http://localhost:8083"
curl -s http://localhost:8083 | jq .
echo ""

echo "5. 组合使用（端口+环境变量+卷）"
echo "命令: docker run -d -p 8084:5000 --name full-demo -e APP_ENV=demo -e DEBUG=true -v $(pwd)/demo-logs:/app/logs basic-webapp:latest"
mkdir -p ./demo-logs
docker run -d -p 8084:5000 --name full-demo -e APP_ENV=demo -e DEBUG=true -v $(pwd)/demo-logs:/app/logs basic-webapp:latest
sleep 2
echo "访问: http://localhost:8084"
curl -s http://localhost:8084 | jq .
echo ""

echo "=== 容器状态 ==="
docker ps --format "table {{.Names}}\t{{.Ports}}\t{{.Status}}"