import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension X.Users.Me: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "2/users/me"
        HTTP.Query.Field<String>("user.fields").map(
            to: { text throws(HTTP.Router.Error) in
                guard text == X.User.fields else { throw .mismatch }
            },
            from: { X.User.fields }
        )
    }
}
