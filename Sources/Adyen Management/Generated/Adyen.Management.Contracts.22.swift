import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct TerminalOrders: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var terminalOrders: Adyen.Management.Path.Company.TerminalOrders { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.TerminalOrders {
    public func list(
        customerOrderReference: String? = nil,
        status: String? = nil,
        offset: Int32? = nil,
        limit: Int32? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalOrdersResponse {
        try await self.contract.companies.terminalOrders.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.TerminalOrders.Request.ListQuery(customerOrderReference: customerOrderReference, status: status, offset: offset, limit: limit)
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
        try await self.contract.companies.terminalOrders.create(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.TerminalOrders.Request.Create(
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
