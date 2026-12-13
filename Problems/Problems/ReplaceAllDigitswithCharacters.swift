final class ReplaceAllDigitswithCharacters {
    func replaceDigits(_ s: String) -> String {
        var result = Array(s)
        for i in stride(from: 1, to: s.count, by: 2) {
            let (c, x) = (result[i - 1], UInt8(String(result[i]))!)
            let next = Character(UnicodeScalar(c.asciiValue! + x))
            result[i] = next
        }
        return String(result)
    }
    
    func tests() {
        print(replaceDigits("a1c1e1")) // "abcdef"
        print(replaceDigits("a1b2c3d4e")) // "abbdcfdhe"
    }
}
