import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KioskModeSettings: Hashable, Sendable, JSON.Coded {
        @Named("allowedAppsInKioskMode")
        public var allowedAppsInKioskMode: [String]?
        @Named("kioskAppOnStartup")
        public var kioskAppOnStartup: String?

        public init(allowedAppsInKioskMode: [String]? = nil, kioskAppOnStartup: String? = nil) {
            self.allowedAppsInKioskMode = allowedAppsInKioskMode
            self.kioskAppOnStartup = kioskAppOnStartup
        }
    }
}
