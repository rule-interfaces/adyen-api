public import Adyen_Foreign_Exchange_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenForeignExchangeContracts.API.Rates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calculate: Calculate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenForeignExchangeContracts.API.Rates.Calculate.RequestValues.CallAsFunction
            ) async throws(Adyen.Foreign.Exchange.Failure) -> Adyen.Foreign.Exchange.CalculateRateResponse
        }
    }
}

extension AdyenForeignExchangeContracts.API.Rates.Calculate: HTTP.Interface {}

extension AdyenForeignExchangeContracts.API.Rates.Calculate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fx/api/v1/rates/calculate"
        HTTP.Body.json(AdyenForeignExchangeContracts.API.Rates.Calculate.RequestValues.CallAsFunction.self)
    }
}

extension AdyenForeignExchangeContracts.API.Rates.Calculate {
    public enum RequestValues {}
}

extension AdyenForeignExchangeContracts.API.Rates.Calculate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("exchangeCalculations")
        public var exchangeCalculations: [Adyen.Foreign.Exchange.CalculateRateRequestItem]

        public init(exchangeCalculations: [Adyen.Foreign.Exchange.CalculateRateRequestItem]) {
            self.exchangeCalculations = exchangeCalculations
        }
    }
}
