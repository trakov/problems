final class MaximumProductofThreeElementsAfterOneReplacement {
    func maxProduct(_ nums: [Int]) -> Int {
        var (abs1, abs2) = (0, 0)
        for num in nums where num != 0 {
            if abs(num) >= abs1 {
                (abs1, abs2) = (abs(num), abs1)
            } else {
                abs2 = max(abs(num), abs2)
            }
        }
        let val = 100000
        return abs1 * abs2 * val
    }
    
    func tests() {
        print(maxProduct([-5,7,0])) // 3500000
        print(maxProduct([-4,-2,-1,-3])) // 1200000
        print(maxProduct([0,10,0])) // 0
    }
}
