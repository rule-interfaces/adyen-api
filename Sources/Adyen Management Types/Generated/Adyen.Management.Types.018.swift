public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalTerminalAction: Hashable, Sendable, JSON.Coded {
        @Named("actionType")
        public var actionType: String?
        public var config: String?
        @Named("confirmedAt")
        public var confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var result: String?
        @Named("scheduledAt")
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        @Named("terminalId")
        public var terminalId: String?

        public init(
            actionType: String? = nil,
            config: String? = nil,
            confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            result: String? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil,
            terminalId: String? = nil
        ) {
            self.actionType = actionType
            self.config = config
            self.confirmedAt = confirmedAt
            self.id = id
            self.result = result
            self.scheduledAt = scheduledAt
            self.status = status
            self.terminalId = terminalId
        }
    }
}
