public import Adyen_Payout_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Payout.Path {
    public struct SubmitThirdParty: Sendable {
        package let contract: AdyenPayoutContracts.API
    }
}

extension Adyen.Payout.Path {
    public var submitThirdParty: Adyen.Payout.Path.SubmitThirdParty { .init(contract: contract) }
}

extension Adyen.Payout.Path.SubmitThirdParty {
    public func callAsFunction(
        amount: Adyen.Payout.Amount,
        merchantAccount: String,
        recurring: Adyen.Payout.Recurring,
        reference: String,
        selectedRecurringDetailReference: String,
        shopperEmail: String,
        shopperReference: String,
        additionalData: [String: String]? = nil,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        entityType: AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction.EntityType? = nil,
        fraudOffset: Int32? = nil,
        nationality: String? = nil,
        shopperName: Adyen.Payout.Name? = nil,
        shopperStatement: String? = nil,
        socialSecurityNumber: String? = nil
    ) async throws(Adyen.Payout.Failure) -> Adyen.Payout.SubmitResponse {
        try await self.contract.submitThirdParty(
            AdyenPayoutContracts.API.SubmitThirdParty.RequestValues.CallAsFunction(
                amount: amount,
                merchantAccount: merchantAccount,
                recurring: recurring,
                reference: reference,
                selectedRecurringDetailReference: selectedRecurringDetailReference,
                shopperEmail: shopperEmail,
                shopperReference: shopperReference,
                additionalData: additionalData,
                dateOfBirth: dateOfBirth,
                entityType: entityType,
                fraudOffset: fraudOffset,
                nationality: nationality,
                shopperName: shopperName,
                shopperStatement: shopperStatement,
                socialSecurityNumber: socialSecurityNumber
            )
        )
    }
}
