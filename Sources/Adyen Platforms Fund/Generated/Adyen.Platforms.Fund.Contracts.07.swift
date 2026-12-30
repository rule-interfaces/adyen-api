public import Adyen_Platforms_Fund_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsFundContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetupBeneficiary: SetupBeneficiary.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsFundContracts.API.SetupBeneficiary.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.SetupBeneficiaryResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.SetupBeneficiary: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.SetupBeneficiary.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/setupBeneficiary"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.SetupBeneficiary.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.SetupBeneficiaryResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.SetupBeneficiaryResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.SetupBeneficiary {
    public enum RequestValues {}
}

extension AdyenPlatformsFundContracts.API.SetupBeneficiary.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("destinationAccountCode")
        public var destinationAccountCode: String
        @Named("sourceAccountCode")
        public var sourceAccountCode: String
        @Named("merchantReference")
        public var merchantReference: String?

        public init(destinationAccountCode: String, sourceAccountCode: String, merchantReference: String? = nil) {
            self.destinationAccountCode = destinationAccountCode
            self.sourceAccountCode = sourceAccountCode
            self.merchantReference = merchantReference
        }
    }
}
