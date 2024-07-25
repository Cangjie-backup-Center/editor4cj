/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_lua.lexer

func getLuaTOKENFromStr(str: String): LUATOKEN {
    let luaTypeStr: String = str

    var token: LUATOKEN = match (luaTypeStr) {
        case "number" => LUATOKEN.NUMBER
        case "break" => LUATOKEN.BREAK
        case "do" => LUATOKEN.DO
        case "else" => LUATOKEN.ELSE
        case "elseif" => LUATOKEN.ELSEIF
        case "end" => LUATOKEN.END
        case "for" => LUATOKEN.FOR
        case "function" => LUATOKEN.FUNCTION
        case "goto" => LUATOKEN.GOTO
        case "if" => LUATOKEN.IF
        case "in" => LUATOKEN.IN
        case "local" => LUATOKEN.LOCAL
        case "repeat" => LUATOKEN.REPEAT
        case "return" => LUATOKEN.RETURN
        case "then" => LUATOKEN.THEN
        case "until" => LUATOKEN.UNTIL
        case "while" => LUATOKEN.WHILE
        case "and" => LUATOKEN.AND
        case "or" => LUATOKEN.OR
        case "not" => LUATOKEN.NOT
        case "true" => LUATOKEN.TRUE
        case "false" => LUATOKEN.FALSE
        case "nil" => LUATOKEN.NIL
        case "(" => LUATOKEN.LPAREN
        case ")" => LUATOKEN.RPAREN
        case "{" => LUATOKEN.LBRACE
        case "}" => LUATOKEN.RBRACE
        case "[" | "[[" => LUATOKEN.LBRACK
        case "]" | "]]" => LUATOKEN.RBRACK
        case ";" => LUATOKEN.SEMICOLON
        case "," => LUATOKEN.COMMA
        case "." => LUATOKEN.DOT
        case "<" | "<<" => LUATOKEN.LT
        case ">" | ">>" => LUATOKEN.GT
        case "<=" => LUATOKEN.LTEQ
        case ">=" => LUATOKEN.GTEQ
        case "==" => LUATOKEN.EQEQ
        case "~=" => LUATOKEN.TILDEEQ
        case ".." => LUATOKEN.CONCAT
        case "=" => LUATOKEN.EQ
        case "!" => LUATOKEN.NOT_OPERATOR
        case "~" => LUATOKEN.TILDE
        case ":" | "::" => LUATOKEN.COLON
        case "+" => LUATOKEN.PLUS
        case "-" => LUATOKEN.MINUS
        case "*" => LUATOKEN.MULT
        case "/" | "//" => LUATOKEN.DIV
        case "|" => LUATOKEN.OR
        case "^" => LUATOKEN.XOR
        case "%" | "&" => LUATOKEN.MOD
        case "?" => LUATOKEN.QUEST
        case "'" | "\"" => LUATOKEN.QUOTED
        case "comment" => LUATOKEN.COMMENT
        case "identifier" => LUATOKEN.IDENTIFIER
        case "string_content" => LUATOKEN.QUOTED_STRING
        case _ => LUATOKEN.BAD_CHARACTER
    }
    token
}