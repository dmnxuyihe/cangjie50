package markdown_analyzer

func analyze(document: String): (Int64, Int64, String) {
    let lines = document.split("\n")
    let titles = Array<String>(lines.size, {i => ""})
    let prefixes = ["# ", "## ", "### ", "#### ", "##### ", "###### "]
    var fenced = false
    var count: Int64 = 0
    var duplicate: Int64 = 0
    var outline = ""
    for (raw in lines) {
        let line = raw.trimAscii()
        if (line.startsWith("```")) { fenced = !fenced; continue }
        if (fenced) { continue }
        for (i in 0..prefixes.size) {
            if (line.startsWith(prefixes[i])) {
                let title = line.removePrefix(prefixes[i]).trimAscii()
                if (title == "") { break }
                for (j in 0..count) {
                    if (titles[j] == title) { duplicate += 1; break }
                }
                titles[count] = title
                count += 1
                for (j in 0..i) { outline += "  " }
                outline += "- " + title + "\n"
                break
            }
        }
    }
    return (count, duplicate, outline)
}
main(): Int64 {
    let (count, duplicates, outline) = analyze("# Guide\n## Install\n## Run\n## Run")
    println(outline)
    println("Headings: ${count}, duplicate: ${duplicates}")
    return 0
}
