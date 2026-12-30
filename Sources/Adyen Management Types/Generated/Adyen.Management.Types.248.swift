import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("requestorId")
        public var requestorId: String?

        public init(requestorId: String? = nil) {
            self.requestorId = requestorId
        }
    }
}
