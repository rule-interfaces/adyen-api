public import Adyen_Configuration_Types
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

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegisteredDevices: RegisteredDevices.Interface, Sendable {
        public protocol Interface {
            var associations: AdyenConfigurationContracts.API.RegisteredDevices.Associations { get }
            func list(_ query: AdyenConfigurationContracts.API.RegisteredDevices.Request.ListQuery) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SearchRegisteredDevicesResponse
            func create(_ request: AdyenConfigurationContracts.API.RegisteredDevices.Request.Create) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RegisterSCAResponse
            func update(
                deviceId: String,
                _ request: AdyenConfigurationContracts.API.RegisteredDevices.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RegisterSCAFinalResponse
            func delete(deviceId: String, _ query: AdyenConfigurationContracts.API.RegisteredDevices.Request.DeleteQuery) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices: HTTP.Interface {}

extension AdyenConfigurationContracts.API.RegisteredDevices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/registeredDevices"
        HTTP.Query.form(AdyenConfigurationContracts.API.RegisteredDevices.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/registeredDevices"
        HTTP.Body.json(AdyenConfigurationContracts.API.RegisteredDevices.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/registeredDevices"
        \.deviceId
        HTTP.Body.json(AdyenConfigurationContracts.API.RegisteredDevices.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/registeredDevices"
        \.deviceId
        HTTP.Query.form(AdyenConfigurationContracts.API.RegisteredDevices.Request.DeleteQuery.self)
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("pageSize")
        public var pageSize: Int32?

        public init(paymentInstrumentId: String, pageNumber: Int32? = nil, pageSize: Int32? = nil) {
            self.paymentInstrumentId = paymentInstrumentId
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String
        @Named("strongCustomerAuthentication")
        public var strongCustomerAuthentication: Adyen.Configuration.DelegatedAuthenticationData
        public var name: String?

        public init(paymentInstrumentId: String, strongCustomerAuthentication: Adyen.Configuration.DelegatedAuthenticationData, name: String? = nil) {
            self.paymentInstrumentId = paymentInstrumentId
            self.strongCustomerAuthentication = strongCustomerAuthentication
            self.name = name
        }
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String
        @Named("strongCustomerAuthentication")
        public var strongCustomerAuthentication: Adyen.Configuration.DelegatedAuthenticationData
        public var name: String?

        public init(paymentInstrumentId: String, strongCustomerAuthentication: Adyen.Configuration.DelegatedAuthenticationData, name: String? = nil) {
            self.paymentInstrumentId = paymentInstrumentId
            self.strongCustomerAuthentication = strongCustomerAuthentication
            self.name = name
        }
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String

        public init(paymentInstrumentId: String) {
            self.paymentInstrumentId = paymentInstrumentId
        }
    }
}
