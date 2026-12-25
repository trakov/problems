final class BulbSwitcherII {
    func flipLights(_ n: Int, _ presses: Int) -> Int {
        let n = min(n, 3)
        if presses == 0 { return 1 }
        if presses == 1 { return n == 1 ? 2 : n == 2 ? 3 : 4 }
        if presses == 2 { return n == 1 ? 2 : n == 2 ? 4 : 7 }
        return n == 1 ? 2 : n == 2 ? 4 : 8
    }
    
    func tests() {
        print(flipLights(1, 1)) // 2
        print(flipLights(2, 1)) // 3
        print(flipLights(3, 1)) // 4
    }
}
