public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.TransferRoutes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calculate: Calculate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferRouteResponse
        }
    }
}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate: HTTP.Interface {}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/transferRoutes/calculate"
        HTTP.Body.json(AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.self)
    }
}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate {
    public enum RequestValues {}
}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String
        public let category: AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Category
        public var currency: String
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        public var counterparty: Adyen.Configuration.Counterparty?
        public var country: String?
        public var priorities: [AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Priorities]?

        public init(
            balancePlatform: String,
            currency: String,
            balanceAccountId: String? = nil,
            counterparty: Adyen.Configuration.Counterparty? = nil,
            country: String? = nil,
            priorities: [AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Priorities]? = nil
        ) {
            self.balancePlatform = balancePlatform
            self.currency = currency
            self.balanceAccountId = balanceAccountId
            self.counterparty = counterparty
            self.country = country
            self.priorities = priorities
            self.category = .bank
        }

        private init(
            balancePlatform: String,
            category: AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Category,
            currency: String,
            balanceAccountId: String?,
            counterparty: Adyen.Configuration.Counterparty?,
            country: String?,
            priorities: [AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Priorities]?
        ) {
            self.balancePlatform = balancePlatform
            self.category = category
            self.currency = currency
            self.balanceAccountId = balanceAccountId
            self.counterparty = counterparty
            self.country = country
            self.priorities = priorities
        }
    }
}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Category {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Priorities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "fast": .fast
            case "instant": .instant
            case "internal": .`internal`
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .fast: "fast"
        case .instant: "instant"
        case .`internal`: "internal"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bank
    }
}

extension AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction {
    public enum Priorities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case fast
        case instant
        case `internal`
        case regular
        case wire
        case other(String)
    }
}
