class MinStack {
    private final class Node<Value> {
        var value: Value
        var previous: Node?

        init(value: Value, previous: Node?) {
            self.value = value
            self.previous = previous
        }
    }

    private var head: Node<Int>?
    private var min: Node<Node<Int>>?

    init() {}

    func push(_ val: Int) {
        let node = Node(value: val, previous: head)

        head = node

        if min == nil || val < getMin() {
            min = Node(value: node, previous: min)
        }
    }

    func pop() {
        let popped = head

        head = head?.previous

        if min?.value === popped {
            min = min?.previous
        }
    }

    func top() -> Int {
        head?.value ?? 0
    }

    func getMin() -> Int {
        min?.value.value ?? 0
    }
}
