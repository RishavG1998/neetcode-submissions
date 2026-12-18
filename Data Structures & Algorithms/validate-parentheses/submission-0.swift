class Solution {
    func isValid(_ s: String) -> Bool {
        if s.count%2 != 0 {
            return false
        }
        let closeToOpen: [Character: Character] = [
            ")": "(",
            "}": "{",
            "]": "["
        ]

        var stack = [Character]()

        /// "([{}])", "[(])"
        for char in s {
            if let open = closeToOpen[char] {
                if !stack.isEmpty && stack.last! == open {
                    stack.popLast()
                } else {
                    return false
                }
            } else {
                stack.append(char)
            }
        }
        return stack.isEmpty
    }
}
