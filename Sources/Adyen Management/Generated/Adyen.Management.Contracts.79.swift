import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct TerminalOrder: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let orderId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func terminalOrder(_ orderId: String) -> Adyen.Management.Path.Merchant.TerminalOrder { .init(contract: contract, merchantId: merchantId, orderId: orderId) }
}

extension Adyen.Management.Path.Merchant.TerminalOrder {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder {
        try await self.contract.merchants.terminalOrders.get(merchantId: self.merchantId, orderId: self.orderId)
    }

    public func update(
        billingEntityId: String? = nil,
        customerOrderReference: String? = nil,
        items: [Adyen.Management.OrderItem]? = nil,
        orderType: String? = nil,
        shippingLocationId: String? = nil,
        taxId: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder {
        try await self.contract.merchants.terminalOrders.update(
            merchantId: self.merchantId,
            orderId: self.orderId,
            AdyenManagementContracts2.Merchants.TerminalOrders.Request.Update(
                billingEntityId: billingEntityId,
                customerOrderReference: customerOrderReference,
                items: items,
                orderType: orderType,
                shippingLocationId: shippingLocationId,
                taxId: taxId
            )
        )
    }

    public func cancel() async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder {
        try await self.contract.merchants.terminalOrders.cancel(merchantId: self.merchantId, orderId: self.orderId)
    }
}
