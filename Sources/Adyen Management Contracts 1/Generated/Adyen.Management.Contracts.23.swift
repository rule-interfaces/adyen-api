public import Adyen_Management_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts1.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TerminalThemes: TerminalThemes.Interface, Sendable {
        public protocol Interface {
            var unapply: AdyenManagementContracts1.Companies.TerminalThemes.Unapply { get }
            var assets: AdyenManagementContracts1.Companies.TerminalThemes.Assets { get }
            func list(companyId: String, _ query: AdyenManagementContracts1.Companies.TerminalThemes.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListThemesResponse
            func create(companyId: String, _ request: AdyenManagementContracts1.Companies.TerminalThemes.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateThemeResponse
            func get(companyId: String, id: String) async throws(Adyen.Management.Failure) -> Adyen.Management.ThemeWithAssetDetails
            func update(
                companyId: String,
                id: String,
                _ request: AdyenManagementContracts1.Companies.TerminalThemes.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.UpdateThemeResponse
            func delete(companyId: String, id: String) async throws(Adyen.Management.Failure)
            func apply(companyId: String, id: String) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.TerminalThemes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "terminalThemes"
        HTTP.Query.form(AdyenManagementContracts1.Companies.TerminalThemes.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "terminalThemes"
        HTTP.Body.json(AdyenManagementContracts1.Companies.TerminalThemes.Request.Create.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/companies"
        \.companyId
        "terminalThemes"
        \.id
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/companies"
        \.companyId
        "terminalThemes"
        \.id
        HTTP.Body.json(AdyenManagementContracts1.Companies.TerminalThemes.Request.Update.self)
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/companies"
        \.companyId
        "terminalThemes"
        \.id
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Apply: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "terminalThemes"
        \.id
        "apply"
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes {
    public enum Request {}
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        public var page: Int32?
        public var search: String?

        public init(pageSize: Int32? = nil, page: Int32? = nil, search: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.search = search
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var mode: AdyenManagementContracts1.Companies.TerminalThemes.Request.Create.Mode
        public var name: String

        public init(mode: AdyenManagementContracts1.Companies.TerminalThemes.Request.Create.Mode, name: String) {
            self.mode = mode
            self.name = name
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var mode: AdyenManagementContracts1.Companies.TerminalThemes.Request.Update.Mode?
        public var name: String?

        public init(mode: AdyenManagementContracts1.Companies.TerminalThemes.Request.Update.Mode? = nil, name: String? = nil) {
            self.mode = mode
            self.name = name
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Request.Update.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts1.Companies.TerminalThemes.Request.Update {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}
