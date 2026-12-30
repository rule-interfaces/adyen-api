import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitScaAssociationResponse: Hashable, Sendable, JSON.Coded {
        @Named("scaAssociations")
        public var scaAssociations: [Adyen.Configuration.Association]

        public init(scaAssociations: [Adyen.Configuration.Association]) {
            self.scaAssociations = scaAssociations
        }
    }
}
