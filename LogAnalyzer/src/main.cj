package log_analyzer

import std.fs.File
import std.collection.ArrayList

class LogSummary {
    var info: Int64 = 0
    var warn: Int64 = 0
    var error: Int64 = 0
    var debug: Int64 = 0
    var unknown: Int64 = 0
    let errors = ArrayList<String>()
}

func analyze(content: String): LogSummary {
    let result = LogSummary()
    for (raw in content.split("\n")) {
        let line = raw.trimAscii()
        if (line.isEmpty()) {
            continue
        }
        if (line.startsWith("INFO ")) {
            result.info++
        } else if (line.startsWith("WARN ")) {
            result.warn++
        } else if (line.startsWith("ERROR ")) {
            result.error++
            result.errors.add(line)
        } else if (line.startsWith("DEBUG ")) {
            result.debug++
        } else {
            result.unknown++
        }
    }
    return result
}

main(args: Array<String>): Int64 {
    if (args.size > 1) {
        println("Usage: cjpm run -- [log-file]")
        return 1
    }
    let path = if (args.size == 1) { args[0] } else { "examples/sample.log" }
    try {
        let result = analyze(String.fromUtf8(File.readFrom(path)))
        println("INFO: ${result.info}")
        println("WARN: ${result.warn}")
        println("ERROR: ${result.error}")
        println("DEBUG: ${result.debug}")
        println("UNKNOWN: ${result.unknown}")
        for (line in result.errors) {
            println(line)
        }
        return 0
    } catch (e: Exception) {
        println("Unable to read log: ${e.message}")
        return 1
    }
}
