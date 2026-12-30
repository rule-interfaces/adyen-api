public import Adyen

extension Adyen.Open {
    public enum Banking {}
}

extension Adyen.Open.Banking {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Open.Banking {
    public static var host: Adyen.Host { .openBanking }
}
