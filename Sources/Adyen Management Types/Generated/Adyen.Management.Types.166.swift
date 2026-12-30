import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleTerminalActionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionDetails")
        public var actionDetails: Adyen.Management.ScheduleTerminalActionsResponse.ActionDetails?
        public var items: [Adyen.Management.TerminalActionScheduleDetail]?
        @Named("scheduledAt")
        public var scheduledAt: String?
        @Named("storeId")
        public var storeId: String?
        @Named("terminalsWithErrors")
        public var terminalsWithErrors: [String: [String]]?
        @Named("totalErrors")
        public var totalErrors: Int32?
        @Named("totalScheduled")
        public var totalScheduled: Int32?

        public init(
            actionDetails: Adyen.Management.ScheduleTerminalActionsResponse.ActionDetails? = nil,
            items: [Adyen.Management.TerminalActionScheduleDetail]? = nil,
            scheduledAt: String? = nil,
            storeId: String? = nil,
            terminalsWithErrors: [String: [String]]? = nil,
            totalErrors: Int32? = nil,
            totalScheduled: Int32? = nil
        ) {
            self.actionDetails = actionDetails
            self.items = items
            self.scheduledAt = scheduledAt
            self.storeId = storeId
            self.terminalsWithErrors = terminalsWithErrors
            self.totalErrors = totalErrors
            self.totalScheduled = totalScheduled
        }
    }
}

extension Adyen.Management.ScheduleTerminalActionsResponse.ActionDetails {
    public static var coder: Adyen.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ForceReboot") { return .forceRebootDetails(try Adyen.Management.ForceRebootDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("InstallAndroidApp") { return .installAndroidAppDetails(try Adyen.Management.InstallAndroidAppDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("InstallAndroidCertificate") {
                    return .installAndroidCertificateDetails(try Adyen.Management.InstallAndroidCertificateDetails.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("ReleaseUpdate") { return .releaseUpdateDetails(try Adyen.Management.ReleaseUpdateDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("UninstallAndroidApp") { return .uninstallAndroidAppDetails(try Adyen.Management.UninstallAndroidAppDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("UninstallAndroidCertificate") {
                    return .uninstallAndroidCertificateDetails(try Adyen.Management.UninstallAndroidCertificateDetails.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .forceRebootDetails(let value): try Adyen.Management.ForceRebootDetails.coder.json(value)
                case .installAndroidAppDetails(let value): try Adyen.Management.InstallAndroidAppDetails.coder.json(value)
                case .installAndroidCertificateDetails(let value): try Adyen.Management.InstallAndroidCertificateDetails.coder.json(value)
                case .releaseUpdateDetails(let value): try Adyen.Management.ReleaseUpdateDetails.coder.json(value)
                case .uninstallAndroidAppDetails(let value): try Adyen.Management.UninstallAndroidAppDetails.coder.json(value)
                case .uninstallAndroidCertificateDetails(let value): try Adyen.Management.UninstallAndroidCertificateDetails.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Management.ScheduleTerminalActionsResponse {
    public enum ActionDetails: Hashable, Sendable, JSON.Coded {
        indirect case forceRebootDetails(Adyen.Management.ForceRebootDetails)
        indirect case installAndroidAppDetails(Adyen.Management.InstallAndroidAppDetails)
        indirect case installAndroidCertificateDetails(Adyen.Management.InstallAndroidCertificateDetails)
        indirect case releaseUpdateDetails(Adyen.Management.ReleaseUpdateDetails)
        indirect case uninstallAndroidAppDetails(Adyen.Management.UninstallAndroidAppDetails)
        indirect case uninstallAndroidCertificateDetails(Adyen.Management.UninstallAndroidCertificateDetails)
        case other(JSON)
    }
}
