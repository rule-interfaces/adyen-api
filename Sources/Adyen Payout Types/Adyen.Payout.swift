public import Adyen

extension Adyen {
    public enum Payout {}
}

extension Adyen.Payout {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Payout {
    public static var host: Adyen.Host { .payment }
}
