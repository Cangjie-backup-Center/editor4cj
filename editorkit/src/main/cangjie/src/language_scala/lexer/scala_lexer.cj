/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_scala.lexer

func getScalaTokenFromStr(str: String): SCALATOKEN {
    
    var token: SCALATOKEN = match (str) {
        // NUMBER
        case "integer_literal" | "floating_point_literal" => SCALATOKEN.NUMBER_LITERAL

        // KEYWORD
        case "trait" => SCALATOKEN.TRAIT
        case "extends" => SCALATOKEN.EXTENDS
        case "with" => SCALATOKEN.WITH
        case "type" => SCALATOKEN.TYPE
        case "private" => SCALATOKEN.PRIVATE
        case "protected" => SCALATOKEN.PROTECTED
        case "abstract" => SCALATOKEN.ABSTRACT
        case "sealed" => SCALATOKEN.SEALED
        case "final" => SCALATOKEN.FINAL
        case "implicit" => SCALATOKEN.IMPLICIT
        case "lazy" => SCALATOKEN.LAZY
        case "override" => SCALATOKEN.OVERRIDE
        case "try" => SCALATOKEN.TRY
        case "catch" => SCALATOKEN.CATCH
        case "finally" => SCALATOKEN.FINALLY
        case "throw" => SCALATOKEN.THROW
        case "if" => SCALATOKEN.IF
        case "else" => SCALATOKEN.ELSE
        case "match" => SCALATOKEN.MATCH
        case "case" => SCALATOKEN.CASE
        case "do" => SCALATOKEN.DO
        case "while" => SCALATOKEN.WHILE
        case "for" => SCALATOKEN.FOR
        case "return" => SCALATOKEN.RETURN
        case "yield" => SCALATOKEN.YIELD
        case "def" => SCALATOKEN.DEF
        case "val" => SCALATOKEN.VAL
        case "this" => SCALATOKEN.THIS
        case "new" => SCALATOKEN.NEW
        case "object" => SCALATOKEN.OBJECT
        case "enum" => SCALATOKEN.ENUM
        case "export" => SCALATOKEN.EXPORT
        case "given" => SCALATOKEN.GIVEN
        case "as" => SCALATOKEN.AS
        case "extension" => SCALATOKEN.EXTENSION
        case "opaque" => SCALATOKEN.OPAQUE
        case "inline" => SCALATOKEN.INLINE
        case "infix" => SCALATOKEN.INFIX
        case "open" => SCALATOKEN.OPEN
        case "transparent" => SCALATOKEN.TRANSPARENT
        case "derives" => SCALATOKEN.DERIVES
        case "using" => SCALATOKEN.USING
        case "then" => SCALATOKEN.THEN
        case "import" => SCALATOKEN.IMPORT
        case "package" => SCALATOKEN.PACKAGE
        case "class" => SCALATOKEN.CLASS

        case "null_literal" => SCALATOKEN.NULL
        case "true" => SCALATOKEN.TRUE
        case "false" => SCALATOKEN.FALSE

        // TYPE
        case "var" => SCALATOKEN.VAR
        case "type_identifier" => SCALATOKEN.TYPE_IDENTIFIER

        // SYMBOL
        case ":" => SCALATOKEN.COLON
        case "{" => SCALATOKEN.LBRACE
        case "}" => SCALATOKEN.RBRACE
        case "." => SCALATOKEN.DOT
        case "!" => SCALATOKEN.NOT
        case "~" => SCALATOKEN.TILDA
        case "[" => SCALATOKEN.LBRACK
        case "]" => SCALATOKEN.RBRACK
        case "+" => SCALATOKEN.PLUS
        case "-" => SCALATOKEN.MINUS
        case "=>" => SCALATOKEN.ARROW
        case "*" => SCALATOKEN.MULT
        case "=>>" => SCALATOKEN.EQLTLT
        case "|" => SCALATOKEN.OR
        case "(" => SCALATOKEN.LPAREN
        case ")" => SCALATOKEN.RPAREN
        case ";" => SCALATOKEN.SEMICOLON
        case "=" => SCALATOKEN.EQ
        case "operator_identifier" => SCALATOKEN.OPERATOR
        case "," => SCALATOKEN.COMMA
        case "_" => SCALATOKEN.UNDERLINE
        case "<:" => SCALATOKEN.LTCOLON
        case ">:" => SCALATOKEN.GTCOLON
        case "<%" => SCALATOKEN.LTMOD
        case "<-" => SCALATOKEN.LTMINUS
        case "$" => SCALATOKEN.DOLLAR
        case "'" => SCALATOKEN.SINGLEQUOTE
        case "#" => SCALATOKEN.POUND
        case ">" => SCALATOKEN.LT

        case "@" | "annotation" => SCALATOKEN.ANNOTATION

        // case "#!" | "script_tag" => SCALATOKEN.SHEBANG

        case "comment" | "block_comment" | "/*" | "*/" | "//" => SCALATOKEN.COMMENT

        case "string" | "interpolated_string" | "_interpolated_multiline_string_start" | "\"" | "character_literal" => SCALATOKEN.QUOTED_STRING

        // case "\n" | "escape_sequence" => SCALATOKEN.WHITESPACE

        case "identifier" | "package_identifier" | "using_directive_key" | "using_directive_value" | "symbol_literal" | "_backquoted_id" => SCALATOKEN.IDENTIFIER

        case _ => SCALATOKEN.BAD_CHARACTER
    }

    token
}
