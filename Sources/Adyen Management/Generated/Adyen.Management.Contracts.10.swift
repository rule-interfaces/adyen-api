import Adyen_Management_Contracts_3
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Terminals: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path {
    public var terminals: Adyen.Management.Path.Terminals { .init(contract: contract) }
}

extension Adyen.Management.Path.Terminals {
    public func list(
        searchQuery: String? = nil,
        otpQuery: String? = nil,
        countries: String? = nil,
        merchantIds: String? = nil,
        storeIds: String? = nil,
        brandModels: String? = nil,
        pageNumber: Int32? = nil,
        pageSize: Int32? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ListTerminalsResponse {
        try await self.contract.terminals.list(
            AdyenManagementContracts3.Terminals.Request.ListQuery(
                searchQuery: searchQuery,
                otpQuery: otpQuery,
                countries: countries,
                merchantIds: merchantIds,
                storeIds: storeIds,
                brandModels: brandModels,
                pageNumber: pageNumber,
                pageSize: pageSize
            )
        )
    }
}
