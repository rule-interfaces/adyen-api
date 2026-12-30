import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoncardUpdateInfo: Hashable, Sendable, JSON.Coded {
        @Named("terminalId")
        public var terminalId: String?

        public init(terminalId: String? = nil) {
            self.terminalId = terminalId
        }
    }
}
