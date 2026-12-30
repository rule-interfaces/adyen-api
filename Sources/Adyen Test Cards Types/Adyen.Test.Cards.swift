public import Adyen

extension Adyen.Test {
    public enum Cards {}
}

extension Adyen.Test.Cards {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Test.Cards {
    public static var host: Adyen.Host { .payment }
}
