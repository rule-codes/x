public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension X.Uploads.Append: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        "2/media/upload"
        HTTP.Segment.Value<X.Upload.ID>()
        "append"
        X.Upload.Part.Multipart()
    }
}
