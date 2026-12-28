class Solution {    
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

        var head: Value? {
            _head?.value
        }

        func push(_ value: Value) {
            _head = Node(value: value, previous: _head)
        }

        @discardableResult
        func pop() -> Value? {
            let value = _head?.value

            _head = _head?.previous

            return value
        }
    }

    func isValid(_ s: String) -> Bool {
        if s.isEmpty {
            return true
        }

        let stack = Stack<Character>()
        let openingBraces = Set<Character>(["(", "[", "{"])
        let closingBraces: [Character: Character] = [")": "(", "]": "[", "}": "{"]

        for character in s {
            if openingBraces.contains(character) {
                stack.push(character)
            } else if closingBraces[character] == stack.head {
                stack.pop()
            } else {
                return false
            }
        }

        return stack.head == nil
    }
}
