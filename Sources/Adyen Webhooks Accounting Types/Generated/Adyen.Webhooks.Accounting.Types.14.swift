import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountV3: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Accounting.PartyIdentification2
        @Named("accountIdentification")
        public var accountIdentification: Adyen.Webhooks.Accounting.BankAccountV3.AccountIdentification

        public init(accountHolder: Adyen.Webhooks.Accounting.PartyIdentification2, accountIdentification: Adyen.Webhooks.Accounting.BankAccountV3.AccountIdentification) {
            self.accountHolder = accountHolder
            self.accountIdentification = accountIdentification
        }
    }
}

extension Adyen.Webhooks.Accounting.BankAccountV3.AccountIdentification {
    public static var coder: Adyen.Webhooks.Accounting.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("brLocal") { return .brLocalAccountIdentification(try Adyen.Webhooks.Accounting.BRLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("caLocal") { return .caLocalAccountIdentification(try Adyen.Webhooks.Accounting.CALocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auLocal") { return .auLocalAccountIdentification(try Adyen.Webhooks.Accounting.AULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("czLocal") { return .czLocalAccountIdentification(try Adyen.Webhooks.Accounting.CZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dkLocal") { return .dkLocalAccountIdentification(try Adyen.Webhooks.Accounting.DKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("numberAndBic") {
                    return .numberAndBicAccountIdentification(try Adyen.Webhooks.Accounting.NumberAndBicAccountIdentification.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("seLocal") { return .seLocalAccountIdentification(try Adyen.Webhooks.Accounting.SELocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ukLocal") { return .ukLocalAccountIdentification(try Adyen.Webhooks.Accounting.UKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("usLocal") { return .usLocalAccountIdentification(try Adyen.Webhooks.Accounting.USLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("huLocal") { return .huLocalAccountIdentification(try Adyen.Webhooks.Accounting.HULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("iban") { return .ibanAccountIdentification(try Adyen.Webhooks.Accounting.IbanAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noLocal") { return .noLocalAccountIdentification(try Adyen.Webhooks.Accounting.NOLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plLocal") { return .plLocalAccountIdentification(try Adyen.Webhooks.Accounting.PLLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sgLocal") { return .sgLocalAccountIdentification(try Adyen.Webhooks.Accounting.SGLocalAccountIdentification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.AULocalAccountIdentification.coder.json(value)
                case .brLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.BRLocalAccountIdentification.coder.json(value)
                case .caLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.CALocalAccountIdentification.coder.json(value)
                case .czLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.CZLocalAccountIdentification.coder.json(value)
                case .dkLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.DKLocalAccountIdentification.coder.json(value)
                case .huLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.HULocalAccountIdentification.coder.json(value)
                case .ibanAccountIdentification(let value): try Adyen.Webhooks.Accounting.IbanAccountIdentification.coder.json(value)
                case .noLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.NOLocalAccountIdentification.coder.json(value)
                case .numberAndBicAccountIdentification(let value): try Adyen.Webhooks.Accounting.NumberAndBicAccountIdentification.coder.json(value)
                case .plLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.PLLocalAccountIdentification.coder.json(value)
                case .seLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.SELocalAccountIdentification.coder.json(value)
                case .sgLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.SGLocalAccountIdentification.coder.json(value)
                case .ukLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.UKLocalAccountIdentification.coder.json(value)
                case .usLocalAccountIdentification(let value): try Adyen.Webhooks.Accounting.USLocalAccountIdentification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Webhooks.Accounting.BankAccountV3 {
    public enum AccountIdentification: Hashable, Sendable, JSON.Coded {
        indirect case auLocalAccountIdentification(Adyen.Webhooks.Accounting.AULocalAccountIdentification)
        indirect case brLocalAccountIdentification(Adyen.Webhooks.Accounting.BRLocalAccountIdentification)
        indirect case caLocalAccountIdentification(Adyen.Webhooks.Accounting.CALocalAccountIdentification)
        indirect case czLocalAccountIdentification(Adyen.Webhooks.Accounting.CZLocalAccountIdentification)
        indirect case dkLocalAccountIdentification(Adyen.Webhooks.Accounting.DKLocalAccountIdentification)
        indirect case huLocalAccountIdentification(Adyen.Webhooks.Accounting.HULocalAccountIdentification)
        indirect case ibanAccountIdentification(Adyen.Webhooks.Accounting.IbanAccountIdentification)
        indirect case noLocalAccountIdentification(Adyen.Webhooks.Accounting.NOLocalAccountIdentification)
        indirect case numberAndBicAccountIdentification(Adyen.Webhooks.Accounting.NumberAndBicAccountIdentification)
        indirect case plLocalAccountIdentification(Adyen.Webhooks.Accounting.PLLocalAccountIdentification)
        indirect case seLocalAccountIdentification(Adyen.Webhooks.Accounting.SELocalAccountIdentification)
        indirect case sgLocalAccountIdentification(Adyen.Webhooks.Accounting.SGLocalAccountIdentification)
        indirect case ukLocalAccountIdentification(Adyen.Webhooks.Accounting.UKLocalAccountIdentification)
        indirect case usLocalAccountIdentification(Adyen.Webhooks.Accounting.USLocalAccountIdentification)
        case other(JSON)
    }
}
