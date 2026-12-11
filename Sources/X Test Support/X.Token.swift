public import X

extension X.Token {
    public static func invented(_ number: Cardinal) -> Self {
        Self(kind: "bearer", access: "access-\(number)", refresh: "refresh-\(number)", lifetime: 7_200, scope: "tweet.read tweet.write")
    }
}
