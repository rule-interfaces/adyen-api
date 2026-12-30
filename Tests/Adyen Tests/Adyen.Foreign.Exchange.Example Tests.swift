import Adyen_Foreign_Exchange
import Testing

@Suite struct `Adyen.Foreign.Exchange.Example Tests` {}

extension `Adyen.Foreign.Exchange.Example Tests` {
    @Test
    func `the examples of Foreign.Exchange are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Foreign.Exchange.API.Rates.Calculate.RequestValues.CallAsFunction.self,
                ##"{"exchangeCalculations":[{"exchangeSide":"buy","sourceAmount":{"currency":"CZK","value":112300},"targetCurrency":"EUR","type":"splitPayment"},{"exchangeSide":"sell","sourceAmount":{"currency":"CZK","value":24000},"targetCurrency":"USD","type":"splitRefund"}]}"##
            ),
            "Foreign.Exchange|calculate"
        )
        #expect(
            try Example.keeps(
                Adyen.Foreign.Exchange.CalculateRateResponse.self,
                ##"{"exchangeCalculations":[{"appliedExchangeRate":0.039893143366,"exchangeSide":"buy","sourceAmount":{"currency":"CZK","value":112300},"targetAmount":{"currency":"EUR","value":4480},"type":"splitPayment"},{"appliedExchangeRate":0.0413333333333,"exchangeSide":"sell","sourceAmount":{"currency":"CZK","value":24000},"targetAmount":{"currency":"USD","value":992},"type":"splitRefund"}]}"##
            ),
            "Foreign.Exchange|calculate"
        )
    }
}
