public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct AccountHolderTransactionList: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var accountHolderTransactionList: Adyen.Platforms.Fund.Path.AccountHolderTransactionList { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.AccountHolderTransactionList {
    public func list(
        accountHolderCode: String,
        transactionListsPerAccount: [Adyen.Platforms.Fund.TransactionListForAccount]? = nil,
        transactionStatuses: [AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List.TransactionStatuses]? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.AccountHolderTransactionListResponse {
        try await self.contract.accountHolderTransactionList.list(
            AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List(
                accountHolderCode: accountHolderCode,
                transactionListsPerAccount: transactionListsPerAccount,
                transactionStatuses: transactionStatuses
            )
        ).body
    }

    public func listReply(
        accountHolderCode: String,
        transactionListsPerAccount: [Adyen.Platforms.Fund.TransactionListForAccount]? = nil,
        transactionStatuses: [AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List.TransactionStatuses]? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.AccountHolderTransactionListResponse> {
        try await self.contract.accountHolderTransactionList.list(
            AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List(
                accountHolderCode: accountHolderCode,
                transactionListsPerAccount: transactionListsPerAccount,
                transactionStatuses: transactionStatuses
            )
        )
    }
}
