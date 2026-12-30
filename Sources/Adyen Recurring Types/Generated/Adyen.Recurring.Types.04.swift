import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisablePermitResult: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String?
        public var status: String?

        public init(pspReference: String? = nil, status: String? = nil) {
            self.pspReference = pspReference
            self.status = status
        }
    }
}
