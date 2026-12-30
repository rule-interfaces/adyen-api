import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSessionThreeDS2RequestData: Hashable, Sendable, JSON.Coded {
        @Named("homePhone")
        public var homePhone: Adyen.Checkout.Phone?
        @Named("mobilePhone")
        public var mobilePhone: Adyen.Checkout.Phone?
        @Named("threeDSRequestorChallengeInd")
        public var threeDsRequestorChallengeInd: Adyen.Checkout.CheckoutSessionThreeDS2RequestData.ThreeDSRequestorChallengeInd?
        @Named("workPhone")
        public var workPhone: Adyen.Checkout.Phone?

        public init(
            homePhone: Adyen.Checkout.Phone? = nil,
            mobilePhone: Adyen.Checkout.Phone? = nil,
            threeDsRequestorChallengeInd: Adyen.Checkout.CheckoutSessionThreeDS2RequestData.ThreeDSRequestorChallengeInd? = nil,
            workPhone: Adyen.Checkout.Phone? = nil
        ) {
            self.homePhone = homePhone
            self.mobilePhone = mobilePhone
            self.threeDsRequestorChallengeInd = threeDsRequestorChallengeInd
            self.workPhone = workPhone
        }
    }
}

extension Adyen.Checkout.CheckoutSessionThreeDS2RequestData.ThreeDSRequestorChallengeInd {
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

extension Adyen.Checkout.CheckoutSessionThreeDS2RequestData {
    public enum ThreeDSRequestorChallengeInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case other(String)
    }
}
