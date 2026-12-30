public import Adyen_Legal_Entity_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenLegalEntityContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BusinessLines: BusinessLines.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenLegalEntityContracts.API.BusinessLines.Request.Create) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLine
            func get(id: String) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLine
            func update(id: String, _ request: AdyenLegalEntityContracts.API.BusinessLines.Request.Update) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLine
            func delete(id: String) async throws(Adyen.Legal.Entity.Failure)
        }
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.BusinessLines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/businessLines"
        HTTP.Body.json(AdyenLegalEntityContracts.API.BusinessLines.Request.Create.self)
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/businessLines"
        \.id
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "lem/v4/businessLines"
        \.id
        HTTP.Body.json(AdyenLegalEntityContracts.API.BusinessLines.Request.Update.self)
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "lem/v4/businessLines"
        \.id
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines {
    public enum Request {}
}

extension AdyenLegalEntityContracts.API.BusinessLines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("industryCode")
        public var industryCode: String
        @Named("legalEntityId")
        public var legalEntityId: String
        public var service: AdyenLegalEntityContracts.API.BusinessLines.Request.Create.Service
        @Named("industryCodeDescription")
        public var industryCodeDescription: String?
        @Named("salesChannels")
        public var salesChannels: [String]?
        @Named("sourceOfFunds")
        public var sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds?
        @Named("webData")
        public var webData: [Adyen.Legal.Entity.WebData]?
        @Named("webDataExemption")
        public var webDataExemption: Adyen.Legal.Entity.WebDataExemption?

        public init(
            industryCode: String,
            legalEntityId: String,
            service: AdyenLegalEntityContracts.API.BusinessLines.Request.Create.Service,
            industryCodeDescription: String? = nil,
            salesChannels: [String]? = nil,
            sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds? = nil,
            webData: [Adyen.Legal.Entity.WebData]? = nil,
            webDataExemption: Adyen.Legal.Entity.WebDataExemption? = nil
        ) {
            self.industryCode = industryCode
            self.legalEntityId = legalEntityId
            self.service = service
            self.industryCodeDescription = industryCodeDescription
            self.salesChannels = salesChannels
            self.sourceOfFunds = sourceOfFunds
            self.webData = webData
            self.webDataExemption = webDataExemption
        }
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("industryCode")
        public var industryCode: String?
        @Named("industryCodeDescription")
        public var industryCodeDescription: String?
        @Named("salesChannels")
        public var salesChannels: [String]?
        @Named("sourceOfFunds")
        public var sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds?
        @Named("webData")
        public var webData: [Adyen.Legal.Entity.WebData]?
        @Named("webDataExemption")
        public var webDataExemption: Adyen.Legal.Entity.WebDataExemption?

        public init(
            industryCode: String? = nil,
            industryCodeDescription: String? = nil,
            salesChannels: [String]? = nil,
            sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds? = nil,
            webData: [Adyen.Legal.Entity.WebData]? = nil,
            webDataExemption: Adyen.Legal.Entity.WebDataExemption? = nil
        ) {
            self.industryCode = industryCode
            self.industryCodeDescription = industryCodeDescription
            self.salesChannels = salesChannels
            self.sourceOfFunds = sourceOfFunds
            self.webData = webData
            self.webDataExemption = webDataExemption
        }
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines.Request.Create.Service {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paymentProcessing": .paymentProcessing
            case "issuing": .issuing
            case "banking": .banking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentProcessing: "paymentProcessing"
        case .issuing: "issuing"
        case .banking: "banking"
        case .other(let value): value
        }
    }
}

extension AdyenLegalEntityContracts.API.BusinessLines.Request.Create {
    public enum Service: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentProcessing
        case issuing
        case banking
        case other(String)
    }
}
