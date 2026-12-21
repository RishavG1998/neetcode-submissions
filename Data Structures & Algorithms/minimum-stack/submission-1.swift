class MinStack {
    private var stack: [Int] = []
    private var minStack: [Int] = []

    init() {}

    func push(_ val: Int) {
        stack.append(val)

        if let currentMin = minStack.last {
            minStack.append(min(currentMin, val))
        } else {
            minStack.append(val)
        }
    }

    func pop() {
        stack.popLast()
        minStack.popLast()
    }

    func top() -> Int {
        return stack.last!
    }

    func getMin() -> Int {
        // return stack.reduce(Int.max) {
        //     min($0, $1)
        // }
        return minStack.last!
    }
}