import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallAndroidAppDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Management.InstallAndroidAppDetails.TypeValue.installAndroidApp)
        public let type: Adyen.Management.InstallAndroidAppDetails.TypeValue
        @Named("appId")
        public var appId: String?

        public init(appId: String? = nil) {
            self.appId = appId
            self.type = .installAndroidApp
        }

        private init(type: Adyen.Management.InstallAndroidAppDetails.TypeValue, appId: String?) {
            self.type = type
            self.appId = appId
        }
    }
}

extension Adyen.Management.InstallAndroidAppDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Management.InstallAndroidAppDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case installAndroidApp = "InstallAndroidApp"
    }
}
