final class ResultingStringAfterAdjacentRemovals {
    func resultingString(_ s: String) -> String {
        var stack: [Character] = []
        for c in s {
            if !stack.isEmpty {
                let d = abs(Int(stack.last!.asciiValue!) - Int(c.asciiValue!))
                if d == 1 || d == 25 {
                    stack.removeLast()
                    continue
                }
            }
            stack.append(c)
        }
        return String(stack)
    }
    
    func tests() {
        print(resultingString("abc")) // "c"
        print(resultingString("adcb")) // ""
        print(resultingString("zadb")) // "db"
    }
}
