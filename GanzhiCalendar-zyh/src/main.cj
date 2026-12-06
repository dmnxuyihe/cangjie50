package ganzhi_calendar

let stems = ["甲", "乙", "丙", "丁", "戊", "己", "庚", "辛", "壬", "癸"]
let branches = ["子", "丑", "寅", "卯", "辰", "巳", "午", "未", "申", "酉", "戌", "亥"]
let animals = ["鼠", "牛", "虎", "兔", "龙", "蛇", "马", "羊", "猴", "鸡", "狗", "猪"]

func index(year: Int64): Int64 {
    if (year < 1 || year > 9999) {
        throw IllegalArgumentException("year must be 1..9999")
    }
    return ((year - 4) % 60 + 60) % 60
}

func ganzhi(year: Int64): String {
    let i = index(year)
    return stems[i % 10] + branches[i % 12]
}

func zodiac(year: Int64): String {
    return animals[index(year) % 12]
}

func yearsInCycle(start: Int64): Array<String> {
    if (start < 1 || start > 9940) {
        throw IllegalArgumentException("cycle outside supported years")
    }
    return Array<String>(60, {i => "${start + i} ${ganzhi(start + i)} ${zodiac(start + i)}"})
}

main(): Int64 {
    for (year in 2024..2030) {
        println("${year}: ${ganzhi(year)}年，生肖${zodiac(year)}")
    }
    println("1984 and 2044: ${ganzhi(1984)}, ${ganzhi(2044)}")
    return 0
}
