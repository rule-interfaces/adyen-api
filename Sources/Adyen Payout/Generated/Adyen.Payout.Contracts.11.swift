public import Adyen_Payout_Types

extension Adyen.Payout.Path {
    public struct Payout: Sendable {
        package let contract: AdyenPayoutContracts.API
    }
}

extension Adyen.Payout.Path {
    public var payout: Adyen.Payout.Path.Payout { .init(contract: contract) }
}

extension Adyen.Payout.Path.Payout {
    public func callAsFunction(
        amount: Adyen.Payout.Amount,
        merchantAccount: String,
        reference: String,
        billingAddress: Adyen.Payout.Address? = nil,
        card: Adyen.Payout.Card? = nil,
        fraudOffset: Int32? = nil,
        fundSource: Adyen.Payout.FundSource? = nil,
        recurring: Adyen.Payout.Recurring? = nil,
        selectedRecurringDetailReference: String? = nil,
        shopperEmail: String? = nil,
        shopperInteraction: AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperName: Adyen.Payout.Name? = nil,
        shopperReference: String? = nil,
        telephoneNumber: String? = nil
    ) async throws(Adyen.Payout.Failure) -> Adyen.Payout.PayoutResponse {
        try await self.contract.payout(
            AdyenPayoutContracts.API.Payout.RequestValues.CallAsFunction(
                amount: amount,
                merchantAccount: merchantAccount,
                reference: reference,
                billingAddress: billingAddress,
                card: card,
                fraudOffset: fraudOffset,
                fundSource: fundSource,
                recurring: recurring,
                selectedRecurringDetailReference: selectedRecurringDetailReference,
                shopperEmail: shopperEmail,
                shopperInteraction: shopperInteraction,
                shopperName: shopperName,
                shopperReference: shopperReference,
                telephoneNumber: telephoneNumber
            )
        )
    }
}
