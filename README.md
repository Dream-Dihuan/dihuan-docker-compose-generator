# Dihuan Docker Compose Generator for JavaWeb Services

这是一个集成了6个常见JavaWeb依赖服务的docker-compose模板文件生成器，可以快速部署开发或测试环境。

## 支持的服务

- MySQL 8.0
- Redis 7.2-alpine
- Nacos 2.3.2
- Sentinel 1.8.6
- MinIO RELEASE.2025-09-07T16-13-09Z-cpuv1
- RabbitMQ 3.12-management

## 项目结构

```
.
├── dihuan-docker-compose-generator.sh    # 模板渲染脚本
├── dihuan_services_template.yml          # docker-compose 模板文件
└── dihuan_services_env                   # 环境变量配置文件
```

## 使用方法

### 1. 添加执行权限

```bash
chmod +x dihuan-docker-compose-generator.sh
```

### 2. 生成 docker-compose.yml 文件

```bash
./dihuan-docker-compose-generator.sh -f dihuan_services_template.yml -e dihuan_services_env -o docker-compose.yml
```

参数说明：
- `-f`：指定模板文件路径
- `-e`：指定环境变量文件路径
- `-o`：指定输出文件路径

### 3. 启动服务

```bash
sudo docker-compose -f docker-compose.yml up -d
```

## 配置说明

### 网络配置

所有服务将连接到同一个自定义网络中，便于服务间通信。

### 各服务配置详情

#### MySQL
- 版本：8.0
- 端口：3306
- root密码：root
- 普通用户：dihuan/密码：dihuan
- 数据库：dihuan_online_judge_system
- 时区：Asia/Shanghai
- 数据持久化：./dihuanData/mysql/data
- 初始化脚本：./dihuanData/mysql/init-scripts

#### Redis
- 版本：7.2-alpine
- 端口：6379
- 密码：dihuan
- 数据持久化：./dihuanData/redis/data

#### MinIO
- 版本：RELEASE.2025-09-07T16-13-09Z-cpuv1
- API端口：9000
- 控制台端口：9001
- 用户名：dihuanAdmin
- 密码：dihuanAdmin
- 数据持久化：./dihuanData/data/minio

#### RabbitMQ
- 版本：3.12-management
- AMQP端口：5672
- 管理界面端口：15672
- 用户名：dihuan
- 密码：dihuan
- 数据持久化：./dihuanData/rabbitmq/data
- 日志路径：./dihuanData/rabbitmq/logs

#### Nacos
- 版本：v2.3.2
- 模式：standalone
- 端口：8848
- GRPC端口：9848
- 用户名：nacos (默认)
- 密码：nacos (默认)
- 数据持久化：./dihuanData/nacos/data
- 日志路径：./dihuanData/nacos/logs

#### Sentinel
- 版本：1.8.6
- 端口：8858
- 用户名：dihuan
- 密码：dihuan
- 日志路径：./dihuanData/sentinel/logs

## 自定义配置

如需修改默认配置，可以编辑 `dihuan_services_env` 文件中的环境变量。

## 注意事项

1. 首次运行前请确保已安装 Docker 和 docker-compose
2. 确保指定的端口未被占用
3. 数据将持久化存储在 `./dihuanData` 目录中，请确保有足够的磁盘空间
4. 生产环境使用时，请务必修改默认密码
5. 生成的 docker-compose.yml 文件不应手动修改，应通过模板和环境变量文件重新生成