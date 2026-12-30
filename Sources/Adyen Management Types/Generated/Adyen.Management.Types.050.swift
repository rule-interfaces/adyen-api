public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WifiProfiles: Hashable, Sendable, JSON.Coded {
        public var profiles: [Adyen.Management.Profile]?
        public var settings: Adyen.Management.Settings?

        public init(profiles: [Adyen.Management.Profile]? = nil, settings: Adyen.Management.Settings? = nil) {
            self.profiles = profiles
            self.settings = settings
        }
    }
}
