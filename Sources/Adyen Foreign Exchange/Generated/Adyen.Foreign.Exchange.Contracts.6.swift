public import Adyen_Foreign_Exchange_Types

extension Adyen.Foreign.Exchange.Path.Rates {
    public struct Calculate: Sendable {
        package let contract: AdyenForeignExchangeContracts.API
    }
}

extension Adyen.Foreign.Exchange.Path.Rates {
    public var calculate: Adyen.Foreign.Exchange.Path.Rates.Calculate { .init(contract: contract) }
}

extension Adyen.Foreign.Exchange.Path.Rates.Calculate {
    public func callAsFunction(exchangeCalculations: [Adyen.Foreign.Exchange.CalculateRateRequestItem]) async throws(Adyen.Foreign.Exchange.Failure) -> Adyen.Foreign.Exchange.CalculateRateResponse {
        try await self.contract.rates.calculate(AdyenForeignExchangeContracts.API.Rates.Calculate.RequestValues.CallAsFunction(exchangeCalculations: exchangeCalculations))
    }
}
