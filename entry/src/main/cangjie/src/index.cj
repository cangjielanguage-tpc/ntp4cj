/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.state_manage.*
import ohos.component.*
import ohos.base.LengthProp
import ohos.state_manage.SubscriberManager
import ohos.state_manage.LocalStorage
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.router.Router

@Entry
@Component
class EntryView {
    func build() {
        Row() {
            Column() {
                Button("ntp")
                .width(95.percent)
                .height(150.px)
                .fontSize(18)
                .fontColor(0XFFFFFF)
                .align(Alignment.Center)
                .onClick({
                    evn => Router.push(url: "Ntp")
                })
            }.height(12.percent).width(100.percent).padding(10)
        }.width(100.percent)
    }
}
