public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648

extension Adyen.Platforms.Account.Path {
    public struct UploadDocument: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var uploadDocument: Adyen.Platforms.Account.Path.UploadDocument { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.UploadDocument {
    public func callAsFunction(
        documentContent: IETF.RFC.`4648`.Base64.Bytes,
        documentDetail: Adyen.Platforms.Account.DocumentDetail
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.UpdateAccountHolderResponse {
        try await self.contract.uploadDocument(AdyenPlatformsAccountContracts.API.UploadDocument.RequestValues.CallAsFunction(documentContent: documentContent, documentDetail: documentDetail)).body
    }

    public func reply(
        documentContent: IETF.RFC.`4648`.Base64.Bytes,
        documentDetail: Adyen.Platforms.Account.DocumentDetail
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.UpdateAccountHolderResponse> {
        try await self.contract.uploadDocument(AdyenPlatformsAccountContracts.API.UploadDocument.RequestValues.CallAsFunction(documentContent: documentContent, documentDetail: documentDetail))
    }
}
