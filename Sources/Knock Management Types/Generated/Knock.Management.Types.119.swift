public import JSON

extension Knock.Management {
    public enum WorkflowStep: Hashable, Sendable, JSON.Coded {
        indirect case workflowWebhookStep(Knock.Management.WorkflowWebhookStep)
        indirect case workflowInAppFeedStep(Knock.Management.WorkflowInAppFeedStep)
        indirect case workflowInAppGuideStep(Knock.Management.WorkflowInAppGuideStep)
        indirect case workflowChatStep(Knock.Management.WorkflowChatStep)
        indirect case workflowSmsStep(Knock.Management.WorkflowSmsStep)
        indirect case workflowPushStep(Knock.Management.WorkflowPushStep)
        indirect case workflowEmailStep(Knock.Management.WorkflowEmailStep)
        indirect case workflowAiAgentStep(Knock.Management.WorkflowAIAgentStep)
        indirect case workflowDelayStep(Knock.Management.WorkflowDelayStep)
        indirect case workflowWaitForEventStep(Knock.Management.WorkflowWaitForEventStep)
        indirect case workflowBatchStep(Knock.Management.WorkflowBatchStep)
        indirect case workflowFetchStep(Knock.Management.WorkflowFetchStep)
        indirect case workflowUpdateAudienceStep(Knock.Management.WorkflowUpdateAudienceStep)
        indirect case workflowUpdateDataStep(Knock.Management.WorkflowUpdateDataStep)
        indirect case workflowUpdateObjectStep(Knock.Management.WorkflowUpdateObjectStep)
        indirect case workflowUpdateTenantStep(Knock.Management.WorkflowUpdateTenantStep)
        indirect case workflowUpdateUserStep(Knock.Management.WorkflowUpdateUserStep)
        indirect case workflowThrottleStep(Knock.Management.WorkflowThrottleStep)
        indirect case workflowBranchStep(Knock.Management.WorkflowBranchStep)
        indirect case workflowRandomCohortStep(Knock.Management.WorkflowRandomCohortStep)
        indirect case workflowTriggerWorkflowStep(Knock.Management.WorkflowTriggerWorkflowStep)
        case other(JSON)
    }
}

extension Knock.Management.WorkflowStep {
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
                if json.isObject && json["type"] == .string("ai_agent") { return .workflowAiAgentStep(try Knock.Management.WorkflowAIAgentStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delay") { return .workflowDelayStep(try Knock.Management.WorkflowDelayStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wait_for_event") { return .workflowWaitForEventStep(try Knock.Management.WorkflowWaitForEventStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("batch") { return .workflowBatchStep(try Knock.Management.WorkflowBatchStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_fetch") { return .workflowFetchStep(try Knock.Management.WorkflowFetchStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_audience") { return .workflowUpdateAudienceStep(try Knock.Management.WorkflowUpdateAudienceStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_data") { return .workflowUpdateDataStep(try Knock.Management.WorkflowUpdateDataStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_object") { return .workflowUpdateObjectStep(try Knock.Management.WorkflowUpdateObjectStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_tenant") { return .workflowUpdateTenantStep(try Knock.Management.WorkflowUpdateTenantStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_user") { return .workflowUpdateUserStep(try Knock.Management.WorkflowUpdateUserStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("throttle") { return .workflowThrottleStep(try Knock.Management.WorkflowThrottleStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("branch") { return .workflowBranchStep(try Knock.Management.WorkflowBranchStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("random_cohort") { return .workflowRandomCohortStep(try Knock.Management.WorkflowRandomCohortStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("trigger_workflow") { return .workflowTriggerWorkflowStep(try Knock.Management.WorkflowTriggerWorkflowStep.coder.parse(json: json)) }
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
                case .workflowAiAgentStep(let value): try Knock.Management.WorkflowAIAgentStep.coder.json(value)
                case .workflowDelayStep(let value): try Knock.Management.WorkflowDelayStep.coder.json(value)
                case .workflowWaitForEventStep(let value): try Knock.Management.WorkflowWaitForEventStep.coder.json(value)
                case .workflowBatchStep(let value): try Knock.Management.WorkflowBatchStep.coder.json(value)
                case .workflowFetchStep(let value): try Knock.Management.WorkflowFetchStep.coder.json(value)
                case .workflowUpdateAudienceStep(let value): try Knock.Management.WorkflowUpdateAudienceStep.coder.json(value)
                case .workflowUpdateDataStep(let value): try Knock.Management.WorkflowUpdateDataStep.coder.json(value)
                case .workflowUpdateObjectStep(let value): try Knock.Management.WorkflowUpdateObjectStep.coder.json(value)
                case .workflowUpdateTenantStep(let value): try Knock.Management.WorkflowUpdateTenantStep.coder.json(value)
                case .workflowUpdateUserStep(let value): try Knock.Management.WorkflowUpdateUserStep.coder.json(value)
                case .workflowThrottleStep(let value): try Knock.Management.WorkflowThrottleStep.coder.json(value)
                case .workflowBranchStep(let value): try Knock.Management.WorkflowBranchStep.coder.json(value)
                case .workflowRandomCohortStep(let value): try Knock.Management.WorkflowRandomCohortStep.coder.json(value)
                case .workflowTriggerWorkflowStep(let value): try Knock.Management.WorkflowTriggerWorkflowStep.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
