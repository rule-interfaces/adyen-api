public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectDebitInformation: Hashable, Sendable, JSON.Coded {
        @Named("dateOfSignature")
        public var dateOfSignature: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dueDate")
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("mandateId")
        public var mandateId: String?
        @Named("sequenceType")
        public var sequenceType: String?

        public init(
            dateOfSignature: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mandateId: String? = nil,
            sequenceType: String? = nil
        ) {
            self.dateOfSignature = dateOfSignature
            self.dueDate = dueDate
            self.mandateId = mandateId
            self.sequenceType = sequenceType
        }
    }
}
