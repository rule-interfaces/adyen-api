public import Adyen_Configuration_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Configuration.Path.BalanceAccount {
    public struct TransferLimits: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balanceAccountId: String
    }
}

extension Adyen.Configuration.Path.BalanceAccount {
    public var transferLimits: Adyen.Configuration.Path.BalanceAccount.TransferLimits { .init(contract: contract, balanceAccountId: balanceAccountId) }
}

extension Adyen.Configuration.Path.BalanceAccount.TransferLimits {
    public func list(
        scope: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.ListQuery.Scope? = nil,
        transferType: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.ListQuery.TransferType? = nil,
        status: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.ListQuery.Status? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimitListResponse {
        try await self.contract.balanceAccounts.transferLimits.list(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.ListQuery(scope: scope, transferType: transferType, status: status)
        )
    }

    public func create(
        amount: Adyen.Configuration.Amount,
        scope: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.Create.Scope,
        transferType: AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.Create.TransferType,
        endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        reference: String? = nil,
        scaInformation: Adyen.Configuration.CreateScaInformation? = nil,
        startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        wwwAuthenticate: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimit {
        try await self.contract.balanceAccounts.transferLimits.create(
            balanceAccountId: self.balanceAccountId,
            AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.CreateHeaders(wwwAuthenticate: wwwAuthenticate),
            AdyenConfigurationContracts.API.BalanceAccounts.TransferLimits.Request.Create(
                amount: amount,
                scope: scope,
                transferType: transferType,
                endsAt: endsAt,
                reference: reference,
                scaInformation: scaInformation,
                startsAt: startsAt
            )
        )
    }
}
