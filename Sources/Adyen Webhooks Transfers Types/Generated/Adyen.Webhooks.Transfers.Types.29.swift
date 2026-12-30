import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountV3: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Transfers.PartyIdentification
        @Named("accountIdentification")
        public var accountIdentification: Adyen.Webhooks.Transfers.BankAccountV3.AccountIdentification
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            accountHolder: Adyen.Webhooks.Transfers.PartyIdentification,
            accountIdentification: Adyen.Webhooks.Transfers.BankAccountV3.AccountIdentification,
            storedPaymentMethodId: String? = nil
        ) {
            self.accountHolder = accountHolder
            self.accountIdentification = accountIdentification
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Webhooks.Transfers.BankAccountV3.AccountIdentification {
    public static var coder: Adyen.Webhooks.Transfers.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("brLocal") { return .brLocalAccountIdentification(try Adyen.Webhooks.Transfers.BRLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("caLocal") { return .caLocalAccountIdentification(try Adyen.Webhooks.Transfers.CALocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auLocal") { return .auLocalAccountIdentification(try Adyen.Webhooks.Transfers.AULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("czLocal") { return .czLocalAccountIdentification(try Adyen.Webhooks.Transfers.CZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dkLocal") { return .dkLocalAccountIdentification(try Adyen.Webhooks.Transfers.DKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hkLocal") { return .hkLocalAccountIdentification(try Adyen.Webhooks.Transfers.HKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("numberAndBic") {
                    return .numberAndBicAccountIdentification(try Adyen.Webhooks.Transfers.NumberAndBicAccountIdentification.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("seLocal") { return .seLocalAccountIdentification(try Adyen.Webhooks.Transfers.SELocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ukLocal") { return .ukLocalAccountIdentification(try Adyen.Webhooks.Transfers.UKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("usLocal") { return .usLocalAccountIdentification(try Adyen.Webhooks.Transfers.USLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("huLocal") { return .huLocalAccountIdentification(try Adyen.Webhooks.Transfers.HULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("iban") { return .ibanAccountIdentification(try Adyen.Webhooks.Transfers.IbanAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noLocal") { return .noLocalAccountIdentification(try Adyen.Webhooks.Transfers.NOLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nzLocal") { return .nzLocalAccountIdentification(try Adyen.Webhooks.Transfers.NZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plLocal") { return .plLocalAccountIdentification(try Adyen.Webhooks.Transfers.PLLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sgLocal") { return .sgLocalAccountIdentification(try Adyen.Webhooks.Transfers.SGLocalAccountIdentification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.AULocalAccountIdentification.coder.json(value)
                case .brLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.BRLocalAccountIdentification.coder.json(value)
                case .caLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.CALocalAccountIdentification.coder.json(value)
                case .czLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.CZLocalAccountIdentification.coder.json(value)
                case .dkLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.DKLocalAccountIdentification.coder.json(value)
                case .hkLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.HKLocalAccountIdentification.coder.json(value)
                case .huLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.HULocalAccountIdentification.coder.json(value)
                case .ibanAccountIdentification(let value): try Adyen.Webhooks.Transfers.IbanAccountIdentification.coder.json(value)
                case .noLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.NOLocalAccountIdentification.coder.json(value)
                case .nzLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.NZLocalAccountIdentification.coder.json(value)
                case .numberAndBicAccountIdentification(let value): try Adyen.Webhooks.Transfers.NumberAndBicAccountIdentification.coder.json(value)
                case .plLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.PLLocalAccountIdentification.coder.json(value)
                case .seLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.SELocalAccountIdentification.coder.json(value)
                case .sgLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.SGLocalAccountIdentification.coder.json(value)
                case .ukLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.UKLocalAccountIdentification.coder.json(value)
                case .usLocalAccountIdentification(let value): try Adyen.Webhooks.Transfers.USLocalAccountIdentification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Webhooks.Transfers.BankAccountV3 {
    public enum AccountIdentification: Hashable, Sendable, JSON.Coded {
        indirect case auLocalAccountIdentification(Adyen.Webhooks.Transfers.AULocalAccountIdentification)
        indirect case brLocalAccountIdentification(Adyen.Webhooks.Transfers.BRLocalAccountIdentification)
        indirect case caLocalAccountIdentification(Adyen.Webhooks.Transfers.CALocalAccountIdentification)
        indirect case czLocalAccountIdentification(Adyen.Webhooks.Transfers.CZLocalAccountIdentification)
        indirect case dkLocalAccountIdentification(Adyen.Webhooks.Transfers.DKLocalAccountIdentification)
        indirect case hkLocalAccountIdentification(Adyen.Webhooks.Transfers.HKLocalAccountIdentification)
        indirect case huLocalAccountIdentification(Adyen.Webhooks.Transfers.HULocalAccountIdentification)
        indirect case ibanAccountIdentification(Adyen.Webhooks.Transfers.IbanAccountIdentification)
        indirect case noLocalAccountIdentification(Adyen.Webhooks.Transfers.NOLocalAccountIdentification)
        indirect case nzLocalAccountIdentification(Adyen.Webhooks.Transfers.NZLocalAccountIdentification)
        indirect case numberAndBicAccountIdentification(Adyen.Webhooks.Transfers.NumberAndBicAccountIdentification)
        indirect case plLocalAccountIdentification(Adyen.Webhooks.Transfers.PLLocalAccountIdentification)
        indirect case seLocalAccountIdentification(Adyen.Webhooks.Transfers.SELocalAccountIdentification)
        indirect case sgLocalAccountIdentification(Adyen.Webhooks.Transfers.SGLocalAccountIdentification)
        indirect case ukLocalAccountIdentification(Adyen.Webhooks.Transfers.UKLocalAccountIdentification)
        indirect case usLocalAccountIdentification(Adyen.Webhooks.Transfers.USLocalAccountIdentification)
        case other(JSON)
    }
}
