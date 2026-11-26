<div align="center">
<h1>ntp4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.1.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-0.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-Network-brightgreen" style="display: inline-block;" />
</p>

## 介绍

ntp4cj 是一个用 Cangjie 语言实现的 NTP（Network Time Protocol）客户端库。它提供了简单易用的 API 接口，用于从 NTP 服务器获取精确的网络时间。该库遵循 NTP 协议标准，适用于需要时间同步的各类应用场景。

### 项目特性

- 简单易用的 API 接口，支持快速集成
- 支持自定义 NTP 服务器配置
- 支持超时控制和错误处理
- 基于 UDP 协议实现，性能高效
- 支持标准 NTP 时间戳解析

### 项目计划

- [x] v0.1.0: 基础 NTP 客户端功能实现
- [ ] v0.2.0: 添加异步 API 支持
- [ ] v0.3.0: 支持多服务器轮询
- [ ] v1.0.0: 稳定版本发布

## 项目架构

该项目采用简洁的分层架构，将配置管理、网络通信和时间戳处理等功能解耦，便于维护和扩展。

### 源码目录

```shell
.
├── README.md                 # 项目说明文档
├── doc                       # 文档目录
│   ├── design.md            # 设计文档
│   └── feature_api.md       # API接口文档
├── ntplib                    # 核心库目录
│   └── src
│       └── main
│           └── cangjie
│               └── src
│                   └── ntpclient.cj    # NTP客户端实现
└── entry                    # 示例代码目录
    └── src
        └── main
            └── cangjie
                └── src
                    ├── index.cj        # 入口文件
                    └── ntp.cj          # 使用示例
```

### 接口说明

详细的 API 接口说明请参考 [API文档](./doc/feature_api.md)

## 使用说明
### 编译构建

```shell
# 更新依赖
cpm update

# 构建项目
cpm build
```

### 功能示例
#### 基本使用示例

获取当前网络时间：

```cangjie
import ntplib.*

func main() {
    let config = NTPConfig(
        server: "pool.ntp.org",
        port: 123,
        delayTime: 1000
    )
    
    let client = NtpClient()
    if let time = client.getNetworkTime(config) {
        println("Current network time: ${time}")
    }
}
```

#### 错误处理示例

带错误处理的网络时间获取：

```cangjie
import ntplib.*

func main() {
    let config = NTPConfig(
        server: "pool.ntp.org",
        port: 123,
        delayTime: 1000
    )
    
    let client = NtpClient()
    try {
        let time = client.getNetworkTime(config)
        match time {
            case Some(t) => println("Success: ${t}")
            case None => println("Failed to get time")
        }
    } catch e: SocketException {
        println("Network error: ${e.message}")
    }
}
```

## 约束与限制
在下述版本验证通过：

    DevEco Studio 6.1.1 Release(6.1.1.280)

- 需要网络连接以访问 NTP 服务器
- 部分网络环境可能需要配置防火墙允许 UDP 123 端口

- SdkVersion需使用20及以上版本

## 开源协议
[MIT License](LICENSE)

## 参与贡献

欢迎参与 ntp4cj 项目的开发和维护：
- 提交 Issue 报告 bug 或提出新功能建议
- 提交 Pull Request 贡献代码
- 完善项目文档
- 分享使用经验和最佳实践