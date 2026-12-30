import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EbtInfo: Hashable, Sendable, JSON.Coded {
        @Named("fnaNumber")
        public var fnaNumber: String

        public init(fnaNumber: String) {
            self.fnaNumber = fnaNumber
        }
    }
}
