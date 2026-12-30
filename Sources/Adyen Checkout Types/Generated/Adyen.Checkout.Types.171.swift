import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var apps: [Adyen.Checkout.PaymentMethodUPIApps]?
        public var brand: String?
        public var brands: [String]?
        public var configuration: [String: String]?
        @Named("fundingSource")
        public var fundingSource: Adyen.Checkout.PaymentMethod.FundingSource?
        public var group: Adyen.Checkout.PaymentMethodGroup?
        @Named("inputDetails")
        public var inputDetails: [Adyen.Checkout.InputDetail]?
        public var issuers: [Adyen.Checkout.PaymentMethodIssuer]?
        public var name: String?
        public var promoted: Bool?
        public var type: String?

        public init(
            apps: [Adyen.Checkout.PaymentMethodUPIApps]? = nil,
            brand: String? = nil,
            brands: [String]? = nil,
            configuration: [String: String]? = nil,
            fundingSource: Adyen.Checkout.PaymentMethod.FundingSource? = nil,
            group: Adyen.Checkout.PaymentMethodGroup? = nil,
            inputDetails: [Adyen.Checkout.InputDetail]? = nil,
            issuers: [Adyen.Checkout.PaymentMethodIssuer]? = nil,
            name: String? = nil,
            promoted: Bool? = nil,
            type: String? = nil
        ) {
            self.apps = apps
            self.brand = brand
            self.brands = brands
            self.configuration = configuration
            self.fundingSource = fundingSource
            self.group = group
            self.inputDetails = inputDetails
            self.issuers = issuers
            self.name = name
            self.promoted = promoted
            self.type = type
        }
    }
}

extension Adyen.Checkout.PaymentMethod.FundingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentMethod {
    public enum FundingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}
