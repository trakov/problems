final class UglyNumberIII {
    func nthUglyNumber(_ n: Int, _ a: Int, _ b: Int, _ c: Int) -> Int {
        func lcm(_ x: Int, _ y: Int) -> Int {
            (x / gcd(x, y)) * y
        }
        func gcd(_ x: Int, _ y: Int) -> Int {
            guard y != 0 else { return x }
            return gcd(y, x % y)
        }
        let lab = lcm(a, b)
        let lac = lcm(a, c)
        let lbc = lcm(b, c)
        let labc = lcm(lab, c)
        func countUgly(_ x: Int) -> Int {
            return x / a + x / b + x / c - x / lab - x / lac - x / lbc + x / labc
        }
        var (lo, hi) = (1, 2000000000)
        while lo < hi {
            let mid = lo + (hi - lo) / 2
            if countUgly(mid) >= n {
                hi = mid
            } else {
                lo = mid + 1
            }
        }
        return lo
    }
    
    func tests() {
        print(nthUglyNumber(3, 2, 3, 5)) // 4
        print(nthUglyNumber(4, 2, 3, 4)) // 6
        print(nthUglyNumber(5, 2, 11, 13)) // 10
    }
}
