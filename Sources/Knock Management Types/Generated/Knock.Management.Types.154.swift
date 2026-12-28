public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct BillingCreditBlock: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var id: String
        public var name: String
        public var quantity: Double
        public var remaining: Double
        public var status: Knock.Management.BillingCreditBlock.Status
        public var effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            currency: String,
            id: String,
            name: String,
            quantity: Double,
            remaining: Double,
            status: Knock.Management.BillingCreditBlock.Status,
            effectiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.currency = currency
            self.id = id
            self.name = name
            self.quantity = quantity
            self.remaining = remaining
            self.status = status
            self.effectiveAt = effectiveAt
            self.expiresAt = expiresAt
        }
    }
}

extension Knock.Management.BillingCreditBlock.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "depleted": .depleted
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .depleted: "depleted"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Knock.Management.BillingCreditBlock {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case depleted
        case scheduled
        case other(String)
    }
}
