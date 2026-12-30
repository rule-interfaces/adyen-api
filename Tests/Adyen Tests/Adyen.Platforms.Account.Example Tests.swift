import Adyen_Platforms_Account
import Testing

@Suite struct `Adyen.Platforms.Account.Example Tests` {}

extension `Adyen.Platforms.Account.Example Tests` {
    @Test
    func `the examples of Platforms.Account are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.CloseAccount.RequestValues.CallAsFunction.self,
                ##"{"accountCode":"CODE_OF_ACCOUNT"}"##
            ),
            "Platforms.Account|post-closeAccount-closeAccount"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.CloseAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER"}"##
            ),
            "Platforms.Account|post-closeAccountHolder-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.CreateAccount.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER"}"##
            ),
            "Platforms.Account|post-createAccount-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.CreateAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"address":{"country":"US"},"businessDetails":{"doingBusinessAs":"Real Good Restaurant","legalBusinessName":"Real Good Restaurant Inc.","shareholders":[{"address":{"country":"NL"},"email":"testshareholder@email.com","name":{"firstName":"John","lastName":"Carpenter"},"shareholderType":"Controller"}]},"email":"test@email.com","webAddress":"https://www.your-website.com"},"legalEntity":"Business"}"##
            ),
            "Platforms.Account|post-createAccountHolder-business"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.CreateAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"address":{"country":"US"},"email":"tim@green.com","individualDetails":{"name":{"firstName":"Tim","lastName":"Green"}},"webAddress":"https://www.your-website.com"},"legalEntity":"Individual"}"##
            ),
            "Platforms.Account|post-createAccountHolder-individual"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.CreateAccountHolderResponse.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"address":{"country":"US"},"bankAccountDetails":[],"businessDetails":{"doingBusinessAs":"Real Good Restaurant","legalBusinessName":"Real Good Restaurant Inc.","shareholders":[{"address":{"country":"NL"},"email":"testshareholder@email.com","name":{"firstName":"John","lastName":"Carpenter"},"shareholderCode":"SHAREHOLDER_CODE","shareholderType":"Controller"}]},"email":"test@email.com","merchantCategoryCode":"MCC_DEFAULT_VALUE","payoutMethods":[],"webAddress":"https://www.your-website.com"},"accountHolderStatus":{"events":[],"payoutState":{"allowPayout":true,"disabled":false,"payoutLimit":{"currency":"USD","value":0},"tierNumber":0},"processingState":{"disabled":false,"processedFrom":{"currency":"USD","value":0},"processedTo":{"currency":"USD","value":0},"tierNumber":0},"status":"Active"},"invalidFields":[],"legalEntity":"Business","pspReference":"ALPHANUMERIC_UNIQUE_RESPONSE_REFERENCE","verification":{}}"##
            ),
            "Platforms.Account|post-createAccountHolder-business-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.CreateAccountHolderResponse.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"address":{"country":"US"},"bankAccountDetails":[],"email":"tim@green.com","individualDetails":{"name":{"firstName":"Tim","lastName":"Green"}},"merchantCategoryCode":"5045","payoutMethods":[],"webAddress":"https://www.your-website.com"},"accountHolderStatus":{"events":[],"payoutState":{"allowPayout":true,"disabled":false,"payoutLimit":{"currency":"USD","value":0},"tierNumber":0},"processingState":{"disabled":false,"processedFrom":{"currency":"USD","value":0},"processedTo":{"currency":"USD","value":0},"tierNumber":0},"status":"Active"},"invalidFields":[],"legalEntity":"Individual","pspReference":"ALPHANUMERIC_UNIQUE_RESPONSE_REFERENCE","verification":{}}"##
            ),
            "Platforms.Account|post-createAccountHolder-individual-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.DeleteBankAccounts.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","bankAccountUUIDs":["eeb6ed22-3bae-483c-83b9-bc2097a75d40"]}"##
            ),
            "Platforms.Account|post-deleteBankAccounts-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.DeleteLegalArrangements.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","legalArrangements":[{"legalArrangementCode":"cdf92f5a-a114-4ce6-8f19-c3f6ec83141c"}]}"##
            ),
            "Platforms.Account|post-deleteLegalArrangements-arrangements"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.DeleteLegalArrangements.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","legalArrangements":[{"legalArrangementCode":"cdf92f5a-a114-4ce6-8f19-c3f6ec83141c","legalArrangementEntityCodes":["755881d3-d6b0-4b34-8ace-1caceb8add63"]}]}"##
            ),
            "Platforms.Account|post-deleteLegalArrangements-entities"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.GenericResponse.self,
                ##"{"invalidFields":[],"pspReference":"8816080397613514"}"##
            ),
            "Platforms.Account|post-deleteLegalArrangements-arrangements-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.DeletePayoutMethods.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","payoutMethodCodes":["34b6ed22-3bae-483c-83b9-bc2097a75d40"]}"##
            ),
            "Platforms.Account|post-deletePayoutMethods-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.DeleteShareholders.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","shareholderCodes":["9188218c-576e-4cbe-8e86-72722f453920"]}"##
            ),
            "Platforms.Account|post-deleteShareholders-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.GetAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountCode":"CODE_OF_ACCOUNT"}"##
            ),
            "Platforms.Account|post-getAccountHolder-accountCode"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.GetAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER"}"##
            ),
            "Platforms.Account|post-getAccountHolder-accountHolderCode"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.GetTaxForm.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","formType":"1099-K","year":2020}"##
            ),
            "Platforms.Account|post-getTaxForm-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.GetUploadedDocuments.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","bankAccountUUID":"EXAMPLE_UUID"}"##
            ),
            "Platforms.Account|post-getUploadedDocuments-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.SuspendAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER"}"##
            ),
            "Platforms.Account|post-suspendAccountHolder-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UnSuspendAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER"}"##
            ),
            "Platforms.Account|post-unSuspendAccountHolder-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UpdateAccount.RequestValues.CallAsFunction.self,
                ##"{"accountCode":"CODE_OF_ACCOUNT","payoutSchedule":{"action":"CLOSE","schedule":"WEEKLY"}}"##
            ),
            "Platforms.Account|post-updateAccount-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UpdateAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"businessDetails":{"shareholders":[{"address":{"city":"San Francisco","country":"US","houseNumberOrName":"274","postalCode":"94107","stateOrProvince":"CA","street":"Brannan"},"email":"testshareholder2@email.com","name":{"firstName":"Shelly","lastName":"Eller"},"personalData":{"dateOfBirth":"1970-01-01","documentData":[{"number":"1234567890","type":"ID"}]},"shareholderType":"Controller"}],"taxId":"123456789"},"email":"test@email.com","fullPhoneNumber":"+14154890281","webAddress":"http://www.accountholderwebsite.com"}}"##
            ),
            "Platforms.Account|post-updateAccountHolder-addShareholders"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UpdateAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"bankAccountDetails":[{"accountNumber":"1678116852","branchCode":"053101273","countryCode":"US","currencyCode":"USD","ownerCity":"Springfield","ownerCountryCode":"US","ownerHouseNumberOrName":"100","ownerName":"Tim Green","ownerPostalCode":"02894","ownerState":"AZ","ownerStreet":"Main Street"}],"email":"tim@green.com","individualDetails":{"name":{"firstName":"Tim","lastName":"Green"}}}}"##
            ),
            "Platforms.Account|post-updateAccountHolder-bankAccountDetails"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UpdateAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"businessDetails":{"shareholders":[{"address":{"city":"Amsterdam","country":"NL","houseNumberOrName":"1","postalCode":"1111AA","stateOrProvince":"NH","street":"Main Street"},"email":"testshareholder2@email.com","name":{"firstName":"Shelly","lastName":"Eller"},"shareholderType":"Owner"}],"taxId":"BV123456789"},"email":"test@email.com","fullPhoneNumber":"+31612345678","webAddress":"http://www.accountholderwebsite.com"}}"##
            ),
            "Platforms.Account|post-updateAccountHolder-businessDetails"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UpdateAccountHolder.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"address":{"city":"NY","country":"US","houseNumberOrName":"100","postalCode":"12345","stateOrProvince":"NH","street":"Main Street"},"email":"test@adyen.com","fullPhoneNumber":"+31612345678","merchantCategoryCode":"7999","webAddress":"http://www.accountholderwebsite.com"}}"##
            ),
            "Platforms.Account|post-updateAccountHolder-general"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.UpdateAccountHolderResponse.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"bankAccountDetails":[],"businessDetails":{"shareholders":[{"address":{"city":"San Francisco","country":"US","houseNumberOrName":"274","postalCode":"94107","stateOrProvince":"CA","street":"Brannan"},"email":"testshareholder2@email.com","name":{"firstName":"Shelly","lastName":"Eller"},"personalData":{"dateOfBirth":"1970-01-01","documentData":[{"number":"1234567890","type":"ID"}]},"shareholderCode":"SHAREHOLDER_CODE","shareholderType":"Controller"}],"taxId":"123456789"},"email":"test@email.com","payoutMethods":[],"webAddress":"http://www.accountholderwebsite.com"},"invalidFields":[],"pspReference":"ALPHANUMERIC_UNIQUE_RESPONSE_REFERENCE"}"##
            ),
            "Platforms.Account|post-updateAccountHolder-addShareholders-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.UpdateAccountHolderResponse.self,
                #######"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"address":{"country":"US"},"bankAccountDetails":[{"accountNumber":"######6852","bankAccountUUID":"BANK_ACCOUNT_UUID","branchCode":"053101273","countryCode":"US","currencyCode":"USD","ownerCity":"Springfield","ownerCountryCode":"US","ownerHouseNumberOrName":"100","ownerName":"Tim Green","ownerPostalCode":"02894","ownerState":"AZ","ownerStreet":"Main Street","primaryAccount":false}],"businessDetails":{"doingBusinessAs":"Real Good Restaurant","legalBusinessName":"Real Good Restaurant Inc.","shareholders":[{"address":{"country":"NL"},"email":"testshareholder@email.com","name":{"firstName":"John","lastName":"Carpenter"},"shareholderCode":"SHAREHOLDER_CODE","shareholderType":"Controller"}]},"email":"tim@green.com","merchantCategoryCode":"MCC_DEFAULT_VALUE","payoutMethods":[],"webAddress":"https://www.your-website.com"},"accountHolderStatus":{"payoutState":{"allowPayout":true,"disabled":false,"payoutLimit":{"currency":"USD","value":0},"tierNumber":0},"processingState":{"disabled":false,"processedFrom":{"currency":"USD","value":0},"processedTo":{"currency":"USD","value":0},"tierNumber":0},"status":"Active"},"invalidFields":[],"legalEntity":"Business","pspReference":"ALPHANUMERIC_UNIQUE_RESPONSE_REFERENCE","verification":{}}"#######
            ),
            "Platforms.Account|post-updateAccountHolder-bankAccountDetails-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.UpdateAccountHolderResponse.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"bankAccountDetails":[],"businessDetails":{"shareholders":[{"address":{"city":"Amsterdam","country":"NL","houseNumberOrName":"1","postalCode":"1111AA","stateOrProvince":"NH","street":"Main Street"},"email":"testshareholder2@email.com","name":{"firstName":"Shelly","lastName":"Eller"},"shareholderCode":"SHAREHOLDER_CODE","shareholderType":"Owner"}],"taxId":"BV123456789"},"email":"test@email.com","payoutMethods":[],"webAddress":"http://www.accountholderwebsite.com"},"invalidFields":[],"pspReference":"ALPHANUMERIC_UNIQUE_RESPONSE_REFERENCE"}"##
            ),
            "Platforms.Account|post-updateAccountHolder-businessDetails-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.UpdateAccountHolderResponse.self,
                ##"{"accountHolderCode":"YOUR_UNIQUE_ACCOUNT_HOLDER_CODE","accountHolderDetails":{"address":{"city":"NY","country":"US","houseNumberOrName":"100","postalCode":"12345","stateOrProvince":"NH","street":"Main Street"},"bankAccountDetails":[],"businessDetails":{"doingBusinessAs":"Real Good Restaurant","legalBusinessName":"Real Good Restaurant Inc.","shareholders":[{"address":{"country":"NL"},"email":"testshareholder@email.com","name":{"firstName":"John","lastName":"Carpenter"},"shareholderCode":"SHAREHOLDER_CODE","shareholderType":"Controller"}]},"email":"test@adyen.com","merchantCategoryCode":"UPDATE_MCC","payoutMethods":[],"phoneNumber":{"phoneCountryCode":"NL","phoneNumber":"612345678","phoneType":"Landline"},"webAddress":"http://www.accountholderwebsite.com"},"accountHolderStatus":{"payoutState":{"allowPayout":true,"disabled":false,"payoutLimit":{"currency":"USD","value":0},"tierNumber":0},"processingState":{"disabled":false,"processedFrom":{"currency":"USD","value":0},"processedTo":{"currency":"USD","value":0},"tierNumber":0},"status":"Active"},"invalidFields":[],"legalEntity":"Business","pspReference":"ALPHANUMERIC_UNIQUE_RESPONSE_REFERENCE","verification":{}}"##
            ),
            "Platforms.Account|post-updateAccountHolder-general-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UpdateAccountHolderState.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","disable":true,"reason":"test reason payout","stateType":"Payout"}"##
            ),
            "Platforms.Account|post-updateAccountHolderState-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Account.API.UploadDocument.RequestValues.CallAsFunction.self,
                ##"{"documentContent":"dGVzdCBkb2N1bWVudCBjb250ZW50","documentDetail":{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","description":"test passport description","documentType":"PASSPORT","filename":"passport.png"}}"##
            ),
            "Platforms.Account|post-uploadDocument-basic"
        )
    }
}
