import Coder_Macros
public import JSON
public import JSON_Macros

extension X {
    @Coded(nulls: .omitted)
    @frozen public struct Token: JSON.Coded, Hashable, Sendable {
        @Named("token_type")
        public var kind: String
        @Named("access_token")
        public var access: String
        @Named("refresh_token")
        public var refresh: String?
        @Named("expires_in")
        public var lifetime: Cardinal?
        public var scope: String?

        public init(kind: String, access: String, refresh: String?, lifetime: Cardinal?, scope: String?) {
            self.kind = kind
            self.access = access
            self.refresh = refresh
            self.lifetime = lifetime
            self.scope = scope
        }
    }
}
