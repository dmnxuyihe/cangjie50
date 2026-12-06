package vending_machine

enum PurchaseResult {
    Purchased | InsufficientCredit | OutOfStock
}
class Machine {
    private var credit: Int64 = 0
    private var stock: Int64
    private let price: Int64
    public init(price: Int64, stock: Int64) {
        if (price <= 0 || stock < 0) { throw IllegalArgumentException("invalid price or stock") }
        this.price = price
        this.stock = stock
    }
    public func insert(amount: Int64): Bool {
        if (amount <= 0 || amount > 1000000 || credit > 1000000 - amount) { return false }
        credit += amount
        return true
    }
    public func buy(): PurchaseResult {
        if (stock == 0) { return PurchaseResult.OutOfStock }
        if (credit < price) { return PurchaseResult.InsufficientCredit }
        credit -= price
        stock -= 1
        return PurchaseResult.Purchased
    }
    public func refund(): Int64 {
        let amount = credit
        credit = 0
        return amount
    }
    public func remaining(): Int64 { return stock }
    public func balance(): Int64 { return credit }
}
main(): Int64 {
    let machine = Machine(250, 1)
    machine.insert(500)
    machine.buy()
    println("Refund: ${machine.refund()} cents")
    return 0
}
