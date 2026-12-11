import Coder_Macros
public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Meta: JSON.Coded, Hashable, Sendable {
        @Absent(0)
        public var resultCount: Cardinal
        @Named("next_token")
        public var next: X.Cursor?

        public init(resultCount: Cardinal, next: X.Cursor?) {
            self.resultCount = resultCount
            self.next = next
        }
    }
}
