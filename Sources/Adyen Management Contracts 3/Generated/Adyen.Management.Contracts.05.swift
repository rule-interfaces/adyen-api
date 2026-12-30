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

extension AdyenManagementContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var terminalLogos: AdyenManagementContracts3.Stores.TerminalLogos { get }
            var terminalSettings: AdyenManagementContracts3.Stores.TerminalSettings { get }
            var terminalThemes: AdyenManagementContracts3.Stores.TerminalThemes { get }
            func list(_ query: AdyenManagementContracts3.Stores.Request.ListQuery) async throws(Adyen.Management.Failure) -> Adyen.Management.ListStoresResponse
            func create(_ request: AdyenManagementContracts3.Stores.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.Store
            func get(storeId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Store
            func update(storeId: String, _ request: AdyenManagementContracts3.Stores.Request.Update) async throws(Adyen.Management.Failure) -> Adyen.Management.Store
        }
    }
}

extension AdyenManagementContracts3.Stores: HTTP.Interface {}

extension AdyenManagementContracts3.Stores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/stores"
        HTTP.Query.form(AdyenManagementContracts3.Stores.Request.ListQuery.self)
    }
}

extension AdyenManagementContracts3.Stores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/stores"
        HTTP.Body.json(AdyenManagementContracts3.Stores.Request.Create.self)
    }
}

extension AdyenManagementContracts3.Stores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/stores"
        \.storeId
    }
}

extension AdyenManagementContracts3.Stores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/stores"
        \.storeId
        HTTP.Body.json(AdyenManagementContracts3.Stores.Request.Update.self)
    }
}

extension AdyenManagementContracts3.Stores {
    public enum Request {}
}

extension AdyenManagementContracts3.Stores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?
        public var reference: String?
        @Named("merchantId")
        public var merchantId: String?

        public init(pageNumber: Int32? = nil, pageSize: Int32? = nil, reference: String? = nil, merchantId: String? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.reference = reference
            self.merchantId = merchantId
        }
    }
}

extension AdyenManagementContracts3.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Management.StoreLocation
        public var description: String
        @Named("merchantId")
        public var merchantId: String
        @Named("phoneNumber")
        public var phoneNumber: String
        @Named("shopperStatement")
        public var shopperStatement: String
        @Named("businessLineIds")
        public var businessLineIds: [String]?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("localizedInformation")
        public var localizedInformation: Adyen.Management.LocalizedInformation?
        public var reference: String?
        @Named("splitConfiguration")
        public var splitConfiguration: Adyen.Management.StoreSplitConfiguration?
        @Named("subMerchantData")
        public var subMerchantData: Adyen.Management.SubMerchantData?

        public init(
            address: Adyen.Management.StoreLocation,
            description: String,
            merchantId: String,
            phoneNumber: String,
            shopperStatement: String,
            businessLineIds: [String]? = nil,
            externalReferenceId: String? = nil,
            localizedInformation: Adyen.Management.LocalizedInformation? = nil,
            reference: String? = nil,
            splitConfiguration: Adyen.Management.StoreSplitConfiguration? = nil,
            subMerchantData: Adyen.Management.SubMerchantData? = nil
        ) {
            self.address = address
            self.description = description
            self.merchantId = merchantId
            self.phoneNumber = phoneNumber
            self.shopperStatement = shopperStatement
            self.businessLineIds = businessLineIds
            self.externalReferenceId = externalReferenceId
            self.localizedInformation = localizedInformation
            self.reference = reference
            self.splitConfiguration = splitConfiguration
            self.subMerchantData = subMerchantData
        }
    }
}

extension AdyenManagementContracts3.Stores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Management.UpdatableAddress?
        @Named("businessLineIds")
        public var businessLineIds: [String]?
        public var description: String?
        @Named("externalReferenceId")
        public var externalReferenceId: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("splitConfiguration")
        public var splitConfiguration: Adyen.Management.StoreSplitConfiguration?
        public var status: AdyenManagementContracts3.Stores.Request.Update.Status?
        @Named("subMerchantData")
        public var subMerchantData: Adyen.Management.SubMerchantData?

        public init(
            address: Adyen.Management.UpdatableAddress? = nil,
            businessLineIds: [String]? = nil,
            description: String? = nil,
            externalReferenceId: String? = nil,
            phoneNumber: String? = nil,
            splitConfiguration: Adyen.Management.StoreSplitConfiguration? = nil,
            status: AdyenManagementContracts3.Stores.Request.Update.Status? = nil,
            subMerchantData: Adyen.Management.SubMerchantData? = nil
        ) {
            self.address = address
            self.businessLineIds = businessLineIds
            self.description = description
            self.externalReferenceId = externalReferenceId
            self.phoneNumber = phoneNumber
            self.splitConfiguration = splitConfiguration
            self.status = status
            self.subMerchantData = subMerchantData
        }
    }
}

extension AdyenManagementContracts3.Stores.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "closed": .closed
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .closed: "closed"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension AdyenManagementContracts3.Stores.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case other(String)
    }
}
