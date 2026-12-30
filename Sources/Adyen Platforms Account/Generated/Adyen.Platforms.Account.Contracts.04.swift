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
    public struct CloseStores: CloseStores.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.CloseStores.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CloseStores: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.CloseStores.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/closeStores"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.CloseStores.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsAccountContracts.API.CloseStores {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.CloseStores.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        public var stores: [String]

        public init(accountHolderCode: String, stores: [String]) {
            self.accountHolderCode = accountHolderCode
            self.stores = stores
        }
    }
}
