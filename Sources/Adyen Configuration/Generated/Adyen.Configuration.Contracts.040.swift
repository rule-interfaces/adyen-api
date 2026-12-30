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
import JSON

extension AdyenConfigurationContracts.API.BalancePlatforms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayoutSchedules: PayoutSchedules.Interface, Sendable {
        public protocol Interface {
            func list(
                balancePlatformId: String,
                _ query: AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalancePlatformConfigurations
            func get(balancePlatformId: String, id: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BalancePlatformConfiguration
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "payoutSchedules"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "payoutSchedules"
        \.id
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalancePlatforms.PayoutSchedules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("countryCode")
        public var countryCode: String?
        public var currency: String?

        public init(countryCode: String? = nil, currency: String? = nil) {
            self.countryCode = countryCode
            self.currency = currency
        }
    }
}
