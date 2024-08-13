/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_r.lexer

func getRTokenFromStr(str: String): RTOKEN {

    var token: RTOKEN = match (str) {
        // NUMBER
        case "integer" | "float" | "complex" | "L" | "i"  => RTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "if" => RTOKEN.IF
        case "else" => RTOKEN.ELSE
        case "while" => RTOKEN.WHILE
        case "repeat" => RTOKEN.REPEAT
        case "break" => RTOKEN.BREAK
        case "function" => RTOKEN.KEY_FUNCTION
        case "return" => RTOKEN.RETURN
        case "for" => RTOKEN.FOR
        case "in" => RTOKEN.IN
        case "next" => RTOKEN.NEXT
        
        case "null" => RTOKEN.NULL
        case "true" => RTOKEN.TRUE
        case "false" => RTOKEN.FALSE

        case "dots" | "dot_dot_i" | "inf" | "nan" | "NA" | "NA_integer_" | "NA_real_" | "NA_complex_" | "NA_character_" => RTOKEN.PRIMITIVE_TYPE

        case "(" => RTOKEN.LPAREN
        case ")" => RTOKEN.RPAREN
        case "{" => RTOKEN.LBRACE
        case "}" => RTOKEN.RBRACE
        case "[" => RTOKEN.LBRACK
        case "]" => RTOKEN.RBRACK
        case "=" => RTOKEN.EQ
        case "~" => RTOKEN.TILDA
        case "!" => RTOKEN.NOT
        case "+" => RTOKEN.PLUS
        case "-" => RTOKEN.MINUS
        case "->" => RTOKEN.ARROW
        case "|" => RTOKEN.OR
        case "&" => RTOKEN.AND
        case "||" => RTOKEN.OROR
        case "&&" => RTOKEN.ANDAND
        case "<" => RTOKEN.LT
        case "<=" => RTOKEN.LTEQ
        case ">" => RTOKEN.GT
        case ">=" => RTOKEN.GTEQ
        case "==" => RTOKEN.EQEQ
        case "!=" => RTOKEN.NOTEQ
        case "*" => RTOKEN.MULT
        case "/" => RTOKEN.DIV
        case "**" => RTOKEN.MULT_MULT
        case "^" => RTOKEN.XOR
        case ":" => RTOKEN.COLON
        case "$" => RTOKEN.DOLLAR
        case "@" => RTOKEN.AT
        case "::" => RTOKEN.COLON_COLON
        case "[[" => RTOKEN.LBRACK_LBRACK
        case "]]" => RTOKEN.RBRACK_RBRACK
        case "\\" => RTOKEN.BACKSLASH
        case "<-" => RTOKEN.LT_MINUS
        case "<<-" => RTOKEN.LT_LT_MINUS
        case ":=" => RTOKEN.COLON_EQ
        case "->>" => RTOKEN.MINUS_GT_GT
        case "|>" => RTOKEN.OR_GT
        case ":::" => RTOKEN.COLON_COLON_COLON
        case "comma" => RTOKEN.COMMA

        case "comment" => RTOKEN.COMMENT

        case "string" | "string_content" | "'" | "\"" => RTOKEN.QUOTED_STRING

        case "escape_sequence" => RTOKEN.WHITESPACE

        case "identifier" => RTOKEN.IDENTIFIER

        case _ => RTOKEN.BAD_CHARACTER
    }

    token
}
