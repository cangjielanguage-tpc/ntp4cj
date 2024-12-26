# NTP Client API

## NTPConfig

```
/*
* NTP配置结构体，用于初始化NTP客户端连接参数
* 参数server - NTP服务器地址，例如: pool.ntp.org
* 参数port - NTP服务器端口，标准端口为123
* 参数delayTime - 发送和接收超时时间，单位为毫秒
*/
public struct NTPConfig {
    var server: String
    var port: UInt16 
    var delayTime: Int64

    /*
    * 创建NTP配置实例
    * 参数server - NTP服务器地址
    * 参数port - NTP服务器端口
    * 参数delayTime - 超时时间(毫秒)
    */
    public init(server: String, port: UInt16, delayTime: Int64)
}
```

## NtpClient

```
/*
* 从NTP服务器获取当前网络时间
* 该方法会发送NTP请求包并解析服务器响应
* 参数config - NTP配置参数，包含服务器地址、端口和超时设置
* 返回值 - Option<DateTime>类型，成功返回网络时间，失败返回None
* 异常:
*   - SocketException: 当socket通信失败或接收到无效响应时抛出
* 注意:
*   - 该方法是同步调用，会阻塞等待服务器响应
*   - 响应超时时间由config.delayTime控制
*/
public func getNetworkTime(config: NTPConfig): Option<DateTime>
```

### 使用示例:

```
// 创建NTP配置
let config = NTPConfig(
    server: "pool.ntp.org",  // NTP服务器地址
    port: 123,               // 标准NTP端口
    delayTime: 1000         // 1秒超时
)

// 创建NTP客户端并获取时间
let client = NtpClient()
let networkTime = client.getNetworkTime(config)

// 处理结果
if let time = networkTime {
    println("Current network time: ${time}")
} else {
    println("Failed to get network time")
}
```