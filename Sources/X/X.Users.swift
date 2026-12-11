public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func me() async throws(X.Failure) -> X.Data<X.User>
        }
    }
}

extension X.Users: HTTP.Interface {}
