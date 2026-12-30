import Adyen_Transfers
import Testing

@Suite struct `Adyen.Transfers.Example Tests` {}

extension `Adyen.Transfers.Example Tests` {
    @Test
    func `the examples of Transfers are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Grants.Request.Create.self,
                ##"{"counterparty":{"balanceAccountId":"BA00000000000000000000001"},"grantAccountId":"CG00000000000000000000001","grantOfferId":"0000000000000001"}"##
            ),
            "Transfers|post-grants-requestGrant"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.CapitalGrant.self,
                ##"{"amount":{"currency":"EUR","value":1000000},"balances":{"currency":"EUR","fee":120000,"principal":1000000,"total":1120000},"counterparty":{"accountHolderId":"AH00000000000000000000001","balanceAccountId":"BA00000000000000000000001"},"fee":{"amount":{"currency":"EUR","value":120000}},"grantAccountId":"CG00000000000000000000001","grantOfferId":"0000000000000001","id":"GR00000000000000000000001","repayment":{"basisPoints":1400},"status":"Pending"}"##
            ),
            "Transfers|post-grants-requestGrant-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.TransactionSearchResponse.self,
                ##"{"_links":{"next":{"href":"https://balanceplatform-api-test.adyen.com/btl/v4/transactions?balancePlatform=TestBalancePlatform&createdUntil=2023-08-20T13%3A07%3A40Z&createdSince=2023-08-10T10%3A50%3A40Z&cursor=S2B-c0p1N0tdN0l6RGhYK1YpM0lgOTUyMDlLXElyKE9LMCtyaFEuMj1NMHgidCsrJi1ZNnhqXCtqVi5JPGpRK1F2fCFqWzU33JTojSVNJc1J1VXhncS10QDd6JX9FQFl5Zn0uNyUvSXJNQTo"}},"data":[{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001"},"amount":{"currency":"USD","value":-1000},"balanceAccount":{"description":"Your description for the account holder","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-10T14:51:33+02:00","creationDate":"2023-08-10T14:51:20+02:00","id":"EVJN42272224222B5JB8BRC84N686ZEUR","status":"booked","transfer":{"id":"3JNC3O5ZVFLLGV4B","reference":"Your internal reference for the transfer"},"valueDate":"2023-08-10T14:51:20+02:00"},{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001"},"amount":{"currency":"USD","value":123},"balanceAccount":{"description":"Your description for the account holder","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-10T15:34:40+02:00","creationDate":"2023-08-10T15:34:31+02:00","id":"EVJN4227C224222B5JB8G3Q89N2NB6EUR","status":"booked","transfer":{"id":"48POO45ZVG11166J","reference":"Your internal reference for the transfer"},"valueDate":"2023-08-10T15:34:31+02:00"},{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001"},"amount":{"currency":"USD","value":-10000},"balanceAccount":{"description":"Your description for the account holder","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-11T13:45:57+02:00","creationDate":"2023-08-11T13:45:46+02:00","id":"EVJN4227C224222B5JBD3XHF8P3L8GUSD","status":"booked","transfer":{"id":"48RTTW5ZVT8KU9DV","reference":"my-reference"},"valueDate":"2023-08-11T13:45:46+02:00"},{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001"},"amount":{"currency":"USD","value":1000},"balanceAccount":{"description":"Your description for the account holder","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-11T13:45:58+02:00","creationDate":"2023-08-11T13:45:51+02:00","id":"EVJN42272224222B5JBD3XJGHF4J26USD","status":"booked","transfer":{"id":"48TYZO5ZVT8M1K47","reference":"my-reference"},"valueDate":"2023-08-11T13:45:51+02:00"}]}"##
            ),
            "Transfers|get-transactions-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transaction.self,
                ##"{"accountHolder":{"description":"Your description of the account holder","id":"AH00000000000000000000001"},"amount":{"currency":"EUR","value":-10000},"balanceAccount":{"description":"Your description of the balance account","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-11T16:19:39+02:00","creationDate":"2023-08-11T16:19:35+02:00","id":"EVJN4227C224222B5JBDHPTD672M52EUR","status":"booked","transfer":{"id":"48TYZO5ZVURJ2FCW","reference":"Your internal reference for the transfer"},"valueDate":"2023-08-11T16:19:35+02:00"}"##
            ),
            "Transfers|get-transactions-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.FindTransfersResponse.self,
                ##"{"_links":{"next":{"href":"https://balanceplatform-api-test.adyen.com/btl/v4/transfers?balancePlatform=YOUR_BALANCE_PLATFORM&createdUntil=2021-12-21T00%3A00%3A00Z&createdSince=2021-03-21T00%3A00%3A00Z&limit=2&cursor=S2B-TSAjOkIrYlIlbjdqe0RreHRyM32lKRSxubXBHRkhHL2E32XitQQz5SfzpucD5HbHwpM1p6NDR1eXVQLFF6MmY33J32sobDxQYT90MHIud1hwLnd6JitcX32xJ"}},"data":[{"accountHolder":{"description":"S. Eller - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":5400},"balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","balances":[{"balance":-5400,"currency":"EUR","received":0,"reserved":0}],"category":"internal","categoryData":{"type":"internal"},"counterparty":{"balanceAccountId":"BA00000000000000000000001"},"creationDate":"2021-05-03T15:20:06+02:00","description":"Your description","direction":"outgoing","events":[{"bookingDate":"2021-05-03T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55G92ZXF","mutations":[{"currency":"EUR","received":-5400}],"status":"received","type":"accounting","valueDate":"2021-05-03T14:53:39+01:00"},{"bookingDate":"2021-05-03T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55GB4TPV","mutations":[{"currency":"EUR","received":5400,"reserved":-5400}],"status":"authorised","type":"accounting","valueDate":"2021-05-03T14:53:39+01:00"},{"bookingDate":"2021-05-03T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55GD53HZ","mutations":[{"balance":-5400,"currency":"EUR","received":0,"reserved":5400}],"status":"booked","transactionId":"EVJN4233Q22322375JQ72V55GD53HZEUR","type":"accounting","valueDate":"2021-05-03T14:53:39+01:00"}],"id":"1W1UG35QQEBJLHZ8","reason":"approved","reference":"312M2060T6S4UOIF","sequenceNumber":3,"status":"booked","type":"internalTransfer"},{"accountHolder":{"description":"S. Doe - Staff 124","id":"AH443397232222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":15000},"balanceAccount":{"description":"My Balance Account","id":"BA3227C2582222B5B9SCR82VHM"},"balancePlatform":"YOUR_BALANCE_PLATFORM","balances":[{"balance":-15000,"currency":"EUR","received":0,"reserved":0}],"category":"internal","categoryData":{"type":"internal"},"counterparty":{"balanceAccountId":"BA00000000000000000000001"},"creationDate":"2021-08-02T15:20:06+02:00","description":"Your description","direction":"outgoing","events":[{"bookingDate":"2021-08-02T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55G92ZXF","mutations":[{"currency":"EUR","received":-15000}],"status":"received","type":"accounting","valueDate":"2021-08-02T14:53:39+01:00"},{"bookingDate":"2021-08-02T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55GB4TPV","mutations":[{"currency":"EUR","received":15000,"reserved":-15000}],"status":"authorised","type":"accounting","valueDate":"2021-08-02T14:53:39+01:00"},{"bookingDate":"2021-08-02T14:53:39+01:00","id":"EVASDFOUPASFDHSADFA6SN65FG6TD53HZ","mutations":[{"balance":-15000,"currency":"EUR","received":0,"reserved":15000}],"status":"booked","transactionId":"EVJN4233Q22322375JQ6SN65FG6TFTEUR","type":"accounting","valueDate":"2021-08-02T14:53:39+01:00"}],"id":"312M2060T5Z3YWYQ","reason":"approved","reference":"312M2060T6S4UOIF","sequenceNumber":3,"status":"booked","type":"internalTransfer"}]}"##
            ),
            "Transfers|get-transfers-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":110000},"balanceAccountId":"BAB8B2C3D4E5F6G7H8D9J6GD4","category":"bank","counterparty":{"bankAccount":{"accountHolder":{"address":{"city":"San Francisco","country":"US","line1":"274","line2":"Brannan Street","postalCode":"94678","stateOrProvince":"CA"},"fullName":"A. Klaassen"},"accountIdentification":{"accountNumber":"123456789","bic":"BOFAUS3NXXX","type":"numberAndBic"}}},"description":"Your description for the transfer","priority":"crossBorder","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary"}"##
            ),
            "Transfers|post-transfers-payout-cross-border"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":110000},"balanceAccountId":"BAB8B2C3D4E5F6G7H8D9J6GD4","category":"bank","counterparty":{"transferInstrumentId":"SE1234567890ABC1234567890"},"description":"Your description for the transfer","priority":"crossBorder","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary"}"##
            ),
            "Transfers|post-transfers-payout-cross-border-platforms"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":110000},"balanceAccountId":"BAB8B2C3D4E5F6G7H8D9J6GD4","category":"bank","counterparty":{"bankAccount":{"accountHolder":{"fullName":"A. Klaassen"},"accountIdentification":{"iban":"NL91ABNA0417164300","type":"iban"}}},"description":"Your description for the transfer","priority":"regular","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary"}"##
            ),
            "Transfers|post-transfers-payout-local-transfer-sepa"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":110000},"balanceAccountId":"BAB8B2C3D4E5F6G7H8D9J6GD4","category":"bank","counterparty":{"bankAccount":{"accountHolder":{"fullName":"A. Klaassen"},"accountIdentification":{"accountNumber":"123456789","routingNumber":"011000138","type":"usLocal"}}},"description":"Your description for the transfer","priority":"regular","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary"}"##
            ),
            "Transfers|post-transfers-payout-local-transfer-us"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":10000},"balanceAccountId":"BAB8B2C3D4E5F6G7H8D9J6GD4","category":"internal","counterparty":{"balanceAccountId":"BA32272223222B5LPRFDW7J9G"},"description":"Your description for the transfer","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary"}"##
            ),
            "Transfers|post-transfers-payout-to-balance-account"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":10000},"balanceAccountId":"BA00000000000000000000001","category":"card","counterparty":{"card":{"cardHolder":{"address":{"city":"San Francisco","country":"US","line1":"274","line2":"Brannan St","postalCode":"94107","stateOrProvince":"CA"},"firstName":"Albert","lastName":"Klaassen","type":"individual"},"cardIdentification":{"expiryMonth":"03","expiryYear":"2030","number":"4321123456788765"}}},"description":"Your internal description for the transfer","reference":"Your internal reference for the transfer"}"##
            ),
            "Transfers|post-transfers-payout-to-card-raw"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"USD","value":10000},"balanceAccountId":"BA00000000000000000000001","category":"card","counterparty":{"card":{"cardHolder":{"address":{"city":"San Francisco","country":"US","line1":"274","line2":"Brannan St","postalCode":"94107","stateOrProvince":"CA"},"firstName":"Albert","lastName":"Klaassen","reference":"Your reference for the cardholder","type":"individual"},"cardIdentification":{"storedPaymentMethodId":"ZMV627QSCQVDKG66"}}},"description":"Your internal description for the transfer","reference":"Your internal reference for the transfer"}"##
            ),
            "Transfers|post-transfers-payout-to-card-tokenized"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":80000},"balanceAccountId":"BAB8B2C3D4E5F6G7H8D9J6GD4","category":"bank","counterparty":{"transferInstrumentId":"SE1234567890ABC1234567890"},"description":"Your description for the transfer","priority":"regular","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary"}"##
            ),
            "Transfers|post-transfers-payout-to-transfer-instrument"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your account holder description","id":"AH3227C223222C5GXQXF658WB","reference":"Your account holder reference"},"amount":{"currency":"EUR","value":110000},"balanceAccount":{"description":"Your balance account description","id":"BAB8B2C3D4E5F6G7H8D9J6GD4","reference":"Your balance account reference"},"category":"bank","categoryData":{"priority":"crossBorder","type":"bank"},"counterparty":{"bankAccount":{"accountHolder":{"address":{"city":"San Francisco","country":"US","line1":"274","line2":"Brannan Street","postalCode":"94678","stateOrProvince":"CA"},"fullName":"A. Klaassen"},"accountIdentification":{"accountNumber":"123456789","bic":"BOFAUS3NXXX","type":"numberAndBic"}}},"description":"Your description for the transfer","direction":"outgoing","id":"1W1UG35U8A9J5ZLG","paymentInstrument":{"description":"Your payment instrument description","id":"PI3222G223222G59347DAA265","reference":"Your payment instrument reference"},"reason":"pending","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary","status":"received"}"##
            ),
            "Transfers|post-transfers-payout-cross-border-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your account holder description","id":"AH3227C223222C5GXQXF658WB","reference":"Your account holder reference"},"amount":{"currency":"EUR","value":110000},"balanceAccount":{"description":"Your balance account description","id":"BAB8B2C3D4E5F6G7H8D9J6GD4","reference":"Your balance account reference"},"category":"bank","counterparty":{"transferInstrumentId":"SE1234567890ABC1234567890"},"description":"Your description for the transfer","direction":"outgoing","id":"1W1UG35U8A9J5ZLG","paymentInstrument":{"description":"Your payment instrument description","id":"PI3222G223222G59347DAA265","reference":"Your payment instrument reference"},"reason":"pending","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary","status":"received"}"##
            ),
            "Transfers|post-transfers-payout-cross-border-platforms-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your account holder description","id":"AH00000000000000000000001","reference":"Your account holder reference"},"amount":{"currency":"EUR","value":10000},"balanceAccount":{"description":"Your balance account description","id":"BA00000000000000000000001"},"category":"bank","categoryData":{"priority":"crossBorder","type":"bank"},"counterparty":{"bankAccount":{"accountHolder":{"address":{"city":"Paris","country":"FR","line1":"6-8 Boulevard Haussmann","postalCode":"75009"},"fullName":"Jean Dupont","type":"unknown"},"accountIdentification":{"iban":"FR0000000000000000000000117","type":"iban"}}},"creationDate":"2024-01-01T00:00:00Z","description":"Your description for the transfer","direction":"outgoing","id":"4VXO00000000000001","reason":"notEnoughBalance","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your reference for the beneficiary","status":"refused","type":"bankTransfer"}"##
            ),
            "Transfers|post-transfers-payout-cross-border-refused-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your account holder description","id":"AH3227C223222C5GXQXF658WB","reference":"Your account holder reference"},"amount":{"currency":"EUR","value":110000},"balanceAccount":{"description":"Your balance account description","id":"BAB8B2C3D4E5F6G7H8D9J6GD4","reference":"Your balance account reference"},"category":"bank","categoryData":{"priority":"regular","type":"bank"},"counterparty":{"bankAccount":{"accountHolder":{"fullName":"A. Klaassen"},"accountIdentification":{"iban":"NL91ABNA0417164300","type":"iban"}}},"description":"Your description for the transfer","direction":"outgoing","id":"1W1UG35U8A9J5ZLG","paymentInstrument":{"description":"Your payment instrument description","id":"PI3222G223222G59347DAA265","reference":"Your payment instrument reference"},"reason":"pending","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary","status":"received"}"##
            ),
            "Transfers|post-transfers-payout-local-transfer-sepa-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your account holder description","id":"AH3227C223222C5GXQXF658WB","reference":"Your account holder reference"},"amount":{"currency":"USD","value":110000},"balanceAccount":{"description":"Your balance account description","id":"BAB8B2C3D4E5F6G7H8D9J6GD4","reference":"Your balance account reference"},"category":"bank","categoryData":{"priority":"regular","type":"bank"},"counterparty":{"bankAccount":{"accountHolder":{"fullName":"A. Klaassen"},"accountIdentification":{"accountNumber":"123456789","routingNumber":"011000138","type":"usLocal"}}},"description":"Your description for the transfer","direction":"outgoing","id":"1W1UG35U8A9J5ZLG","paymentInstrument":{"description":"Your payment instrument description","id":"PI3222G223222G59347DAA265","reference":"Your payment instrument reference"},"reason":"pending","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary","status":"received"}"##
            ),
            "Transfers|post-transfers-payout-local-transfer-us-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your account holder description","id":"AH3227C223222C5GXQXF658WB","reference":"Your account holder reference"},"amount":{"currency":"EUR","value":10000},"balanceAccount":{"description":"Your balance account description","id":"BAB8B2C3D4E5F6G7H8D9J6GD4","reference":"Your balance account reference"},"category":"internal","counterparty":{"balanceAccountId":"BA32272223222B5LPRFDW7J9G"},"description":"Your description for the transfer","direction":"outgoing","id":"1W1UG35U8A9J5ZLG","reason":"pending","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary","status":"received"}"##
            ),
            "Transfers|post-transfers-payout-to-balance-account-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001"},"amount":{"currency":"USD","value":10000},"balanceAccount":{"description":"Your description for the balance account","id":"BA00000000000000000000001"},"category":"card","counterparty":{"card":{"cardHolder":{"address":{"city":"San Francisco","country":"US","line1":"274","line2":"Brannan St","postalCode":"94107","stateOrProvince":"CA"},"firstName":"Albert","lastName":"Klaassen","type":"individual"},"cardIdentification":{"expiryMonth":"03","expiryYear":"2030","number":"432112******8765"}}},"creationDate":"2023-12-28T15:26:06+01:00","description":"Your internal description of the transfer","direction":"outgoing","id":"48POP561F0ZWWLNW","reason":"pending","reference":"Your internal reference for the transfer","status":"received","type":"cardTransfer"}"##
            ),
            "Transfers|post-transfers-payout-to-card-raw-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001"},"amount":{"currency":"USD","value":10000},"balanceAccount":{"description":"Your description for the balance account","id":"BA00000000000000000000001"},"category":"card","counterparty":{"card":{"cardHolder":{"address":{"city":"San Francisco","country":"US","line1":"274","line2":"Brannan St","postalCode":"94107","stateOrProvince":"CA"},"firstName":"Albert","lastName":"Klaassen","reference":"Your reference for the cardholder","type":"individual"},"cardIdentification":{"storedPaymentMethodId":"ZMV627QSCQVDKG66"}}},"creationDate":"2024-06-11T16:12:32+02:00","description":"Your internal description of the transfer","direction":"outgoing","id":"4VXLNQ638WU0IAN3","reason":"pending","reference":"Your internal reference for the transfer","status":"received","type":"cardTransfer"}"##
            ),
            "Transfers|post-transfers-payout-to-card-tokenized-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.Transfer.self,
                ##"{"accountHolder":{"description":"Your account holder description","id":"AH3227C223222C5GXQXF658WB","reference":"Your account holder reference"},"amount":{"currency":"EUR","value":80000},"balanceAccount":{"description":"Your balance account description","id":"BAB8B2C3D4E5F6G7H8D9J6GD4","reference":"Your balance account reference"},"category":"bank","categoryData":{"priority":"regular","type":"bank"},"counterparty":{"transferInstrumentId":"SE1234567890ABC1234567890"},"description":"Your description for the transfer","direction":"outgoing","id":"1W1UG35U8A9J5ZLG","paymentInstrument":{"description":"Your payment instrument description","id":"PI3222G223222G59347DAA265","reference":"Your payment instrument reference"},"reason":"pending","reference":"Your internal reference for the transfer","referenceForBeneficiary":"Your-reference-sent-to-the-beneficiary","status":"received"}"##
            ),
            "Transfers|post-transfers-payout-to-transfer-instrument-202"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Approve.RequestValues.CallAsFunction.self,
                ##"{"transferIds":["APUFHASUDF4AS","407ASFPUAHSFA"]}"##
            ),
            "Transfers|post-transfers-approve-transfers-approve"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Cancel.RequestValues.CallAsFunction.self,
                ##"{"transferIds":["APUFHASUDF4AS","407ASFPUAHSFA"]}"##
            ),
            "Transfers|post-transfers-cancel-transfers-cancel"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.TransferData.self,
                ##"{"accountHolder":{"description":"S. Eller - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":5400},"balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","balances":[{"balance":-5400,"currency":"EUR","received":0,"reserved":0}],"category":"internal","categoryData":{"type":"internal"},"counterparty":{"balanceAccountId":"BA00000000000000000000001"},"creationDate":"2021-05-03T15:20:06+02:00","description":"Your description","direction":"outgoing","events":[{"bookingDate":"2021-05-03T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55G92ZXF","mutations":[{"currency":"EUR","received":-5400}],"status":"received","type":"accounting","valueDate":"2021-05-03T14:53:39+01:00"},{"bookingDate":"2021-05-03T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55GB4TPV","mutations":[{"currency":"EUR","received":5400,"reserved":-5400}],"status":"authorised","type":"accounting","valueDate":"2021-05-03T14:53:39+01:00"},{"bookingDate":"2021-05-03T14:53:39+01:00","id":"EVJN4233Q22322375JQ72V55GD53HZ","mutations":[{"balance":-5400,"currency":"EUR","received":0,"reserved":5400}],"status":"booked","transactionId":"EVJN4233Q22322375JQ72V55GD53HZEUR","type":"accounting","valueDate":"2021-05-03T14:53:39+01:00"}],"id":"1W1UG35QQEBJLHZ8","reason":"approved","reference":"312M2060T6S4UOIF","sequenceNumber":3,"status":"booked","type":"internalTransfer"}"##
            ),
            "Transfers|get-transfers-id-success-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Transfers.Request.ReturnFunds.self,
                ##"{"amount":{"currency":"EUR","value":189},"reference":"Your internal reference for the return"}"##
            ),
            "Transfers|post-transfers-transferId-returns-transfers-return"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.ReturnTransferResponse.self,
                ##"{"id":"1W1UG35QQEBJLHZ8","reference":"Your internal reference for the return","status":"Authorised","transferId":"1W1UG35U8A9J5ZLG"}"##
            ),
            "Transfers|post-transfers-transferId-returns-transfers-return-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.API.Cashouts.Request.Create.self,
                ##"{"amount":{"currency":"EUR","value":50000},"counterparty":{"transferInstrumentId":"SE00000000000000000000001"},"description":"Cashout to bank account","fee":{"amount":{"currency":"EUR","value":500}},"instructingBalanceAccountId":"BA00000000000000000000001","referenceForBeneficiary":"CASHOUT-REF-001"}"##
            ),
            "Transfers|initiate-cashout"
        )
        #expect(
            try Example.keeps(
                Adyen.Transfers.CashOut.self,
                ##"{"amount":{"currency":"EUR","value":50000},"counterparty":{"transferInstrumentId":"SE00000000000000000000001"},"description":"Cashout to bank account","fee":{"amount":{"currency":"EUR","value":500}},"id":"CO00000000000000000000001","instructingBalanceAccountId":"BA00000000000000000000001","referenceForBeneficiary":"CASHOUT-REF-001","transfers":[{"amount":{"currency":"EUR","value":50500},"id":"400F6060JMB1I0AB","type":"cashoutRepayment"},{"amount":{"currency":"EUR","value":500},"id":"400F6060JMB1I0AA","type":"cashoutFee"}]}"##
            ),
            "Transfers|instruct-cashout"
        )
    }
}
