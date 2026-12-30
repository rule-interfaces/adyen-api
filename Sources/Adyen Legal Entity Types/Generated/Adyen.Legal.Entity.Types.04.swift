import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessLine: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("industryCode")
        public var industryCode: String
        @Named("legalEntityId")
        public var legalEntityId: String
        public var service: Adyen.Legal.Entity.BusinessLine.Service
        @Named("industryCodeDescription")
        public var industryCodeDescription: String?
        public var problems: [Adyen.Legal.Entity.CapabilityProblem]?
        @Named("salesChannels")
        public var salesChannels: [String]?
        @Named("sourceOfFunds")
        public var sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds?
        @Named("webData")
        public var webData: [Adyen.Legal.Entity.WebData]?
        @Named("webDataExemption")
        public var webDataExemption: Adyen.Legal.Entity.WebDataExemption?

        public init(
            id: String,
            industryCode: String,
            legalEntityId: String,
            service: Adyen.Legal.Entity.BusinessLine.Service,
            industryCodeDescription: String? = nil,
            problems: [Adyen.Legal.Entity.CapabilityProblem]? = nil,
            salesChannels: [String]? = nil,
            sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds? = nil,
            webData: [Adyen.Legal.Entity.WebData]? = nil,
            webDataExemption: Adyen.Legal.Entity.WebDataExemption? = nil
        ) {
            self.id = id
            self.industryCode = industryCode
            self.legalEntityId = legalEntityId
            self.service = service
            self.industryCodeDescription = industryCodeDescription
            self.problems = problems
            self.salesChannels = salesChannels
            self.sourceOfFunds = sourceOfFunds
            self.webData = webData
            self.webDataExemption = webDataExemption
        }
    }
}

extension Adyen.Legal.Entity.BusinessLine.Service {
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

extension Adyen.Legal.Entity.BusinessLine {
    public enum Service: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentProcessing
        case issuing
        case banking
        case other(String)
    }
}
