/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.resource_manager.*
import cj_res_entry.app
import ntplib.*

@Entry
@Component
class Ntp {
    @State
    var ntpResult: String = ""
    @State
    var timeoutResult: String = ""
    let resourceManager = ResourceManager.getResourceManager(MainAbility().getStageContext())

    var NTP_server_address = ""
    var remote_port_number = ""
    var waiting_response_time = ""

    protected override func aboutToAppear(): Unit {
        this.ntpResult = "undefined"
        this.timeoutResult = "undefined"
        NTP_server_address = resourceManager.getString(Int32(@r(app.string.NTP_server_address).id))
        remote_port_number = resourceManager.getString(Int32(@r(app.string.remote_port_number).id))
        waiting_response_time = resourceManager.getString(Int32(@r(app.string.waiting_response_time).id))
    }

    protected override func aboutToDisappear(): Unit {
        this.ntpResult = "undefined"
        this.timeoutResult = "undefined"
    }

    protected override func  onPageShow(): Unit {
        this.ntpResult = ""
        this.timeoutResult = ""
  }

   protected override func onPageHide(): Unit {
        this.ntpResult = "undefined"
        this.timeoutResult = "undefined"
  }

    func build() {
        Column(4) {
            Text("${NTP_server_address}:182.92.12.11")
            .width(100.percent).padding(left: 10)

            Text("${remote_port_number}:123")
            .width(100.percent).padding(left: 10)

            Text("${waiting_response_time}:2000")
            .width(100.percent).padding(left: 10)

            Button(@r(app.string.Request_NTP)).margin(10).width(95.percent).height(100.px)
            .onClick(
                {
                    evt =>
                    let config: NTPConfig = NTPConfig("182.92.12.11", 123, 2000)
                    try {
                        var netClient: NtpClient = NtpClient()
                        let data = netClient.getNetworkTime(config);
                        this.ntpResult = data.getOrThrow().toString()
                    } catch (e: Exception) {
                        this.timeoutResult = e.message
                        AppLog.info("NTPConfig error:" + e.message);
                    }
                }
            )

            Text(this.ntpResult).width(100.percent).padding(left: 10)
            Text(this.timeoutResult).width(100.percent).padding(left: 10)
        }.width(100.percent).height(100.percent);
    }
}
