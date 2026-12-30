public import Adyen_Payment_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPaymentContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VoidPendingRefund: VoidPendingRefund.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPaymentContracts.API.VoidPendingRefund.RequestValues.CallAsFunction) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult
        }
    }
}

extension AdyenPaymentContracts.API.VoidPendingRefund: HTTP.Interface {}

extension AdyenPaymentContracts.API.VoidPendingRefund.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/voidPendingRefund"
        HTTP.Body.json(AdyenPaymentContracts.API.VoidPendingRefund.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.VoidPendingRefund {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.VoidPendingRefund.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("modificationAmount")
        public var modificationAmount: Adyen.Payment.Amount?
        @Named("mpiData")
        public var mpiData: Adyen.Payment.ThreeDSecureData?
        @Named("originalMerchantReference")
        public var originalMerchantReference: String?
        @Named("originalReference")
        public var originalReference: String?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic?
        public var reference: String?
        public var splits: [Adyen.Payment.Split]?
        @Named("tenderReference")
        public var tenderReference: String?
        @Named("uniqueTerminalId")
        public var uniqueTerminalId: String?

        public init(
            merchantAccount: String,
            additionalData: [String: String]? = nil,
            modificationAmount: Adyen.Payment.Amount? = nil,
            mpiData: Adyen.Payment.ThreeDSecureData? = nil,
            originalMerchantReference: String? = nil,
            originalReference: String? = nil,
            platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
            reference: String? = nil,
            splits: [Adyen.Payment.Split]? = nil,
            tenderReference: String? = nil,
            uniqueTerminalId: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.additionalData = additionalData
            self.modificationAmount = modificationAmount
            self.mpiData = mpiData
            self.originalMerchantReference = originalMerchantReference
            self.originalReference = originalReference
            self.platformChargebackLogic = platformChargebackLogic
            self.reference = reference
            self.splits = splits
            self.tenderReference = tenderReference
            self.uniqueTerminalId = uniqueTerminalId
        }
    }
}
