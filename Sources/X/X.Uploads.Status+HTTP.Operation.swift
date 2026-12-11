public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension X.Uploads.Status: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "2/media/upload"
        X.Upload.Command.status
        HTTP.Query.Field<X.Upload.ID>("media_id")
    }
}
