public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceIntegration: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        public var type: Adyen.Devices.DeviceIntegration.TypeValue?
        public var version: String?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, status: String? = nil, type: Adyen.Devices.DeviceIntegration.TypeValue? = nil, version: String? = nil) {
            self.expiresAt = expiresAt
            self.status = status
            self.type = type
            self.version = version
        }
    }
}

extension Adyen.Devices.DeviceIntegration.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchantApp": .merchantApp
            case "adyenPaymentsApp": .adyenPaymentsApp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchantApp: "merchantApp"
        case .adyenPaymentsApp: "adyenPaymentsApp"
        case .other(let value): value
        }
    }
}

extension Adyen.Devices.DeviceIntegration {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchantApp
        case adyenPaymentsApp
        case other(String)
    }
}
