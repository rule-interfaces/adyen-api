import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisbursementRepaymentInfoUpdate: Hashable, Sendable, JSON.Coded {
        @Named("basisPoints")
        public var basisPoints: Int32?
        @Named("updateDescription")
        public var updateDescription: String?

        public init(basisPoints: Int32? = nil, updateDescription: String? = nil) {
            self.basisPoints = basisPoints
            self.updateDescription = updateDescription
        }
    }
}
