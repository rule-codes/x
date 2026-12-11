public import X

extension X.Users {
    public static func holding(_ user: X.User) -> Self {
        Self(me: { _ throws(X.Failure) in X.Data(data: user) })
    }
}
