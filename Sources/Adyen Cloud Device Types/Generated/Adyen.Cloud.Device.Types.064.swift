public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionIDType: Hashable, Sendable, JSON.Coded {
        @Named("TransactionID")
        public var transactionId: String
        @Named("TimeStamp")
        public var timeStamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(transactionId: String, timeStamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.transactionId = transactionId
            self.timeStamp = timeStamp
        }
    }
}
