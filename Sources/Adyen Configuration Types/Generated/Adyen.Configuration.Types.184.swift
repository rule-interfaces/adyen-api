import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountIdentificationTypeRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.BankAccountIdentificationTypeRequirement.TypeValue
        @Named("bankAccountIdentificationTypes")
        public var bankAccountIdentificationTypes: [Adyen.Configuration.BankAccountIdentificationTypeRequirement.BankAccountIdentificationTypes]?
        public var description: String?

        public init(bankAccountIdentificationTypes: [Adyen.Configuration.BankAccountIdentificationTypeRequirement.BankAccountIdentificationTypes]? = nil, description: String? = nil) {
            self.bankAccountIdentificationTypes = bankAccountIdentificationTypes
            self.description = description
            self.type = .bankAccountIdentificationTypeRequirement
        }

        private init(
            type: Adyen.Configuration.BankAccountIdentificationTypeRequirement.TypeValue,
            bankAccountIdentificationTypes: [Adyen.Configuration.BankAccountIdentificationTypeRequirement.BankAccountIdentificationTypes]?,
            description: String?
        ) {
            self.type = type
            self.bankAccountIdentificationTypes = bankAccountIdentificationTypes
            self.description = description
        }
    }
}

extension Adyen.Configuration.BankAccountIdentificationTypeRequirement.BankAccountIdentificationTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auLocal": .auLocal
            case "brLocal": .brLocal
            case "caLocal": .caLocal
            case "czLocal": .czLocal
            case "dkLocal": .dkLocal
            case "hkLocal": .hkLocal
            case "huLocal": .huLocal
            case "iban": .iban
            case "inLocal": .inLocal
            case "jpLocal": .jpLocal
            case "legacy": .legacy
            case "mxLocal": .mxLocal
            case "myLocal": .myLocal
            case "noLocal": .noLocal
            case "numberAndBic": .numberAndBic
            case "nzLocal": .nzLocal
            case "plLocal": .plLocal
            case "seLocal": .seLocal
            case "sgLocal": .sgLocal
            case "ukLocal": .ukLocal
            case "usLocal": .usLocal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auLocal: "auLocal"
        case .brLocal: "brLocal"
        case .caLocal: "caLocal"
        case .czLocal: "czLocal"
        case .dkLocal: "dkLocal"
        case .hkLocal: "hkLocal"
        case .huLocal: "huLocal"
        case .iban: "iban"
        case .inLocal: "inLocal"
        case .jpLocal: "jpLocal"
        case .legacy: "legacy"
        case .mxLocal: "mxLocal"
        case .myLocal: "myLocal"
        case .noLocal: "noLocal"
        case .numberAndBic: "numberAndBic"
        case .nzLocal: "nzLocal"
        case .plLocal: "plLocal"
        case .seLocal: "seLocal"
        case .sgLocal: "sgLocal"
        case .ukLocal: "ukLocal"
        case .usLocal: "usLocal"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.BankAccountIdentificationTypeRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.BankAccountIdentificationTypeRequirement {
    public enum BankAccountIdentificationTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auLocal
        case brLocal
        case caLocal
        case czLocal
        case dkLocal
        case hkLocal
        case huLocal
        case iban
        case inLocal
        case jpLocal
        case legacy
        case mxLocal
        case myLocal
        case noLocal
        case numberAndBic
        case nzLocal
        case plLocal
        case seLocal
        case sgLocal
        case ukLocal
        case usLocal
        case other(String)
    }
}

extension Adyen.Configuration.BankAccountIdentificationTypeRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bankAccountIdentificationTypeRequirement
    }
}
