import GarminSmartwatchKit
import GarminSmartwatchKitUI
import LoopKitUI

class GarminSmartwatchPlugin: NSObject, SmartwatchManagerUIPlugin {
    public var smartwatchManagerType: SmartwatchManagerUI.Type? {
        GarminSmartwatchManager.self
    }
}
