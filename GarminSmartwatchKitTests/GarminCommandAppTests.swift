import Foundation
import Testing

@testable import GarminSmartwatchKit

@Suite("Garmin command app") struct GarminCommandAppTests {
    private func settings(complication: Bool, commands: Bool) -> GarminWatchSettings {
        var settings = GarminWatchSettings()
        settings.appChoice = complication ? .complication : .none
        settings.isCommandControlEnabled = commands
        return settings
    }

    @Test(
        "The Complication app decides the command app when enabled; commands on pick WatchControls otherwise",
        arguments: [
            (true, true, GarminCommandApp.complication),
            (true, false, .complication),
            (false, true, .watchControls),
            (false, false, .none)
        ]
    ) func fromSettings(complication: Bool, commands: Bool, expected: GarminCommandApp) {
        #expect(GarminCommandApp(settings(complication: complication, commands: commands)) == expected)
    }

    @Test("Each command app has its app UUID; none has no UUID") func appUUIDs() {
        #expect(GarminCommandApp.complication.appUUID == GarminComplicationApp.uuid)
        #expect(GarminCommandApp.watchControls.appUUID == GarminWatchControls.appUUID)
        #expect(GarminCommandApp.none.appUUID == nil)
        #expect(GarminWatchControls.appUUID == UUID(uuidString: "d504737e-8315-48d4-b07e-4c421ffb6f54"))
        #expect(GarminCommandApp.appUUIDs == [GarminComplicationApp.uuid!, GarminWatchControls.appUUID!])
    }

    @Test("The owner the watch reads is the raw value") func rawValues() {
        #expect(GarminCommandApp.complication.rawValue == "complication")
        #expect(GarminCommandApp.watchControls.rawValue == "watchControls")
        #expect(GarminCommandApp.none.rawValue == "none")
        #expect(GarminCommandApp.watchControls.displayName == "Trio-WatchControls")
        #expect(GarminCommandApp.complication.displayName == GarminComplicationApp.displayName)
    }
}
