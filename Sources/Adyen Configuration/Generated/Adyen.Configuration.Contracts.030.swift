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
    public struct Change: Change.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: AdyenConfigurationContracts.API.Pins.Change.RequestValues.CallAsFunction) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PinChangeResponse
        }
    }
}

extension AdyenConfigurationContracts.API.Pins.Change: HTTP.Interface {}

extension AdyenConfigurationContracts.API.Pins.Change.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/pins/change"
        HTTP.Body.json(AdyenConfigurationContracts.API.Pins.Change.RequestValues.CallAsFunction.self)
    }
}

extension AdyenConfigurationContracts.API.Pins.Change {
    public enum RequestValues {}
}

extension AdyenConfigurationContracts.API.Pins.Change.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("encryptedKey")
        public var encryptedKey: String
        @Named("encryptedPinBlock")
        public var encryptedPinBlock: String
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String
        public var token: String

        public init(encryptedKey: String, encryptedPinBlock: String, paymentInstrumentId: String, token: String) {
            self.encryptedKey = encryptedKey
            self.encryptedPinBlock = encryptedPinBlock
            self.paymentInstrumentId = paymentInstrumentId
            self.token = token
        }
    }
}

extension AdyenConfigurationContracts.API.Pins.Change.RequestValues.CallAsFunction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "encryptedKey": "hidden",
                "encryptedPinBlock": "hidden",
                "paymentInstrumentId": paymentInstrumentId as Any,
                "token": token as Any,
            ],
            displayStyle: .struct
        )
    }
}
