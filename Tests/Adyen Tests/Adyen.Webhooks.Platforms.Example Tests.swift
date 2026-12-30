import Adyen_Webhooks_Platforms
import Testing

@Suite struct `Adyen.Webhooks.Platforms.Example Tests` {}

extension `Adyen.Webhooks.Platforms.Example Tests` {
    @Test
    func `the examples of Webhooks.Platforms are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountCloseNotification.self,
                ##"{"content":{"invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"pspReference":"TSTPSPR0001","resultCode":"Success","status":"Closed"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_CLOSED","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_CLOSED-accountClosed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountCreateNotification.self,
                ##"{"content":{"accountCode":"AC0000000001","accountHolderCode":"AHC00000001","description":"account description","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"metadata":{"MetaKey":"MetaValue"},"payoutSchedule":{"nextScheduledPayout":"1970-01-02T01:00:00+01:00","schedule":"DAILY"},"pspReference":"TSTPSPR0001","resultCode":"Success","status":"Active"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_CREATED","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_CREATED-accountCreated"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Platforms.AccountHolderCreateNotification.self,
                ##"{"content":{"accountCode":"AC0000000001","accountHolderCode":"AHC00000001","accountHolderDetails":{"address":{"city":"Amsterdam","country":"NL","houseNumberOrName":"96/A","postalCode":"1000AA","stateOrProvince":"NH","street":"Street"},"bankAccountDetails":[{"accountNumber":"00000000","accountType":"checking","bankAccountName":"Account name","bankAccountReference":"Ref#000001","bankAccountUUID":"00000000-0000-0000-0000-000000000000","bankBicSwift":"BSWFT","bankCity":"Amsterdam","bankCode":"00000000","bankName":"Bank Name Co","branchCode":"00000000","checkCode":"1234","countryCode":"NL","currencyCode":"EUR","iban":"NL00NONE1234123412","ownerCity":"Amsterdam","ownerCountryCode":"NL","ownerDateOfBirth":"1981-02-27","ownerHouseNumberOrName":"32/B","ownerName":"Owner Name","ownerNationality":"NL","ownerPostalCode":"1000AA","ownerState":"NH","ownerStreet":"Owner Street","primaryAccount":false,"taxId":"OT#12345","urlForVerification":"http://adyen.com"}],"businessDetails":{"doingBusinessAs":"Business name","legalBusinessName":"Legal Business Co","registrationNumber":"Reg#1234","shareholders":[{"address":{"city":"Amsterdam","country":"NL","houseNumberOrName":"96/A","postalCode":"1000AA","stateOrProvince":"NH","street":"Street"},"email":"contact@merchant.com","fullPhoneNumber":"+3112345678","name":{"firstName":"Firstname","infix":"infix","lastName":"Lastname"},"personalData":{"dateOfBirth":"1981-02-27","documentData":[{"expirationDate":"2030-12-31","issuerCountry":"NL","issuerState":"NH","number":"ID#123456","type":"ID"}],"nationality":"NL"},"phoneNumber":{"phoneCountryCode":"NL","phoneNumber":"858888138","phoneType":"Landline"},"shareholderCode":"SH00001","shareholderReference":"SHREF#0000001","webAddress":"https://www.adyen.com/"}],"taxId":"TaxID#1234"},"email":"contact@adyen.com","fullPhoneNumber":"+31858888138","individualDetails":{"name":{"firstName":"Firstname","infix":"infix","lastName":"Lastname"},"personalData":{"dateOfBirth":"1981-02-27","documentData":[{"expirationDate":"2030-12-31","issuerCountry":"NL","issuerState":"NH","number":"ID#123456","type":"ID"}],"nationality":"NL"}},"merchantCategoryCode":"1212","metadata":{"MetaKey":"MetaValue"},"payoutInstrumentTokens":[{"merchantAccount":"MA000001","payoutInstrumentTokenCode":"PIT000001","payoutInstrumentTokenType":"CardToken","recurringDetailReference":"RDR0000001","shopperReference":"SR000001"}],"phoneNumber":{"phoneCountryCode":"NL","phoneNumber":"858888138","phoneType":"Landline"},"webAddress":"https://adyen.com"},"accountHolderStatus":{"events":[{"event":"InactivateAccount","executionDate":"2019-01-01T01:00:00+01:00","reason":"Reason of event"}],"payoutState":{"allowPayout":false,"disableReason":"Reason for disabled status","disabled":true,"notAllowedReason":"Reason of not allowed","payoutLimit":{"currency":"EUR","value":1000},"tierNumber":2},"processingState":{"disableReason":"Reason for disabled status","disabled":true,"processedFrom":{"currency":"EUR","value":10},"processedTo":{"currency":"EUR","value":100},"tierNumber":2},"status":"Active","statusReason":"Reason of status"},"description":"Description for account holder","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"legalEntity":"Business","primaryCurrency":"EUR","pspReference":"TSTPSPR0001","resultCode":"Success","verification":{"accountHolder":{"checks":[{"requiredFields":["field.missing"],"status":"PENDING","summary":{"kycCheckCode":100,"kycCheckDescription":"KYC check summary description"},"type":"IDENTITY_VERIFICATION"}]},"bankAccounts":[{"bankAccountUUID":"00000000-0000-0000-0000-000000000000","checks":[{"requiredFields":["field.missing"],"status":"PENDING","summary":{"kycCheckCode":100,"kycCheckDescription":"KYC check summary description"},"type":"IDENTITY_VERIFICATION"}]}],"shareholders":[{"checks":[{"requiredFields":["field.missing"],"status":"PENDING","summary":{"kycCheckCode":100,"kycCheckDescription":"KYC check summary description"},"type":"IDENTITY_VERIFICATION"}],"shareholderCode":"SH000001"}]}},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-02T01:00:00+01:00","eventType":"ACCOUNT_HOLDER_CREATED","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_CREATED-accountHolderCreated-businesses"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Platforms.AccountHolderCreateNotification.self,
                ##"{"content":{"accountHolderCode":"AH000001","accountState":{"allowPayout":false,"allowProcessing":false,"disableReason":"Reason for disabled status","disabled":true,"stateDeadline":"1970-01-01T01:00:00+01:00","stateLimit":{"amount":100,"currency":"EUR"},"stateType":"Processing","tierNumber":2},"amount":{"currency":"EUR","value":10},"totalAmountBeforeLimit":{"currency":"EUR","value":100},"transactionDate":"1970-01-01T01:00:00+01:00","transactionFailed":false},"error":{"errorCode":"000","message":"test error message"},"eventDate":"1970-01-01T01:00:00+01:00","eventType":"ACCOUNT_HOLDER_CREATED","executingUserKey":"executing-user-key","live":false,"mimeType":"genericNotification","pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_CREATED-accountHolderCreated-failed"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Platforms.AccountHolderCreateNotification.self,
                ##"{"content":{"accountCode":"AC0000000001","accountHolderCode":"AHC00000001","accountHolderDetails":{"address":{"city":"Amsterdam","country":"NL","houseNumberOrName":"96/A","postalCode":"1000AA","stateOrProvince":"NH","street":"Street"},"bankAccountDetails":[{"accountNumber":"00000000","accountType":"checking","bankAccountName":"Account name","bankAccountReference":"Ref#000001","bankAccountUUID":"00000000-0000-0000-0000-000000000000","bankBicSwift":"BSWFT","bankCity":"Amsterdam","bankCode":"00000000","bankName":"Bank Name Co","branchCode":"00000000","checkCode":"1234","countryCode":"NL","currencyCode":"EUR","iban":"NL00NONE1234123412","ownerCity":"Amsterdam","ownerCountryCode":"NL","ownerDateOfBirth":"1981-02-27","ownerHouseNumberOrName":"32/B","ownerName":"Owner Name","ownerNationality":"NL","ownerPostalCode":"1000AA","ownerState":"NH","ownerStreet":"Owner Street","primaryAccount":false,"taxId":"OT#12345","urlForVerification":"http://adyen.com"}],"email":"contact@adyen.com","fullPhoneNumber":"+31858888138","individualDetails":{"name":{"firstName":"Firstname","infix":"infix","lastName":"Lastname"},"personalData":{"dateOfBirth":"1981-02-27","documentData":[{"expirationDate":"2030-12-31","issuerCountry":"NL","issuerState":"NH","number":"ID#123456","type":"ID"}],"nationality":"NL"}},"merchantCategoryCode":"1212","metadata":{"MetaKey":"MetaValue"},"payoutInstrumentTokens":[{"merchantAccount":"MA000001","payoutInstrumentTokenCode":"PIT000001","payoutInstrumentTokenType":"CardToken","recurringDetailReference":"RDR0000001","shopperReference":"SR000001"}],"phoneNumber":{"phoneCountryCode":"NL","phoneNumber":"858888138","phoneType":"Landline"},"webAddress":"https://adyen.com"},"accountHolderStatus":{"events":[{"event":"InactivateAccount","executionDate":"2019-01-01T01:00:00+01:00","reason":"Reason of event"}],"payoutState":{"allowPayout":false,"disableReason":"Reason for disabled status","disabled":true,"notAllowedReason":"Reason of not allowed","payoutLimit":{"currency":"EUR","value":1000},"tierNumber":2},"processingState":{"disableReason":"Reason for disabled status","disabled":true,"processedFrom":{"currency":"EUR","value":10},"processedTo":{"currency":"EUR","value":100},"tierNumber":2},"status":"Active","statusReason":"Reason of status"},"description":"Description for account holder","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"legalEntity":"Individual","primaryCurrency":"EUR","pspReference":"TSTPSPR0001","resultCode":"Success","verification":{"accountHolder":{"checks":[{"requiredFields":["field.missing"],"status":"PENDING","summary":{"kycCheckCode":100,"kycCheckDescription":"KYC check summary description"},"type":"IDENTITY_VERIFICATION"}]},"bankAccounts":[{"bankAccountUUID":"00000000-0000-0000-0000-000000000000","checks":[{"requiredFields":["field.missing"],"status":"PENDING","summary":{"kycCheckCode":100,"kycCheckDescription":"KYC check summary description"},"type":"IDENTITY_VERIFICATION"}]}]}},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_HOLDER_CREATED","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_CREATED-accountHolderCreated-individuals"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountHolderPayoutNotification.self,
                ##"{"content":{"accountCode":"AC00000001","accountHolderCode":"AH00000001","amounts":[{"currency":"EUR","value":10}],"bankAccountDetail":{"accountNumber":"00000000","accountType":"checking","bankAccountName":"Account name","bankAccountReference":"Ref#000001","bankAccountUUID":"00000000-0000-0000-0000-000000000000","bankBicSwift":"BSWFT","bankCity":"Amsterdam","bankCode":"00000000","bankName":"Bank Name Co","branchCode":"00000000","checkCode":"1234","countryCode":"NL","currencyCode":"EUR","iban":"NL00NONE1234123412","ownerCity":"Amsterdam","ownerCountryCode":"NL","ownerDateOfBirth":"1981-02-27","ownerHouseNumberOrName":"32/B","ownerName":"Owner Name","ownerNationality":"NL","ownerPostalCode":"1000AA","ownerState":"NH","ownerStreet":"Owner Street","primaryAccount":false,"taxId":"OT#12345","urlForVerification":"http://adyen.com"},"description":"description of payout","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"merchantReference":"MRef#00000001","status":{"message":{"code":"10_069","text":"Payout has been failed for account seller1. Details: Payout has been rejected by the beneficiary bank."},"statusCode":"Failed"}},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_HOLDER_PAYOUT","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_PAYOUT-accountHolderPayout-failed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountHolderPayoutNotification.self,
                ##"{"content":{"accountCode":"AC00000001","accountHolderCode":"AH00000001","amounts":[{"currency":"EUR","value":10}],"bankAccountDetail":{"accountNumber":"00000000","accountType":"checking","bankAccountName":"Account name","bankAccountReference":"Ref#000001","bankAccountUUID":"00000000-0000-0000-0000-000000000000","bankBicSwift":"BSWFT","bankCity":"Amsterdam","bankCode":"00000000","bankName":"Bank Name Co","branchCode":"00000000","checkCode":"1234","countryCode":"NL","currencyCode":"EUR","iban":"NL00NONE1234123412","ownerCity":"Amsterdam","ownerCountryCode":"NL","ownerDateOfBirth":"1981-02-27","ownerHouseNumberOrName":"32/B","ownerName":"Owner Name","ownerNationality":"NL","ownerPostalCode":"1000AA","ownerState":"NH","ownerStreet":"Owner Street","primaryAccount":false,"taxId":"OT#12345","urlForVerification":"http://adyen.com"},"description":"description of payout","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"merchantReference":"MRef#00000001","status":{"message":{"code":"100","text":"test message"},"statusCode":"Initiated"}},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_HOLDER_PAYOUT","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_PAYOUT-accountHolderPayout-initiated"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Platforms.AccountHolderStatusChangeNotification.self,
                ##"{"content":{"accountHolderCode":"AH000001","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"newStatus":{"events":[{"AccountEvent":{"event":"InactivateAccount","executionDate":"2019-01-01T01:00:00+01:00","reason":"Reason of event"}}],"payoutState":{"allowPayout":false,"disableReason":"Reason for disabled status","disabled":true,"notAllowedReason":"Reason of not allowed","payoutLimit":{"currency":"EUR","value":1000},"tierNumber":2},"processingState":{"disableReason":"Reason for disabled status","disabled":true,"processedFrom":{"currency":"EUR","value":10},"processedTo":{"currency":"EUR","value":100},"tierNumber":2},"status":"Active","statusReason":"Reason of status"},"oldStatus":{"events":[],"payoutState":{"allowPayout":false,"disableReason":"Reason for disabled status","disabled":true,"notAllowedReason":"Reason of not allowed","payoutLimit":{"currency":"EUR","value":1000},"tierNumber":2},"processingState":{"disableReason":"Reason for disabled status","disabled":true,"processedFrom":{"currency":"EUR","value":10},"processedTo":{"currency":"EUR","value":100},"tierNumber":2},"status":"Active","statusReason":"Reason of status"},"reason":"status change reason"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-02T01:00:00+01:00","eventType":"ACCOUNT_HOLDER_STATUS_CHANGE","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_STATUS_CHANGE-accountHolderStatusChange"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountHolderStoreStatusChangeNotification.self,
                ##"{"content":{"accountHolderCode":"AH000001","newStatus":"Active","oldStatus":"Pending","reason":"Store was successfully set up","store":"x00x00x00-xx00-0xx0-x000-00xx00xx000000","storeReference":"Ref#000001"},"eventDate":"2019-12-16T10:38:15+01:00","eventType":"ACCOUNT_HOLDER_STORE_STATUS_CHANGE","executingUserKey":"Store Status Update","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_STORE_STATUS_CHANGE-accountHolderStoreStatusChange"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountHolderUpcomingDeadlineNotification.self,
                ##"{"content":{"accountHolderCode":"testD47","event":"InactivateAccount","executionDate":"2019-10-11","reason":"Processed more than GBP 5000.00 or equivalent, deadline triggered"},"eventDate":"2019-09-25T09:52:28+02:00","eventType":"ACCOUNT_HOLDER_UPCOMING_DEADLINE","live":false,"pspReference":"9315693979482563"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_UPCOMING_DEADLINE-accountHolderUpcomingDeadline"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Platforms.AccountHolderUpdateNotification.self,
                ##"{"content":{"invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"pspReference":"TSTPSPR0001","resultCode":"Success","status":"Closed"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_CLOSED","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_UPDATED-accountHolderUpdated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountHolderVerificationNotification.self,
                ##"{"content":{"accountHolderCode":"AH0000001","kycCheckStatusData":{"requiredFields":["field.missing"],"status":"PENDING","summary":{"kycCheckCode":100,"kycCheckDescription":"KYC check summary description"},"type":"IDENTITY_VERIFICATION"},"payoutMethodCode":"00000000-0000-0000-0000-000000000000","shareholderCode":"SH00000001"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_HOLDER_VERIFICATION","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_HOLDER_VERIFICATION-accountHolderVerification"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.AccountUpdateNotification.self,
                ##"{"content":{"accountCode":"AC0000000001","description":"account description","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"metadata":{"MetaKey":"MetaValue"},"payoutSchedule":{"nextScheduledPayout":"1970-01-02T01:00:00+01:00","schedule":"DAILY"},"pspReference":"TSTPSPR0001","resultCode":"Success"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"ACCOUNT_UPDATED","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-ACCOUNT_UPDATED-accountUpdated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.BeneficiarySetupNotification.self,
                ##"{"content":{"destinationAccountCode":"AC00000001D","destinationAccountHolderCode":"AH00000001D","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"merchantReference":"MRef#000000001","sourceAccountCode":"AC0000001S","sourceAccountHolderCode":"AH000000001S","transferDate":"1970-01-01T01:00:00+01:00"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"BENEFICIARY_SETUP","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-BENEFICIARY_SETUP-beneficiarySetup"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.CompensateNegativeBalanceNotification.self,
                ##"{"content":{"records":[{"accountCode":"AC000001","amount":{"currency":"EUR","value":10},"transferDate":"1970-01-01T01:00:00+01:00"}]},"eventType":"COMPENSATE_NEGATIVE_BALANCE","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-COMPENSATE_NEGATIVE_BALANCE-compensateNegativeBalance"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Platforms.PaymentFailureNotification.self,
                ##"{"content":{"amount":{"currency":"EUR","value":10},"destinationAccountCode":"AC0000001D","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"merchantReference":"MRef#000001","sourceAccountCode":"AC0000001S","status":{"message":{"code":"100","text":"test message"},"statusCode":"Success"},"transferCode":"TC0001"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"TRANSFER_FUNDS","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-PAYMENT_FAILURE-paymentFailure"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Platforms.ReportAvailableNotification.self,
                ##"{"content":{"amount":{"currency":"EUR","value":10},"destinationAccountCode":"AC0000001D","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"merchantReference":"MRef#000001","sourceAccountCode":"AC0000001S","status":{"message":{"code":"100","text":"test message"},"statusCode":"Success"},"transferCode":"TC0001"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"TRANSFER_FUNDS","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-REPORT_AVAILABLE-reportAvailable"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.ScheduledRefundsNotification.self,
                ##"{"content":{"accountCode":"AC000001","accountHolderCode":"AH000001","lastPayout":{"amount":{"currency":"EUR","value":10},"bankAccountDetail":{"accountNumber":"00000000","accountType":"checking","bankAccountName":"Account name","bankAccountUUID":"00000000-0000-0000-0000-000000000000","bankBicSwift":"BSWFT","bankCity":"Amsterdam","bankCode":"00000000","bankName":"Bank Name Co","branchCode":"00000000","checkCode":"1234","countryCode":"NL","currencyCode":"EUR","iban":"NL00NONE1234123412","ownerCity":"Amsterdam","ownerCountryCode":"NL","ownerDateOfBirth":"1981-02-27","ownerHouseNumberOrName":"32/B","ownerName":"Owner Name","ownerNationality":"NL","ownerPostalCode":"1000AA","ownerState":"NH","ownerStreet":"Owner Street","primaryAccount":false,"taxId":"OT#12345","urlForVerification":"http://adyen.com"},"captureMerchantReference":"MRef0000001C","capturePspReference":"TSTPSPR00000001C","creationDate":"1970-01-01T01:00:00+01:00","description":"transaction description","destinationAccountCode":"AC0000001D","disputePspReference":"TSTPSPR00000000D","disputeReasonCode":"DRC001","merchantReference":"MRef#00000001","paymentPspReference":"TSTPSPR0000000PO","payoutPspReference":"TSTPSPR000000PI","pspReference":"TSTPSPR000000001","sourceAccountCode":"AC00000001S","transactionStatus":"Debited","transferCode":"TC0001"},"refundResults":[{"originalTransaction":{"amount":{"currency":"EUR","value":10},"bankAccountDetail":{"accountNumber":"00000000","accountType":"checking","bankAccountName":"Account name","bankAccountUUID":"00000000-0000-0000-0000-000000000000","bankBicSwift":"BSWFT","bankCity":"Amsterdam","bankCode":"00000000","bankName":"Bank Name Co","branchCode":"00000000","checkCode":"1234","countryCode":"NL","currencyCode":"EUR","iban":"NL00NONE1234123412","ownerCity":"Amsterdam","ownerCountryCode":"NL","ownerDateOfBirth":"1981-02-27","ownerHouseNumberOrName":"32/B","ownerName":"Owner Name","ownerNationality":"NL","ownerPostalCode":"1000AA","ownerState":"NH","ownerStreet":"Owner Street","primaryAccount":false,"taxId":"OT#12345","urlForVerification":"http://adyen.com"},"captureMerchantReference":"MRef0000001C","capturePspReference":"TSTPSPR00000001C","creationDate":"1970-01-01T01:00:00+01:00","description":"transaction description","destinationAccountCode":"AC0000001D","disputePspReference":"TSTPSPR00000000D","disputeReasonCode":"DRC001","merchantReference":"MRef#00000001","paymentPspReference":"TSTPSPR0000000PO","payoutPspReference":"TSTPSPR000000PI","pspReference":"TSTPSPR000000001","sourceAccountCode":"AC00000001S","transactionStatus":"Debited","transferCode":"TC0001"},"pspReference":"TSTPSPR00000001","response":"response"}]},"eventType":"SCHEDULED_REFUNDS","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-SCHEDULED_REFUNDS-scheduledRefunds"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Platforms.TransferFundsNotification.self,
                ##"{"content":{"amount":{"currency":"EUR","value":10},"destinationAccountCode":"AC0000001D","invalidFields":[{"errorCode":1,"errorDescription":"Field is missing","fieldType":{"field":"AccountHolderDetails.BusinessDetails.Shareholders.unknown","fieldName":"unknown","shareholderCode":"SH00001"}}],"merchantReference":"MRef#000001","sourceAccountCode":"AC0000001S","status":{"message":{"code":"100","text":"test message"},"statusCode":"Success"},"transferCode":"TC0001"},"error":{"errorCode":"000","message":"test error message"},"eventDate":"2019-01-01T01:00:00+01:00","eventType":"TRANSFER_FUNDS","executingUserKey":"executing-user-key","live":false,"pspReference":"TSTPSPR0001"}"##
            ),
            "Webhooks.Platforms|post-TRANSFER_FUNDS-transferFunds"
        )
    }
}
