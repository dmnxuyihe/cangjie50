package braille_codec

let latin = "abcdefghijklmnopqrstuvwxyz ".toRuneArray()
let braille = "⠁⠃⠉⠙⠑⠋⠛⠓⠊⠚⠅⠇⠍⠝⠕⠏⠟⠗⠎⠞⠥⠧⠺⠭⠽⠵⠀".toRuneArray()

func translate(text: String, source: Array<Rune>, target: Array<Rune>): String {
    let input = text.toRuneArray()
    let output = Array<Rune>(input.size, {_ => r' '})
    for (i in 0..input.size) {
        var found: Int64 = -1
        for (j in 0..source.size) {
            if (source[j] == input[i]) {
                found = j
                break
            }
        }
        if (found < 0) {
            throw IllegalArgumentException("unsupported character")
        }
        output[i] = target[found]
    }
    return String(output)
}

func encode(text: String): String {
    return translate(text, latin, braille)
}

func decode(text: String): String {
    return translate(text, braille, latin)
}

main(): Int64 {
    let text = "hello world"
    let encoded = encode(text)
    println(text)
    println(encoded)
    println(decode(encoded))
    return 0
}
