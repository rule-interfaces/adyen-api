public import Adyen_Configuration_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approve: Approve.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                balanceAccountId: String,
                _ headers: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunctionHeaders,
                _ request: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunction
            ) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "transferLimits/approve"
        HTTP.Header.record(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunction.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve {
    public enum RequestValues {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var wwwAuthenticate: String?

        public init(wwwAuthenticate: String? = nil) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("transferLimitIds")
        public var transferLimitIds: [String]

        public init(transferLimitIds: [String]) {
            self.transferLimitIds = transferLimitIds
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["WWW-Authenticate"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(wwwAuthenticate: values.wwwAuthenticate)
    }

    public var values: Values { .init(wwwAuthenticate: wwwAuthenticate) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Approve.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("WWW-Authenticate")
        public var wwwAuthenticate: String?

        public init(wwwAuthenticate: String? = nil) {
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}
