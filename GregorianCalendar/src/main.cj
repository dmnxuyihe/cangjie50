package gregorian_calendar

func leap(year: Int64): Bool {
    if (year < 1 || year > 9999) {
        throw IllegalArgumentException("invalid year")
    }
    return year % 400 == 0 || (year % 4 == 0 && year % 100 != 0)
}

func days(year: Int64, month: Int64): Int64 {
    if (month < 1 || month > 12) {
        throw IllegalArgumentException("invalid month")
    }
    let isLeap = leap(year)
    let lengths = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
    return if (month == 2 && isLeap) {
        29
    } else {
        lengths[month - 1]
    }
}

func weekday(year: Int64, month: Int64, day: Int64): Int64 {
    if (day < 1 || day > days(year, month)) {
        throw IllegalArgumentException("invalid date")
    }
    let y = year - 1
    var elapsed = 365 * y + y / 4 - y / 100 + y / 400
    for (m in 1..month) {
        elapsed += days(year, m)
    }
    return (elapsed + day - 1) % 7
}

func calendar(year: Int64, month: Int64): String {
    let count = days(year, month)
    let first = weekday(year, month, 1)
    var result = "${year}-${month}\nMo Tu We Th Fr Sa Su\n"
    for (_ in 0..first) {
        result += "   "
    }
    for (day in 1..(count + 1)) {
        if (day < 10) {
            result += " "
        }
        result += "${day}"
        if ((first + day) % 7 == 0 || day == count) {
            result += "\n"
        } else {
            result += " "
        }
    }
    return result
}

main(): Int64 {
    print(calendar(2026, 12))
    return 0
}
