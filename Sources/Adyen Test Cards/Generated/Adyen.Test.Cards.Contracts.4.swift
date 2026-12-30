public import Adyen_Test_Cards_Types

extension Adyen.Test.Cards.Path {
    public struct CreateTestCardRanges: Sendable {
        package let contract: AdyenTestCardsContracts.API
    }
}

extension Adyen.Test.Cards.Path {
    public var createTestCardRanges: Adyen.Test.Cards.Path.CreateTestCardRanges { .init(contract: contract) }
}

extension Adyen.Test.Cards.Path.CreateTestCardRanges {
    public func callAsFunction(
        accountCode: String,
        accountTypeCode: String,
        testCardRanges: [Adyen.Test.Cards.TestCardRange]
    ) async throws(Adyen.Test.Cards.Failure) -> Adyen.Test.Cards.CreateTestCardRangesResult {
        try await self.contract.createTestCardRanges(
            AdyenTestCardsContracts.API.CreateTestCardRanges.RequestValues.CallAsFunction(accountCode: accountCode, accountTypeCode: accountTypeCode, testCardRanges: testCardRanges)
        )
    }
}
