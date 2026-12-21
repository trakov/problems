final class CheckifanOriginalStringExistsGivenTwoEncodedStrings {
    func possiblyEquals(_ s1: String, _ s2: String) -> Bool {
        let (m, n) = (s1.count, s2.count)
        let (s1, s2) = (Array(s1), Array(s2))
        var f = Array(
            repeating: Array(repeating: Array(
                repeating: Array(repeating: -1, count: 1000), count: 2
            ), count: n + 1), count: m + 1
        )
        func dfs(_ i: Int, _ j: Int, _ which: Int, _ rest: Int) -> Bool {
            if f[i][j][which][rest] != -1 { return f[i][j][which][rest] == 1 }
            var result = false
            if which == 0 {
                if (j == n) {
                    result = i == m && rest == 0;
                } else if s2[j].isLetter {
                    if rest == 0 && i != m && s1[i].isLetter {
                        result = s1[i] == s2[j] ? dfs(i + 1, j + 1, 0, 0) : false
                    } else {
                        result = rest >= 1 ? dfs(i, j + 1, 0, rest - 1) : dfs(i, j + 1, 1, 1)
                    }
                } else {
                    var (x, k) = (0, j)
                    while k < n, let d = s2[k].wholeNumberValue {
                        x = x * 10 + d
                        if (rest >= x && dfs(i, k + 1, 0, rest - x)) || (rest < x && dfs(i, k + 1, 1, x - rest)) {
                            result = true
                            break
                        }
                        k += 1
                    }
                }
            } else {
                if i == m {
                    result = j == n && rest == 0
                } else if s1[i].isLetter {
                    if rest == 0 && j != n && s2[j].isLetter {
                        result = s1[i] == s2[j] ? dfs(i + 1, j + 1, 0, 0) : false
                    } else {
                        result = rest >= 1 ? dfs(i + 1, j, 1, rest - 1) : dfs(i + 1, j, 0, 1)
                    }
                } else {
                    var (x, k) = (0, i)
                    while k < m, let d = s1[k].wholeNumberValue {
                        x = x * 10 + d
                        if (rest >= x && dfs(k + 1, j, 1, rest - x)) || (rest < x && dfs(k + 1, j, 0, x - rest)) {
                            result = true
                            break
                        }
                        k += 1
                    }
                }
            }
            f[i][j][which][rest] = result ? 1 : 0
            return result
        }
        return dfs(0, 0, 0, 0)
    }
    
    func tests() {
        print(possiblyEquals("internationalization", "i18n")) // true
        print(possiblyEquals("l123e", "44")) // true
        print(possiblyEquals("a5b", "c5b")) // false
    }
}
