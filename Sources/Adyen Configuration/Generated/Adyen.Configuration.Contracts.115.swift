public import Adyen_Configuration_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Configuration.Path.BalancePlatform {
    public struct TransferLimits: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public var transferLimits: Adyen.Configuration.Path.BalancePlatform.TransferLimits { .init(contract: contract, balancePlatformId: balancePlatformId) }
}

extension Adyen.Configuration.Path.BalancePlatform.TransferLimits {
    public func list(
        scope: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Scope? = nil,
        transferType: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.TransferType? = nil,
        status: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery.Status? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimitListResponse {
        try await self.contract.balancePlatforms.transferLimits.list(
            balancePlatformId: self.balancePlatformId,
            AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.ListQuery(scope: scope, transferType: transferType, status: status)
        )
    }

    public func create(
        amount: Adyen.Configuration.Amount,
        scope: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.Scope,
        transferType: AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create.TransferType,
        endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        reference: String? = nil,
        scaInformation: Adyen.Configuration.CreateScaInformation? = nil,
        startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransferLimit {
        try await self.contract.balancePlatforms.transferLimits.create(
            balancePlatformId: self.balancePlatformId,
            AdyenConfigurationContracts.API.BalancePlatforms.TransferLimits.Request.Create(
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
