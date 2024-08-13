/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_bash.lexer

func getBashTokenFromStr(str: String): BASHTOKEN {
    
    var token: BASHTOKEN = match (str) {
        // NUMBER
        case "number" => BASHTOKEN.NUMBER_LITERAL
        // KEYWORD
        case "for" => BASHTOKEN.FOR
        case "select" => BASHTOKEN.SELECT
        case "in" => BASHTOKEN.IN
        case "while" => BASHTOKEN.WHILE
        case "until" => BASHTOKEN.UNTIL
        case "do" => BASHTOKEN.DO
        case "done" => BASHTOKEN.DONE
        case "if" => BASHTOKEN.IF
        case "then" => BASHTOKEN.THEN
        case "fi" => BASHTOKEN.FI
        case "elif" => BASHTOKEN.ELIF
        case "else" => BASHTOKEN.ELSE
        case "case" => BASHTOKEN.CASE
        case "esac" => BASHTOKEN.ESAC
        case "function" => BASHTOKEN.FUNCTION
        case "declare" => BASHTOKEN.DECLARE
        case "typeset" => BASHTOKEN.TYPESET
        case "export" => BASHTOKEN.EXPORT
        case "readonly" => BASHTOKEN.READONLY
        case "local" => BASHTOKEN.LOCAL
        case "unset" => BASHTOKEN.UNSET
        case "unsetenv" => BASHTOKEN.UNSETENV
        // SYMBOL
        case "+" => BASHTOKEN.PLUS
        case "-" | "-o" | "-a" => BASHTOKEN.MINUS
        case "<=" => BASHTOKEN.LTEQ
        case "^" => BASHTOKEN.XOR
        case "++" => BASHTOKEN.PLUSPLUS
        case "<" | "<>" | "<&" | "<&-" | "<(" => BASHTOKEN.LT
        case "*" | "**" | "##" | "#" | "special_variable_name" | "extglob_pattern" | "regex" => BASHTOKEN.MULT
        case ">=" | "<=>" | "<<-" | ">(" => BASHTOKEN.GTEQ
        case "%" | "%%" => BASHTOKEN.MOD
        case "--" => BASHTOKEN.MINUSMINUS
        case ">" | "\\?>" | "=>" | ">&" | ">|" | ">&-" => BASHTOKEN.GT
        case "/" | "\\" | "//" | "/#" | "/%" => BASHTOKEN.DIV
        case "!=" | "!==" => BASHTOKEN.NOTEQ
        case "?" => BASHTOKEN.QUEST
        case ">>" => BASHTOKEN.GTGT
        case "!" => BASHTOKEN.NOT
        case "&" | "$" | "|" | "$((" | "$[" | "\${" | "$(" | "$`" => BASHTOKEN.AND
        case "==" | "===" => BASHTOKEN.EQEQ
        case ":" | "::" | ":=" | ":-" | ":+" => BASHTOKEN.COLON
        case "~" | "``" | "`" => BASHTOKEN.TILDA
        case "||" => BASHTOKEN.OROR
        case "&&" | "&>" | "&>>" => BASHTOKEN.ANDAND
        case ">>>" | "<<<" => BASHTOKEN.GTGTGT
        case "=" | ".=" | "\\?\\?=" | "**=" | "=~" | ":\\?" | "\\?" => BASHTOKEN.EQ
        case "-=" => BASHTOKEN.MINUSEQ
        case "*=" => BASHTOKEN.MULTEQ
        case "/=" => BASHTOKEN.DIVEQ
        case "|=" => BASHTOKEN.OREQ
        case "&=" => BASHTOKEN.ANDEQ
        case "^=" => BASHTOKEN.XOREQ
        case "+=" => BASHTOKEN.PLUSEQ
        case "%=" => BASHTOKEN.MODEQ
        case "<<=" | "<<" => BASHTOKEN.LTLTEQ
        case ">>=" | ">>" => BASHTOKEN.GTGTEQ
        case ">>>=" => BASHTOKEN.GTGTGTEQ
        case "(" | "((" => BASHTOKEN.LPAREN
        case ")" | "))" => BASHTOKEN.RPAREN
        case "{" => BASHTOKEN.LBRACE
        case "}" => BASHTOKEN.RBRACE
        case "[" | "#[" | "[[" => BASHTOKEN.LBRACK
        case "]" | "]]"=> BASHTOKEN.RBRACK
        case "->" | "\\?->" => BASHTOKEN.ARROW
        case ";" => BASHTOKEN.SEMICOLON
        case "," => BASHTOKEN.COMMA
        case "." => BASHTOKEN.DOT
        case "." => BASHTOKEN.WHITESPACE
        case "@" => BASHTOKEN.AT
        case "comment" => BASHTOKEN.COMMENT
        case "string_content" | "raw_string" | "\"" => BASHTOKEN.QUOTED_STRING
        case "variable_name" | "word" => BASHTOKEN.IDENTIFIER
        case "simple_expansion" => BASHTOKEN.QUANTIFIED_VARIABLES
        case "nil" | "null" => BASHTOKEN.NULL
        case "true" => BASHTOKEN.TRUE
        case "false" => BASHTOKEN.FALSE
        case _ => BASHTOKEN.BAD_CHARACTER
    }

    token
}
