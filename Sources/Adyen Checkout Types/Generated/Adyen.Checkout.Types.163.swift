import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSRequestorPriorAuthenticationInfo: Hashable, Sendable, JSON.Coded {
        @Named("threeDSReqPriorAuthData")
        public var threeDsReqPriorAuthData: String?
        @Named("threeDSReqPriorAuthMethod")
        public var threeDsReqPriorAuthMethod: Adyen.Checkout.ThreeDSRequestorPriorAuthenticationInfo.ThreeDSReqPriorAuthMethod?
        @Named("threeDSReqPriorAuthTimestamp")
        public var threeDsReqPriorAuthTimestamp: String?
        @Named("threeDSReqPriorRef")
        public var threeDsReqPriorRef: String?

        public init(
            threeDsReqPriorAuthData: String? = nil,
            threeDsReqPriorAuthMethod: Adyen.Checkout.ThreeDSRequestorPriorAuthenticationInfo.ThreeDSReqPriorAuthMethod? = nil,
            threeDsReqPriorAuthTimestamp: String? = nil,
            threeDsReqPriorRef: String? = nil
        ) {
            self.threeDsReqPriorAuthData = threeDsReqPriorAuthData
            self.threeDsReqPriorAuthMethod = threeDsReqPriorAuthMethod
            self.threeDsReqPriorAuthTimestamp = threeDsReqPriorAuthTimestamp
            self.threeDsReqPriorRef = threeDsReqPriorRef
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestorPriorAuthenticationInfo.ThreeDSReqPriorAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestorPriorAuthenticationInfo {
    public enum ThreeDSReqPriorAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case other(String)
    }
}
