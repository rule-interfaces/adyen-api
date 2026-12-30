import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferInstrument: Hashable, Sendable, JSON.Coded {
        @Named("bankAccount")
        public var bankAccount: Adyen.Legal.Entity.BankAccountInfo
        public var id: String
        @Named("legalEntityId")
        public var legalEntityId: String
        public var type: Adyen.Legal.Entity.TransferInstrument.TypeValue
        public var capabilities: [String: Adyen.Legal.Entity.SupportingEntityCapability]?
        @Named("documentDetails")
        public var documentDetails: [Adyen.Legal.Entity.DocumentReference]?
        public var problems: [Adyen.Legal.Entity.CapabilityProblem]?

        public init(
            bankAccount: Adyen.Legal.Entity.BankAccountInfo,
            id: String,
            legalEntityId: String,
            type: Adyen.Legal.Entity.TransferInstrument.TypeValue,
            capabilities: [String: Adyen.Legal.Entity.SupportingEntityCapability]? = nil,
            documentDetails: [Adyen.Legal.Entity.DocumentReference]? = nil,
            problems: [Adyen.Legal.Entity.CapabilityProblem]? = nil
        ) {
            self.bankAccount = bankAccount
            self.id = id
            self.legalEntityId = legalEntityId
            self.type = type
            self.capabilities = capabilities
            self.documentDetails = documentDetails
            self.problems = problems
        }
    }
}

extension Adyen.Legal.Entity.TransferInstrument.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankAccount": .bankAccount
            case "recurringDetail": .recurringDetail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bankAccount"
        case .recurringDetail: "recurringDetail"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.TransferInstrument {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case recurringDetail
        case other(String)
    }
}
