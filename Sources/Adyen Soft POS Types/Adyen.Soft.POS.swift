public import Adyen

extension Adyen.Soft {
    public enum POS {}
}

extension Adyen.Soft.POS {
    public typealias Failure = Adyen.Failure
}

extension Adyen.Soft.POS {
    public static var host: Adyen.Host { .softPOS }
}
