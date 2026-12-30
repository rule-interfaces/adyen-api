import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EbtResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("fnaNumber")
        public var fnaNumber: String?

        public init(fnaNumber: String? = nil) {
            self.fnaNumber = fnaNumber
        }
    }
}
