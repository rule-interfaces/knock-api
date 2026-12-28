public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Broadcast: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environment: String
        public var key: String
        public var name: String
        public var sha: String
        public var status: Knock.Management.Broadcast.Status
        public var steps: [Knock.Management.Broadcast.Steps]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var valid: Bool
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var categories: [String]?
        public var description: String?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var settings: Knock.Management.Broadcast.Settings?
        public var tags: [String]?
        public var targetAudienceKey: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environment: String,
            key: String,
            name: String,
            sha: String,
            status: Knock.Management.Broadcast.Status,
            steps: [Knock.Management.Broadcast.Steps],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            valid: Bool,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            categories: [String]? = nil,
            description: String? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            settings: Knock.Management.Broadcast.Settings? = nil,
            tags: [String]? = nil,
            targetAudienceKey: String? = nil
        ) {
            self.createdAt = createdAt
            self.environment = environment
            self.key = key
            self.name = name
            self.sha = sha
            self.status = status
            self.steps = steps
            self.updatedAt = updatedAt
            self.valid = valid
            self.archivedAt = archivedAt
            self.categories = categories
            self.description = description
            self.scheduledAt = scheduledAt
            self.sentAt = sentAt
            self.settings = settings
            self.tags = tags
            self.targetAudienceKey = targetAudienceKey
        }
    }
}

extension Knock.Management.Broadcast.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "scheduled": .scheduled
            case "sent": .sent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .scheduled: "scheduled"
        case .sent: "sent"
        case .other(let value): value
        }
    }
}

extension Knock.Management.Broadcast.Steps {
    public static var coder: Knock.Management.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["channel_type"] == .string("in_app_guide") && json["type"] == .string("channel") {
                    return .workflowInAppGuideStep(try Knock.Management.WorkflowInAppGuideStep.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("channel") {
                    do throws(JSON.Error) {
                        return .workflowWebhookStep(try Knock.Management.WorkflowWebhookStep.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("channel") {
                    do throws(JSON.Error) {
                        return .workflowInAppFeedStep(try Knock.Management.WorkflowInAppFeedStep.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("channel") {
                    do throws(JSON.Error) {
                        return .workflowChatStep(try Knock.Management.WorkflowChatStep.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("channel") {
                    do throws(JSON.Error) {
                        return .workflowSmsStep(try Knock.Management.WorkflowSmsStep.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("channel") {
                    do throws(JSON.Error) {
                        return .workflowPushStep(try Knock.Management.WorkflowPushStep.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("channel") { return .workflowEmailStep(try Knock.Management.WorkflowEmailStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("branch") { return .workflowBranchStep(try Knock.Management.WorkflowBranchStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delay") { return .workflowDelayStep(try Knock.Management.WorkflowDelayStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("random_cohort") { return .workflowRandomCohortStep(try Knock.Management.WorkflowRandomCohortStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_data") { return .workflowUpdateDataStep(try Knock.Management.WorkflowUpdateDataStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_object") { return .workflowUpdateObjectStep(try Knock.Management.WorkflowUpdateObjectStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_tenant") { return .workflowUpdateTenantStep(try Knock.Management.WorkflowUpdateTenantStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_user") { return .workflowUpdateUserStep(try Knock.Management.WorkflowUpdateUserStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wait_for_event") { return .workflowWaitForEventStep(try Knock.Management.WorkflowWaitForEventStep.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowWebhookStep(let value): try Knock.Management.WorkflowWebhookStep.coder.json(value)
                case .workflowInAppFeedStep(let value): try Knock.Management.WorkflowInAppFeedStep.coder.json(value)
                case .workflowInAppGuideStep(let value): try Knock.Management.WorkflowInAppGuideStep.coder.json(value)
                case .workflowChatStep(let value): try Knock.Management.WorkflowChatStep.coder.json(value)
                case .workflowSmsStep(let value): try Knock.Management.WorkflowSmsStep.coder.json(value)
                case .workflowPushStep(let value): try Knock.Management.WorkflowPushStep.coder.json(value)
                case .workflowEmailStep(let value): try Knock.Management.WorkflowEmailStep.coder.json(value)
                case .workflowBranchStep(let value): try Knock.Management.WorkflowBranchStep.coder.json(value)
                case .workflowDelayStep(let value): try Knock.Management.WorkflowDelayStep.coder.json(value)
                case .workflowRandomCohortStep(let value): try Knock.Management.WorkflowRandomCohortStep.coder.json(value)
                case .workflowUpdateDataStep(let value): try Knock.Management.WorkflowUpdateDataStep.coder.json(value)
                case .workflowUpdateObjectStep(let value): try Knock.Management.WorkflowUpdateObjectStep.coder.json(value)
                case .workflowUpdateTenantStep(let value): try Knock.Management.WorkflowUpdateTenantStep.coder.json(value)
                case .workflowUpdateUserStep(let value): try Knock.Management.WorkflowUpdateUserStep.coder.json(value)
                case .workflowWaitForEventStep(let value): try Knock.Management.WorkflowWaitForEventStep.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Knock.Management.Broadcast {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var isCommercial: Bool?
        public var overridePreferences: Bool?

        public init(isCommercial: Bool? = nil, overridePreferences: Bool? = nil) {
            self.isCommercial = isCommercial
            self.overridePreferences = overridePreferences
        }
    }
}

extension Knock.Management.Broadcast {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case sent
        case other(String)
    }
}

extension Knock.Management.Broadcast {
    public enum Steps: Hashable, Sendable, JSON.Coded {
        indirect case workflowWebhookStep(Knock.Management.WorkflowWebhookStep)
        indirect case workflowInAppFeedStep(Knock.Management.WorkflowInAppFeedStep)
        indirect case workflowInAppGuideStep(Knock.Management.WorkflowInAppGuideStep)
        indirect case workflowChatStep(Knock.Management.WorkflowChatStep)
        indirect case workflowSmsStep(Knock.Management.WorkflowSmsStep)
        indirect case workflowPushStep(Knock.Management.WorkflowPushStep)
        indirect case workflowEmailStep(Knock.Management.WorkflowEmailStep)
        indirect case workflowBranchStep(Knock.Management.WorkflowBranchStep)
        indirect case workflowDelayStep(Knock.Management.WorkflowDelayStep)
        indirect case workflowRandomCohortStep(Knock.Management.WorkflowRandomCohortStep)
        indirect case workflowUpdateDataStep(Knock.Management.WorkflowUpdateDataStep)
        indirect case workflowUpdateObjectStep(Knock.Management.WorkflowUpdateObjectStep)
        indirect case workflowUpdateTenantStep(Knock.Management.WorkflowUpdateTenantStep)
        indirect case workflowUpdateUserStep(Knock.Management.WorkflowUpdateUserStep)
        indirect case workflowWaitForEventStep(Knock.Management.WorkflowWaitForEventStep)
        case other(JSON)
    }
}
