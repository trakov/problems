final class ToggleLightBulbs {
    func toggleLightBulbs(_ bulbs: [Int]) -> [Int] {
        var on: Set<Int> = []
        for bulb in bulbs where !on.insert(bulb).inserted {
            on.remove(bulb)
        }
        return on.sorted()
    }
    
    func tests() {
        print(toggleLightBulbs([10,30,20,10])) // [20,30]
        print(toggleLightBulbs([100,100])) // []
    }
}
