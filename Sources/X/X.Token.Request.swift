import Coder_Macros
public import Form
public import Form_Macros

extension X.Token {
    @Form
    @frozen public struct Request: Form.Coded, Hashable, Sendable {
        @Named("grant_type")
        public var grant: Grant
        public var code: String?
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI?
        @Named("code_verifier")
        public var verifier: String?
        @Named("refresh_token")
        public var refresh: String?

        public init(grant: Grant, code: String?, redirect: IETF.RFC.`3986`.URI?, verifier: String?, refresh: String?) {
            self.grant = grant
            self.code = code
            self.redirect = redirect
            self.verifier = verifier
            self.refresh = refresh
        }
    }
}

extension X.Token.Request {
    public static func authorization(
        code: String,
        redirect: IETF.RFC.`3986`.URI,
        verifier: IETF.RFC.`7636`.Code.Verifier
    ) -> Self {
        Self(grant: .authorization, code: code, redirect: redirect, verifier: verifier.description, refresh: nil)
    }

    public static func refresh(_ token: String) -> Self {
        Self(grant: .refresh, code: nil, redirect: nil, verifier: nil, refresh: token)
    }
}
