import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unreferenced: Hashable, Sendable, JSON.Coded {
        @Named("enableUnreferencedRefunds")
        public var enableUnreferencedRefunds: Bool?

        public init(enableUnreferencedRefunds: Bool? = nil) {
            self.enableUnreferencedRefunds = enableUnreferencedRefunds
        }
    }
}
