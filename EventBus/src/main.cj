package event_bus

class EventBus<T> {
    private let callbacks = Array<(T) -> Unit>(128, {i => {value: T => ()}})
    private let active = Array<Bool>(128, {i => false})
    private let ids = Array<Int64>(128, {i => 0})
    private var nextId: Int64 = 1

    public func subscribe(callback: (T) -> Unit): Int64 {
        for (i in 0..active.size) {
            if (!active[i]) {
                callbacks[i] = callback
                ids[i] = nextId
                active[i] = true
                nextId += 1
                return ids[i]
            }
        }
        throw IllegalArgumentException("subscription capacity reached")
    }

    public func unsubscribe(token: Int64): Bool {
        for (i in 0..active.size) {
            if (active[i] && ids[i] == token) {
                active[i] = false
                callbacks[i] = {value: T => ()}
                return true
            }
        }
        return false
    }

    public func publish(value: T): Unit {
        let selected = Array<Bool>(active.size, {i => active[i]})
        let snapshot = Array<(T) -> Unit>(active.size, {i => callbacks[i]})
        for (i in 0..selected.size) {
            if (selected[i]) { snapshot[i](value) }
        }
    }
}
main(): Int64 {
    let bus = EventBus<String>()
    let token = bus.subscribe({value: String => println("Subscriber: " + value)})
    bus.publish("hello")
    bus.unsubscribe(token)
    bus.publish("not delivered")
    return 0
}
