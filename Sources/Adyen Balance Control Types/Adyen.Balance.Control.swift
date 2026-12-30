public import Adyen

extension Adyen.Balance {
    public enum Control {}
}

extension Adyen.Balance.Control {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Balance.Control {
    public static var host: Adyen.Host { .balanceControl }
}
