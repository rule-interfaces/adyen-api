Each API has a product, a module and a namespace of its own: `import Adyen_Checkout` builds no other API.

```swift
import Adyen_Checkout
import Adyen_HTTP_Client

let client = try Adyen.client(at: Adyen.origin(of: Adyen.Checkout.host, in: .test), key: "…", over: http)
let checkout = Adyen.Checkout.Path(Adyen.Checkout.API(over: client))
let payment = try await checkout.payments.create(
    amount: .init(currency: "EUR", value: 1000),
    merchantAccount: "YourMerchantAccount",
    paymentMethod: .idealDetails(.init()),
    reference: "order 1",
    returnUrl: "https://shop.example/return"
)
```

`.live(prefix:region:)` is where calls move real money. `prefix` is the one Adyen gives your company, and it stands in the address of `Adyen.Host.checkout` and `Adyen.Host.payment` alone; `region` stands in those of `device` and `softPOS`. A key for test is refused in live, and the other way round.

Card numbers, security codes, PINs, passwords, keys and payment tokens show as `hidden` in a description or a dump, and `Adyen.Failure` hides a long run of digits in Adyen's words. The values themselves, once taken out of their type, print as any text, and so do free text (`additionalData`, a payment method of a type the description does not have), names, addresses and bank account numbers: do not log those.

`Adyen.Failure.refused` gives Adyen's error code, words and reference (`pspReference` or `requestId`). A 401 of the balance platform that asks for strong customer authentication gives its `WWW-Authenticate` header as `challenge`.

`swift run --traits Generator "Adyen Generator" generate --description Tests/Fixtures/CheckoutService-v72.json --profile Tests/Fixtures/profile.json --record Tests/Fixtures/record.json` writes the code of one API again, and `coverage` in the place of `generate`, without `--record`, lists what is missing.
