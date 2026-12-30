import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredefinedContent: Hashable, Sendable, JSON.Coded {
        @Named("ReferenceID")
        public var referenceId: String
        @Named("Language")
        public var language: String?

        public init(referenceId: String, language: String? = nil) {
            self.referenceId = referenceId
            self.language = language
        }
    }
}
