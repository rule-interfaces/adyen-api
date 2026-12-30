public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.RegisteredDevices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Associations: Associations.Interface, Sendable {
        public protocol Interface {
            func create(
                deviceId: String,
                _ request: AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Create
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AssociationInitiateResponse
            func update(
                deviceId: String,
                _ request: AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AssociationFinaliseResponse
        }
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations: HTTP.Interface {}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/registeredDevices"
        \.deviceId
        "associations"
        HTTP.Body.json(AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/registeredDevices"
        \.deviceId
        "associations"
        HTTP.Body.json(AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        public let type: AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Create.TypeValue

        public init(ids: [String]) {
            self.ids = ids
            self.type = .paymentInstrument
        }

        private init(ids: [String], type: AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Create.TypeValue) {
            self.ids = ids
            self.type = type
        }
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ids: [String]
        @Named("strongCustomerAuthentication")
        public var strongCustomerAuthentication: Adyen.Configuration.AssociationDelegatedAuthenticationData
        public let type: AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Update.TypeValue

        public init(ids: [String], strongCustomerAuthentication: Adyen.Configuration.AssociationDelegatedAuthenticationData) {
            self.ids = ids
            self.strongCustomerAuthentication = strongCustomerAuthentication
            self.type = .paymentInstrument
        }

        private init(
            ids: [String],
            strongCustomerAuthentication: Adyen.Configuration.AssociationDelegatedAuthenticationData,
            type: AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Update.TypeValue
        ) {
            self.ids = ids
            self.strongCustomerAuthentication = strongCustomerAuthentication
            self.type = type
        }
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentInstrument = "PaymentInstrument"
    }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paymentInstrument = "PaymentInstrument"
    }
}
