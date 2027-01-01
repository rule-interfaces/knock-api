public import JSON

extension Knock.Management {
    public enum WorkflowTriggerEvents: Hashable, Sendable, JSON.Coded {
        indirect case audienceTrigger(Knock.Management.AudienceTrigger)
        indirect case sourceEventTrigger(Knock.Management.SourceEventTrigger)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowTriggerEvents {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("audience") && json["audience_action_type"] == .string("member_added") {
                    return .audienceTrigger(try Knock.Management.AudienceTrigger.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("source_event") && json["event_type"] == .string("track") {
                    return .sourceEventTrigger(try Knock.Management.SourceEventTrigger.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .audienceTrigger(let value): try Knock.Management.AudienceTrigger.coder.json(value)
                case .sourceEventTrigger(let value): try Knock.Management.SourceEventTrigger.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
