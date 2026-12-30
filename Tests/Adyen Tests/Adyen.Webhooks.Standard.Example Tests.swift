import Adyen_Webhooks_Standard
import Testing

@Suite struct `Adyen.Webhooks.Standard.Example Tests` {}

extension `Adyen.Webhooks.Standard.Example Tests` {
    @Test
    func `the examples of Webhooks.Standard are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.AchNotificationOfChangeNotificationRequest.self,
                ##"{"createdAt":"2021-01-01T01:00:00+01:00","data":{"notificationOfChange":{"newBankAccountNumber":"987654321","newBankAccountType":"Checking","newBranchCode":"12345","reasonCode":"C07"},"pspReference":"QFQTPCQ8HXSKGK82","shopperReference":"YOUR_SHOPPER_REFERENCE"},"environment":"test","type":"ach.notificationOfChange","version":"1"}"##
            ),
            "Webhooks.Standard|post-ACH_NOTIFICATION_OF_CHANGE-ach_notification_of_change"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.AuthorisationNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"tokenization.shopperReference":"YOUR_SHOPPER_REFERENCE","tokenization.store.operationType":"created","tokenization.storedPaymentMethodId":"M5N7TQ4TG5PFWR50"},"amount":{"currency":"EUR","value":1000},"eventCode":"AUTHORISATION","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","operations":["CANCEL","CAPTURE","REFUND"],"paymentMethod":"ach","pspReference":"QFQTPCQ8HXSKGK82","reason":"null","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-AUTHORISATION-authorisation"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.AuthorisationAdjustmentNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"AUTHORISATION_ADJUSTMENT","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-AUTHORISATION_ADJUSTMENT-authorisation_adjustment"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.AutoRescueNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","merchantOrderReference":"8826173525728789","retry.rescueReference":"8826173525728789"},"amount":{"currency":"EUR","value":1000},"eventCode":"AUTORESCUE","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-AUTORESCUE-autorescue"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.CancellationNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"CANCELLATION","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-CANCELLATION-cancellation"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.AutoRescueNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7..."},"amount":{"currency":"EUR","value":1000},"eventCode":"CANCEL_AUTORESCUE","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","pspReference":"QFQTPCQ8HXSKGK82","reason":"No AutoRescue process for retry.rescueReference 8826173525728789","success":"false"}}]}"##
            ),
            "Webhooks.Standard|post-CANCEL_AUTORESCUE-cancel_autorescue"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.CancelOrRefundNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"modification.action":"cancel"},"amount":{"currency":"EUR","value":1000},"eventCode":"CANCEL_OR_REFUND","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-CANCEL_OR_REFUND-cancel_or_refund"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.CaptureNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"CAPTURE","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-CAPTURE-capture"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.RefundCaptureFailedNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","paymentMethodVariant":"facilypay_3x","shopperCountry":"NL"},"amount":{"currency":"EUR","value":1000},"eventCode":"CAPTURE_FAILED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"facilypay_3x","pspReference":"QFQTPCQ8HXSKGK82","reason":"Capture Failed","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-CAPTURE_FAILED-capture_failed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.ChargebackNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"InvoiceCreditorAccount":"Creditor.AdyenInvoiceService","captureMerchantReference":"shopperReferenceTest","capturePspReference":"8636172945333378","chargebackReasonCode":" 4853","chargebackSchemeCode":"mc","defendable":"true","defensePeriodEndsAt":"2021-07-31T03:03:07+02:00","grossCurrency":"EUR","grossValue":"2000","hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","modificationMerchantReferences":"shopperReferenceTest","paymentMethodVariant":"mc","shopperReference":"YOUR_SHOPPER_REFERENCE"},"amount":{"currency":"EUR","value":1000},"eventCode":"CHARGEBACK","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"Payment.TxId=300000000524534724 dispute","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-CHARGEBACK-chargeback"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.ChargebackReversedNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7..."},"amount":{"currency":"EUR","value":1000},"eventCode":"CHARGEBACK_REVERSED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"Fraudulent Processing of Transactions","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-CHARGEBACK_REVERSED-chargeback_reversed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.self,
                ##"{"createdAt":"2021-01-01T01:00:00+01:00","data":{"notificationOfChange":{"newBankAccountNumber":"012345678901","newBankAccountType":"Checking","newBranchCode":"021000021","reasonCode":"C07"},"pspReference":"QFQTPCQ8HXSKGK82","shopperReference":"YOUR_SHOPPER_REFERENCE"},"environment":"test","type":"ach.notificationOfChange","version":"1"}"##
            ),
            "Webhooks.Standard|post-DIRECT_DEBIT_NOTICE_OF_CHANGE_NOTIFICATION-ach_notice_of_change"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.self,
                ##"{"createdAt":"2021-01-01T01:00:00+01:00","data":{"notificationOfChange":{"newBankAccountNumber":"1234567","newBankLocationId":"00123004"},"pspReference":"QFQTPCQ8HXSKGK82","shopperReference":"YOUR_SHOPPER_REFERENCE"},"environment":"test","type":"eft.notificationOfChange","version":"1"}"##
            ),
            "Webhooks.Standard|post-DIRECT_DEBIT_NOTICE_OF_CHANGE_NOTIFICATION-eft_notice_of_change"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.DisputeDefensePeriodEndedNotificationRequest.self,
                ##"{"live":"true","notificationItems":[{"NotificationRequestItem":{"additionalData":{"chargebackReasonCode":"10.4","chargebackSchemeCode":"visa","disputeStatus":"Lost","modificationMerchantReferences":""},"amount":{"currency":"EUR","value":1000},"eventCode":"DISPUTE_DEFENSE_PERIOD_ENDED","eventDate":"2024-11-11T01:30:57+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_REFERENCE","originalReference":"9914444444444444","paymentMethod":"visa","pspReference":"9915555555555555","reason":"Other Fraud-Card Absent Environment","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-DISPUTE_DEFENSE_PERIOD_ENDED-dispute_defense_period_ended"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.DisputeOpenedWithChargebackNotificationRequest.self,
                ##"{"live":"true","notificationItems":[{"NotificationRequestItem":{"additionalData":{"captureMerchantReference":"YOUR_CAPTURE_MERCHANT_REFERENCE","capturePspReference":"Z58FGTKBRCQ2WN27","chargebackReasonCode":"4853","chargebackSchemeCode":"mc","defendable":"true","defensePeriodEndsAt":"2026-08-23T14:34:57+02:00","modificationMerchantReferences":"YOUR_MODIFICATION_REFERENCE","paymentLinkId":"YOUR_PAYMENT_LINK_ID","paymentMethodVariant":"mc"},"amount":{"currency":"EUR","value":1500},"eventCode":"DISPUTE_OPENED_WITH_CHARGEBACK","eventDate":"2026-07-14T14:34:57+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"MKR8T9CRT65ZGN15","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"Cardholder dispute - Defective/Not as described","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-DISPUTE_OPENED_WITH_CHARGEBACK-dispute_opened_with_chargeback"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.ExpireNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"EXPIRE","eventDate":"2024-02-09T11:19:48+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-EXPIRE-expire"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.InformationSuppliedNotificationRequest.self,
                ##"{"live":"true","notificationItems":[{"NotificationRequestItem":{"additionalData":{"chargebackReasonCode":"13.3","chargebackSchemeCode":"visa","disputeStatus":"Pending"},"amount":{"currency":"USD","value":10000},"eventCode":"INFORMATION_SUPPLIED","eventDate":"2025-05-17T09:35:14+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_REFERENCE","originalReference":"9914444444444444","paymentMethod":"visa","pspReference":"9915555555555555","reason":"Not as Described or Defective Merchandise/Services","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-INFORMATION_SUPPLIED-information_supplied"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.IssuerCommentsNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"chargebackReasonCode":"13.3","chargebackSchemeCode":"visa","issuerComments.cancellationDate":"date_of_cancellation","issuerComments.cancellationMethod":"some_text","issuerComments.damagedOrDefectiveOrderInfo":"some_text","issuerComments.disputeAmountChangeReason":"some_text","issuerComments.explanation":"some_text","issuerComments.howChAttemptReturnAndDispOfMerchandise":"some_text","issuerComments.orderDetailsNotAsDescribed":"some_text","issuerComments.type":"chargeback","issuerComments.whatWasNotReceived":"some_text"},"amount":{"currency":"EUR","value":1000},"eventCode":"ISSUER_COMMENTS","eventDate":"2025-05-17T09:35:14+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_REFERENCE","originalReference":"9914444444444444","paymentMethod":"visa","pspReference":"9915555555555555","reason":"Not as Described or Defective Merchandise/Services","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-ISSUER_COMMENTS-issuer_comments"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.IssuerResponseTimeframeExpiredNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"chargebackReasonCode":"13.1","chargebackSchemeCode":"visa","disputeStatus":"Won","modificationMerchantReferences":""},"amount":{"currency":"USD","value":10000},"eventCode":"ISSUER_RESPONSE_TIMEFRAME_EXPIRED","eventDate":"2021-05-19T09:35:14+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_REFERENCE","originalReference":"9914444444444444","paymentMethod":"visa","pspReference":"9915555555555555","reason":"Merchandise/Services Not Received","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-ISSUER_RESPONSE_TIMEFRAME_EXPIRED-issuer_response_timeframe_expired"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","paymentMethodVariant":"scheme"},"amount":{"currency":"EUR","value":1000},"eventCode":"MANUAL_REVIEW_ACCEPT","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","pspReference":"QFQTPCQ8HXSKGK82","reason":"expire","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-MANUAL_REVIEW_ACCEPT-manual_review_accept"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","paymentMethodVariant":"visa"},"amount":{"currency":"EUR","value":1000},"eventCode":"MANUAL_REVIEW_REJECT","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"expire","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-MANUAL_REVIEW_REJECT-manual_review_reject"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationOfChargebackNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"autoDefended":"true","captureMerchantReference":"shopperReferenceTest","capturePspReference":"8536173024791891","chargebackReasonCode":" 4853","chargebackSchemeCode":"mc","defendable":"false","defensePeriodEndsAt":"2021-07-31T03:03:08+02:00","grossCurrency":"EUR","grossValue":"2000","hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","modificationMerchantReferences":"YourModificationReference,shopperReferenceTest","paymentMethodVariant":"mc"},"amount":{"currency":"EUR","value":1000},"eventCode":"NOTIFICATION_OF_CHARGEBACK","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"Payment.TxId=300000000524659113 dispute (automatically defended)","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-NOTIFICATION_OF_CHARGEBACK-notification_of_chargeback"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationOfFraudNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","modificationMerchantReferences":"shopperReferenceTest","nofReasonCode":"6","nofSchemeCode":"visa"},"amount":{"currency":"EUR","value":1000},"eventCode":"NOTIFICATION_OF_FRAUD","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"Fraudulent Use of Account Number","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-NOTIFICATION_OF_FRAUD-notification_of_fraud"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","paymentMethodVariant":"ideal"},"amount":{"currency":"EUR","value":1000},"eventCode":"OFFER_CLOSED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","paymentMethod":"ideal","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-OFFER_CLOSED-offer_closed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"order-1-paymentAmount":"EUR 10.00","order-1-paymentMethod":"ideal","order-1-pspReference":"861617275047284E","order-1-success":"true"},"amount":{"currency":"EUR","value":1000},"eventCode":"ORDER_CLOSED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"false"}}]}"##
            ),
            "Webhooks.Standard|post-ORDER_CLOSED-order_closed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"ORDER_OPENED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-ORDER_OPENED-order_opened"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.PaidoutReversedNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"PAIDOUT_REVERSED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-PAIDOUT_REVERSED-paidout_reversed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.PayoutNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","paymentMethodVariant":"bankTransfer_IBAN"},"amount":{"currency":"EUR","value":1000},"eventCode":"PAYOUT_DECLINE","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"bankTransfer_IBAN","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-PAYOUT_DECLINE-payout_decline"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.PayoutNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"PAYOUT_EXPIRE","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"bankTransfer_IBAN","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-PAYOUT_EXPIRE-payout_expire"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.PayoutNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"cardSummary":"1111","expiryDate":"03/2030","hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","paymentMethodVariant":"visa"},"amount":{"currency":"EUR","value":1000},"eventCode":"PAYOUT_THIRDPARTY","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"Approved","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-PAYOUT_THIRDPARTY-payout_thirdparty"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.NotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7..."},"amount":{"currency":"EUR","value":1000},"eventCode":"POSTPONED_REFUND","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"directdebit_NL","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-POSTPONED_REFUND-postponed_refund"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.PrearbitrationLostNotificationRequest.self,
                ##"{"live":"true","notificationItems":[{"NotificationRequestItem":{"additionalData":{"arn":"ACQUIRER_REFERENCE_NUMBER","metadata.company":"abc","metadata.link_id":"111111","metadata.type":"web_pay"},"amount":{"currency":"EUR","value":1000},"eventCode":"PREARBITRATION_LOST","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"Other Fraud-Card Absent Environment","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-PREARBITRATION_LOST-prearbitration_lost"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.PrearbitrationWonNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"PREARBITRATION_WON","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","paymentMethod":"bankTransfer_IBAN","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-PREARBITRATION_WON-prearbitration_won"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.RecurringContractNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"checkoutSessionId":"******************","hmacSignature":"YOUR_HMAC_SIGNATURE","recurring.recurringDetailReference":"M5N7TQ4TG5PFWR50","recurring.shopperReference":"YOUR_SHOPPER_REFERENCE","shopperReference":"YOUR_SHOPPER_REFERENCE"},"amount":{"currency":"USD","value":0},"eventCode":"RECURRING_CONTRACT","eventDate":"2023-06-20T16:09:48+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_PAYMENT_REFERENCE","originalPsp":"PSP_REFERENCE","originalReference":"INITIAL_PAYMENT_PSP_REFERENCE","paymentMethod":"ideal","pspReference":"M5N7TQ4TG5PFWR50","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-RECURRING_CONTRACT-recurring_contract"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.RefundNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"REFUND","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"visa","pspReference":"QFQTPCQ8HXSKGK82","reason":"Transaction hasn't been captured, refund not possible","success":"false"}}]}"##
            ),
            "Webhooks.Standard|post-REFUND-refund"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.ModificationNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"REFUNDED_REVERSED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"test_AUTHORISATION_1","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-REFUNDED_REVERSED-refunded_reversed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.RefundCaptureFailedNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","paymentMethodVariant":"blik"},"amount":{"currency":"EUR","value":1000},"eventCode":"REFUND_FAILED","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"blik","pspReference":"QFQTPCQ8HXSKGK82","reason":"Refund Failed","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-REFUND_FAILED-refund_failed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.RefundNotClearedNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"expectedValueDate":"2026-08-20","settlementReference":"OBK5EUCZL6BDL3RW"},"amount":{"currency":"USD","value":10000},"eventCode":"REFUND_NOT_CLEARED","eventDate":"2026-07-20T21:40:59+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"ZTRB7QZPHD4Z8F75","paymentMethod":"visa","pspReference":"VND3Q7F9F3PNXT75","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-REFUND_NOT_CLEARED-refund_not_cleared"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.RefundWithDataNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"amount":{"currency":"EUR","value":1000},"eventCode":"REFUND_WITH_DATA","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MODIFICATION_REFERENCE","originalReference":"9913140798220028","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-REFUND_WITH_DATA-refund_with_data"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.ReportAvailableNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7..."},"amount":{"currency":"EUR","value":1000},"eventCode":"REPORT_AVAILABLE","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"","pspReference":"QFQTPCQ8HXSKGK82","reason":"URL_TO_DOWNLOAD_REPORT","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-REPORT_AVAILABLE-report_available"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.RequestForInformationNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"hmacSignature":"b0ea55c2fe60d4d1d605e9c385e0e7...","modificationMerchantReferences":"9123140123220028"},"amount":{"currency":"EUR","value":1000},"eventCode":"REQUEST_FOR_INFORMATION","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-REQUEST_FOR_INFORMATION-request_for_information"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.SecondChargebackNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"chargebackReasonCode":"502","chargebackSchemeCode":"jcb","modificationMerchantReferences":"shopperReferenceTest"},"amount":{"currency":"EUR","value":1000},"eventCode":"SECOND_CHARGEBACK","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","paymentMethod":"jcb","pspReference":"QFQTPCQ8HXSKGK82","reason":"502:Cardmember Dispute","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-SECOND_CHARGEBACK-second_chargeback"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.SettledReversedNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"expectedValueDate":"2026-08-20","settlementReference":"OBK5EUCZL6BDL3RW"},"amount":{"currency":"USD","value":10000},"eventCode":"SETTLED_REVERSED","eventDate":"2026-07-20T21:40:59+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"ZTRB7QZPHD4Z8F75","paymentMethod":"visa","pspReference":"VND3Q7F9F3PNXT75","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-SETTLED_REVERSED-settled_reversed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.ModificationNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"paymentMethodVariant":"visa"},"amount":{"currency":"EUR","value":1000},"eventCode":"TECHNICAL_CANCEL","eventDate":"2018-07-18T22:35:14+02:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_ORIGINAL_REFERENCE","originalReference":"8313547924770610","paymentMethod":"visa","pspReference":"8515208516304269","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-TECHNICAL_CANCEL-technical_cancel"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Standard.ModificationNotificationRequest.self,
                ##"{"live":"false","notificationItems":[{"NotificationRequestItem":{"additionalData":{"paymentMethodVariant":"mc"},"amount":{"currency":"EUR","value":1000},"eventCode":"VOID_PENDING_REFUND","eventDate":"2021-01-01T01:00:00+01:00","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantReference":"YOUR_MERCHANT_REFERENCE","originalReference":"9913140798220028","paymentMethod":"mc","pspReference":"QFQTPCQ8HXSKGK82","reason":"","success":"true"}}]}"##
            ),
            "Webhooks.Standard|post-VOID_PENDING_REFUND-void_pending_refund"
        )
    }
}
