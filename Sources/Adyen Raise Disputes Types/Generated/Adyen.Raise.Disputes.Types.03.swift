import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeResponse: Hashable, Sendable, JSON.Coded {
        @Named("transactionId")
        public var transactionId: String
        public var type: String
        public var arn: String?
        @Named("cancelledInfo")
        public var cancelledInfo: Adyen.Raise.Disputes.CancelledInfo?
        public var description: String?
        @Named("disputedAmount")
        public var disputedAmount: Adyen.Raise.Disputes.Amount?
        @Named("duplicateInfo")
        public var duplicateInfo: Adyen.Raise.Disputes.DuplicateInfo?
        @Named("fraudInfo")
        public var fraudInfo: Adyen.Raise.Disputes.FraudInfo?
        public var id: String?
        @Named("notAsDescribedInfo")
        public var notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfo?
        @Named("notDeliveredInfo")
        public var notDeliveredInfo: Adyen.Raise.Disputes.NotDeliveredInfo?
        @Named("otherInfo")
        public var otherInfo: Adyen.Raise.Disputes.OtherInfo?
        public var status: Adyen.Raise.Disputes.DisputeResponse.Status?

        @inline(never)
        public init(
            transactionId: String,
            type: String,
            arn: String? = nil,
            cancelledInfo: Adyen.Raise.Disputes.CancelledInfo? = nil,
            description: String? = nil,
            disputedAmount: Adyen.Raise.Disputes.Amount? = nil,
            duplicateInfo: Adyen.Raise.Disputes.DuplicateInfo? = nil,
            fraudInfo: Adyen.Raise.Disputes.FraudInfo? = nil,
            id: String? = nil,
            notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfo? = nil,
            notDeliveredInfo: Adyen.Raise.Disputes.NotDeliveredInfo? = nil,
            otherInfo: Adyen.Raise.Disputes.OtherInfo? = nil,
            status: Adyen.Raise.Disputes.DisputeResponse.Status? = nil
        ) {
            self.transactionId = transactionId
            self.type = type
            self.arn = arn
            self.cancelledInfo = cancelledInfo
            self.description = description
            self.disputedAmount = disputedAmount
            self.duplicateInfo = duplicateInfo
            self.fraudInfo = fraudInfo
            self.id = id
            self.notAsDescribedInfo = notAsDescribedInfo
            self.notDeliveredInfo = notDeliveredInfo
            self.otherInfo = otherInfo
            self.status = status
        }
    }
}

extension Adyen.Raise.Disputes.DisputeResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "submitted": .submitted
            case "chargeback": .chargeback
            case "secondPresentment": .secondPresentment
            case "won": .won
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .submitted: "submitted"
        case .chargeback: "chargeback"
        case .secondPresentment: "secondPresentment"
        case .won: "won"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.DisputeResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case submitted
        case chargeback
        case secondPresentment
        case won
        case closed
        case other(String)
    }
}
