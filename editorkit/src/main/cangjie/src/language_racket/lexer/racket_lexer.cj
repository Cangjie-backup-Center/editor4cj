/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_racket.lexer

let RACKET_KEY_ARRAY = ["define", "struct", "lambda", "define-syntax"]
let RACKET_SPECIFIC_ARRAY = ["+", "=", "`", "#'", "#`", "#,", "box", "list", "vector", "quasiquote", "unquote", "unsyntax", "unquote-splicing", "unsyntax-splicing"]

func getRacketTokenFromStr(str: String): RACKETTOKEN {

    var token: RACKETTOKEN = match (str) {
        // NUMBER
        case "number" | "decimal" => RACKETTOKEN.NUMBER_LITERAL  

        // KEYWORD  
        case "keyword" => RACKETTOKEN.KEYWORD
        case "boolean" => RACKETTOKEN.BOOLEAN
        case "#lang " => RACKETTOKEN.POUND_LANG

        // SYMBOL
        case "'" => RACKETTOKEN.SINGLEQUOTE
        case "dot" => RACKETTOKEN.DOT
        case "#;" => RACKETTOKEN.POUND_SEMICOLON
        case "@" => RACKETTOKEN.AT
        case "#" => RACKETTOKEN.POUND
        case "[" => RACKETTOKEN.LBRACK
        case "}" => RACKETTOKEN.RBRACE
        case ")" => RACKETTOKEN.RPAREN
        case "{" => RACKETTOKEN.LBRACE
        case "(" => RACKETTOKEN.LPAREN
        case "]" => RACKETTOKEN.RBRACK

        // specific characters
        case "#&" => RACKETTOKEN.POUND_AND

        case "escape_sequence" => RACKETTOKEN.WHITESPACE

        case "comment" | "block_comment" | "#|" | "|#" | "#!" | "sexp_comment" => RACKETTOKEN.COMMENT

        case "character" => RACKETTOKEN.QUOTED_CHAR

        case "string" | "here_string" | "byte_string" | "#<<" | "\"" | "regex" => RACKETTOKEN.QUOTED_STRING

        case "symbol" | "#fl" | "#fx" | "#s" | "#hash" | "#hasheq" | "#hasheqv" | "#reader" | "lang_name" => RACKETTOKEN.IDENTIFIER

        case _ => RACKETTOKEN.BAD_CHARACTER
    }

    token
}
