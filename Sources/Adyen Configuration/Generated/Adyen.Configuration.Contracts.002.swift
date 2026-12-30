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
    public struct TaxForms: TaxForms.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GetTaxFormResponse
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxForms: HTTP.Interface {}

extension AdyenConfigurationContracts.API.AccountHolders.TaxForms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/accountHolders"
        \.id
        "taxForms"
        HTTP.Query.form(AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery.self)
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxForms {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("formType")
        public var formType: AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery.FormType
        public var year: Int32
        @Named("legalEntityId")
        public var legalEntityId: String?

        public init(formType: AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery.FormType, year: Int32, legalEntityId: String? = nil) {
            self.formType = formType
            self.year = year
            self.legalEntityId = legalEntityId
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery.FormType {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.AccountHolders.TaxForms.Request.GetQuery {
    public enum FormType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case us1099k = "US1099k"
        case us1099nec = "US1099nec"
    }
}
