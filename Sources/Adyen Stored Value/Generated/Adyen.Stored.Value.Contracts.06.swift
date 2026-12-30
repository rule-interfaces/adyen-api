public import Adyen_Stored_Value_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenStoredValueContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VoidTransaction: VoidTransaction.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenStoredValueContracts.API.VoidTransaction.RequestValues.CallAsFunction
            ) async throws(Adyen.Stored.Value.Failure) -> Adyen.Stored.Value.StoredValueVoidResponse
        }
    }
}

extension AdyenStoredValueContracts.API.VoidTransaction: HTTP.Interface {}

extension AdyenStoredValueContracts.API.VoidTransaction.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "pal/servlet/StoredValue/v46/voidTransaction"
        HTTP.Body.json(AdyenStoredValueContracts.API.VoidTransaction.RequestValues.CallAsFunction.self)
    }
}

extension AdyenStoredValueContracts.API.VoidTransaction {
    public enum RequestValues {}
}

extension AdyenStoredValueContracts.API.VoidTransaction.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("originalReference")
        public var originalReference: String
        public var reference: String?
        public var store: String?
        @Named("tenderReference")
        public var tenderReference: String?
        @Named("uniqueTerminalId")
        public var uniqueTerminalId: String?

        public init(merchantAccount: String, originalReference: String, reference: String? = nil, store: String? = nil, tenderReference: String? = nil, uniqueTerminalId: String? = nil) {
            self.merchantAccount = merchantAccount
            self.originalReference = originalReference
            self.reference = reference
            self.store = store
            self.tenderReference = tenderReference
            self.uniqueTerminalId = uniqueTerminalId
        }
    }
}
