import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EFTAccountIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public var branch: String
        public var institution: String

        public init(accountNumber: String, branch: String, institution: String) {
            self.accountNumber = accountNumber
            self.branch = branch
            self.institution = institution
        }
    }
}
