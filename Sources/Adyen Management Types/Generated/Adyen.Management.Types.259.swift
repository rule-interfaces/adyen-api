import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalActionScheduleDetail: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("terminalId")
        public var terminalId: String?

        public init(id: String? = nil, terminalId: String? = nil) {
            self.id = id
            self.terminalId = terminalId
        }
    }
}
