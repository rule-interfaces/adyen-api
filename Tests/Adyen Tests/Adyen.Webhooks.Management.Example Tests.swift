import Adyen_Webhooks_Management
import Testing

@Suite struct `Adyen.Webhooks.Management.Example Tests` {}

extension `Adyen.Webhooks.Management.Example Tests` {
    @Test
    func `the examples of Webhooks.Management are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Management.MerchantCreatedNotificationRequest.self,
                ##"{"createdAt":"2022-08-12T10:50:01+02:00","data":{"capabilities":{"sendToTransferInstrument":{"requested":true,"requestedLevel":"notApplicable"}},"companyId":"YOUR_COMPANY_ID","merchantId":"MC3224X22322535GH8D537TJR","status":"PreActive"},"environment":"test","type":"merchant.created"}"##
            ),
            "Webhooks.Management|post-merchant.created-merchant.created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Management.MerchantUpdatedNotificationRequest.self,
                ##"{"createdAt":"2022-09-20T13:42:31+02:00","data":{"capabilities":{"receivePayments":{"allowed":true,"requested":true,"requestedLevel":"notApplicable","verificationStatus":"valid"}},"legalEntityId":"LE322KH223222F5GNNW694PZN","merchantId":"YOUR_MERCHANT_ID","status":"PreActive"},"environment":"test","type":"merchant.updated"}"##
            ),
            "Webhooks.Management|post-merchant.updated-merchant-updated-valid"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Management.MerchantUpdatedNotificationRequest.self,
                ##"{"createdAt":"2022-09-20T13:41:12+02:00","data":{"capabilities":{"receivePayments":{"allowed":false,"problems":[{"entity":{"id":"LE322KH223222F5GNNW694PZN","type":"LegalEntity"},"verificationErrors":[{"code":"2_8064","message":"'UBO through ownership' was missing.","remediatingActions":[{"code":"2_123","message":"Add 'organization.entityAssociations' of type 'uboThroughOwnership' to legal entity"}],"type":"dataMissing"},{"code":"1_30","message":"Individual details couldn't be verified","remediatingActions":[{"code":"1_300","message":"Update individual details"}],"subErrors":[{"code":"1_3000","message":"The user couldn't be verified","remediatingActions":[{"code":"1_300","message":"Update individual details"},{"code":"1_301","message":"Upload an ID document"}],"type":"invalidInput"}],"type":"invalidInput"}]}],"requested":true,"requestedLevel":"notApplicable","verificationStatus":"invalid"}},"legalEntityId":"LE322KH223222F5GNNW694PZN","merchantId":"YOUR_MERCHANT_ID","status":"PreActive"},"environment":"test","type":"merchant.updated"}"##
            ),
            "Webhooks.Management|post-merchant.updated-merchant-updated-with-errors"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Management.PaymentMethodCreatedNotificationRequest.self,
                ##"{"createdAt":"2022-01-24T14:59:11+01:00","data":{"id":"PM3224R223224K5FH4M2K9B86","merchantId":"MERCHANT_ACCOUNT","status":"success","storeId":"ST322LJ223223K5F4SQNR9XL5","type":"visa"},"environment":"test","type":"paymentMethod.created"}"##
            ),
            "Webhooks.Management|post-paymentMethod.created-paymentMethod.created"
        )
    }
}
