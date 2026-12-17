import Foundation
import Testing

@testable import GarminSmartwatchKit

@Suite("Garmin watch settings") struct GarminWatchSettingsTests {
    private func decode(_ json: String) throws -> GarminWatchSettings {
        try JSONDecoder().decode(GarminWatchSettings.self, from: Data(json.utf8))
    }

    @Test("Commands are off by default")
    func commandsOffByDefault() {
        #expect(GarminWatchSettings().isCommandControlEnabled == false)
    }

    @Test("Missing keys take their defaults and commands stay off")
    func missingKeysDefault() throws {
        let settings = try decode("{}")

        #expect(settings == GarminWatchSettings())
        #expect(settings.isCommandControlEnabled == false)
    }

    @Test("Settings from before commands existed keep their values and leave commands off")
    func previousVersionKeepsValues() throws {
        let json = """
        {"watchface": "swissalpine", "datafield": "trio", "primaryAttributeChoice": "sensRatio", \
        "isWatchfaceDataEnabled": true}
        """
        let settings = try decode(json)

        #expect(settings.watchface == .swissalpine)
        #expect(settings.datafield == .trio)
        #expect(settings.primaryAttributeChoice == .sensRatio)
        #expect(settings.isCommandControlEnabled == false)
    }

    @Test("A saved watchface of the retired Complication choice turns the App toggle on instead")
    func previousComplicationWatchfaceBecomesAppToggle() throws {
        let json = #"{"watchface": "complication", "datafield": "trio", "isWatchfaceDataEnabled": true}"#
        let settings = try decode(json)

        #expect(settings.watchface == .trio, "Falls back to the default, like any other retired choice")
        #expect(settings.isWatchfaceDataEnabled == false, "No new watchface is registered in its place")
        #expect(settings.appChoice == .complication, "The Complication app keeps running instead")
    }

    @Test("Settings saved while more than one datafield could be chosen keep the first")
    func previousMultipleDatafieldsKeepsFirst() throws {
        let settings = try decode(#"{"watchface": "trio", "datafields": ["none", "loopgraph", "trio"]}"#)

        #expect(settings.datafield == .loopgraph)
    }

    @Test("An unreadable command setting decodes as off without resetting the others")
    func unreadableCommandSettingIsOff() throws {
        let settings = try decode(#"{"watchface": "swissalpine", "isCommandControlEnabled": "yes"}"#)

        #expect(settings.watchface == .swissalpine)
        #expect(settings.isCommandControlEnabled == false)
    }

    @Test("Commands turned on survive an encode and decode round trip")
    func roundTrip() throws {
        var settings = GarminWatchSettings()
        settings.watchface = .swissalpine
        settings.datafield = .loopgraph
        settings.isCommandControlEnabled = true

        let decoded = try JSONDecoder().decode(GarminWatchSettings.self, from: JSONEncoder().encode(settings))

        #expect(decoded == settings)
        #expect(decoded.isCommandControlEnabled)
    }
}
