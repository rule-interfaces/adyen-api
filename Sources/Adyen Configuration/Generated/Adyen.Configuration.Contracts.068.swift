public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.TransferRoutes {
    public struct Calculate: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path.TransferRoutes {
    public var calculate: Adyen.Configuration.Path.TransferRoutes.Calculate { .init(contract: contract) }
}

extension Adyen.Configuration.Path.TransferRoutes.Calculate {
    public func callAsFunction(
        balancePlatform: String,
        currency: String,
        balanceAccountId: String? = nil,
        counterparty: Adyen.Configuration.Counterparty? = nil,
        country: String? = nil,
        priorities: [AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction.Priorities]? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferRouteResponse {
        try await self.contract.transferRoutes.calculate(
            AdyenConfigurationContracts.API.TransferRoutes.Calculate.RequestValues.CallAsFunction(
                balancePlatform: balancePlatform,
                currency: currency,
                balanceAccountId: balanceAccountId,
                counterparty: counterparty,
                country: country,
                priorities: priorities
            )
        )
    }
}
