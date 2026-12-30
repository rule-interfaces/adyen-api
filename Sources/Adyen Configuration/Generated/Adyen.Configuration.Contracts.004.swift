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

extension AdyenConfigurationContracts.API.AccountHolders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TaxFormSummary: TaxFormSummary.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary.Request.GetQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TaxFormSummaryResponse
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary: HTTP.Interface {}

extension AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/accountHolders"
        \.id
        "taxFormSummary"
        HTTP.Query.form(AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary.Request.GetQuery.self)
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxFormSummary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("formType")
        public var formType: String

        public init(formType: String) {
            self.formType = formType
        }
    }
}
