import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaleToPOIRequest: Hashable, Sendable, JSON.Coded {
        @Named("MessageHeader")
        public var messageHeader: Adyen.Cloud.Device.MessageHeader
        @Named("AbortRequest")
        public var abortRequest: Adyen.Cloud.Device.AbortRequest?
        @Named("BalanceInquiryRequest")
        public var balanceInquiryRequest: Adyen.Cloud.Device.BalanceInquiryRequest?
        @Named("CardAcquisitionRequest")
        public var cardAcquisitionRequest: Adyen.Cloud.Device.CardAcquisitionRequest?
        @Named("AdminRequest")
        public var adminRequest: Adyen.Cloud.Device.AdminRequest?
        @Named("DiagnosisRequest")
        public var diagnosisRequest: Adyen.Cloud.Device.DiagnosisRequest?
        @Named("DisplayRequest")
        public var displayRequest: Adyen.Cloud.Device.DisplayRequest?
        @Named("EnableServiceRequest")
        public var enableServiceRequest: Adyen.Cloud.Device.EnableServiceRequest?
        @Named("EventNotification")
        public var eventNotification: Adyen.Cloud.Device.EventNotification?
        @Named("GetTotalsRequest")
        public var getTotalsRequest: Adyen.Cloud.Device.GetTotalsRequest?
        @Named("InputRequest")
        public var inputRequest: Adyen.Cloud.Device.InputRequest?
        @Named("InputUpdate")
        public var inputUpdate: Adyen.Cloud.Device.InputUpdate?
        @Named("LoginRequest")
        public var loginRequest: Adyen.Cloud.Device.LoginRequest?
        @Named("LogoutRequest")
        public var logoutRequest: Adyen.Cloud.Device.LogoutRequest?
        @Named("PaymentRequest")
        public var paymentRequest: Adyen.Cloud.Device.PaymentRequest?
        @Named("PrintRequest")
        public var printRequest: Adyen.Cloud.Device.PrintRequest?
        @Named("CardReaderAPDURequest")
        public var cardReaderApduRequest: Adyen.Cloud.Device.CardReaderAPDURequest?
        @Named("ReconciliationRequest")
        public var reconciliationRequest: Adyen.Cloud.Device.ReconciliationRequest?
        @Named("ReversalRequest")
        public var reversalRequest: Adyen.Cloud.Device.ReversalRequest?
        @Named("StoredValueRequest")
        public var storedValueRequest: Adyen.Cloud.Device.StoredValueRequest?
        @Named("TransactionStatusRequest")
        public var transactionStatusRequest: Adyen.Cloud.Device.TransactionStatusRequest?

        @inline(never)
        public init(
            messageHeader: Adyen.Cloud.Device.MessageHeader,
            abortRequest: Adyen.Cloud.Device.AbortRequest? = nil,
            balanceInquiryRequest: Adyen.Cloud.Device.BalanceInquiryRequest? = nil,
            cardAcquisitionRequest: Adyen.Cloud.Device.CardAcquisitionRequest? = nil,
            adminRequest: Adyen.Cloud.Device.AdminRequest? = nil,
            diagnosisRequest: Adyen.Cloud.Device.DiagnosisRequest? = nil,
            displayRequest: Adyen.Cloud.Device.DisplayRequest? = nil,
            enableServiceRequest: Adyen.Cloud.Device.EnableServiceRequest? = nil,
            eventNotification: Adyen.Cloud.Device.EventNotification? = nil,
            getTotalsRequest: Adyen.Cloud.Device.GetTotalsRequest? = nil,
            inputRequest: Adyen.Cloud.Device.InputRequest? = nil,
            inputUpdate: Adyen.Cloud.Device.InputUpdate? = nil,
            loginRequest: Adyen.Cloud.Device.LoginRequest? = nil,
            logoutRequest: Adyen.Cloud.Device.LogoutRequest? = nil,
            paymentRequest: Adyen.Cloud.Device.PaymentRequest? = nil,
            printRequest: Adyen.Cloud.Device.PrintRequest? = nil,
            cardReaderApduRequest: Adyen.Cloud.Device.CardReaderAPDURequest? = nil,
            reconciliationRequest: Adyen.Cloud.Device.ReconciliationRequest? = nil,
            reversalRequest: Adyen.Cloud.Device.ReversalRequest? = nil,
            storedValueRequest: Adyen.Cloud.Device.StoredValueRequest? = nil,
            transactionStatusRequest: Adyen.Cloud.Device.TransactionStatusRequest? = nil
        ) {
            self.messageHeader = messageHeader
            self.abortRequest = abortRequest
            self.balanceInquiryRequest = balanceInquiryRequest
            self.cardAcquisitionRequest = cardAcquisitionRequest
            self.adminRequest = adminRequest
            self.diagnosisRequest = diagnosisRequest
            self.displayRequest = displayRequest
            self.enableServiceRequest = enableServiceRequest
            self.eventNotification = eventNotification
            self.getTotalsRequest = getTotalsRequest
            self.inputRequest = inputRequest
            self.inputUpdate = inputUpdate
            self.loginRequest = loginRequest
            self.logoutRequest = logoutRequest
            self.paymentRequest = paymentRequest
            self.printRequest = printRequest
            self.cardReaderApduRequest = cardReaderApduRequest
            self.reconciliationRequest = reconciliationRequest
            self.reversalRequest = reversalRequest
            self.storedValueRequest = storedValueRequest
            self.transactionStatusRequest = transactionStatusRequest
        }
    }
}
