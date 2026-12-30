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
    public struct TechnicalCancel: TechnicalCancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPaymentContracts.API.TechnicalCancel.RequestValues.CallAsFunction) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult
        }
    }
}

extension AdyenPaymentContracts.API.TechnicalCancel: HTTP.Interface {}

extension AdyenPaymentContracts.API.TechnicalCancel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/technicalCancel"
        HTTP.Body.json(AdyenPaymentContracts.API.TechnicalCancel.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.TechnicalCancel {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.TechnicalCancel.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("originalMerchantReference")
        public var originalMerchantReference: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("modificationAmount")
        public var modificationAmount: Adyen.Payment.Amount?
        @Named("mpiData")
        public var mpiData: Adyen.Payment.ThreeDSecureData?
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
            originalMerchantReference: String,
            additionalData: [String: String]? = nil,
            modificationAmount: Adyen.Payment.Amount? = nil,
            mpiData: Adyen.Payment.ThreeDSecureData? = nil,
            platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
            reference: String? = nil,
            splits: [Adyen.Payment.Split]? = nil,
            tenderReference: String? = nil,
            uniqueTerminalId: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.originalMerchantReference = originalMerchantReference
            self.additionalData = additionalData
            self.modificationAmount = modificationAmount
            self.mpiData = mpiData
            self.platformChargebackLogic = platformChargebackLogic
            self.reference = reference
            self.splits = splits
            self.tenderReference = tenderReference
            self.uniqueTerminalId = uniqueTerminalId
        }
    }
}
