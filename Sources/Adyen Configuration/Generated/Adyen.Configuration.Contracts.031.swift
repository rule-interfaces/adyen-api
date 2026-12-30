public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.Pins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reveal: Reveal.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenConfigurationContracts.API.Pins.Reveal.RequestValues.CallAsFunction) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RevealPinResponse
        }
    }
}

extension AdyenConfigurationContracts.API.Pins.Reveal: HTTP.Interface {}

extension AdyenConfigurationContracts.API.Pins.Reveal.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/pins/reveal"
        HTTP.Body.json(AdyenConfigurationContracts.API.Pins.Reveal.RequestValues.CallAsFunction.self)
    }
}

extension AdyenConfigurationContracts.API.Pins.Reveal {
    public enum RequestValues {}
}

extension AdyenConfigurationContracts.API.Pins.Reveal.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("encryptedKey")
        public var encryptedKey: String
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String

        public init(encryptedKey: String, paymentInstrumentId: String) {
            self.encryptedKey = encryptedKey
            self.paymentInstrumentId = paymentInstrumentId
        }
    }
}

extension AdyenConfigurationContracts.API.Pins.Reveal.RequestValues.CallAsFunction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "encryptedKey": "hidden",
                "paymentInstrumentId": paymentInstrumentId as Any,
            ],
            displayStyle: .struct
        )
    }
}
