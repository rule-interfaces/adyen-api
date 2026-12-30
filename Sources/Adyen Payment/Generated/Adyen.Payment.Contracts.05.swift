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
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPaymentContracts.API.Cancel.RequestValues.CallAsFunction) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult
        }
    }
}

extension AdyenPaymentContracts.API.Cancel: HTTP.Interface {}

extension AdyenPaymentContracts.API.Cancel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/cancel"
        HTTP.Body.json(AdyenPaymentContracts.API.Cancel.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.Cancel {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.Cancel.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("originalReference")
        public var originalReference: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("mpiData")
        public var mpiData: Adyen.Payment.ThreeDSecureData?
        @Named("originalMerchantReference")
        public var originalMerchantReference: String?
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
            originalReference: String,
            additionalData: [String: String]? = nil,
            mpiData: Adyen.Payment.ThreeDSecureData? = nil,
            originalMerchantReference: String? = nil,
            platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
            reference: String? = nil,
            splits: [Adyen.Payment.Split]? = nil,
            tenderReference: String? = nil,
            uniqueTerminalId: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.originalReference = originalReference
            self.additionalData = additionalData
            self.mpiData = mpiData
            self.originalMerchantReference = originalMerchantReference
            self.platformChargebackLogic = platformChargebackLogic
            self.reference = reference
            self.splits = splits
            self.tenderReference = tenderReference
            self.uniqueTerminalId = uniqueTerminalId
        }
    }
}
