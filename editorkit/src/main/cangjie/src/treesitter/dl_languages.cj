/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.treesitter

public class Languages {
    public static func c(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_c")
    }

    public static func cangjie(): CPointer<Unit> {
        treesitterCangjie()
    }

    public static func kotlin(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_kotlin")
    }

    public static func java(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_java")
    }

    public static func go(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_go")
    }

    public static func swift(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_swift")
    }

    public static func cpp(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_cpp")
    }

    public static func csharp(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_c_sharp")
    }

    public static func javascript(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_javascript")
    }

    public static func typescript(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_tsx")
    }

    public static func rust(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_rust")
    }

    public static func python(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_python")
    }

    public static func php(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_php")
    }

    public static func ruby(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_ruby")
    }

    public static func sql(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_sql")
    }

    public static func lua(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_lua")
    }

    public static func dart(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_dart")
    }

    public static func elixir(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_elixir")
    }

    public static func erlang(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_erlang")
    }

    public static func scala(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_scala")
    }

    public static func html(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_html")
    }

    public static func bash(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_bash")
    }

    public static func racket(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_racket")
    }

    public static func objc(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_objc")
    }

    public static func objcpp(): CPointer<Unit> {
        treesitterObjCpp()
    }

    public static func haskell(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_haskell")
    }

    public static func perl(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_perl")
    }

    public static func r(): CPointer<Unit> {
        treesitterLanguage("tree_sitter_r")
    }

}