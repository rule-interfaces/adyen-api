public import Adyen_Payout_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Payout.Path {
    public struct StoreDetailAndSubmitThirdParty: Sendable {
        package let contract: AdyenPayoutContracts.API
    }
}

extension Adyen.Payout.Path {
    public var storeDetailAndSubmitThirdParty: Adyen.Payout.Path.StoreDetailAndSubmitThirdParty { .init(contract: contract) }
}

extension Adyen.Payout.Path.StoreDetailAndSubmitThirdParty {
    public func callAsFunction(
        amount: Adyen.Payout.Amount,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        entityType: AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction.EntityType,
        merchantAccount: String,
        nationality: String,
        recurring: Adyen.Payout.Recurring,
        reference: String,
        shopperEmail: String,
        shopperReference: String,
        additionalData: [String: String]? = nil,
        bank: Adyen.Payout.BankAccount? = nil,
        billingAddress: Adyen.Payout.Address? = nil,
        card: Adyen.Payout.Card? = nil,
        fraudOffset: Int32? = nil,
        selectedBrand: String? = nil,
        shopperName: Adyen.Payout.Name? = nil,
        shopperStatement: String? = nil,
        socialSecurityNumber: String? = nil,
        telephoneNumber: String? = nil
    ) async throws(Adyen.Payout.Failure) -> Adyen.Payout.StoreDetailAndSubmitResponse {
        try await self.contract.storeDetailAndSubmitThirdParty(
            AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.RequestValues.CallAsFunction(
                amount: amount,
                dateOfBirth: dateOfBirth,
                entityType: entityType,
                merchantAccount: merchantAccount,
                nationality: nationality,
                recurring: recurring,
                reference: reference,
                shopperEmail: shopperEmail,
                shopperReference: shopperReference,
                additionalData: additionalData,
                bank: bank,
                billingAddress: billingAddress,
                card: card,
                fraudOffset: fraudOffset,
                selectedBrand: selectedBrand,
                shopperName: shopperName,
                shopperStatement: shopperStatement,
                socialSecurityNumber: socialSecurityNumber,
                telephoneNumber: telephoneNumber
            )
        )
    }
}
