public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilityProblemEntity: Hashable, Sendable, JSON.Coded {
        public var documents: [String]?
        public var id: String?
        public var owner: Adyen.Webhooks.Configuration.CapabilityProblemEntityRecursive?
        public var type: Adyen.Webhooks.Configuration.CapabilityProblemEntity.TypeValue?

        public init(
            documents: [String]? = nil,
            id: String? = nil,
            owner: Adyen.Webhooks.Configuration.CapabilityProblemEntityRecursive? = nil,
            type: Adyen.Webhooks.Configuration.CapabilityProblemEntity.TypeValue? = nil
        ) {
            self.documents = documents
            self.id = id
            self.owner = owner
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Configuration.CapabilityProblemEntity.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BankAccount": .bankAccount
            case "Document": .document
            case "LegalEntity": .legalEntity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "BankAccount"
        case .document: "Document"
        case .legalEntity: "LegalEntity"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.CapabilityProblemEntity {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case document
        case legalEntity
        case other(String)
    }
}
