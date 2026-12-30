import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant.StoreWithReference {
    public struct TerminalSettings: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let reference: String
    }
}

extension Adyen.Management.Path.Merchant.StoreWithReference {
    public var terminalSettings: Adyen.Management.Path.Merchant.StoreWithReference.TerminalSettings { .init(contract: contract, merchantId: merchantId, reference: reference) }
}

extension Adyen.Management.Path.Merchant.StoreWithReference.TerminalSettings {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalSettings {
        try await self.contract.merchants.stores.terminalSettings.get(merchantId: self.merchantId, reference: self.reference)
    }

    public func update(
        cardholderReceipt: Adyen.Management.CardholderReceipt? = nil,
        connectivity: Adyen.Management.Connectivity? = nil,
        dcc: Adyen.Management.Dcc? = nil,
        gratuities: [Adyen.Management.Gratuity]? = nil,
        hardware: Adyen.Management.Hardware? = nil,
        homeScreen: Adyen.Management.HomeScreenSettings? = nil,
        kioskMode: Adyen.Management.KioskModeSettings? = nil,
        localization: Adyen.Management.Localization? = nil,
        moto: Adyen.Management.Moto? = nil,
        nexo: Adyen.Management.Nexo? = nil,
        offlineProcessing: Adyen.Management.OfflineProcessing? = nil,
        opi: Adyen.Management.Opi? = nil,
        passcodes: Adyen.Management.Passcodes? = nil,
        payAtTable: Adyen.Management.PayAtTable? = nil,
        payment: Adyen.Management.Payment? = nil,
        receiptOptions: Adyen.Management.ReceiptOptions? = nil,
        receiptPrinting: Adyen.Management.ReceiptPrinting? = nil,
        refunds: Adyen.Management.Refunds? = nil,
        showCalculatedPercentageTippingAmount: Bool? = nil,
        signature: Adyen.Management.Signature? = nil,
        skipTipConfirmationOnTerminal: Bool? = nil,
        standalone: Adyen.Management.Standalone? = nil,
        storeAndForward: Adyen.Management.StoreAndForward? = nil,
        surcharge: Adyen.Management.Surcharge? = nil,
        tapToPay: Adyen.Management.TapToPay? = nil,
        terminalInstructions: Adyen.Management.TerminalInstructions? = nil,
        timeouts: Adyen.Management.Timeouts? = nil,
        wifiProfiles: Adyen.Management.WifiProfiles? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalSettings {
        try await self.contract.merchants.stores.terminalSettings.update(
            merchantId: self.merchantId,
            reference: self.reference,
            AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Request.Update(
                cardholderReceipt: cardholderReceipt,
                connectivity: connectivity,
                dcc: dcc,
                gratuities: gratuities,
                hardware: hardware,
                homeScreen: homeScreen,
                kioskMode: kioskMode,
                localization: localization,
                moto: moto,
                nexo: nexo,
                offlineProcessing: offlineProcessing,
                opi: opi,
                passcodes: passcodes,
                payAtTable: payAtTable,
                payment: payment,
                receiptOptions: receiptOptions,
                receiptPrinting: receiptPrinting,
                refunds: refunds,
                showCalculatedPercentageTippingAmount: showCalculatedPercentageTippingAmount,
                signature: signature,
                skipTipConfirmationOnTerminal: skipTipConfirmationOnTerminal,
                standalone: standalone,
                storeAndForward: storeAndForward,
                surcharge: surcharge,
                tapToPay: tapToPay,
                terminalInstructions: terminalInstructions,
                timeouts: timeouts,
                wifiProfiles: wifiProfiles
            )
        )
    }
}
