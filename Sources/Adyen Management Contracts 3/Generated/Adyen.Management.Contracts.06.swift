public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts3.Terminals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScheduleActions: ScheduleActions.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ScheduleTerminalActionsResponse
        }
    }
}

extension AdyenManagementContracts3.Terminals.ScheduleActions: HTTP.Interface {}

extension AdyenManagementContracts3.Terminals.ScheduleActions.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/terminals/scheduleActions"
        HTTP.Body.json(AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction.self)
    }
}

extension AdyenManagementContracts3.Terminals.ScheduleActions {
    public enum RequestValues {}
}

extension AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("actionDetails")
        public var actionDetails: AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction.ActionDetails?
        @Named("scheduledAt")
        public var scheduledAt: String?
        @Named("storeId")
        public var storeId: String?
        @Named("terminalIds")
        public var terminalIds: [String]?

        public init(
            actionDetails: AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction.ActionDetails? = nil,
            scheduledAt: String? = nil,
            storeId: String? = nil,
            terminalIds: [String]? = nil
        ) {
            self.actionDetails = actionDetails
            self.scheduledAt = scheduledAt
            self.storeId = storeId
            self.terminalIds = terminalIds
        }
    }
}

extension AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction.ActionDetails {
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

extension AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction {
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
