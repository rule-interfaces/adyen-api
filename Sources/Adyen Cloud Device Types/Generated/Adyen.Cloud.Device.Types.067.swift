import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaleToIssuerData: Hashable, Sendable, JSON.Coded {
        @Named("StatementReference")
        public var statementReference: String?

        public init(statementReference: String? = nil) {
            self.statementReference = statementReference
        }
    }
}
