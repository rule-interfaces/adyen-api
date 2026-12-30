public import Adyen_Legal_Entity_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenLegalEntityContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferInstruments: TransferInstruments.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AdyenLegalEntityContracts.API.TransferInstruments.Request.CreateHeaders,
                _ request: AdyenLegalEntityContracts.API.TransferInstruments.Request.Create
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.TransferInstrument
            func get(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.TransferInstrument
            func update(
                id: String,
                _ headers: AdyenLegalEntityContracts.API.TransferInstruments.Request.UpdateHeaders,
                _ request: AdyenLegalEntityContracts.API.TransferInstruments.Request.Update
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.TransferInstrument
            func delete(id: String) async throws(Adyen.Legal.Entity.Failure)
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.TransferInstruments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/transferInstruments"
        HTTP.Header.record(AdyenLegalEntityContracts.API.TransferInstruments.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenLegalEntityContracts.API.TransferInstruments.Request.Create.self)
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/transferInstruments"
        \.id
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "lem/v4/transferInstruments"
        \.id
        HTTP.Header.record(AdyenLegalEntityContracts.API.TransferInstruments.Request.UpdateHeaders.self)
        HTTP.Body.json(AdyenLegalEntityContracts.API.TransferInstruments.Request.Update.self)
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "lem/v4/transferInstruments"
        \.id
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments {
    public enum Request {}
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bankAccount")
        public var bankAccount: Adyen.Legal.Entity.BankAccountInfo
        @Named("legalEntityId")
        public var legalEntityId: String
        public var type: AdyenLegalEntityContracts.API.TransferInstruments.Request.Create.TypeValue

        public init(bankAccount: Adyen.Legal.Entity.BankAccountInfo, legalEntityId: String, type: AdyenLegalEntityContracts.API.TransferInstruments.Request.Create.TypeValue) {
            self.bankAccount = bankAccount
            self.legalEntityId = legalEntityId
            self.type = type
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bankAccount")
        public var bankAccount: Adyen.Legal.Entity.BankAccountInfo
        @Named("legalEntityId")
        public var legalEntityId: String
        public var type: AdyenLegalEntityContracts.API.TransferInstruments.Request.Update.TypeValue

        public init(bankAccount: Adyen.Legal.Entity.BankAccountInfo, legalEntityId: String, type: AdyenLegalEntityContracts.API.TransferInstruments.Request.Update.TypeValue) {
            self.bankAccount = bankAccount
            self.legalEntityId = legalEntityId
            self.type = type
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.CreateHeaders {
    public static var names: [String] { ["x-requested-verification-code"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRequestedVerificationCode: values.xRequestedVerificationCode)
    }

    public var values: Values { .init(xRequestedVerificationCode: xRequestedVerificationCode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-requested-verification-code")
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankAccount": .bankAccount
            case "recurringDetail": .recurringDetail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bankAccount"
        case .recurringDetail: "recurringDetail"
        case .other(let value): value
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case recurringDetail
        case other(String)
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.UpdateHeaders {
    public static var names: [String] { ["x-requested-verification-code"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRequestedVerificationCode: values.xRequestedVerificationCode)
    }

    public var values: Values { .init(xRequestedVerificationCode: xRequestedVerificationCode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-requested-verification-code")
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankAccount": .bankAccount
            case "recurringDetail": .recurringDetail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankAccount: "bankAccount"
        case .recurringDetail: "recurringDetail"
        case .other(let value): value
        }
    }
}

extension AdyenLegalEntityContracts.API.TransferInstruments.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankAccount
        case recurringDetail
        case other(String)
    }
}
