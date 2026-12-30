public import Adyen_Platforms_Account_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsAccountContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GetTaxForm: GetTaxForm.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.GetTaxForm.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GetTaxFormResponse
        }
    }
}

extension AdyenPlatformsAccountContracts.API.GetTaxForm: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.GetTaxForm.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/getTaxForm"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.GetTaxForm.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsAccountContracts.API.GetTaxForm {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.GetTaxForm.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("formType")
        public var formType: String
        public var year: Int32

        public init(accountHolderCode: String, formType: String, year: Int32) {
            self.accountHolderCode = accountHolderCode
            self.formType = formType
            self.year = year
        }
    }
}
