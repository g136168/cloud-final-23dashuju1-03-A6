#!/bin/bash
# 清理脚本

echo "停止所有容器..."
docker stop $(docker ps -aq) 2>/dev/null

echo "删除所有容器..."
docker rm $(docker ps -aq) 2>/dev/null

echo "删除演示数据..."
rm -rf ./app-logs ./app-data ./demo-logs 2>/dev/null

echo "清理完成！"