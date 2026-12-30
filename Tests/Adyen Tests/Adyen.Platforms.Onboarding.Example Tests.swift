import Adyen_Platforms_Onboarding
import Testing

@Suite struct `Adyen.Platforms.Onboarding.Example Tests` {}

extension `Adyen.Platforms.Onboarding.Example Tests` {
    @Test
    func `the examples of Platforms.Onboarding are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Platforms.Onboarding.API.GetOnboardingUrl.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","returnUrl":"https://your.return-url.com/?submerchant=123"}"##
            ),
            "Platforms.Onboarding|post-getOnboardingUrl-get-onboarding-url"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Onboarding.GetOnboardingUrlResponse.self,
                ##"{"invalidFields":[],"pspReference":"9115677600500127","redirectUrl":"https://hop-test.adyen.com/hop/view/?token=<token>","resultCode":"Success"}"##
            ),
            "Platforms.Onboarding|post-getOnboardingUrl-get-onboarding-url-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Onboarding.API.GetPciQuestionnaireUrl.RequestValues.CallAsFunction.self,
                ##"{"accountHolderCode":"CODE_OF_ACCOUNT_HOLDER","returnUrl":"https://your.return-url.com/?submerchant=123"}"##
            ),
            "Platforms.Onboarding|post-getPciQuestionnaireUrl-get-pci-questionnaire-url"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Onboarding.GetPciUrlResponse.self,
                ##"{"invalidFields":[],"pspReference":"8315748692943050","redirectUrl":"https://hop-test.adyen.com/hop/pci/?token=<token>","resultCode":"Success"}"##
            ),
            "Platforms.Onboarding|post-getPciQuestionnaireUrl-get-pci-questionnaire-url-200"
        )
    }
}
