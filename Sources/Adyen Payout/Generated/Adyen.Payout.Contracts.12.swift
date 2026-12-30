public import Adyen_Payout_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Payout.Path {
    public struct StoreDetail: Sendable {
        package let contract: AdyenPayoutContracts.API
    }
}

extension Adyen.Payout.Path {
    public var storeDetail: Adyen.Payout.Path.StoreDetail { .init(contract: contract) }
}

extension Adyen.Payout.Path.StoreDetail {
    public func callAsFunction(
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        entityType: AdyenPayoutContracts.API.StoreDetail.RequestValues.CallAsFunction.EntityType,
        merchantAccount: String,
        nationality: String,
        recurring: Adyen.Payout.Recurring,
        shopperEmail: String,
        shopperReference: String,
        additionalData: [String: String]? = nil,
        bank: Adyen.Payout.BankAccount? = nil,
        billingAddress: Adyen.Payout.Address? = nil,
        card: Adyen.Payout.Card? = nil,
        fraudOffset: Int32? = nil,
        selectedBrand: String? = nil,
        shopperName: Adyen.Payout.Name? = nil,
        socialSecurityNumber: String? = nil,
        telephoneNumber: String? = nil
    ) async throws(Adyen.Payout.Failure) -> Adyen.Payout.StoreDetailResponse {
        try await self.contract.storeDetail(
            AdyenPayoutContracts.API.StoreDetail.RequestValues.CallAsFunction(
                dateOfBirth: dateOfBirth,
                entityType: entityType,
                merchantAccount: merchantAccount,
                nationality: nationality,
                recurring: recurring,
                shopperEmail: shopperEmail,
                shopperReference: shopperReference,
                additionalData: additionalData,
                bank: bank,
                billingAddress: billingAddress,
                card: card,
                fraudOffset: fraudOffset,
                selectedBrand: selectedBrand,
                shopperName: shopperName,
                socialSecurityNumber: socialSecurityNumber,
                telephoneNumber: telephoneNumber
            )
        )
    }
}
