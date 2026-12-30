public import Adyen_Open_Banking_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension AdyenOpenBankingContracts.API.AccountVerification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reports: Reports.Interface, Sendable {
        public protocol Interface {
            func get(
                code: String
            ) async throws(Adyen.Open.Banking.Failure)
                -> HTTP.Reply.Message<AdyenOpenBankingContracts.API.AccountVerification.Reports.Reply.GetHeaders, Adyen.Open.Banking.AccountVerificationReportResponse>
        }
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Reports: HTTP.Interface {}

extension AdyenOpenBankingContracts.API.AccountVerification.Reports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "obgateway/v1/accountVerification/reports"
        \.code
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AdyenOpenBankingContracts.API.AccountVerification.Reports.Reply.GetHeaders>,
                HTTP.Reply.JSON<Adyen.Open.Banking.AccountVerificationReportResponse.Codec>
            >,
            Adyen.Open.Banking.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AdyenOpenBankingContracts.API.AccountVerification.Reports.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Adyen.Open.Banking.AccountVerificationReportResponse.coder)
            ),
            or: Adyen.Open.Banking.Failure.refusal
        )
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Reports {
    public enum Reply {}
}

extension AdyenOpenBankingContracts.API.AccountVerification.Reports.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xState: [String: String]?

        public init(xState: [String: String]? = nil) {
            self.xState = xState
        }
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Reports.Reply.GetHeaders {
    public static var names: [String] { ["X-State"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xState: values.xState)
    }

    public var values: Values { .init(xState: xState) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Reports.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-State")
        public var xState: [String: String]?

        public init(xState: [String: String]? = nil) {
            self.xState = xState
        }
    }
}
