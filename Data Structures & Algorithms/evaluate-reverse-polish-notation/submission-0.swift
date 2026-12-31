class Stack<Value> {
    class Node {
        var value: Value
        var previous: Node?

        init(value: Value, previous: Node? = nil) {
            self.value = value
            self.previous = previous
        }
    }

    private var _head: Node?

    private(set) var count: Int = 0

    var top: Value? {
        _head?.value
    }

    func push(_ value: Value) {
        _head = Node(value: value, previous: _head)

        count += 1
    }

    @discardableResult
    func pop() -> Value? {
        let value = _head?.value

        _head = _head?.previous

        if value != nil {
            count -= 1
        }

        return value
    }
}

class Solution {
    func evalRPN(_ tokens: [String]) -> Int {
        let operands = Stack<Int>()

        for token in tokens {
            if let number = Int(token) {
                operands.push(number)
                continue
            }

            if let rhs = operands.pop(), let lhs = operands.pop() {
                switch token {
                case "+":
                    operands.push(lhs + rhs)

                case "-":
                    operands.push(lhs - rhs)

                case "*":
                    operands.push(lhs * rhs)

                case "/":
                    operands.push(lhs / rhs)

                default:
                    return 0
                }
            }
        }

        return operands.pop() ?? 0
    }
}