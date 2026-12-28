public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BroadcastRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var steps: [Knock.Management.BroadcastRequest.Steps]
        public var categories: [String]?
        public var description: String?
        public var scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var settings: Knock.Management.BroadcastRequest.Settings?
        public var tags: [String]?
        public var targetAudienceKey: String?

        public init(
            name: String,
            steps: [Knock.Management.BroadcastRequest.Steps],
            categories: [String]? = nil,
            description: String? = nil,
            scheduledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            settings: Knock.Management.BroadcastRequest.Settings? = nil,
            tags: [String]? = nil,
            targetAudienceKey: String? = nil
        ) {
            self.name = name
            self.steps = steps
            self.categories = categories
            self.description = description
            self.scheduledAt = scheduledAt
            self.settings = settings
            self.tags = tags
            self.targetAudienceKey = targetAudienceKey
        }
    }
}

extension Knock.Management.BroadcastRequest.Steps {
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

extension Knock.Management.BroadcastRequest {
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

extension Knock.Management.BroadcastRequest {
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
