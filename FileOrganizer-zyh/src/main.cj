package file_organizer

func category(name: String): String {
    let parts = name.split(".")
    if (parts.size <= 1 || (parts.size == 2 && parts[0] == "")) { return "other" }
    let ext = parts[parts.size - 1].toAsciiLower()
    match (ext) {
        case "jpg" | "jpeg" | "png" | "gif" => return "images"
        case "pdf" | "docx" | "txt" | "md" => return "documents"
        case "zip" | "gz" | "7z" => return "archives"
        case "cj" | "py" | "java" => return "code"
        case _ => return "other"
    }
}
func plan(names: Array<String>): Array<String> {
    let result = Array<String>(names.size, {i => ""})
    for (i in 0..names.size) {
        let name = names[i]
        if (name == "" || name == "." || name == ".." || name.contains("/") || name.contains("\\") || name.contains(":")) {
            throw IllegalArgumentException("file names only")
        }
        let target = category(name) + "/" + name
        for (j in 0..i) {
            if (result[j].toAsciiLower() == target.toAsciiLower()) {
                throw IllegalArgumentException("destination conflict")
            }
        }
        result[i] = target
    }
    return result
}
main(): Int64 {
    let names = ["photo.JPG", "notes.md", "archive.zip", "main.cj", "LICENSE"]
    let targets = plan(names)
    for (i in 0..names.size) { println("${names[i]} -> ${targets[i]}") }
    return 0
}
