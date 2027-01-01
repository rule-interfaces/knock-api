public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct BillingSummary: Hashable, Sendable, JSON.Coded {
        public var amountDue: String
        public var credits: [Knock.Management.BillingCreditBlock]
        public var plan: Knock.Management.BillingSummary.Plan
        public var targetDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var usage: [Knock.Management.BillingUsageRecord]
        public var currency: String?
        public var invoiceId: String?
        public var periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            amountDue: String,
            credits: [Knock.Management.BillingCreditBlock],
            plan: Knock.Management.BillingSummary.Plan,
            targetDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            usage: [Knock.Management.BillingUsageRecord],
            currency: String? = nil,
            invoiceId: String? = nil,
            periodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            periodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.amountDue = amountDue
            self.credits = credits
            self.plan = plan
            self.targetDate = targetDate
            self.usage = usage
            self.currency = currency
            self.invoiceId = invoiceId
            self.periodEnd = periodEnd
            self.periodStart = periodStart
        }
    }
}

extension Knock.Management.BillingSummary.Plan.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "starter": .starter
            case "growth": .growth
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .starter: "starter"
        case .growth: "growth"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension Knock.Management.BillingSummary.Plan {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case starter
        case growth
        case enterprise
        case other(String)
    }
}

extension Knock.Management.BillingSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var id: String
        public var type: Knock.Management.BillingSummary.Plan.TypeValue

        public init(displayName: String, id: String, type: Knock.Management.BillingSummary.Plan.TypeValue) {
            self.displayName = displayName
            self.id = id
            self.type = type
        }
    }
}
