import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountModel: Hashable, Sendable, JSON.Coded {
        @Named("formFactor")
        public var formFactor: Adyen.Configuration.BankAccountModel.FormFactor?

        public init(formFactor: Adyen.Configuration.BankAccountModel.FormFactor? = nil) {
            self.formFactor = formFactor
        }
    }
}

extension Adyen.Configuration.BankAccountModel.FormFactor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "physical": .physical
            case "unknown": .unknown
            case "virtual": .virtual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .physical: "physical"
        case .unknown: "unknown"
        case .virtual: "virtual"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.BankAccountModel {
    public enum FormFactor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physical
        case unknown
        case virtual
        case other(String)
    }
}
