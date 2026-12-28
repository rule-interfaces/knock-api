import Coder_Macros
public import JSON
public import JSON_Macros

extension Knock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageEmailContent: Hashable, Sendable, JSON.Coded {
        @Named("__typename")
        public var typename: String
        public var from: String
        public var htmlBody: String
        public var subjectLine: String
        public var textBody: String
        public var to: String
        public var bcc: String?
        public var cc: String?
        public var replyTo: String?

        public init(typename: String, from: String, htmlBody: String, subjectLine: String, textBody: String, to: String, bcc: String? = nil, cc: String? = nil, replyTo: String? = nil) {
            self.typename = typename
            self.from = from
            self.htmlBody = htmlBody
            self.subjectLine = subjectLine
            self.textBody = textBody
            self.to = to
            self.bcc = bcc
            self.cc = cc
            self.replyTo = replyTo
        }
    }
}
