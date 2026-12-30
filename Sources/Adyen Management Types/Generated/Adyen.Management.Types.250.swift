import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValuelinkResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("alternateMerchantNumber")
        public var alternateMerchantNumber: String?
        @Named("authorisationMid")
        public var authorisationMid: String?
        @Named("pinSupport")
        public var pinSupport: Adyen.Management.ValuelinkResponseInfo.PinSupport?

        public init(alternateMerchantNumber: String? = nil, authorisationMid: String? = nil, pinSupport: Adyen.Management.ValuelinkResponseInfo.PinSupport? = nil) {
            self.alternateMerchantNumber = alternateMerchantNumber
            self.authorisationMid = authorisationMid
            self.pinSupport = pinSupport
        }
    }
}

extension Adyen.Management.ValuelinkResponseInfo.PinSupport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIN": .pin
            case "NO PIN": .noPin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pin: "PIN"
        case .noPin: "NO PIN"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.ValuelinkResponseInfo {
    public enum PinSupport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pin
        case noPin
        case other(String)
    }
}
