public import Adyen_Platforms_Account_Types

extension Adyen.Platforms.Account.Path {
    public struct GetUploadedDocuments: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var getUploadedDocuments: Adyen.Platforms.Account.Path.GetUploadedDocuments { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.GetUploadedDocuments {
    public func callAsFunction(
        accountHolderCode: String,
        bankAccountUuid: String? = nil,
        shareholderCode: String? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GetUploadedDocumentsResponse {
        try await self.contract.getUploadedDocuments(
            AdyenPlatformsAccountContracts.API.GetUploadedDocuments.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                bankAccountUuid: bankAccountUuid,
                shareholderCode: shareholderCode
            )
        )
    }
}
