import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Referenced: Hashable, Sendable, JSON.Coded {
        @Named("enableStandaloneRefunds")
        public var enableStandaloneRefunds: Bool?

        public init(enableStandaloneRefunds: Bool? = nil) {
            self.enableStandaloneRefunds = enableStandaloneRefunds
        }
    }
}
