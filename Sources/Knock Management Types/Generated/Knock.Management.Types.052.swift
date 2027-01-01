public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    public enum GuideActivationParams: Hashable, Sendable, JSON.Coded {
        indirect case guideBooleanActivationParams(Knock.Management.GuideActivationParams.GuideBooleanActivationParams)
        indirect case guideScheduledActivationParams(Knock.Management.GuideActivationParams.GuideScheduledActivationParams)
        case other(JSON)
    }
}

extension Knock.Management.GuideActivationParams {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Knock.Management.has(json, ["status"]) {
                    return .guideBooleanActivationParams(try Knock.Management.GuideActivationParams.GuideBooleanActivationParams.coder.parse(json: json))
                }
                if json.isObject { return .guideScheduledActivationParams(try Knock.Management.GuideActivationParams.GuideScheduledActivationParams.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .guideBooleanActivationParams(let value): try Knock.Management.GuideActivationParams.GuideBooleanActivationParams.coder.json(value)
                case .guideScheduledActivationParams(let value): try Knock.Management.GuideActivationParams.GuideScheduledActivationParams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.GuideActivationParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideBooleanActivationParams: Hashable, Sendable, JSON.Coded {
        public var status: Bool

        public init(status: Bool) {
            self.status = status
        }
    }
}

extension Knock.Management.GuideActivationParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuideScheduledActivationParams: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.from = from
            self.until = until
        }
    }
}
