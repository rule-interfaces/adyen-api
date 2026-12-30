import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyShopperTaxIdentificationResponse: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("reasonCode")
        public var reasonCode: String?
        public var result: Adyen.Checkout.VerifyShopperTaxIdentificationResponse.Result?
        @Named("taxVerificationReference")
        public var taxVerificationReference: String?
        @Named("verifiedShopperTaxIdentification")
        public var verifiedShopperTaxIdentification: Adyen.Checkout.VerifiedShopperTaxIdentification?
        @Named("verifiedShopperTaxIdentificationToken")
        public var verifiedShopperTaxIdentificationToken: String?

        public init(
            reason: String? = nil,
            reasonCode: String? = nil,
            result: Adyen.Checkout.VerifyShopperTaxIdentificationResponse.Result? = nil,
            taxVerificationReference: String? = nil,
            verifiedShopperTaxIdentification: Adyen.Checkout.VerifiedShopperTaxIdentification? = nil,
            verifiedShopperTaxIdentificationToken: String? = nil
        ) {
            self.reason = reason
            self.reasonCode = reasonCode
            self.result = result
            self.taxVerificationReference = taxVerificationReference
            self.verifiedShopperTaxIdentification = verifiedShopperTaxIdentification
            self.verifiedShopperTaxIdentificationToken = verifiedShopperTaxIdentificationToken
        }
    }
}

extension Adyen.Checkout.VerifyShopperTaxIdentificationResponse.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.VerifyShopperTaxIdentificationResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case other(String)
    }
}
