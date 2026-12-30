public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentToken: Hashable, Sendable, JSON.Coded {
        @Named("TokenRequestedType")
        public var tokenRequestedType: Adyen.Cloud.Device.PaymentToken.TokenRequestedType
        @Named("TokenValue")
        public var tokenValue: String
        @Named("ExpiryDateTime")
        public var expiryDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(tokenRequestedType: Adyen.Cloud.Device.PaymentToken.TokenRequestedType, tokenValue: String, expiryDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.tokenRequestedType = tokenRequestedType
            self.tokenValue = tokenValue
            self.expiryDateTime = expiryDateTime
        }
    }
}

extension Adyen.Cloud.Device.PaymentToken.TokenRequestedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Transaction": .transaction
            case "Customer": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transaction: "Transaction"
        case .customer: "Customer"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.PaymentToken {
    public enum TokenRequestedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transaction
        case customer
        case other(String)
    }
}

extension Adyen.Cloud.Device.PaymentToken: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "tokenRequestedType": tokenRequestedType as Any,
                "tokenValue": "hidden",
                "expiryDateTime": expiryDateTime as Any,
            ],
            displayStyle: .struct
        )
    }
}
