public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func create(_ request: X.Token.Request) async throws(X.Failure) -> X.Token
        }
    }
}

extension X.Tokens: HTTP.Interface {}
