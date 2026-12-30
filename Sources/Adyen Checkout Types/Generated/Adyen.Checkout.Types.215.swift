import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Agency: Hashable, Sendable, JSON.Coded {
        @Named("invoiceNumber")
        public var invoiceNumber: String?
        @Named("planName")
        public var planName: String?

        public init(invoiceNumber: String? = nil, planName: String? = nil) {
            self.invoiceNumber = invoiceNumber
            self.planName = planName
        }
    }
}
