public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkToken: Hashable, Sendable, JSON.Coded {
        @Named("brandVariant")
        public var brandVariant: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var device: Adyen.Configuration.DeviceInfo?
        public var id: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        public var status: Adyen.Configuration.NetworkToken.Status?
        @Named("tokenLastFour")
        public var tokenLastFour: String?
        @Named("tokenRequestor")
        public var tokenRequestor: Adyen.Configuration.NetworkTokenRequestor?
        public var type: String?

        public init(
            brandVariant: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            device: Adyen.Configuration.DeviceInfo? = nil,
            id: String? = nil,
            paymentInstrumentId: String? = nil,
            status: Adyen.Configuration.NetworkToken.Status? = nil,
            tokenLastFour: String? = nil,
            tokenRequestor: Adyen.Configuration.NetworkTokenRequestor? = nil,
            type: String? = nil
        ) {
            self.brandVariant = brandVariant
            self.creationDate = creationDate
            self.device = device
            self.id = id
            self.paymentInstrumentId = paymentInstrumentId
            self.status = status
            self.tokenLastFour = tokenLastFour
            self.tokenRequestor = tokenRequestor
            self.type = type
        }
    }
}

extension Adyen.Configuration.NetworkToken.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "suspended": .suspended
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .suspended: "suspended"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.NetworkToken {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case suspended
        case closed
        case other(String)
    }
}
