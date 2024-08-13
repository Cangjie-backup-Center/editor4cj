/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_dart.lexer

func getDartTokenFromStr(str: String): DARTTOKEN {

    var token: DARTTOKEN = match (str) {
        // NUMBER
        case "decimal_integer_literal" | "decimal_floating_point_literal" | "hex_integer_literal" | "floating_point_type" => DARTTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "abstract" => DARTTOKEN.ABSTRACT
        case "as" => DARTTOKEN.AS
        case "async" | "async*" => DARTTOKEN.ASYNC
        case "await" => DARTTOKEN.AWAIT
        case "base" => DARTTOKEN.BASE
        case "case" | "case_builtin" => DARTTOKEN.CASE
        case "do" => DARTTOKEN.DO
        case "else" => DARTTOKEN.ELSE
        case "enum" => DARTTOKEN.ENUM
        case "external" => DARTTOKEN.EXTERN
        case "for" => DARTTOKEN.FOR
        case "break_builtin" => DARTTOKEN.BREAK
        case "if" => DARTTOKEN.IF
        case "const_builtin" => DARTTOKEN.CONST
        case "yield" => DARTTOKEN.YIELD
        case "static" => DARTTOKEN.STATIC
        case "sync*" => DARTTOKEN.SYNC
        case "switch" => DARTTOKEN.SWITCH
        case "while" => DARTTOKEN.WHILE
        case "return" => DARTTOKEN.RETURN
        case "covariant" => DARTTOKEN.COVARIANT
        case "deferred" => DARTTOKEN.DEFERRED
        case "dynamic" => DARTTOKEN.DYNAMIC
        case "export" => DARTTOKEN.EXPORT
        case "factory" => DARTTOKEN.FACTORY
        case "Function" => DARTTOKEN.FUNCTION
        case "get" => DARTTOKEN.GET
        case "native" => DARTTOKEN.NATIVE
        case "implements" => DARTTOKEN.IMPLEMENTS
        case "import" => DARTTOKEN.IMPORT
        case "interface" => DARTTOKEN.INTERFACE
        case "sealed" => DARTTOKEN.SEALED
        case "operator" => DARTTOKEN.OPERATOR
        case "mixin" => DARTTOKEN.MIXIN
        case "required" => DARTTOKEN.REQUIRED
        case "set" => DARTTOKEN.SET
        case "typedef" => DARTTOKEN.TYPEDEF
        case "new" => DARTTOKEN.NEW
        case "when" => DARTTOKEN.WHEN
        case "default" => DARTTOKEN.DEFAULT
        case "continue" => DARTTOKEN.CONTINUE
        case "on" => DARTTOKEN.ON
        case "try" => DARTTOKEN.TRY
        case "catch" => DARTTOKEN.CATCH
        case "finally" => DARTTOKEN.FINALLY
        case "in" => DARTTOKEN.IN
        case "show" => DARTTOKEN.SHOW
        case "hide" => DARTTOKEN.HIDE
        case "final" | "final_builtin" => DARTTOKEN.FINAL
        case "class" => DARTTOKEN.CLASS
        case "extension" => DARTTOKEN.EXTENSION
        case "with" => DARTTOKEN.WITH
        case "this" => DARTTOKEN.THIS
        case "is" => DARTTOKEN.IS
        case "late" => DARTTOKEN.LATE
        case "super" => DARTTOKEN.SUPER
        case "library" => DARTTOKEN.LIBRARY
        case "throw" => DARTTOKEN.THROW
        case "part" | "part_of_builtin" => DARTTOKEN.PART
        case "extends" => DARTTOKEN.EXTENDS
        case "assert_builtin" => DARTTOKEN.ASSERT
        case "rethrow_builtin" => DARTTOKEN.RETHROW

        case "null" => DARTTOKEN.NULL
        case "true" => DARTTOKEN.TRUE
        case "false" => DARTTOKEN.FALSE

        // TYPE
        case "void_type" => DARTTOKEN.VOID
        case "var" => DARTTOKEN.VAR
        case "type_identifier" => DARTTOKEN.TYPE_IDENTIFIER

        case "=" => DARTTOKEN.EQ
        case "additive_operator" => DARTTOKEN.PLUS
        case "minus_operator" => DARTTOKEN.MINUS
        case "*" => DARTTOKEN.MULT
        case "/" => DARTTOKEN.DIV
        case "%" => DARTTOKEN.MOD
        case "<" => DARTTOKEN.LT
        case ">" => DARTTOKEN.GT
        case "<<" => DARTTOKEN.LTLT
        case ">>" => DARTTOKEN.GTGT
        case "==" | "equality_operator" => DARTTOKEN.EQEQ
        case "+=" => DARTTOKEN.PLUSEQ
        case "-=" => DARTTOKEN.MINUSEQ
        case "*=" => DARTTOKEN.MULTEQ
        case "/=" => DARTTOKEN.DIVEQ
        case "%=" => DARTTOKEN.MODEQ
        case ">=" => DARTTOKEN.GTEQ
        case "<=" => DARTTOKEN.LTEQ
        case "^" => DARTTOKEN.XOR
        case "&" => DARTTOKEN.AND
        case "|" => DARTTOKEN.OR
        case "increment_operator" => DARTTOKEN.PLUSPLUS
        case ";" => DARTTOKEN.SEMICOLON
        case "(" => DARTTOKEN.LPAREN
        case ")" => DARTTOKEN.RPAREN
        case "{" => DARTTOKEN.LBRACE
        case "}" => DARTTOKEN.RBRACE
        case "[" => DARTTOKEN.LBRACK
        case "]" => DARTTOKEN.RBRACK
        case ":" => DARTTOKEN.COLON
        case "~/=" => DARTTOKEN.TILDA_ESCAPE_EQ
        case "<<=" => DARTTOKEN.LTLTEQ
        case ">>=" => DARTTOKEN.GTGTEQ
        case ">>>=" => DARTTOKEN.GTGTGTEQ
        case "&=" => DARTTOKEN.ANDEQ
        case "^=" => DARTTOKEN.XOREQ
        case "|=" => DARTTOKEN.OREQ
        case ">>>" => DARTTOKEN.GTGTGT
        case "~/" => DARTTOKEN.TILDA_ESCAPE
        case "..." => DARTTOKEN.DOT_DOT_DOT
        case "!" => DARTTOKEN.NOT
        case "~" => DARTTOKEN.TILDA
        case "." => DARTTOKEN.DOT
        case ".." => DARTTOKEN.DOT_DOT
        case "=>" => DARTTOKEN.ARROW
        case "@" => DARTTOKEN.AT
        case "[]" => DARTTOKEN.LBRACK_RBRACK
        case "[]=" => DARTTOKEN.LBRACK_RBRACK_EQ
        case "&&" => DARTTOKEN.ANDAND
        case "||" => DARTTOKEN.OROR
        case "?" => DARTTOKEN.QUEST
        case "#" => DARTTOKEN.POUND
        case "," => DARTTOKEN.COMMA
        case "$" => DARTTOKEN.DOLLAR
        case "nullable_type" | "nullable_selector" => DARTTOKEN.NULL_TYPE

        case "annotation" => DARTTOKEN.ANNOTATION

        case "#!" | "script_tag" => DARTTOKEN.SHEBANG

        case "comment" | "documentation_comment" | "//" | "/*" | "///" => DARTTOKEN.COMMENT

        case "\"" | "'" | "string_literal" | "\"\"\"" | "'''" | "r'" | "r\"\"\"" | "r'''" | "r\"" | "uri" => DARTTOKEN.QUOTED_STRING

        case "\n" | "escape_sequence" => DARTTOKEN.WHITESPACE

        case "identifier" | "identifier_dollar_escaped" => DARTTOKEN.IDENTIFIER

        case _ => DARTTOKEN.BAD_CHARACTER
    }

    token
}
