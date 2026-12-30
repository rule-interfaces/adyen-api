public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ticket: Hashable, Sendable, JSON.Coded {
        @Named("issueAddress")
        public var issueAddress: String?
        @Named("issueDate")
        public var issueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var number: String?

        public init(issueAddress: String? = nil, issueDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, number: String? = nil) {
            self.issueAddress = issueAddress
            self.issueDate = issueDate
            self.number = number
        }
    }
}
