package undo_redo_editor

class Editor {
    private let history = Array<String>(100, {i => ""})
    private var cursor: Int64 = 0
    private var end: Int64 = 0
    public func text(): String { return history[cursor] }
    public func replace(value: String): Unit {
        if (cursor == history.size - 1) {
            for (i in 1..history.size) { history[i - 1] = history[i] }
            cursor -= 1
        }
        cursor += 1
        history[cursor] = value
        end = cursor
    }
    public func undo(): Bool {
        if (cursor == 0) { return false }
        cursor -= 1
        return true
    }
    public func redo(): Bool {
        if (cursor == end) { return false }
        cursor += 1
        return true
    }
}
main(): Int64 {
    let editor = Editor()
    editor.replace("Hello")
    editor.replace("Hello Cangjie")
    editor.undo()
    println(editor.text())
    editor.redo()
    println(editor.text())
    return 0
}
