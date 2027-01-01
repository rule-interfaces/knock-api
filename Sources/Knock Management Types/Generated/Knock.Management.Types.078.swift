public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var environmentSettings: [String: Knock.Management.ChannelEnvironmentSettingsRequest?]?
        public var name: String?
        public var provider: String?
        public var visibleIn: [Knock.Management.ChannelRequest.VisibleIn]?

        public init(
            description: String? = nil,
            environmentSettings: [String: Knock.Management.ChannelEnvironmentSettingsRequest?]? = nil,
            name: String? = nil,
            provider: String? = nil,
            visibleIn: [Knock.Management.ChannelRequest.VisibleIn]? = nil
        ) {
            self.description = description
            self.environmentSettings = environmentSettings
            self.name = name
            self.provider = provider
            self.visibleIn = visibleIn
        }
    }
}

extension Knock.Management.ChannelRequest.VisibleIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workflow": .workflow
            case "broadcast": .broadcast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workflow: "workflow"
        case .broadcast: "broadcast"
        case .other(let value): value
        }
    }
}

extension Knock.Management.ChannelRequest {
    public enum VisibleIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workflow
        case broadcast
        case other(String)
    }
}
