public import Adyen_Stored_Value_Types

extension Adyen.Stored.Value.Path {
    public struct VoidTransaction: Sendable {
        package let contract: AdyenStoredValueContracts.API
    }
}

extension Adyen.Stored.Value.Path {
    public var voidTransaction: Adyen.Stored.Value.Path.VoidTransaction { .init(contract: contract) }
}

extension Adyen.Stored.Value.Path.VoidTransaction {
    public func callAsFunction(
        merchantAccount: String,
        originalReference: String,
        reference: String? = nil,
        store: String? = nil,
        tenderReference: String? = nil,
        uniqueTerminalId: String? = nil
    ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueVoidResponse {
        try await self.contract.voidTransaction(
            AdyenStoredValueContracts.API.VoidTransaction.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                originalReference: originalReference,
                reference: reference,
                store: store,
                tenderReference: tenderReference,
                uniqueTerminalId: uniqueTerminalId
            )
        )
    }
}
