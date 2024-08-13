/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.common

internal import editorkit.treesitter.Languages

public func getLanguageFromStr(str: String): CPointer<Unit> {
    match(str) {
        case "C" => Languages.c()
        case "Cangjie" => Languages.cangjie()
        case "Kotlin" => Languages.kotlin()
        case "Java" => Languages.java()
        case "Go" => Languages.go()
        case "Swift" => Languages.swift()
        case "C#" => Languages.csharp()
        case "C++" => Languages.cpp()
        case "Javascript" => Languages.javascript()
        case "Typescript" => Languages.typescript()
        case "Rust" => Languages.rust()
        case "Python" => Languages.python()
        case "Php" => Languages.php()
        case "Ruby" => Languages.ruby()
        case "Sql" => Languages.sql()
        case "Lua" => Languages.lua()
        case "Dart" => Languages.dart()
        case "Elixir" => Languages.elixir()
        case "Erlang" => Languages.erlang()
        case "Scala" => Languages.scala()
        case "Html" => Languages.html()
        case "Bash" => Languages.bash()
        case "Racket" => Languages.racket()
        case "Objective-C" => Languages.objc()
        case "Objective-C++" => Languages.objcpp()
        case "Haskell" => Languages.haskell()
        case "Perl" => Languages.perl()
        case "R" => Languages.r()
        case _ => throw Exception()
    }
}

public func getProcessedContent(content: String): String {
    let runeArr = content.toRuneArray()
    var id = 0
    for (rune in runeArr) {
        if (rune.toString().size != 1) {
            runeArr[id] = r'z'
        }
        id = id + 1
    }
    String(runeArr)
}

public func isIntersection(start: UInt32, end: UInt32, nodeStart: UInt32, nodeEnd: UInt32): Bool {
    if (start >= nodeStart && start <= nodeEnd ||
        start <= nodeStart && nodeEnd <= end ||
        end >= nodeStart && end <= nodeEnd) {
        return true
    }
    return false
}


public func printTokenUnitInfo(cType: String, typeStr: String, startByte: UIntNative, endByte: UIntNative, nameStr: String): Unit {
    println("language symbol: ${cType}")
    println("node type: ${typeStr}")
    println("node startByte: ${startByte}")
    println("node endByte: ${endByte}")
    println("node nameStr: ${nameStr}")
    println()
}