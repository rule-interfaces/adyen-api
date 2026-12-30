import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FundsCollection: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentification")
        public var accountIdentification: Adyen.Capital.BankAccountIdentification?
        @Named("fundsCollectionType")
        public var fundsCollectionType: Adyen.Capital.FundsCollection.FundsCollectionType?

        public init(accountIdentification: Adyen.Capital.BankAccountIdentification? = nil, fundsCollectionType: Adyen.Capital.FundsCollection.FundsCollectionType? = nil) {
            self.accountIdentification = accountIdentification
            self.fundsCollectionType = fundsCollectionType
        }
    }
}

extension Adyen.Capital.FundsCollection.FundsCollectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UnscheduledRepayment": .unscheduledRepayment
            case "Revocation": .revocation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unscheduledRepayment: "UnscheduledRepayment"
        case .revocation: "Revocation"
        case .other(let value): value
        }
    }
}

extension Adyen.Capital.FundsCollection {
    public enum FundsCollectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unscheduledRepayment
        case revocation
        case other(String)
    }
}
