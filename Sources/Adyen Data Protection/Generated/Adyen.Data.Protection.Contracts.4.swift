public import Adyen_Data_Protection_Types

extension Adyen.Data.Protection.Path {
    public struct RequestSubjectErasure: Sendable {
        package let contract: AdyenDataProtectionContracts.API
    }
}

extension Adyen.Data.Protection.Path {
    public var requestSubjectErasure: Adyen.Data.Protection.Path.RequestSubjectErasure { .init(contract: contract) }
}

extension Adyen.Data.Protection.Path.RequestSubjectErasure {
    public func callAsFunction(
        forceErasure: Bool? = nil,
        merchantAccount: String? = nil,
        pspReference: String? = nil
    ) async throws(Adyen.Data.Protection.Failure) -> Adyen.Data.Protection.SubjectErasureResponse {
        try await self.contract.requestSubjectErasure(
            AdyenDataProtectionContracts.API.RequestSubjectErasure.RequestValues.CallAsFunction(forceErasure: forceErasure, merchantAccount: merchantAccount, pspReference: pspReference)
        )
    }
}
