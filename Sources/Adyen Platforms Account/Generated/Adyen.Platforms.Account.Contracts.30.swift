public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct DeleteLegalArrangements: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var deleteLegalArrangements: Adyen.Platforms.Account.Path.DeleteLegalArrangements { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.DeleteLegalArrangements {
    public func callAsFunction(
        accountHolderCode: String,
        legalArrangements: [Adyen.Platforms.Account.LegalArrangementRequest]
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse {
        try await self.contract.deleteLegalArrangements(
            AdyenPlatformsAccountContracts.API.DeleteLegalArrangements.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, legalArrangements: legalArrangements)
        ).body
    }

    public func reply(
        accountHolderCode: String,
        legalArrangements: [Adyen.Platforms.Account.LegalArrangementRequest]
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse> {
        try await self.contract.deleteLegalArrangements(
            AdyenPlatformsAccountContracts.API.DeleteLegalArrangements.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, legalArrangements: legalArrangements)
        )
    }
}
