public import Adyen_Configuration_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cardorders: Cardorders.Interface, Sendable {
        public protocol Interface {
            var items: AdyenConfigurationContracts.API.Cardorders.Items { get }
            func list(_ query: AdyenConfigurationContracts.API.Cardorders.Request.ListQuery) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedGetCardOrderResponse
        }
    }
}

extension AdyenConfigurationContracts.API.Cardorders: HTTP.Interface {}

extension AdyenConfigurationContracts.API.Cardorders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/cardorders"
        HTTP.Query.form(AdyenConfigurationContracts.API.Cardorders.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.Cardorders {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.Cardorders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        @Named("cardManufacturingProfileId")
        public var cardManufacturingProfileId: String?
        public var status: String?
        @Named("txVariantCode")
        public var txVariantCode: String?
        @Named("createdSince")
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdUntil")
        public var createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lockedSince")
        public var lockedSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lockedUntil")
        public var lockedUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("serviceCenter")
        public var serviceCenter: String?
        public var offset: Int32?
        public var limit: Int32?

        public init(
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
        ) {
            self.id = id
            self.cardManufacturingProfileId = cardManufacturingProfileId
            self.status = status
            self.txVariantCode = txVariantCode
            self.createdSince = createdSince
            self.createdUntil = createdUntil
            self.lockedSince = lockedSince
            self.lockedUntil = lockedUntil
            self.serviceCenter = serviceCenter
            self.offset = offset
            self.limit = limit
        }
    }
}
