import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinancialReport: Hashable, Sendable, JSON.Coded {
        @Named("annualTurnover")
        public var annualTurnover: String?
        @Named("balanceSheetTotal")
        public var balanceSheetTotal: String?
        @Named("currencyOfFinancialData")
        public var currencyOfFinancialData: String?
        @Named("dateOfFinancialData")
        public var dateOfFinancialData: String?
        @Named("employeeCount")
        public var employeeCount: String?
        @Named("netAssets")
        public var netAssets: String?

        public init(
            annualTurnover: String? = nil,
            balanceSheetTotal: String? = nil,
            currencyOfFinancialData: String? = nil,
            dateOfFinancialData: String? = nil,
            employeeCount: String? = nil,
            netAssets: String? = nil
        ) {
            self.annualTurnover = annualTurnover
            self.balanceSheetTotal = balanceSheetTotal
            self.currencyOfFinancialData = currencyOfFinancialData
            self.dateOfFinancialData = dateOfFinancialData
            self.employeeCount = employeeCount
            self.netAssets = netAssets
        }
    }
}
