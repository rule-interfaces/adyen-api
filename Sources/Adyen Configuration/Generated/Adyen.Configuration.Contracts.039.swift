public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidateBankAccountIdentification: ValidateBankAccountIdentification.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.ValidateBankAccountIdentification: HTTP.Interface {}

extension AdyenConfigurationContracts.API.ValidateBankAccountIdentification.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/validateBankAccountIdentification"
        HTTP.Body.json(AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction.self)
    }
}

extension AdyenConfigurationContracts.API.ValidateBankAccountIdentification {
    public enum RequestValues {}
}

extension AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentification")
        public var accountIdentification: AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction.AccountIdentification

        public init(accountIdentification: AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction.AccountIdentification) {
            self.accountIdentification = accountIdentification
        }
    }
}

extension AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction.AccountIdentification {
    public static var coder: Adyen.Configuration.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("brLocal") { return .brLocalAccountIdentification(try Adyen.Configuration.BRLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("caLocal") { return .caLocalAccountIdentification(try Adyen.Configuration.CALocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auLocal") { return .auLocalAccountIdentification(try Adyen.Configuration.AULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("czLocal") { return .czLocalAccountIdentification(try Adyen.Configuration.CZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dkLocal") { return .dkLocalAccountIdentification(try Adyen.Configuration.DKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hkLocal") { return .hkLocalAccountIdentification(try Adyen.Configuration.HKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("numberAndBic") {
                    return .numberAndBicAccountIdentification(try Adyen.Configuration.NumberAndBicAccountIdentification.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("seLocal") { return .seLocalAccountIdentification(try Adyen.Configuration.SELocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ukLocal") { return .ukLocalAccountIdentification(try Adyen.Configuration.UKLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("usLocal") { return .usLocalAccountIdentification(try Adyen.Configuration.USLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("huLocal") { return .huLocalAccountIdentification(try Adyen.Configuration.HULocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("iban") { return .ibanAccountIdentification(try Adyen.Configuration.IbanAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noLocal") { return .noLocalAccountIdentification(try Adyen.Configuration.NOLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("nzLocal") { return .nzLocalAccountIdentification(try Adyen.Configuration.NZLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("plLocal") { return .plLocalAccountIdentification(try Adyen.Configuration.PLLocalAccountIdentification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sgLocal") { return .sgLocalAccountIdentification(try Adyen.Configuration.SGLocalAccountIdentification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auLocalAccountIdentification(let value): try Adyen.Configuration.AULocalAccountIdentification.coder.json(value)
                case .brLocalAccountIdentification(let value): try Adyen.Configuration.BRLocalAccountIdentification.coder.json(value)
                case .caLocalAccountIdentification(let value): try Adyen.Configuration.CALocalAccountIdentification.coder.json(value)
                case .czLocalAccountIdentification(let value): try Adyen.Configuration.CZLocalAccountIdentification.coder.json(value)
                case .dkLocalAccountIdentification(let value): try Adyen.Configuration.DKLocalAccountIdentification.coder.json(value)
                case .hkLocalAccountIdentification(let value): try Adyen.Configuration.HKLocalAccountIdentification.coder.json(value)
                case .huLocalAccountIdentification(let value): try Adyen.Configuration.HULocalAccountIdentification.coder.json(value)
                case .ibanAccountIdentification(let value): try Adyen.Configuration.IbanAccountIdentification.coder.json(value)
                case .noLocalAccountIdentification(let value): try Adyen.Configuration.NOLocalAccountIdentification.coder.json(value)
                case .nzLocalAccountIdentification(let value): try Adyen.Configuration.NZLocalAccountIdentification.coder.json(value)
                case .numberAndBicAccountIdentification(let value): try Adyen.Configuration.NumberAndBicAccountIdentification.coder.json(value)
                case .plLocalAccountIdentification(let value): try Adyen.Configuration.PLLocalAccountIdentification.coder.json(value)
                case .seLocalAccountIdentification(let value): try Adyen.Configuration.SELocalAccountIdentification.coder.json(value)
                case .sgLocalAccountIdentification(let value): try Adyen.Configuration.SGLocalAccountIdentification.coder.json(value)
                case .ukLocalAccountIdentification(let value): try Adyen.Configuration.UKLocalAccountIdentification.coder.json(value)
                case .usLocalAccountIdentification(let value): try Adyen.Configuration.USLocalAccountIdentification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension AdyenConfigurationContracts.API.ValidateBankAccountIdentification.RequestValues.CallAsFunction {
    public enum AccountIdentification: Hashable, Sendable, JSON.Coded {
        indirect case auLocalAccountIdentification(Adyen.Configuration.AULocalAccountIdentification)
        indirect case brLocalAccountIdentification(Adyen.Configuration.BRLocalAccountIdentification)
        indirect case caLocalAccountIdentification(Adyen.Configuration.CALocalAccountIdentification)
        indirect case czLocalAccountIdentification(Adyen.Configuration.CZLocalAccountIdentification)
        indirect case dkLocalAccountIdentification(Adyen.Configuration.DKLocalAccountIdentification)
        indirect case hkLocalAccountIdentification(Adyen.Configuration.HKLocalAccountIdentification)
        indirect case huLocalAccountIdentification(Adyen.Configuration.HULocalAccountIdentification)
        indirect case ibanAccountIdentification(Adyen.Configuration.IbanAccountIdentification)
        indirect case noLocalAccountIdentification(Adyen.Configuration.NOLocalAccountIdentification)
        indirect case nzLocalAccountIdentification(Adyen.Configuration.NZLocalAccountIdentification)
        indirect case numberAndBicAccountIdentification(Adyen.Configuration.NumberAndBicAccountIdentification)
        indirect case plLocalAccountIdentification(Adyen.Configuration.PLLocalAccountIdentification)
        indirect case seLocalAccountIdentification(Adyen.Configuration.SELocalAccountIdentification)
        indirect case sgLocalAccountIdentification(Adyen.Configuration.SGLocalAccountIdentification)
        indirect case ukLocalAccountIdentification(Adyen.Configuration.UKLocalAccountIdentification)
        indirect case usLocalAccountIdentification(Adyen.Configuration.USLocalAccountIdentification)
        case other(JSON)
    }
}
