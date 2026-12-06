package mandelbrot_ascii

func escape(real: Float64, imag: Float64, limit: Int64): Int64 {
    if (limit < 1 || limit > 10000) {
        throw IllegalArgumentException("invalid iteration limit")
    }
    var x: Float64 = 0.0
    var y: Float64 = 0.0
    for (i in 1..(limit + 1)) {
        let nx = x * x - y * y + real
        y = 2.0 * x * y + imag
        x = nx
        if (x * x + y * y > 4.0) {
            return i
        }
    }
    return 0
}

func render(width: Int64, height: Int64, limit: Int64): String {
    if (width < 2 || width > 200 || height < 2 || height > 100) {
        throw IllegalArgumentException("invalid canvas")
    }
    let shades = [".", ":", "-", "=", "+", "*", "o", "O", "%"]
    var output = ""
    for (r in 0..height) {
        let imag = 1.2 - 2.4 * Float64(r) / Float64(height - 1)
        for (c in 0..width) {
            let real = -2.1 + 2.9 * Float64(c) / Float64(width - 1)
            let n = escape(real, imag, limit)
            if (n == 0) {
                output += "@"
            } else {
                let index = (n - 1) * shades.size / limit
                output += shades[index]
            }
        }
        output += "\n"
    }
    return output
}

main(): Int64 {
    print(render(76, 30, 80))
    return 0
}
