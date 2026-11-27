package ohos_app_cangjie_entry

import kit.PerformanceAnalysisKit.Hilog
import ohos.ability.Want
import ohos.ability.UIAbility
import ohos.ability.AbilityContext
import ohos.ability.LaunchParam
import ohos.ability.LaunchReason
import ohos.window.WindowStage
import ohos.ability.getStageContext

class MainAbility <: UIAbility {

    static var abilityContext: Option<AbilityContext> = None

    public init() {
        super()
        registerSelf()
    }

    public override func onCreate(want: Want, launchParam: LaunchParam): Unit {
        Hilog.info(1, "Cangjie", "MainAbility OnCreated.${want.abilityName}")
        match (launchParam.launchReason) {
            case LaunchReason.START_ABILITY => Hilog.info(1, "Cangjie", "START_ABILITY")
            case _ => ()
        }
    }

    public override func onWindowStageCreate(windowStage: WindowStage): Unit {
        Hilog.info(1, "Cangjie", "MainAbility onWindowStageCreate.")
        abilityContext = this.context
        windowStage.loadContent("EntryView")
    }

    public func getStageContext() {
        return getStageContext(MainAbility.abilityContext.getOrThrow())
    }
}
