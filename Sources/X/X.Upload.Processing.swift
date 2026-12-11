import Coder_Macros
public import JSON
public import JSON_Macros

extension X.Upload {
    @Coded(nulls: .omitted)
    @frozen public struct Processing: JSON.Coded, Hashable, Sendable {
        public var state: State
        @Named("check_after_secs")
        public var after: Cardinal?
        @Named("progress_percent")
        public var progress: Cardinal?
        public var error: Problem?

        public init(state: State, after: Cardinal?, progress: Cardinal?, error: Problem?) {
            self.state = state
            self.after = after
            self.progress = progress
            self.error = error
        }
    }
}
