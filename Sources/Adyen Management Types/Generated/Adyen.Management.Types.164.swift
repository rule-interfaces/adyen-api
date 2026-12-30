import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UninstallAndroidAppDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Management.UninstallAndroidAppDetails.TypeValue.uninstallAndroidApp)
        public let type: Adyen.Management.UninstallAndroidAppDetails.TypeValue
        @Named("appId")
        public var appId: String?

        public init(appId: String? = nil) {
            self.appId = appId
            self.type = .uninstallAndroidApp
        }

        private init(type: Adyen.Management.UninstallAndroidAppDetails.TypeValue, appId: String?) {
            self.type = type
            self.appId = appId
        }
    }
}

extension Adyen.Management.UninstallAndroidAppDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Management.UninstallAndroidAppDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uninstallAndroidApp = "UninstallAndroidApp"
    }
}
