package chinese_numerals

let commonDigits: Array<String> = ["零", "一", "二", "三", "四", "五", "六", "七", "八", "九"]
let formalDigits: Array<String> = ["零", "壹", "贰", "叁", "肆", "伍", "陆", "柒", "捌", "玖"]

func groupText(n: Int64, formal: Bool): String {
    let digits = if (formal) { formalDigits } else { commonDigits }
    let units: Array<String> = if (formal) { ["仟", "佰", "拾", ""] } else { ["千", "百", "十", ""] }
    let places: Array<Int64> = [1000, 100, 10, 1]
    var text = ""
    var pendingZero = false
    for (i in 0..4) {
        let digit = (n / places[i]) % 10
        if (digit == 0) {
            if (!text.isEmpty()) {
                pendingZero = true
            }
        } else {
            if (pendingZero) {
                text += "零"
                pendingZero = false
            }
            text += digits[digit] + units[i]
        }
    }
    return text
}

func toChinese(n: Int64, formal: Bool): String {
    if (n < 0 || n > 99999999) {
        throw IllegalArgumentException("integer outside supported range")
    }
    if (n == 0) {
        return "零"
    }
    let high = n / 10000
    let low = n % 10000
    var text = ""
    if (high > 0) {
        text = groupText(high, formal) + "万"
        if (low > 0 && low < 1000) {
            text += "零"
        }
    }
    text += groupText(low, formal)
    if (!formal && n < 20 && n >= 10) {
        let suffix = if (n == 10) { "" } else { commonDigits[n % 10] }
        return "十" + suffix
    }
    if (!formal && high >= 10 && high < 20) {
        let prefix = if (high == 10) { "十" } else { "十" + commonDigits[high % 10] }
        return prefix + "万" + (if (low > 0 && low < 1000) { "零" } else { "" }) + groupText(low, false)
    }
    return text
}

func fromChinese(text: String): Int64 {
    var total: Int64 = 0
    var section: Int64 = 0
    var digit: Int64 = 0
    var seenDigit = false
    for (ch in text.toRuneArray()) {
        match (ch) {
            case r'零' => digit = 0; seenDigit = true
            case r'一' => digit = 1; seenDigit = true
            case r'二' => digit = 2; seenDigit = true
            case r'三' => digit = 3; seenDigit = true
            case r'四' => digit = 4; seenDigit = true
            case r'五' => digit = 5; seenDigit = true
            case r'六' => digit = 6; seenDigit = true
            case r'七' => digit = 7; seenDigit = true
            case r'八' => digit = 8; seenDigit = true
            case r'九' => digit = 9; seenDigit = true
            case r'十' =>
                section += (if (seenDigit) { digit } else { 1 }) * 10
                digit = 0
                seenDigit = false
            case r'百' =>
                section += digit * 100
                digit = 0
                seenDigit = false
            case r'千' =>
                section += digit * 1000
                digit = 0
                seenDigit = false
            case r'万' =>
                if (total != 0) {
                    throw IllegalArgumentException("duplicate ten-thousand unit")
                }
                total = (section + digit) * 10000
                section = 0
                digit = 0
                seenDigit = false
            case _ => throw IllegalArgumentException("invalid Chinese numeral")
        }
        if (section > 9999 || total > 99999999) {
            throw IllegalArgumentException("integer outside supported range")
        }
    }
    let value = total + section + digit
    if (toChinese(value, false) != text) {
        throw IllegalArgumentException("non-canonical numeral")
    }
    return value
}

func moneyText(cents: Int64): String {
    if (cents < 0 || cents > 9999999999) {
        throw IllegalArgumentException("amount outside supported range")
    }
    var result = toChinese(cents / 100, true) + "元"
    let jiao = (cents / 10) % 10
    let fen = cents % 10
    if (jiao == 0 && fen == 0) {
        return result + "整"
    }
    if (jiao > 0) {
        result += formalDigits[jiao] + "角"
    } else if (fen > 0) {
        result += "零"
    }
    if (fen > 0) {
        result += formalDigits[fen] + "分"
    }
    return result
}

main(): Int64 {
    println(toChinese(2026, false))
    println(fromChinese("二千零二十六"))
    println(moneyText(202605))
    return 0
}
