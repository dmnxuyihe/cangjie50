package expression_interpreter

class Interpreter {
    private let names = Array<String>(128, {i => ""})
    private let values = Array<Int64>(128, {i => 0})
    private var used: Int64 = 0
    private var tokens = Array<String>(0, {i => ""})
    private var pos: Int64 = 0

    private func peek(): String {
        if (pos >= tokens.size) { return "" }
        return tokens[pos]
    }
    private func take(): String {
        if (pos >= tokens.size) { throw IllegalArgumentException("unexpected end") }
        let token = tokens[pos]
        pos += 1
        return token
    }
    private func atom(): Int64 {
        let token = take()
        if (token == "(") {
            let value = expression()
            if (take() != ")") { throw IllegalArgumentException("missing )") }
            return value
        }
        if (token == "-") { return -atom() }
        for (i in 0..used) {
            if (names[i] == token) { return values[i] }
        }
        let digits = ["0","1","2","3","4","5","6","7","8","9"]
        var number: Int64 = 0
        for (r in token.toRuneArray()) {
            var digit: Int64 = -1
            for (i in 0..10) {
                if (r.toString() == digits[i]) { digit = i; break }
            }
            if (digit == -1 || number > 1000000) { throw IllegalArgumentException("invalid number or unknown variable") }
            number = number * 10 + digit
        }
        return number
    }
    private func term(): Int64 {
        var value = atom()
        while (peek() == "*" || peek() == "/") {
            let op = take()
            let rhs = atom()
            if (op == "/" && rhs == 0) { throw IllegalArgumentException("division by zero") }
            value = if (op == "*") { value * rhs } else { value / rhs }
        }
        return value
    }
    private func expression(): Int64 {
        var value = term()
        while (peek() == "+" || peek() == "-") {
            let op = take()
            let rhs = term()
            value = if (op == "+") { value + rhs } else { value - rhs }
        }
        return value
    }
    public func execute(line: String): Int64 {
        tokens = line.trimAscii().split(" ", removeEmpty: true)
        pos = 0
        let command = take()
        if (command == "令") {
            let name = take()
            if (take() != "=") { throw IllegalArgumentException("missing =") }
            let value = expression()
            if (pos != tokens.size) { throw IllegalArgumentException("trailing tokens") }
            for (i in 0..used) {
                if (names[i] == name) { values[i] = value; return value }
            }
            if (used == names.size) { throw IllegalArgumentException("too many variables") }
            names[used] = name
            values[used] = value
            used += 1
            return value
        }
        if (command == "输出") {
            let value = expression()
            if (pos != tokens.size) { throw IllegalArgumentException("trailing tokens") }
            return value
        }
        throw IllegalArgumentException("unknown command")
    }
}
main(): Int64 {
    let interpreter = Interpreter()
    interpreter.execute("令 长度 = 10")
    interpreter.execute("令 宽度 = 5")
    interpreter.execute("令 面积 = 长度 * 宽度")
    println(interpreter.execute("输出 面积"))
    return 0
}
