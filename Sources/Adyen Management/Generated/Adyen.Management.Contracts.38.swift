import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct TerminalOrder: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let orderId: String
    }
}

extension Adyen.Management.Path.Company {
    public func terminalOrder(_ orderId: String) -> Adyen.Management.Path.Company.TerminalOrder { .init(contract: contract, companyId: companyId, orderId: orderId) }
}

extension Adyen.Management.Path.Company.TerminalOrder {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder {
        try await self.contract.companies.terminalOrders.get(companyId: self.companyId, orderId: self.orderId)
    }

    public func update(
        billingEntityId: String? = nil,
        customerOrderReference: String? = nil,
        items: [Adyen.Management.OrderItem]? = nil,
        orderType: String? = nil,
        shippingLocationId: String? = nil,
        taxId: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrder {
        try await self.contract.companies.terminalOrders.update(
            companyId: self.companyId,
            orderId: self.orderId,
            AdyenManagementContracts1.Companies.TerminalOrders.Request.Update(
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
        try await self.contract.companies.terminalOrders.cancel(companyId: self.companyId, orderId: self.orderId)
    }
}
