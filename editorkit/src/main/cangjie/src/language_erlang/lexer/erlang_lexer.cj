/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_erlang.lexer

func getErlangTokenFromStr(str: String, name: String): ERLANGTOKEN {
    if (name == "case") {
        return ERLANGTOKEN.CASE
    }

    var token: ERLANGTOKEN = match (str) {
        // NUMBER
        case "integer" | "float" => ERLANGTOKEN.NUMBER_LITERAL  

        case "not" => ERLANGTOKEN.NOT
        case "bxor" => ERLANGTOKEN.BXOR
        case "bnot" => ERLANGTOKEN.BNOT
        case "band" => ERLANGTOKEN.BAND
        case "case" => ERLANGTOKEN.CASE
        case "and" => ERLANGTOKEN.AND
        case "import" => ERLANGTOKEN.IMPORT
        case "orelse" => ERLANGTOKEN.ORELSE
        case "begin" => ERLANGTOKEN.BEGIN
        case "bor" => ERLANGTOKEN.BOR
        case "bsr" => ERLANGTOKEN.BSR
        case "export" => ERLANGTOKEN.EXPORT
        case "or" => ERLANGTOKEN.OR
        case "record" => ERLANGTOKEN.RECORD
        case "try" => ERLANGTOKEN.TRY
        case "andalso" => ERLANGTOKEN.ANDALSO
        case "fun" => ERLANGTOKEN.FUN
        case "of" => ERLANGTOKEN.OF
        case "after" => ERLANGTOKEN.AFTER
        case "when" => ERLANGTOKEN.WHEN
        case "catch" => ERLANGTOKEN.CATCH
        case "file" => ERLANGTOKEN.FILE
        case "xor" => ERLANGTOKEN.XOR
        case "end" => ERLANGTOKEN.END
        case "receive" => ERLANGTOKEN.RECEIVE
        case "rem" => ERLANGTOKEN.REM
        case "if" => ERLANGTOKEN.IF
        case "div" => ERLANGTOKEN.DIV
        case "bsl" => ERLANGTOKEN.BSL
        case "include_lib" => ERLANGTOKEN.INCLUDE_LIB
        case "optional_callbacks" => ERLANGTOKEN.OPTIONAL_CALLBACKS
        case "behaviour" => ERLANGTOKEN.BEHAVIOUR
        case "ifndef" => ERLANGTOKEN.IFNDEF
        case "ifdef" => ERLANGTOKEN.IFDEF
        case "define" => ERLANGTOKEN.DEFINE
        case "export_type" => ERLANGTOKEN.EXPORT_TYPE
        case "endif" => ERLANGTOKEN.ENDIF
        case "compile" => ERLANGTOKEN.COMPILE
        case "deprecated" => ERLANGTOKEN.DEPRECATED
        case "elif" => ERLANGTOKEN.ELIF
        case "include" => ERLANGTOKEN.INCLUDE
        case "feature" => ERLANGTOKEN.FEATURE
        case "type" => ERLANGTOKEN.TYPE
        case "else" => ERLANGTOKEN.ELSE
        case "spec" => ERLANGTOKEN.SPEC
        case "maybe" => ERLANGTOKEN.MAYBE
        case "module" => ERLANGTOKEN.MODULE
        case "arity" => ERLANGTOKEN.ARITY

        // SYMBOL
        case "." => ERLANGTOKEN.DOT
        case "-" => ERLANGTOKEN.MINUS
        case ">>" => ERLANGTOKEN.GTGT
        case "=" => ERLANGTOKEN.EQ
        case "=>" => ERLANGTOKEN.ARROW
        case "=<" => ERLANGTOKEN.EQLT
        case ":" => ERLANGTOKEN.COLON
        case "==" => ERLANGTOKEN.EQEQ
        case "|" => ERLANGTOKEN.OR
        case ">=" => ERLANGTOKEN.GTEQ
        case ">" => ERLANGTOKEN.GT
        case "<" => ERLANGTOKEN.LT
        case "!" => ERLANGTOKEN.EXCLAMATION
        case "+" => ERLANGTOKEN.PLUS
        case "/=" => ERLANGTOKEN.DIVEQ
        case "*" => ERLANGTOKEN.MULT
        case "++" => ERLANGTOKEN.PLUSPLUS
        case "<<" => ERLANGTOKEN.LTLT
        case "/" => ERLANGTOKEN.DIV
        case "#" => ERLANGTOKEN.POUND
        case "::" => ERLANGTOKEN.COLONCOLON
        case "--" => ERLANGTOKEN.MINUSMINUS
        case "||" => ERLANGTOKEN.OROR
        case "->" => ERLANGTOKEN.MINUSGT
        case "=:=" => ERLANGTOKEN.EQCOLONEQ
        case "<-" => ERLANGTOKEN.LTMINUS
        case "[" => ERLANGTOKEN.LBRACK
        case ".." => ERLANGTOKEN.DOTDOT
        case "}" => ERLANGTOKEN.RBRACE
        case ";" => ERLANGTOKEN.SEMICOLON
        case "<=" => ERLANGTOKEN.LTEQ
        case ")" => ERLANGTOKEN.RPAREN
        case "{" => ERLANGTOKEN.LBRACE
        case "(" => ERLANGTOKEN.LPAREN
        case "]" => ERLANGTOKEN.RBRACK
        case ":=" => ERLANGTOKEN.COLONEQ
        case "=/=" => ERLANGTOKEN.EQDIVEQ
        case "," => ERLANGTOKEN.COMMA
        case "dotdotdot" => ERLANGTOKEN.DOT_DOT_DOT
        case "undef" => ERLANGTOKEN.DEFAULT_VALUE 
        case "deprecated_wildcard" => ERLANGTOKEN.UNDERLINE

        case "atom" => ERLANGTOKEN.ATOM

        case "comment" => ERLANGTOKEN.COMMENT

        case "char" => ERLANGTOKEN.QUOTED_CHAR

        case "string" => ERLANGTOKEN.QUOTED_STRING

        case "var" => ERLANGTOKEN.IDENTIFIER

        case _ => ERLANGTOKEN.BAD_CHARACTER
    }

    token
}
