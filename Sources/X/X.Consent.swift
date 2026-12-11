public import IETF_RFC_3986
public import IETF_RFC_6749
public import IETF_RFC_7636

extension X {
    @frozen public struct Consent: Hashable, Sendable {
        public let request: IETF.RFC.`6749`.Authorization.Request

        public init(
            client: IETF.RFC.`6749`.Client.Identifier,
            redirect: IETF.RFC.`3986`.URI,
            scope: IETF.RFC.`6749`.Scope,
            state: IETF.RFC.`6749`.State,
            verifier: IETF.RFC.`7636`.Code.Verifier
        ) throws(IETF.RFC.`6749`.Error) {
            self.request = try IETF.RFC.`6749`.Authorization.Request(
                clientID: client,
                redirectURI: redirect,
                scope: scope,
                state: state,
                challenge: IETF.RFC.`7636`.Code.Challenge(verifier: verifier, method: .s256)
            )
        }
    }
}

extension X.Consent {
    public static var endpoint: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://x.com/i/oauth2/authorize") }

    public var address: IETF.RFC.`3986`.URI { request.uri(endpoint: Self.endpoint) }
}
