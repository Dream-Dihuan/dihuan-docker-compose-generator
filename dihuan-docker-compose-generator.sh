#!/bin/bash

# ================================
# 脚本名称: generate-docker-compose.sh
# 功能: 使用模板 + .env 文件生成 docker-compose 文件
# 用法: ./generate-docker-compose.sh -f template.yml -e .env -o output.yml
# ================================

# 默认值
TEMPLATE_FILE=""
ENV_FILE="./.env"
OUTPUT_FILE="./generated.yml"

# ================================
# 1. 解析命令行参数
# ================================

while getopts "f:e:o:" opt; do
  case $opt in
    f)
      TEMPLATE_FILE="$OPTARG"
      ;;
    e)
      ENV_FILE="$OPTARG"
      ;;
    o)
      OUTPUT_FILE="$OPTARG"
      ;;
    \?)
      echo "❌ 错误: 无效参数: -$OPTARG" >&2
      echo "💡 用法: $0 -f <模板> -e <环境文件> -o <输出文件>"
      exit 1
      ;;
    :)
      echo "❌ 错误: 选项 -$OPTARG 需要参数" >&2
      echo "💡 用法: $0 -f <模板> -e <环境文件> -o <输出文件>"
      exit 1
      ;;
  esac
done

# ================================
# 2. 验证参数
# ================================

if [ -z "$TEMPLATE_FILE" ]; then
  echo "❌ 错误: 必须指定模板文件 (-f)"
  echo "💡 用法: $0 -f <模板> -e <环境文件> -o <输出文件>"
  exit 1
fi

if [ -z "$ENV_FILE" ]; then
  echo "❌ 错误: 必须指定环境变量文件 (-e)"
  echo "💡 用法: $0 -f <模板> -e <环境文件> -o <输出文件>"
  exit 1
fi

if [ -z "$OUTPUT_FILE" ]; then
  echo "❌ 错误: 必须指定输出文件 (-o)"
  echo "💡 用法: $0 -f <模板> -e <环境文件> -o <输出文件>"
  exit 1
fi

if [ ! -f "$TEMPLATE_FILE" ]; then
  echo "❌ 错误: 模板文件不存在: $TEMPLATE_FILE"
  exit 1
fi

if [ ! -f "$ENV_FILE" ]; then
  echo "❌ 错误: 环境变量文件不存在: $ENV_FILE"
  exit 1
fi

# ================================
# 3. 加载环境变量
# ================================

echo "📁 加载环境变量: $ENV_FILE"
export $(cat "$ENV_FILE" | grep -v '^#' | grep -v '^$' | xargs)

# ================================
# 4. 使用 envsubst 替换模板
# ================================

echo "🔧 生成配置: $OUTPUT_FILE"
envsubst < "$TEMPLATE_FILE" > "$OUTPUT_FILE"

if [ $? -ne 0 ]; then
  echo "❌ 错误: 生成文件失败，请检查模板语法"
  exit 1
fi

echo "✅ 成功生成: $OUTPUT_FILE"
echo "💡 提示: 可使用以下命令启动服务"
echo "   sudo docker-compose -f $OUTPUT_FILE up -d"