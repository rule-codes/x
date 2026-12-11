public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Uploads: Uploads.Interface, Sendable {
        public protocol Interface {
            func initialize(_ upload: X.Upload.Initialize) async throws(X.Failure) -> X.Data<X.Upload>

            func append(id: X.Upload.ID, _ part: X.Upload.Part) async throws(X.Failure)

            func finalize(id: X.Upload.ID) async throws(X.Failure) -> X.Data<X.Upload>

            func status(id: X.Upload.ID) async throws(X.Failure) -> X.Data<X.Upload>
        }
    }
}

extension X.Uploads: HTTP.Interface {}
