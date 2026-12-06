package text_diff

func diff(oldLines: Array<String>, newLines: Array<String>): String {
    let n = oldLines.size
    let m = newLines.size
    if (n > 1000 || m > 1000) { throw IllegalArgumentException("too many lines") }
    let width = m + 1
    let dp = Array<Int64>((n + 1) * width, {i => 0})
    var i = n - 1
    while (i >= 0) {
        var j = m - 1
        while (j >= 0) {
            if (oldLines[i] == newLines[j]) {
                dp[i * width + j] = dp[(i + 1) * width + j + 1] + 1
            } else {
                let a = dp[(i + 1) * width + j]
                let b = dp[i * width + j + 1]
                dp[i * width + j] = if (a > b) { a } else { b }
            }
            j -= 1
        }
        i -= 1
    }
    i = 0
    var j: Int64 = 0
    var result = ""
    while (i < n || j < m) {
        if (i < n && j < m && oldLines[i] == newLines[j]) {
            result += "  " + oldLines[i] + "\n"
            i += 1
            j += 1
        } else if (i < n && (j == m || dp[(i + 1) * width + j] >= dp[i * width + j + 1])) {
            result += "- " + oldLines[i] + "\n"
            i += 1
        } else {
            result += "+ " + newLines[j] + "\n"
            j += 1
        }
    }
    return result
}
main(): Int64 {
    println(diff(["hello", "old"], ["hello", "new"]))
    return 0
}
