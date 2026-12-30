public import Adyen_Transfers_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenTransfersContracts.API.Transfers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ headers: AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunctionHeaders,
                _ request: AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunction
            ) async throws(Adyen.Transfers.Failure) -> JSON
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Cancel: HTTP.Interface {}

extension AdyenTransfersContracts.API.Transfers.Cancel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "btl/v4/transfers/cancel"
        HTTP.Header.record(AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunction.self)
    }
}

extension AdyenTransfersContracts.API.Transfers.Cancel {
    public enum RequestValues {}
}

extension AdyenTransfersContracts.API.Transfers.Cancel.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Cancel.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("transferIds")
        public var transferIds: [String]?

        public init(transferIds: [String]? = nil) {
            self.transferIds = transferIds
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
