import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSRequestorAuthenticationInfo: Hashable, Sendable, JSON.Coded {
        @Named("threeDSReqAuthData")
        public var threeDsReqAuthData: String?
        @Named("threeDSReqAuthMethod")
        public var threeDsReqAuthMethod: Adyen.Checkout.ThreeDSRequestorAuthenticationInfo.ThreeDSReqAuthMethod?
        @Named("threeDSReqAuthTimestamp")
        public var threeDsReqAuthTimestamp: String?

        public init(threeDsReqAuthData: String? = nil, threeDsReqAuthMethod: Adyen.Checkout.ThreeDSRequestorAuthenticationInfo.ThreeDSReqAuthMethod? = nil, threeDsReqAuthTimestamp: String? = nil) {
            self.threeDsReqAuthData = threeDsReqAuthData
            self.threeDsReqAuthMethod = threeDsReqAuthMethod
            self.threeDsReqAuthTimestamp = threeDsReqAuthTimestamp
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestorAuthenticationInfo.ThreeDSReqAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "06": ._06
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
        case ._05: "05"
        case ._06: "06"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestorAuthenticationInfo {
    public enum ThreeDSReqAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case other(String)
    }
}
