public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceEnvironmentSettings: Hashable, Sendable, JSON.Coded {
        public var mappings: [Knock.Management.SourceEventActionMapping]
        public var settings: Knock.Management.SourceEnvironmentSettings.Settings
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(mappings: [Knock.Management.SourceEventActionMapping], settings: Knock.Management.SourceEnvironmentSettings.Settings, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.mappings = mappings
            self.settings = settings
            self.updatedAt = updatedAt
        }
    }
}

extension Knock.Management.SourceEnvironmentSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        public var enforceIdempotency: Bool?
        public var enforceVerification: Bool?
        public var eventTypePath: String?
        public var handleIdentifies: Bool?
        public var idempotencyKeyPath: String?
        public var preprocessScript: Knock.Management.SourcePreprocessScript?
        public var timestampPath: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            endpoint: String? = nil,
            enforceIdempotency: Bool? = nil,
            enforceVerification: Bool? = nil,
            eventTypePath: String? = nil,
            handleIdentifies: Bool? = nil,
            idempotencyKeyPath: String? = nil,
            preprocessScript: Knock.Management.SourcePreprocessScript? = nil,
            timestampPath: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.endpoint = endpoint
            self.enforceIdempotency = enforceIdempotency
            self.enforceVerification = enforceVerification
            self.eventTypePath = eventTypePath
            self.handleIdentifies = handleIdentifies
            self.idempotencyKeyPath = idempotencyKeyPath
            self.preprocessScript = preprocessScript
            self.timestampPath = timestampPath
            self.additional = additional
        }
    }
}
