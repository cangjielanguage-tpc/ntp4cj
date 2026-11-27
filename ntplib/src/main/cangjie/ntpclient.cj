package ntplib

import std.net.*
import std.time.*
import std.sync.*

public struct NTPConfig {
    var server: String
    var port: UInt16
    var delayTime: Int64

    public init(server: String, port: UInt16, delayTime: Int64) {
        this.server = server
        this.port = port
        this.delayTime = delayTime
    }
}

public class NtpClient {
    public func getNetworkTime(config: NTPConfig): Option<DateTime> {
        var referenceDate = Option<DateTime>.None
        try (udpSocket = UdpSocket(bindAt: 0)) {
            udpSocket.sendTimeout = Duration.millisecond * config.delayTime
            udpSocket.receiveTimeout = Duration.millisecond * config.delayTime
            udpSocket.bind()
            // 准备NTP请求包
            let ntpData = Array<Byte>(48, repeat: 0)
            ntpData[0] = 0x1b // NTP请求包的第一个字节

            // 解析NTP服务器域名
            let serverAddresses = IPAddress.resolve(config.server)
            if (serverAddresses.size == 0) {
                throw SocketException("Cannot resolve NTP server: ${config.server}")
            }

            // 发送NTP请求
            udpSocket.sendTo(
                IPSocketAddress(serverAddresses[0], config.port),
                ntpData
            )

            // 接收响应
            let responseBuffer = Array<Byte>(48, repeat: 0)
            let (serverAddr, count) = udpSocket.receiveFrom(responseBuffer)
            let sender = (serverAddr as IPSocketAddress)?.address.toString() ?? ""

            if (count != 48) {
                throw SocketException("Invalid NTP response length")
            }

            // 解析时间戳
            let transmitTimeOffset = 40

            var integerPart: Int64 = 0
            for (i in 0..4) {
                integerPart = integerPart * 256 + (Int64(responseBuffer[transmitTimeOffset + i]) & 0xFF)
            }

            var fractionalPart: Int64 = 0
            for (i in 0..4) {
                fractionalPart = fractionalPart * 256 + (Int64(responseBuffer[transmitTimeOffset + 4 + i]) & 0xFF)
            }

            let totalMilliseconds = integerPart * 1000 + (fractionalPart * 1000) / 0x100000000
            referenceDate = DateTime.nowUTC()
            referenceDate.getOrThrow().addNanoseconds(totalMilliseconds * 1000000)
            println("Client receive ${count} bytes: ${responseBuffer} from ${sender}")
        }
        return referenceDate
    }
}
