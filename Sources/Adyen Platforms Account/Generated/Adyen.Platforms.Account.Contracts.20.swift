public import Adyen_Platforms_Account_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension AdyenPlatformsAccountContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadDocument: UploadDocument.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.UploadDocument.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.UpdateAccountHolderResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.UploadDocument: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.UploadDocument.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/uploadDocument"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.UploadDocument.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.UpdateAccountHolderResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.UpdateAccountHolderResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.UploadDocument {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.UploadDocument.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("documentContent")
        public var documentContent: IETF.RFC.`4648`.Base64.Bytes
        @Named("documentDetail")
        public var documentDetail: Adyen.Platforms.Account.DocumentDetail

        public init(documentContent: IETF.RFC.`4648`.Base64.Bytes, documentDetail: Adyen.Platforms.Account.DocumentDetail) {
            self.documentContent = documentContent
            self.documentDetail = documentDetail
        }
    }
}
