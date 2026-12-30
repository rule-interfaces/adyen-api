public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScaDevices: ScaDevices.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenConfigurationContracts.API.ScaDevices.Request.Create) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BeginScaDeviceRegistrationResponse
            func update(
                deviceId: String,
                _ request: AdyenConfigurationContracts.API.ScaDevices.Request.Update
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.FinishScaDeviceRegistrationResponse
            func delete(deviceId: String) async throws(Adyen.Configuration.Failure)
            func createScaAssociation(
                deviceId: String,
                _ request: AdyenConfigurationContracts.API.ScaDevices.Request.CreateScaAssociation
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SubmitScaAssociationResponse
        }
    }
}

extension AdyenConfigurationContracts.API.ScaDevices: HTTP.Interface {}

extension AdyenConfigurationContracts.API.ScaDevices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/scaDevices"
        HTTP.Body.json(AdyenConfigurationContracts.API.ScaDevices.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.ScaDevices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/scaDevices"
        \.deviceId
        HTTP.Body.json(AdyenConfigurationContracts.API.ScaDevices.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.ScaDevices.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/scaDevices"
        \.deviceId
    }
}

extension AdyenConfigurationContracts.API.ScaDevices.CreateScaAssociation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/scaDevices"
        \.deviceId
        "scaAssociations"
        HTTP.Body.json(AdyenConfigurationContracts.API.ScaDevices.Request.CreateScaAssociation.self)
    }
}

extension AdyenConfigurationContracts.API.ScaDevices {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.ScaDevices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("sdkOutput")
        public var sdkOutput: String

        public init(name: String, sdkOutput: String) {
            self.name = name
            self.sdkOutput = sdkOutput
        }
    }
}

extension AdyenConfigurationContracts.API.ScaDevices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("sdkOutput")
        public var sdkOutput: String

        public init(sdkOutput: String) {
            self.sdkOutput = sdkOutput
        }
    }
}

extension AdyenConfigurationContracts.API.ScaDevices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScaAssociation: Hashable, Sendable, JSON.Coded {
        public var entities: [Adyen.Configuration.ScaEntity]

        public init(entities: [Adyen.Configuration.ScaEntity]) {
            self.entities = entities
        }
    }
}
