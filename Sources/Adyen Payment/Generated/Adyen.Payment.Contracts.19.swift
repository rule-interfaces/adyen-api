public import Adyen_Payment_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Payment.Path {
    public struct Authorise3ds2: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var authorise3ds2: Adyen.Payment.Path.Authorise3ds2 { .init(contract: contract) }
}

extension Adyen.Payment.Path.Authorise3ds2 {
    public func callAsFunction(
        amount: Adyen.Payment.Amount,
        merchantAccount: String,
        reference: String,
        accountInfo: Adyen.Payment.AccountInfo? = nil,
        additionalAmount: Adyen.Payment.Amount? = nil,
        additionalData: [String: String]? = nil,
        applicationInfo: Adyen.Payment.ApplicationInfo? = nil,
        billingAddress: Adyen.Payment.Address? = nil,
        browserInfo: Adyen.Payment.BrowserInfo? = nil,
        captureDelayHours: Int32? = nil,
        dateOfBirth: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dccQuote: Adyen.Payment.ForexQuote? = nil,
        deliveryAddress: Adyen.Payment.Address? = nil,
        deliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deviceFingerprint: String? = nil,
        fraudOffset: Int32? = nil,
        installments: Adyen.Payment.Installments? = nil,
        localizedShopperStatement: [String: String]? = nil,
        mcc: String? = nil,
        merchantOrderReference: String? = nil,
        merchantRiskIndicator: Adyen.Payment.MerchantRiskIndicator? = nil,
        metadata: [String: String]? = nil,
        orderReference: String? = nil,
        recurring: Adyen.Payment.Recurring? = nil,
        recurringProcessingModel: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.RecurringProcessingModel? = nil,
        selectedBrand: String? = nil,
        selectedRecurringDetailReference: String? = nil,
        sessionId: String? = nil,
        shopperEmail: String? = nil,
        shopperIp: String? = nil,
        shopperInteraction: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.ShopperInteraction? = nil,
        shopperLocale: String? = nil,
        shopperName: Adyen.Payment.Name? = nil,
        shopperReference: String? = nil,
        shopperStatement: String? = nil,
        socialSecurityNumber: String? = nil,
        splits: [Adyen.Payment.Split]? = nil,
        store: String? = nil,
        telephoneNumber: String? = nil,
        threeDs2RequestData: Adyen.Payment.ThreeDS2RequestData? = nil,
        threeDs2Result: Adyen.Payment.ThreeDS2Result? = nil,
        threeDs2Token: String? = nil,
        threeDsAuthenticationOnly: Bool? = nil,
        totalsGroup: String? = nil,
        trustedShopper: Bool? = nil
    ) async throws(Adyen.Payment.Failure) -> Adyen.Payment.PaymentResult {
        try await self.contract.authorise3ds2(
            AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction(
                amount: amount,
                merchantAccount: merchantAccount,
                reference: reference,
                accountInfo: accountInfo,
                additionalAmount: additionalAmount,
                additionalData: additionalData,
                applicationInfo: applicationInfo,
                billingAddress: billingAddress,
                browserInfo: browserInfo,
                captureDelayHours: captureDelayHours,
                dateOfBirth: dateOfBirth,
                dccQuote: dccQuote,
                deliveryAddress: deliveryAddress,
                deliveryDate: deliveryDate,
                deviceFingerprint: deviceFingerprint,
                fraudOffset: fraudOffset,
                installments: installments,
                localizedShopperStatement: localizedShopperStatement,
                mcc: mcc,
                merchantOrderReference: merchantOrderReference,
                merchantRiskIndicator: merchantRiskIndicator,
                metadata: metadata,
                orderReference: orderReference,
                recurring: recurring,
                recurringProcessingModel: recurringProcessingModel,
                selectedBrand: selectedBrand,
                selectedRecurringDetailReference: selectedRecurringDetailReference,
                sessionId: sessionId,
                shopperEmail: shopperEmail,
                shopperIp: shopperIp,
                shopperInteraction: shopperInteraction,
                shopperLocale: shopperLocale,
                shopperName: shopperName,
                shopperReference: shopperReference,
                shopperStatement: shopperStatement,
                socialSecurityNumber: socialSecurityNumber,
                splits: splits,
                store: store,
                telephoneNumber: telephoneNumber,
                threeDs2RequestData: threeDs2RequestData,
                threeDs2Result: threeDs2Result,
                threeDs2Token: threeDs2Token,
                threeDsAuthenticationOnly: threeDsAuthenticationOnly,
                totalsGroup: totalsGroup,
                trustedShopper: trustedShopper
            )
        )
    }
}
