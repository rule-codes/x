public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension X.Tokens.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "2/oauth2/token"
        HTTP.Body.form(X.Token.Request.self)
    }
}
