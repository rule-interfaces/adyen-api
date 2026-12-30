public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts2.Merchants.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TerminalSettings: TerminalSettings.Interface, Sendable {
        public protocol Interface {
            func get(merchantId: String, reference: String) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalSettings
            func update(
                merchantId: String,
                reference: String,
                _ request: AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.TerminalSettings
        }
    }
}

extension AdyenManagementContracts2.Merchants.Stores.TerminalSettings: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "stores"
        \.reference
        "terminalSettings"
    }
}

extension AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "stores"
        \.reference
        "terminalSettings"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.Stores.TerminalSettings {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.Stores.TerminalSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("cardholderReceipt")
        public var cardholderReceipt: Adyen.Management.CardholderReceipt?
        public var connectivity: Adyen.Management.Connectivity?
        public var dcc: Adyen.Management.Dcc?
        public var gratuities: [Adyen.Management.Gratuity]?
        public var hardware: Adyen.Management.Hardware?
        @Named("homeScreen")
        public var homeScreen: Adyen.Management.HomeScreenSettings?
        @Named("kioskMode")
        public var kioskMode: Adyen.Management.KioskModeSettings?
        public var localization: Adyen.Management.Localization?
        public var moto: Adyen.Management.Moto?
        public var nexo: Adyen.Management.Nexo?
        @Named("offlineProcessing")
        public var offlineProcessing: Adyen.Management.OfflineProcessing?
        public var opi: Adyen.Management.Opi?
        public var passcodes: Adyen.Management.Passcodes?
        @Named("payAtTable")
        public var payAtTable: Adyen.Management.PayAtTable?
        public var payment: Adyen.Management.Payment?
        @Named("receiptOptions")
        public var receiptOptions: Adyen.Management.ReceiptOptions?
        @Named("receiptPrinting")
        public var receiptPrinting: Adyen.Management.ReceiptPrinting?
        public var refunds: Adyen.Management.Refunds?
        @Named("showCalculatedPercentageTippingAmount")
        public var showCalculatedPercentageTippingAmount: Bool?
        public var signature: Adyen.Management.Signature?
        @Named("skipTipConfirmationOnTerminal")
        public var skipTipConfirmationOnTerminal: Bool?
        public var standalone: Adyen.Management.Standalone?
        @Named("storeAndForward")
        public var storeAndForward: Adyen.Management.StoreAndForward?
        public var surcharge: Adyen.Management.Surcharge?
        @Named("tapToPay")
        public var tapToPay: Adyen.Management.TapToPay?
        @Named("terminalInstructions")
        public var terminalInstructions: Adyen.Management.TerminalInstructions?
        public var timeouts: Adyen.Management.Timeouts?
        @Named("wifiProfiles")
        public var wifiProfiles: Adyen.Management.WifiProfiles?

        @inline(never)
        public init(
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
        ) {
            self.cardholderReceipt = cardholderReceipt
            self.connectivity = connectivity
            self.dcc = dcc
            self.gratuities = gratuities
            self.hardware = hardware
            self.homeScreen = homeScreen
            self.kioskMode = kioskMode
            self.localization = localization
            self.moto = moto
            self.nexo = nexo
            self.offlineProcessing = offlineProcessing
            self.opi = opi
            self.passcodes = passcodes
            self.payAtTable = payAtTable
            self.payment = payment
            self.receiptOptions = receiptOptions
            self.receiptPrinting = receiptPrinting
            self.refunds = refunds
            self.showCalculatedPercentageTippingAmount = showCalculatedPercentageTippingAmount
            self.signature = signature
            self.skipTipConfirmationOnTerminal = skipTipConfirmationOnTerminal
            self.standalone = standalone
            self.storeAndForward = storeAndForward
            self.surcharge = surcharge
            self.tapToPay = tapToPay
            self.terminalInstructions = terminalInstructions
            self.timeouts = timeouts
            self.wifiProfiles = wifiProfiles
        }
    }
}
