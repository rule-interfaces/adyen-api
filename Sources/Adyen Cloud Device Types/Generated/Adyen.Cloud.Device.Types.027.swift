import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaleToPOIResponse: Hashable, Sendable, JSON.Coded {
        @Named("MessageHeader")
        public var messageHeader: Adyen.Cloud.Device.MessageHeader
        @Named("BalanceInquiryResponse")
        public var balanceInquiryResponse: Adyen.Cloud.Device.BalanceInquiryResponse?
        @Named("CardAcquisitionResponse")
        public var cardAcquisitionResponse: Adyen.Cloud.Device.CardAcquisitionResponse?
        @Named("AdminResponse")
        public var adminResponse: Adyen.Cloud.Device.AdminResponse?
        @Named("DiagnosisResponse")
        public var diagnosisResponse: Adyen.Cloud.Device.DiagnosisResponse?
        @Named("DisplayResponse")
        public var displayResponse: Adyen.Cloud.Device.DisplayResponse?
        @Named("EnableServiceResponse")
        public var enableServiceResponse: Adyen.Cloud.Device.EnableServiceResponse?
        @Named("GetTotalsResponse")
        public var getTotalsResponse: Adyen.Cloud.Device.GetTotalsResponse?
        @Named("InputResponse")
        public var inputResponse: Adyen.Cloud.Device.InputResponse?
        @Named("LoginResponse")
        public var loginResponse: Adyen.Cloud.Device.LoginResponse?
        @Named("LogoutResponse")
        public var logoutResponse: Adyen.Cloud.Device.LogoutResponse?
        @Named("LoyaltyResponse")
        public var loyaltyResponse: Adyen.Cloud.Device.LoyaltyResponse?
        @Named("PaymentResponse")
        public var paymentResponse: Adyen.Cloud.Device.PaymentResponse?
        @Named("PrintResponse")
        public var printResponse: Adyen.Cloud.Device.PrintResponse?
        @Named("CardReaderAPDUResponse")
        public var cardReaderApduResponse: Adyen.Cloud.Device.CardReaderAPDUResponse?
        @Named("ReconciliationResponse")
        public var reconciliationResponse: Adyen.Cloud.Device.ReconciliationResponse?
        @Named("ReversalResponse")
        public var reversalResponse: Adyen.Cloud.Device.ReversalResponse?
        @Named("StoredValueResponse")
        public var storedValueResponse: Adyen.Cloud.Device.StoredValueResponse?
        @Named("TransactionStatusResponse")
        public var transactionStatusResponse: Adyen.Cloud.Device.TransactionStatusResponse?

        @inline(never)
        public init(
            messageHeader: Adyen.Cloud.Device.MessageHeader,
            balanceInquiryResponse: Adyen.Cloud.Device.BalanceInquiryResponse? = nil,
            cardAcquisitionResponse: Adyen.Cloud.Device.CardAcquisitionResponse? = nil,
            adminResponse: Adyen.Cloud.Device.AdminResponse? = nil,
            diagnosisResponse: Adyen.Cloud.Device.DiagnosisResponse? = nil,
            displayResponse: Adyen.Cloud.Device.DisplayResponse? = nil,
            enableServiceResponse: Adyen.Cloud.Device.EnableServiceResponse? = nil,
            getTotalsResponse: Adyen.Cloud.Device.GetTotalsResponse? = nil,
            inputResponse: Adyen.Cloud.Device.InputResponse? = nil,
            loginResponse: Adyen.Cloud.Device.LoginResponse? = nil,
            logoutResponse: Adyen.Cloud.Device.LogoutResponse? = nil,
            loyaltyResponse: Adyen.Cloud.Device.LoyaltyResponse? = nil,
            paymentResponse: Adyen.Cloud.Device.PaymentResponse? = nil,
            printResponse: Adyen.Cloud.Device.PrintResponse? = nil,
            cardReaderApduResponse: Adyen.Cloud.Device.CardReaderAPDUResponse? = nil,
            reconciliationResponse: Adyen.Cloud.Device.ReconciliationResponse? = nil,
            reversalResponse: Adyen.Cloud.Device.ReversalResponse? = nil,
            storedValueResponse: Adyen.Cloud.Device.StoredValueResponse? = nil,
            transactionStatusResponse: Adyen.Cloud.Device.TransactionStatusResponse? = nil
        ) {
            self.messageHeader = messageHeader
            self.balanceInquiryResponse = balanceInquiryResponse
            self.cardAcquisitionResponse = cardAcquisitionResponse
            self.adminResponse = adminResponse
            self.diagnosisResponse = diagnosisResponse
            self.displayResponse = displayResponse
            self.enableServiceResponse = enableServiceResponse
            self.getTotalsResponse = getTotalsResponse
            self.inputResponse = inputResponse
            self.loginResponse = loginResponse
            self.logoutResponse = logoutResponse
            self.loyaltyResponse = loyaltyResponse
            self.paymentResponse = paymentResponse
            self.printResponse = printResponse
            self.cardReaderApduResponse = cardReaderApduResponse
            self.reconciliationResponse = reconciliationResponse
            self.reversalResponse = reversalResponse
            self.storedValueResponse = storedValueResponse
            self.transactionStatusResponse = transactionStatusResponse
        }
    }
}
