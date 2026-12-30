public import Adyen_Document_Collector_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenDocumentCollectorContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CrossBorderInvoices: CrossBorderInvoices.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create
            ) async throws(Adyen.Document.Collector.Failure) -> Adyen.Document.Collector.DocumentUploadResponse
        }
    }
}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices: HTTP.Interface {}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/crossBorderInvoices"
        HTTP.Body.multipart(AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create.self)
    }
}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices {
    public enum Request {}
}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var merchantAccount: String

        public init(file: HTTP.Body.Multipart.File, merchantAccount: String) {
            self.file = file
            self.merchantAccount = merchantAccount
        }
    }
}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create.Values.Context {
    public var description: String { rawValue }
}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create.Values {
    public enum Context: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paCbInvoice
    }
}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, merchantAccount: values.merchantAccount)
    }

    public var values: Values { .init(merchantAccount: merchantAccount) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public let context: AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create.Values.Context
        @Named("merchantAccount")
        public var merchantAccount: String

        public init(merchantAccount: String) {
            self.merchantAccount = merchantAccount
            self.context = .paCbInvoice
        }

        private init(context: AdyenDocumentCollectorContracts.API.CrossBorderInvoices.Request.Create.Values.Context, merchantAccount: String) {
            self.context = context
            self.merchantAccount = merchantAccount
        }
    }
}
