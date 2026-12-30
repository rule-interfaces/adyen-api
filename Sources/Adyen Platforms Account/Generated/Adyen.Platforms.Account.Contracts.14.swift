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
    public struct GetUploadedDocuments: GetUploadedDocuments.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.GetUploadedDocuments.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GetUploadedDocumentsResponse
        }
    }
}

extension AdyenPlatformsAccountContracts.API.GetUploadedDocuments: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.GetUploadedDocuments.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/getUploadedDocuments"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.GetUploadedDocuments.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsAccountContracts.API.GetUploadedDocuments {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.GetUploadedDocuments.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        @Named("shareholderCode")
        public var shareholderCode: String?

        public init(accountHolderCode: String, bankAccountUuid: String? = nil, shareholderCode: String? = nil) {
            self.accountHolderCode = accountHolderCode
            self.bankAccountUuid = bankAccountUuid
            self.shareholderCode = shareholderCode
        }
    }
}
