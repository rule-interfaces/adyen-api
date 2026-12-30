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

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Current: Current.Interface, Sendable {
        public protocol Interface {
            func list(
                balanceAccountId: String,
                _ query: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimitListResponse
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "transferLimits/current"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scope: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.Scope?
        @Named("transferType")
        public var transferType: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.TransferType?

        public init(
            scope: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.Scope? = nil,
            transferType: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.TransferType? = nil
        ) {
            self.scope = scope
            self.transferType = transferType
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery.TransferType {
    public var description: String { rawValue }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perDay
        case perTransaction
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Current.Request.ListQuery {
    public enum TransferType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case instant
        case all
    }
}
