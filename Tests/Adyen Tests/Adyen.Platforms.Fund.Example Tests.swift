import Adyen_Platforms_Fund
import Testing

@Suite struct `Adyen.Platforms.Fund.Example Tests` {}

extension `Adyen.Platforms.Fund.Example Tests` {
    @Test
    func `the examples of Platforms.Fund are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.AccountHolderBalance.Request.Get.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER"}"##
            ),
            "Platforms.Fund|post-accountHolderBalance-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.AccountHolderTransactionList.Request.List.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","transactionListsPerAccount":[{"accountCode":"195752115","page":1}]}"##
            ),
            "Platforms.Fund|post-accountHolderTransactionList-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.AccountHolderTransactionList.Request.List.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","transactionListsPerAccount":[{"accountCode":"2e64b396-1200-4474-b848-0cb06b52b3c7","page":2}],"transactionStatuses":["PendingCredit","Credited","Debited"]}"##
            ),
            "Platforms.Fund|post-accountHolderTransactionList-specific"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.DebitAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"ACCOUNT_HOLDER_CODE","amount":{"currency":"USD","value":6200},"bankAccountUUID":"000b81aa-ae7e-4492-aa7e-72b2129dce0c","description":"YOUR_DESCRIPTION","merchantAccount":"YOUR_MERCHANT_ACCOUNT","splits":[{"account":"8535516988037431","amount":{"value":6000},"reference":"YOUR_SPLIT_REFERENCE_1","type":"MarketPlace"},{"amount":{"value":200},"reference":"YOUR_SPLIT_REFERENCE_2","type":"Commission"}]}"##
            ),
            "Platforms.Fund|post-debitAccountHolder-debit-account-holder"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Platforms.Fund.DebitAccountHolderResponse.self,
                ##"{"pspReference":"8816480354727275","submittedAsync":"false"}"##
            ),
            "Platforms.Fund|post-debitAccountHolder-debit-account-holder-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.PayoutAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountCode":"118731451","accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","amount":{"currency":"EUR","value":99792},"bankAccountUUID":"000b81aa-ae7e-4492-aa7e-72b2129dce0c","description":"12345 – Test"}"##
            ),
            "Platforms.Fund|post-payoutAccountHolder-oneOff"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.RefundFundsTransfer.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":1000},"merchantReference":"YOUR_REFERENCE_ID","originalReference":"PSP_REFERENCE_OF_TRANSFER_TO_REFUND"}"##
            ),
            "Platforms.Fund|post-refundFundsTransfer-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.RefundNotPaidOutTransfers.RequestValues.CallAsFunction.self,
                ##"{"accountCode":"189184578","accountHolderCode":"CODE_OF_ACCOUNT_HOLDER"}"##
            ),
            "Platforms.Fund|post-refundNotPaidOutTransfers-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.SetupBeneficiary.RequestValues.CallAsFunction.self,
                ##"{"destinationAccountCode":"128952522","merchantReference":"YOUR_REFERENCE_ID","sourceAccountCode":"134498192"}"##
            ),
            "Platforms.Fund|post-setupBeneficiary-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Fund.API.TransferFunds.RequestValues.CallAsFunction.self,
                ##"{"amount":{"currency":"EUR","value":2000},"destinationAccountCode":"190324759","sourceAccountCode":"100000000","transferCode":"TransferCode_1"}"##
            ),
            "Platforms.Fund|post-transferFunds-basic"
        )
    }
}
