import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identity: Hashable, Sendable, JSON.Coded {
        @Named("fullLegalName")
        public var fullLegalName: String
        public var name: String

        public init(fullLegalName: String, name: String) {
            self.fullLegalName = fullLegalName
            self.name = name
        }
    }
}
