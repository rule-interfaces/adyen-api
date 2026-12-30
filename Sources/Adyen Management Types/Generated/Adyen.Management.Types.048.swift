import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalInstructions: Hashable, Sendable, JSON.Coded {
        @Named("adyenAppRestart")
        public var adyenAppRestart: Bool?

        public init(adyenAppRestart: Bool? = nil) {
            self.adyenAppRestart = adyenAppRestart
        }
    }
}
