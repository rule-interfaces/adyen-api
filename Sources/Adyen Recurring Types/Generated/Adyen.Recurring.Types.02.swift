import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePermitResult: Hashable, Sendable, JSON.Coded {
        @Named("permitResultList")
        public var permitResultList: [Adyen.Recurring.PermitResult]?
        @Named("pspReference")
        public var pspReference: String?

        public init(permitResultList: [Adyen.Recurring.PermitResult]? = nil, pspReference: String? = nil) {
            self.permitResultList = permitResultList
            self.pspReference = pspReference
        }
    }
}
