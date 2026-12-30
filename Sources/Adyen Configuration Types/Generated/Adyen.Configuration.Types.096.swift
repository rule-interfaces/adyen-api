public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaEntity: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Adyen.Configuration.ScaEntity.TypeValue

        public init(id: String, type: Adyen.Configuration.ScaEntity.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Adyen.Configuration.ScaEntity.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountHolder": .accountHolder
            case "legalEntity": .legalEntity
            case "paymentInstrument": .paymentInstrument
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountHolder: "accountHolder"
        case .legalEntity: "legalEntity"
        case .paymentInstrument: "paymentInstrument"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.ScaEntity {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountHolder
        case legalEntity
        case paymentInstrument
        case other(String)
    }
}
