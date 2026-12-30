import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountInfo: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentification")
        public var accountIdentification: Adyen.Legal.Entity.BankAccountInfo.AccountIdentification?
        @Named("accountType")
        public var accountType: String?
        @Named("bankName")
        public var bankName: String?
        @Named("countryCode")
        public var countryCode: String?
        @Named("trustedSource")
        public var trustedSource: Bool?

        public init(
            accountIdentification: Adyen.Legal.Entity.BankAccountInfo.AccountIdentification? = nil,
            accountType: String? = nil,
            bankName: String? = nil,
            countryCode: String? = nil,
            trustedSource: Bool? = nil
        ) {
            self.accountIdentification = accountIdentification
            self.accountType = accountType
            self.bankName = bankName
            self.countryCode = countryCode
            self.trustedSource = trustedSource
        }
    }
}

extension Adyen.Legal.Entity.BankAccountInfo.AccountIdentification {
    public static var coder: Adyen.Legal.Entity.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("caLocal") { return .caLocalAccountIdentification(try Adyen.Legal.Entity.CALocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auLocal") { return .auLocalAccountIdentification(try Adyen.Legal.Entity.AULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("czLocal") { return .czLocalAccountIdentification(try Adyen.Legal.Entity.CZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dkLocal") { return .dkLocalAccountIdentification(try Adyen.Legal.Entity.DKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hkLocal") { return .hkLocalAccountIdentification(try Adyen.Legal.Entity.HKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("numberAndBic") {
                    return .numberAndBicAccountIdentification(try Adyen.Legal.Entity.NumberAndBicAccountIdentification.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("seLocal") { return .seLocalAccountIdentification(try Adyen.Legal.Entity.SELocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ukLocal") { return .ukLocalAccountIdentification(try Adyen.Legal.Entity.UKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("usLocal") { return .usLocalAccountIdentification(try Adyen.Legal.Entity.USLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("huLocal") { return .huLocalAccountIdentification(try Adyen.Legal.Entity.HULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("iban") { return .ibanAccountIdentification(try Adyen.Legal.Entity.IbanAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noLocal") { return .noLocalAccountIdentification(try Adyen.Legal.Entity.NOLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nzLocal") { return .nzLocalAccountIdentification(try Adyen.Legal.Entity.NZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plLocal") { return .plLocalAccountIdentification(try Adyen.Legal.Entity.PLLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sgLocal") { return .sgLocalAccountIdentification(try Adyen.Legal.Entity.SGLocalAccountIdentification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auLocalAccountIdentification(let value): try Adyen.Legal.Entity.AULocalAccountIdentification.coder.json(value)
                case .caLocalAccountIdentification(let value): try Adyen.Legal.Entity.CALocalAccountIdentification.coder.json(value)
                case .czLocalAccountIdentification(let value): try Adyen.Legal.Entity.CZLocalAccountIdentification.coder.json(value)
                case .dkLocalAccountIdentification(let value): try Adyen.Legal.Entity.DKLocalAccountIdentification.coder.json(value)
                case .hkLocalAccountIdentification(let value): try Adyen.Legal.Entity.HKLocalAccountIdentification.coder.json(value)
                case .huLocalAccountIdentification(let value): try Adyen.Legal.Entity.HULocalAccountIdentification.coder.json(value)
                case .ibanAccountIdentification(let value): try Adyen.Legal.Entity.IbanAccountIdentification.coder.json(value)
                case .noLocalAccountIdentification(let value): try Adyen.Legal.Entity.NOLocalAccountIdentification.coder.json(value)
                case .nzLocalAccountIdentification(let value): try Adyen.Legal.Entity.NZLocalAccountIdentification.coder.json(value)
                case .numberAndBicAccountIdentification(let value): try Adyen.Legal.Entity.NumberAndBicAccountIdentification.coder.json(value)
                case .plLocalAccountIdentification(let value): try Adyen.Legal.Entity.PLLocalAccountIdentification.coder.json(value)
                case .seLocalAccountIdentification(let value): try Adyen.Legal.Entity.SELocalAccountIdentification.coder.json(value)
                case .sgLocalAccountIdentification(let value): try Adyen.Legal.Entity.SGLocalAccountIdentification.coder.json(value)
                case .ukLocalAccountIdentification(let value): try Adyen.Legal.Entity.UKLocalAccountIdentification.coder.json(value)
                case .usLocalAccountIdentification(let value): try Adyen.Legal.Entity.USLocalAccountIdentification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Adyen.Legal.Entity.BankAccountInfo {
    public enum AccountIdentification: Hashable, Sendable, JSON.Coded {
        indirect case auLocalAccountIdentification(Adyen.Legal.Entity.AULocalAccountIdentification)
        indirect case caLocalAccountIdentification(Adyen.Legal.Entity.CALocalAccountIdentification)
        indirect case czLocalAccountIdentification(Adyen.Legal.Entity.CZLocalAccountIdentification)
        indirect case dkLocalAccountIdentification(Adyen.Legal.Entity.DKLocalAccountIdentification)
        indirect case hkLocalAccountIdentification(Adyen.Legal.Entity.HKLocalAccountIdentification)
        indirect case huLocalAccountIdentification(Adyen.Legal.Entity.HULocalAccountIdentification)
        indirect case ibanAccountIdentification(Adyen.Legal.Entity.IbanAccountIdentification)
        indirect case noLocalAccountIdentification(Adyen.Legal.Entity.NOLocalAccountIdentification)
        indirect case nzLocalAccountIdentification(Adyen.Legal.Entity.NZLocalAccountIdentification)
        indirect case numberAndBicAccountIdentification(Adyen.Legal.Entity.NumberAndBicAccountIdentification)
        indirect case plLocalAccountIdentification(Adyen.Legal.Entity.PLLocalAccountIdentification)
        indirect case seLocalAccountIdentification(Adyen.Legal.Entity.SELocalAccountIdentification)
        indirect case sgLocalAccountIdentification(Adyen.Legal.Entity.SGLocalAccountIdentification)
        indirect case ukLocalAccountIdentification(Adyen.Legal.Entity.UKLocalAccountIdentification)
        indirect case usLocalAccountIdentification(Adyen.Legal.Entity.USLocalAccountIdentification)
        case other(JSON)
    }
}
