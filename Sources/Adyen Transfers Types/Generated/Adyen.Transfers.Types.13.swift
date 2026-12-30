import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnTransferResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var reference: String?
        public var status: Adyen.Transfers.ReturnTransferResponse.Status?
        @Named("transferId")
        public var transferId: String?

        public init(id: String? = nil, reference: String? = nil, status: Adyen.Transfers.ReturnTransferResponse.Status? = nil, transferId: String? = nil) {
            self.id = id
            self.reference = reference
            self.status = status
            self.transferId = transferId
        }
    }
}

extension Adyen.Transfers.ReturnTransferResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Authorised": .authorised
            case "Declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "Authorised"
        case .declined: "Declined"
        case .other(let value): value
        }
    }
}

extension Adyen.Transfers.ReturnTransferResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case declined
        case other(String)
    }
}
