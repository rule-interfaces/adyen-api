public import JSON

extension Adyen.Capital {
    public enum BankAccountIdentification: Hashable, Sendable, JSON.Coded {
        indirect case auLocalAccountIdentification(Adyen.Capital.AULocalAccountIdentification)
        indirect case brLocalAccountIdentification(Adyen.Capital.BRLocalAccountIdentification)
        indirect case caLocalAccountIdentification(Adyen.Capital.CALocalAccountIdentification)
        indirect case czLocalAccountIdentification(Adyen.Capital.CZLocalAccountIdentification)
        indirect case dkLocalAccountIdentification(Adyen.Capital.DKLocalAccountIdentification)
        indirect case hkLocalAccountIdentification(Adyen.Capital.HKLocalAccountIdentification)
        indirect case huLocalAccountIdentification(Adyen.Capital.HULocalAccountIdentification)
        indirect case ibanAccountIdentification(Adyen.Capital.IbanAccountIdentification)
        indirect case noLocalAccountIdentification(Adyen.Capital.NOLocalAccountIdentification)
        indirect case numberAndBicAccountIdentification(Adyen.Capital.NumberAndBicAccountIdentification)
        indirect case nzLocalAccountIdentification(Adyen.Capital.NZLocalAccountIdentification)
        indirect case plLocalAccountIdentification(Adyen.Capital.PLLocalAccountIdentification)
        indirect case seLocalAccountIdentification(Adyen.Capital.SELocalAccountIdentification)
        indirect case sgLocalAccountIdentification(Adyen.Capital.SGLocalAccountIdentification)
        indirect case ukLocalAccountIdentification(Adyen.Capital.UKLocalAccountIdentification)
        indirect case usLocalAccountIdentification(Adyen.Capital.USLocalAccountIdentification)
        case other(JSON)
    }
}

extension Adyen.Capital.BankAccountIdentification {
    public static var coder: Adyen.Capital.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("brLocal") { return .brLocalAccountIdentification(try Adyen.Capital.BRLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("caLocal") { return .caLocalAccountIdentification(try Adyen.Capital.CALocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auLocal") { return .auLocalAccountIdentification(try Adyen.Capital.AULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("czLocal") { return .czLocalAccountIdentification(try Adyen.Capital.CZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dkLocal") { return .dkLocalAccountIdentification(try Adyen.Capital.DKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hkLocal") { return .hkLocalAccountIdentification(try Adyen.Capital.HKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("numberAndBic") { return .numberAndBicAccountIdentification(try Adyen.Capital.NumberAndBicAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("seLocal") { return .seLocalAccountIdentification(try Adyen.Capital.SELocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ukLocal") { return .ukLocalAccountIdentification(try Adyen.Capital.UKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("usLocal") { return .usLocalAccountIdentification(try Adyen.Capital.USLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("huLocal") { return .huLocalAccountIdentification(try Adyen.Capital.HULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("iban") { return .ibanAccountIdentification(try Adyen.Capital.IbanAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noLocal") { return .noLocalAccountIdentification(try Adyen.Capital.NOLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nzLocal") { return .nzLocalAccountIdentification(try Adyen.Capital.NZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plLocal") { return .plLocalAccountIdentification(try Adyen.Capital.PLLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sgLocal") { return .sgLocalAccountIdentification(try Adyen.Capital.SGLocalAccountIdentification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auLocalAccountIdentification(let value): try Adyen.Capital.AULocalAccountIdentification.coder.json(value)
                case .brLocalAccountIdentification(let value): try Adyen.Capital.BRLocalAccountIdentification.coder.json(value)
                case .caLocalAccountIdentification(let value): try Adyen.Capital.CALocalAccountIdentification.coder.json(value)
                case .czLocalAccountIdentification(let value): try Adyen.Capital.CZLocalAccountIdentification.coder.json(value)
                case .dkLocalAccountIdentification(let value): try Adyen.Capital.DKLocalAccountIdentification.coder.json(value)
                case .hkLocalAccountIdentification(let value): try Adyen.Capital.HKLocalAccountIdentification.coder.json(value)
                case .huLocalAccountIdentification(let value): try Adyen.Capital.HULocalAccountIdentification.coder.json(value)
                case .ibanAccountIdentification(let value): try Adyen.Capital.IbanAccountIdentification.coder.json(value)
                case .noLocalAccountIdentification(let value): try Adyen.Capital.NOLocalAccountIdentification.coder.json(value)
                case .numberAndBicAccountIdentification(let value): try Adyen.Capital.NumberAndBicAccountIdentification.coder.json(value)
                case .nzLocalAccountIdentification(let value): try Adyen.Capital.NZLocalAccountIdentification.coder.json(value)
                case .plLocalAccountIdentification(let value): try Adyen.Capital.PLLocalAccountIdentification.coder.json(value)
                case .seLocalAccountIdentification(let value): try Adyen.Capital.SELocalAccountIdentification.coder.json(value)
                case .sgLocalAccountIdentification(let value): try Adyen.Capital.SGLocalAccountIdentification.coder.json(value)
                case .ukLocalAccountIdentification(let value): try Adyen.Capital.UKLocalAccountIdentification.coder.json(value)
                case .usLocalAccountIdentification(let value): try Adyen.Capital.USLocalAccountIdentification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
