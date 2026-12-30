public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts2.Merchants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayoutSettings: PayoutSettings.Interface, Sendable {
        public protocol Interface {
            func list(merchantId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettingsResponse
            func create(merchantId: String, _ request: AdyenManagementContracts2.Merchants.PayoutSettings.Request.Create) async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettings
            func get(merchantId: String, payoutSettingsId: String) async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettings
            func update(
                merchantId: String,
                payoutSettingsId: String,
                _ request: AdyenManagementContracts2.Merchants.PayoutSettings.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.PayoutSettings
            func delete(merchantId: String, payoutSettingsId: String) async throws(Adyen.Management.Failure)
        }
    }
}

extension AdyenManagementContracts2.Merchants.PayoutSettings: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.PayoutSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "payoutSettings"
    }
}

extension AdyenManagementContracts2.Merchants.PayoutSettings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/merchants"
        \.merchantId
        "payoutSettings"
        HTTP.Body.json(AdyenManagementContracts2.Merchants.PayoutSettings.Request.Create.self)
    }
}

extension AdyenManagementContracts2.Merchants.PayoutSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/merchants"
        \.merchantId
        "payoutSettings"
        \.payoutSettingsId
    }
}

extension AdyenManagementContracts2.Merchants.PayoutSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "payoutSettings"
        \.payoutSettingsId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.PayoutSettings.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.PayoutSettings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/merchants"
        \.merchantId
        "payoutSettings"
        \.payoutSettingsId
    }
}

extension AdyenManagementContracts2.Merchants.PayoutSettings {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.PayoutSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("transferInstrumentId")
        public var transferInstrumentId: String
        public var enabled: Bool?
        @Named("enabledFromDate")
        public var enabledFromDate: String?

        public init(transferInstrumentId: String, enabled: Bool? = nil, enabledFromDate: String? = nil) {
            self.transferInstrumentId = transferInstrumentId
            self.enabled = enabled
            self.enabledFromDate = enabledFromDate
        }
    }
}

extension AdyenManagementContracts2.Merchants.PayoutSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
