package ntplib

import std.net.*
import std.time.*
import std.sync.*

main(): Int64 {
    var server: String = ''
    var port: UInt16 = 123
    var delayTime: Int64 = 2000
    let referenceDate = NtpClient().getNetworkTime(NTPConfig(server, port, delayTime))
    println("referenceDate = ${referenceDate.getOrThrow().toString()}")
    return 0
}
