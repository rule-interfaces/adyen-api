public import Adyen_Management_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts2.Merchants.TerminalThemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            var replace: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Replace { get }
            func create(
                merchantId: String,
                id: String,
                _ query: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery,
                _ request: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.Create
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeAsset
            func delete(merchantId: String, id: String, _ query: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "terminalThemes"
        \.id
        "assets"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.self)
        HTTP.Body.multipart(AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/merchants"
        \.merchantId
        "terminalThemes"
        \.id
        "assets"
        HTTP.Query.form(AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.self)
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var type: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.TypeValue
        public var model: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.Model

        public init(
            type: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.TypeValue,
            model: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.Model
        ) {
            self.type = type
            self.model = model
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var type: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.TypeValue
        public var model: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.Model

        public init(
            type: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.TypeValue,
            model: AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.Model
        ) {
            self.type = type
            self.model = model
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.TypeValue {
    public var description: String { rawValue }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery.Model {
    public var description: String { rawValue }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case logo
        case homeScreen
        case idleScreen
        case afterPaymentScreen
        case shopperEngagementScreen
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.CreateQuery {
    public enum Model: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "All"
        case sfo1 = "SFO1"
        case m450 = "M450"
        case s1f2 = "S1F2"
        case s1e2l = "S1E2L"
        case s1f2l = "S1F2L"
        case s1F4Pro = "S1F4Pro"
        case s1E4Pro = "S1E4Pro"
        case s1u2 = "S1U2"
        case s1u2m4 = "S1U2M4"
        case ldn1 = "LDN1"
        case ams1 = "AMS1"
        case p630 = "P630"
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.TypeValue {
    public var description: String { rawValue }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery.Model {
    public var description: String { rawValue }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case logo
        case homeScreen
        case idleScreen
        case afterPaymentScreen
        case shopperEngagementScreen
    }
}

extension AdyenManagementContracts2.Merchants.TerminalThemes.Assets.Request.DeleteQuery {
    public enum Model: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all = "All"
        case sfo1 = "SFO1"
        case m450 = "M450"
        case s1f2 = "S1F2"
        case s1e2l = "S1E2L"
        case s1f2l = "S1F2L"
        case s1F4Pro = "S1F4Pro"
        case s1E4Pro = "S1E4Pro"
        case s1u2 = "S1U2"
        case s1u2m4 = "S1U2M4"
        case ldn1 = "LDN1"
        case ams1 = "AMS1"
        case p630 = "P630"
    }
}
