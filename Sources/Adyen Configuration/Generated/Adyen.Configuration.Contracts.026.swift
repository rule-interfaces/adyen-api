public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.PaymentInstruments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkTokenActivationData: NetworkTokenActivationData.Interface, Sendable {
        public protocol Interface {
            func get(paymentInstrumentId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.NetworkTokenActivationDataResponse
            func create(
                paymentInstrumentId: String,
                _ request: AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Request.Create
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.NetworkTokenActivationDataResponse
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData: HTTP.Interface {}

extension AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        "networkTokenActivationData"
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        "networkTokenActivationData"
        HTTP.Body.json(AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokenActivationData.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sdkOutput")
        public var sdkOutput: String?

        public init(sdkOutput: String? = nil) {
            self.sdkOutput = sdkOutput
        }
    }
}
