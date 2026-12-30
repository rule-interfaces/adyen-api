import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValuelinkInfo: Hashable, Sendable, JSON.Coded {
        @Named("authorisationMid")
        public var authorisationMid: String
        @Named("pinSupport")
        public var pinSupport: Adyen.Management.ValuelinkInfo.PinSupport
        @Named("alternateMerchantNumber")
        public var alternateMerchantNumber: String?

        public init(authorisationMid: String, pinSupport: Adyen.Management.ValuelinkInfo.PinSupport, alternateMerchantNumber: String? = nil) {
            self.authorisationMid = authorisationMid
            self.pinSupport = pinSupport
            self.alternateMerchantNumber = alternateMerchantNumber
        }
    }
}

extension Adyen.Management.ValuelinkInfo.PinSupport {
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

extension Adyen.Management.ValuelinkInfo {
    public enum PinSupport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pin
        case noPin
        case other(String)
    }
}
