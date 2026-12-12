// ["{", "(", "["] ], ), }

class Solution {
    func isValid(_ s: String) -> Bool {
        var stack: [Character] = []
        for chr in s {
            switch chr {
                case "{", "(", "[": 
                    stack.append(chr)
                case "}":
                    if stack.popLast() != "{" { return false }
                case ")":
                    if stack.popLast() != "(" { return false }
                case "]":
                    if stack.popLast() != "[" { return false }
                default: 
                    break
            }
        }  
        return stack.isEmpty
    }

    // func isValid(_ s: String) -> Bool {
    //     var stack: [Character] = []

    // for char in s {
    //     switch char {
    //     case "(", "{", "[":
    //         stack.append(char)
    //     case ")":
    //         if stack.popLast() != "(" { return false }
    //     case "}":
    //         if stack.popLast() != "{" { return false }
    //     case "]":
    //         if stack.popLast() != "[" { return false }
    //     default:
    //         break
    //     }
    // }

    // return stack.isEmpty

}
