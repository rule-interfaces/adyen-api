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
    public struct Donate: Donate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenPaymentContracts.API.Donate.RequestValues.CallAsFunction) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult
        }
    }
}

extension AdyenPaymentContracts.API.Donate: HTTP.Interface {}

extension AdyenPaymentContracts.API.Donate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/Payment/v68/donate"
        HTTP.Body.json(AdyenPaymentContracts.API.Donate.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPaymentContracts.API.Donate {
    public enum RequestValues {}
}

extension AdyenPaymentContracts.API.Donate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("donationAccount")
        public var donationAccount: String
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("modificationAmount")
        public var modificationAmount: Adyen.Payment.Amount
        @Named("originalReference")
        public var originalReference: String?
        @Named("platformChargebackLogic")
        public var platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic?
        public var reference: String?

        public init(
            donationAccount: String,
            merchantAccount: String,
            modificationAmount: Adyen.Payment.Amount,
            originalReference: String? = nil,
            platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
            reference: String? = nil
        ) {
            self.donationAccount = donationAccount
            self.merchantAccount = merchantAccount
            self.modificationAmount = modificationAmount
            self.originalReference = originalReference
            self.platformChargebackLogic = platformChargebackLogic
            self.reference = reference
        }
    }
}
