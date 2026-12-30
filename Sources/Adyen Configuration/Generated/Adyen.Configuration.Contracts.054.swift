public import Adyen_Configuration_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Configuration.Path {
    public struct Cardorders: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var cardorders: Adyen.Configuration.Path.Cardorders { .init(contract: contract) }
}

extension Adyen.Configuration.Path.Cardorders {
    public func list(
        id: String? = nil,
        cardManufacturingProfileId: String? = nil,
        status: String? = nil,
        txVariantCode: String? = nil,
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lockedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lockedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        serviceCenter: String? = nil,
        offset: Int32? = nil,
        limit: Int32? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedGetCardOrderResponse {
        try await self.contract.cardorders.list(
            AdyenConfigurationContracts.API.Cardorders.Request.ListQuery(
                id: id,
                cardManufacturingProfileId: cardManufacturingProfileId,
                status: status,
                txVariantCode: txVariantCode,
                createdSince: createdSince,
                createdUntil: createdUntil,
                lockedSince: lockedSince,
                lockedUntil: lockedUntil,
                serviceCenter: serviceCenter,
                offset: offset,
                limit: limit
            )
        )
    }
}
