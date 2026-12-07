final class MinimumNumberofFoodBucketstoFeedtheHamsters {
    func minimumBuckets(_ hamsters: String) -> Int {
        let n = hamsters.count
        let hamsters = Array(hamsters)
        var result = 0
        var i = 0
        while i < n {
            if hamsters[i] == "H" {
                if i + 1 < n && hamsters[i + 1] == "." {
                    result += 1
                    i += 2
                } else if i - 1 >= 0 && hamsters[i - 1] == "." {
                    result += 1
                } else {
                    return -1
                }
            }
            i += 1
        }
        return result
    }
    
    func tests() {
        print(minimumBuckets("H..H")) // 2
        print(minimumBuckets(".H.H.")) // 1
        print(minimumBuckets(".HHH.")) // -1
    }
}
