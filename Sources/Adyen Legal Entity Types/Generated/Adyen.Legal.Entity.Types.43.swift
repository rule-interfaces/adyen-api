import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BirthData: Hashable, Sendable, JSON.Coded {
        @Named("dateOfBirth")
        public var dateOfBirth: String?

        public init(dateOfBirth: String? = nil) {
            self.dateOfBirth = dateOfBirth
        }
    }
}
