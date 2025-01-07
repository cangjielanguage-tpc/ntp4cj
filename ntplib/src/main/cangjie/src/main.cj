/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ntplib

import std.socket.*
import std.time.*
import std.sync.*

main(): Int64 {
    var server: String = '182.92.12.11'
    var port: UInt16 = 123
    var delayTime: Int64 = 2000
    let referenceDate = NtpClient().getNetworkTime(NTPConfig(server, port, delayTime))
    println("referenceDate = ${referenceDate.getOrThrow().toString()}")
    return 0
}
