import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct TerminalOrders: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var terminalOrders: Adyen.Management.Path.Merchant.TerminalOrders { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.TerminalOrders {
    public func list(
        customerOrderReference: String? = nil,
        status: String? = nil,
        offset: Int32? = nil,
        limit: Int32? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrdersResponse {
        try await self.contract.merchants.terminalOrders.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.TerminalOrders.Request.ListQuery(customerOrderReference: customerOrderReference, status: status, offset: offset, limit: limit)
        )
    }

    public func create(
        billingEntityId: String? = nil,
        customerOrderReference: String? = nil,
        items: [Adyen.Management.OrderItem]? = nil,
        orderType: String? = nil,
        shippingLocationId: String? = nil,
        taxId: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder {
        try await self.contract.merchants.terminalOrders.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.TerminalOrders.Request.Create(
                billingEntityId: billingEntityId,
                customerOrderReference: customerOrderReference,
                items: items,
                orderType: orderType,
                shippingLocationId: shippingLocationId,
                taxId: taxId
            )
        )
    }
}
