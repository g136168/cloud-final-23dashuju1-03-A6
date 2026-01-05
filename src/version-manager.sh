#!/bin/bash
# 版本管理和标签策略演示

echo "=== Docker镜像版本管理 ==="
echo ""

echo "1. 标签命名规则建议:"
echo "   - 语义化版本: v1.0.0, v1.2.3"
echo "   - 环境标签: staging, production"
echo "   - Git提交哈希: abc1234"
echo "   - 日期时间: 20231020-1200"
echo "   - 组合标签: v1.0.0-staging, v1.0.0-abc1234"
echo ""

echo "2. 为现有镜像打标签:"
docker tag basc-webapp:latest basc-webapp:v1.0.1
docker tag basc-webapp:latest basc-webapp:staging
docker tag basc-webapp:latest basc-webapp:$(date +%Y%m%d)
echo ""

echo "3. 推送标签到仓库（模拟）:"
echo "   docker push registry.example.com/app:latest"
echo "   docker push registry.example.com/app:v1.0.0"
echo "   docker push registry.example.com/app:staging"
echo ""

echo "4. 查看所有标签:"
docker images basc-webapp --format "table {{.Repository}}\t{{.Tag}}\t{{.CreatedAt}}\t{{.Size}}"
echo ""

echo "5. 版本回滚示例:"
echo "   如果v1.0.1有问题，回滚到v1.0.0:"
echo "   docker run -d -p 8080:5000 basc-webapp:v1.0.0"
echo ""

echo "6. 标签命名最佳实践:"
echo "   - 总是为生产环境使用具体版本号"
echo "   - 避免使用:latest 在生产环境"
echo "   - 使用环境后缀区分不同环境"
echo "   - 包含构建元数据（提交哈希、构建日期）"
echo ""