public import JSON
public import JSON_Macros

extension Knock.Management {
    @Coded(keys: .snake)
    public struct BillingUsageRecord: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var creditsApplied: Int64
        public var metricId: String
        public var name: String
        public var quantity: Int64
        public var quantityType: Knock.Management.BillingUsageRecord.QuantityType
        public var pricingCurrency: String?

        public init(
            amount: String,
            creditsApplied: Int64,
            metricId: String,
            name: String,
            quantity: Int64,
            quantityType: Knock.Management.BillingUsageRecord.QuantityType,
            pricingCurrency: String? = nil
        ) {
            self.amount = amount
            self.creditsApplied = creditsApplied
            self.metricId = metricId
            self.name = name
            self.quantity = quantity
            self.quantityType = quantityType
            self.pricingCurrency = pricingCurrency
        }
    }
}

extension Knock.Management.BillingUsageRecord.QuantityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usage": .usage
            case "credits": .credits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usage: "usage"
        case .credits: "credits"
        case .other(let value): value
        }
    }
}

extension Knock.Management.BillingUsageRecord {
    public enum QuantityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usage
        case credits
        case other(String)
    }
}
