public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardOrder: Hashable, Sendable, JSON.Coded {
        @Named("beginDate")
        public var beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("cardManufacturingProfileId")
        public var cardManufacturingProfileId: String?
        @Named("closedDate")
        public var closedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lockDate")
        public var lockDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("serviceCenter")
        public var serviceCenter: String?
        public var status: Adyen.Configuration.CardOrder.Status?

        public init(
            beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cardManufacturingProfileId: String? = nil,
            closedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lockDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serviceCenter: String? = nil,
            status: Adyen.Configuration.CardOrder.Status? = nil
        ) {
            self.beginDate = beginDate
            self.cardManufacturingProfileId = cardManufacturingProfileId
            self.closedDate = closedDate
            self.endDate = endDate
            self.id = id
            self.lockDate = lockDate
            self.serviceCenter = serviceCenter
            self.status = status
        }
    }
}

extension Adyen.Configuration.CardOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "closed": .closed
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "closed"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.CardOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case other(String)
    }
}
