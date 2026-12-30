public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Balance.Control {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceTransferResponse: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("pspReference")
        public var pspReference: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, pspReference: String) {
            self.createdAt = createdAt
            self.pspReference = pspReference
        }
    }
}
