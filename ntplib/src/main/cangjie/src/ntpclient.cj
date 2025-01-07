/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ntplib

import std.socket.*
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
            let ntpData = Array<Byte>(48, item: 0)
            ntpData[0] = 0x1b // NTP请求包的第一个字节

            // 发送NTP请求
            udpSocket.sendTo(
                SocketAddress(config.server, config.port),
                ntpData
            )

            // 接收响应
            let responseBuffer = Array<Byte>(48, item: 0)
            let (serverAddr, count) = udpSocket.receiveFrom(responseBuffer)
            let sender = serverAddr.hostAddress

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
