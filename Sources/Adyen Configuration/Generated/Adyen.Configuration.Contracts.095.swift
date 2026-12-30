public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.Cardorder {
    public struct Items: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path.Cardorder {
    public var items: Adyen.Configuration.Path.Cardorder.Items { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.Cardorder.Items {
    public func list(offset: Int32? = nil, limit: Int32? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedGetCardOrderItemResponse {
        try await self.contract.cardorders.items.list(id: self.id, AdyenConfigurationContracts.API.Cardorders.Items.Request.ListQuery(offset: offset, limit: limit))
    }
}
