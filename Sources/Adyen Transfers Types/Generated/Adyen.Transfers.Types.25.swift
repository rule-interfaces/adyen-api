import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountV3: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Transfers.PartyIdentification
        @Named("accountIdentification")
        public var accountIdentification: Adyen.Transfers.BankAccountV3.AccountIdentification
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(accountHolder: Adyen.Transfers.PartyIdentification, accountIdentification: Adyen.Transfers.BankAccountV3.AccountIdentification, storedPaymentMethodId: String? = nil) {
            self.accountHolder = accountHolder
            self.accountIdentification = accountIdentification
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Transfers.BankAccountV3.AccountIdentification {
    public static var coder: Adyen.Transfers.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("brLocal") { return .brLocalAccountIdentification(try Adyen.Transfers.BRLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("caLocal") { return .caLocalAccountIdentification(try Adyen.Transfers.CALocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auLocal") { return .auLocalAccountIdentification(try Adyen.Transfers.AULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("czLocal") { return .czLocalAccountIdentification(try Adyen.Transfers.CZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dkLocal") { return .dkLocalAccountIdentification(try Adyen.Transfers.DKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hkLocal") { return .hkLocalAccountIdentification(try Adyen.Transfers.HKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("numberAndBic") {
                    return .numberAndBicAccountIdentification(try Adyen.Transfers.NumberAndBicAccountIdentification.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("seLocal") { return .seLocalAccountIdentification(try Adyen.Transfers.SELocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ukLocal") { return .ukLocalAccountIdentification(try Adyen.Transfers.UKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("usLocal") { return .usLocalAccountIdentification(try Adyen.Transfers.USLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("huLocal") { return .huLocalAccountIdentification(try Adyen.Transfers.HULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("iban") { return .ibanAccountIdentification(try Adyen.Transfers.IbanAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noLocal") { return .noLocalAccountIdentification(try Adyen.Transfers.NOLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nzLocal") { return .nzLocalAccountIdentification(try Adyen.Transfers.NZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plLocal") { return .plLocalAccountIdentification(try Adyen.Transfers.PLLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sgLocal") { return .sgLocalAccountIdentification(try Adyen.Transfers.SGLocalAccountIdentification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auLocalAccountIdentification(let value): try Adyen.Transfers.AULocalAccountIdentification.coder.json(value)
                case .brLocalAccountIdentification(let value): try Adyen.Transfers.BRLocalAccountIdentification.coder.json(value)
                case .caLocalAccountIdentification(let value): try Adyen.Transfers.CALocalAccountIdentification.coder.json(value)
                case .czLocalAccountIdentification(let value): try Adyen.Transfers.CZLocalAccountIdentification.coder.json(value)
                case .dkLocalAccountIdentification(let value): try Adyen.Transfers.DKLocalAccountIdentification.coder.json(value)
                case .hkLocalAccountIdentification(let value): try Adyen.Transfers.HKLocalAccountIdentification.coder.json(value)
                case .huLocalAccountIdentification(let value): try Adyen.Transfers.HULocalAccountIdentification.coder.json(value)
                case .ibanAccountIdentification(let value): try Adyen.Transfers.IbanAccountIdentification.coder.json(value)
                case .noLocalAccountIdentification(let value): try Adyen.Transfers.NOLocalAccountIdentification.coder.json(value)
                case .nzLocalAccountIdentification(let value): try Adyen.Transfers.NZLocalAccountIdentification.coder.json(value)
                case .numberAndBicAccountIdentification(let value): try Adyen.Transfers.NumberAndBicAccountIdentification.coder.json(value)
                case .plLocalAccountIdentification(let value): try Adyen.Transfers.PLLocalAccountIdentification.coder.json(value)
                case .seLocalAccountIdentification(let value): try Adyen.Transfers.SELocalAccountIdentification.coder.json(value)
                case .sgLocalAccountIdentification(let value): try Adyen.Transfers.SGLocalAccountIdentification.coder.json(value)
                case .ukLocalAccountIdentification(let value): try Adyen.Transfers.UKLocalAccountIdentification.coder.json(value)
                case .usLocalAccountIdentification(let value): try Adyen.Transfers.USLocalAccountIdentification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Transfers.BankAccountV3 {
    public enum AccountIdentification: Hashable, Sendable, JSON.Coded {
        indirect case auLocalAccountIdentification(Adyen.Transfers.AULocalAccountIdentification)
        indirect case brLocalAccountIdentification(Adyen.Transfers.BRLocalAccountIdentification)
        indirect case caLocalAccountIdentification(Adyen.Transfers.CALocalAccountIdentification)
        indirect case czLocalAccountIdentification(Adyen.Transfers.CZLocalAccountIdentification)
        indirect case dkLocalAccountIdentification(Adyen.Transfers.DKLocalAccountIdentification)
        indirect case hkLocalAccountIdentification(Adyen.Transfers.HKLocalAccountIdentification)
        indirect case huLocalAccountIdentification(Adyen.Transfers.HULocalAccountIdentification)
        indirect case ibanAccountIdentification(Adyen.Transfers.IbanAccountIdentification)
        indirect case noLocalAccountIdentification(Adyen.Transfers.NOLocalAccountIdentification)
        indirect case nzLocalAccountIdentification(Adyen.Transfers.NZLocalAccountIdentification)
        indirect case numberAndBicAccountIdentification(Adyen.Transfers.NumberAndBicAccountIdentification)
        indirect case plLocalAccountIdentification(Adyen.Transfers.PLLocalAccountIdentification)
        indirect case seLocalAccountIdentification(Adyen.Transfers.SELocalAccountIdentification)
        indirect case sgLocalAccountIdentification(Adyen.Transfers.SGLocalAccountIdentification)
        indirect case ukLocalAccountIdentification(Adyen.Transfers.UKLocalAccountIdentification)
        indirect case usLocalAccountIdentification(Adyen.Transfers.USLocalAccountIdentification)
        case other(JSON)
    }
}
