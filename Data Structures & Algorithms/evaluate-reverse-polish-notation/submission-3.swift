class Solution {
    func evalRPN(_ tokens: [String]) -> Int {
        // var tokens = tokens
        // while tokens.count > 1 {
        //     for i in 0..<tokens.count {
        //         if "+-*/".contains(tokens[i]) {
        //             // since it is given that the expression is always valid
        //             let a = Int(tokens[i-2])!
        //             let b = Int(tokens[i-1])!
        //             var result = 0
        //             if tokens[i] == "+" {
        //                 result = a + b
        //             } else if tokens[i] == "-" {
        //                 result = a-b
        //             } else if tokens[i] == "*" {
        //                 result = a*b
        //             } else if tokens[i] == "/" {
        //                 result = a/b
        //             }
        //             tokens = Array(tokens[0..<(i-2)]) + [String(result)] + Array(tokens[(i+1)...])
        //             break
        //         }   
        //     }
        // }
        // return Int(tokens[0])!

        var stack = Array<Int>()

        for token in tokens {
            switch token {
                case "+":
                stack.append(stack.removeLast() + stack.removeLast())
                case "-":
                let a = stack.removeLast()
                let b = stack.removeLast()
                stack.append(b - a)
                case "*":
                stack.append(stack.removeLast() * stack.removeLast())
                case "/":
                let a = stack.removeLast()
                let b = stack.removeLast()
                stack.append(b / a)
                default:
                stack.append(Int(token)!)
            }
        }
        return stack[0]

    }
}
