/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_elixir.lexer

let ELIXIR_KEY_ARRAY = ["def", "defstruct", "case", "cond", "for", "if", "unless", "try", "raise", "throw", "quote", "unquote", "super", "defmodule", "defp", "defstruct", "defprotocol", "defimpl", "defmacro", "defmacrop", "defdelegate", "defguard", "defguardp", "defcallback", "defoverridable", "import", "require", "use"]
let PREDEFINED_ARRAY = ["__MODULE__", "__DIR__", "__ENV__"]

func getElixirTokenFromStr(str: String): ELIXIRTOKEN {
    
    var token: ELIXIRTOKEN = match (str) {
        // NUMBER
        case "integer" | "float" => ELIXIRTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "when" => ELIXIRTOKEN.WHEN
        case "after" => ELIXIRTOKEN.AFTER
        case "catch" => ELIXIRTOKEN.CATCH
        case "do" => ELIXIRTOKEN.DO
        case "else" => ELIXIRTOKEN.ELSE
        case "rescue" => ELIXIRTOKEN.RESCUE
        case "end" => ELIXIRTOKEN.END
        case "not" => ELIXIRTOKEN.KEY_NOT
        case "or" => ELIXIRTOKEN.KEY_OR
        case "and" => ELIXIRTOKEN.KEY_AND
        case "in" => ELIXIRTOKEN.IN
        case "fn" => ELIXIRTOKEN.FN
        case "quote" => ELIXIRTOKEN.QUOTE
        case "not in" => ELIXIRTOKEN.NOT_IN

        case "nil" => ELIXIRTOKEN.NULL
        case "true" => ELIXIRTOKEN.TRUE
        case "false" => ELIXIRTOKEN.FALSE

        // TYPE
        case "alias" => ELIXIRTOKEN.ALIAS

        case ";" => ELIXIRTOKEN.SEMICOLON
        case "(" => ELIXIRTOKEN.LPAREN
        case ")" => ELIXIRTOKEN.RPAREN
        case "{" => ELIXIRTOKEN.LBRACE
        case "}" => ELIXIRTOKEN.RBRACE
        case "[" => ELIXIRTOKEN.LBRACK
        case "]" => ELIXIRTOKEN.RBRACK
        case "<" => ELIXIRTOKEN.LT
        case ">" => ELIXIRTOKEN.GT
        case "|" => ELIXIRTOKEN.OR
        case "/" => ELIXIRTOKEN.DIV
        case "~" => ELIXIRTOKEN.TILDA
        case "<<" => ELIXIRTOKEN.LTLT
        case ">>" => ELIXIRTOKEN.GTGT
        case "%" => ELIXIRTOKEN.MOD
        case "&" => ELIXIRTOKEN.AND
        case "+" => ELIXIRTOKEN.PLUS
        case "-" => ELIXIRTOKEN.MINUS
        case "!" => ELIXIRTOKEN.NOT
        case "^" => ELIXIRTOKEN.XOR
        case "=" => ELIXIRTOKEN.EQ
        case "||" => ELIXIRTOKEN.OROR
        case "&&" => ELIXIRTOKEN.ANDAND
        case "==" => ELIXIRTOKEN.EQEQ
        case "!=" => ELIXIRTOKEN.NOTEQ
        case "<=" => ELIXIRTOKEN.LTEQ
        case ">=" => ELIXIRTOKEN.GTEQ
        case "++" => ELIXIRTOKEN.PLUSPLUS
        case "--" => ELIXIRTOKEN.MINUSMINUS
        case "*" => ELIXIRTOKEN.MULT
        case "." => ELIXIRTOKEN.DOT
        case "(" => ELIXIRTOKEN.LPAREN
        case "[" => ELIXIRTOKEN.LBRACK
        case ":" => ELIXIRTOKEN.COLON
        case "..." => ELIXIRTOKEN.DOT_DOT_DOT
        case ".." => ELIXIRTOKEN.DOT_DOT
        case "~~~" => ELIXIRTOKEN.TILDA_TILDA_TILDA
        case "@" => ELIXIRTOKEN.ANNOTATION
        case "<-" => ELIXIRTOKEN.LTMINUS
        case "\\\\" => ELIXIRTOKEN.BACKSLASH_BACKSLASH
        case "::" => ELIXIRTOKEN.COLON_COLON
        case "=>" => ELIXIRTOKEN.ARROW
        case "|||" => ELIXIRTOKEN.OR_OR_OR
        case "&&&" => ELIXIRTOKEN.AND_AND_AND
        case "=~" => ELIXIRTOKEN.EQTILDA
        case "===" => ELIXIRTOKEN.EQEQEQ
        case "!==" => ELIXIRTOKEN.NOTEQEQ
        case "|>" => ELIXIRTOKEN.ORGT
        case "<<<" => ELIXIRTOKEN.LTLTLT
        case ">>>" => ELIXIRTOKEN.GTGTGT
        case "<<~" => ELIXIRTOKEN.LTLT_TILDA
        case "~>>" => ELIXIRTOKEN.TILDA_GTGT
        case "<~" => ELIXIRTOKEN.LT_TILDA
        case "~>" => ELIXIRTOKEN.TILDA_GT
        case "<~>" => ELIXIRTOKEN.LT_TILDA_GT
        case "<|>" => ELIXIRTOKEN.LT_OR_GT
        case "^^^" => ELIXIRTOKEN.TRI_XOR
        case "//" => ELIXIRTOKEN.SLASH
        case "+++" => ELIXIRTOKEN.PLUS_PLUS_PLUS
        case "---" => ELIXIRTOKEN.MINUS_MINUS_MINUS
        case "<>" => ELIXIRTOKEN.LTGT
        case "**" => ELIXIRTOKEN.MULTMULT
        case "->" => ELIXIRTOKEN.EQGT
        case "," => ELIXIRTOKEN.COMMA

        case "comment" => ELIXIRTOKEN.COMMENT

        case "char" => ELIXIRTOKEN.QUOTED_CHAR

        case "string" | "charlist" | "sigil" | "\"" | "'" | "'''" | "\"\"\"" | "sigil_name" | "sigil_modifiers" => ELIXIRTOKEN.QUOTED_STRING

        case "escape_sequence" => ELIXIRTOKEN.WHITESPACE

        // attr
        case "atom" => ELIXIRTOKEN.ATOM
        case "keyword" => ELIXIRTOKEN.KEYWORD

        case "identifier" => ELIXIRTOKEN.IDENTIFIER

        case _ => ELIXIRTOKEN.BAD_CHARACTER
    }

    token
}
