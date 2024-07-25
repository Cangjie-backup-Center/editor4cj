/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_php.lexer

func getPhpTOKENFromStr(str: String): PHPTOKEN {
    let phpTypeStr: String = str

    var token: PHPTOKEN = match (phpTypeStr) {
        case "literal" | "integer" | "float"=> PHPTOKEN.NUMBER_LITERAL
        case "php_tag" | "text_interpolation" | "?>"=> PHPTOKEN.PHP_TAG
        case "abstract" => PHPTOKEN.ABSTRACT
        case "as" => PHPTOKEN.AS
        case "break" => PHPTOKEN.BREAK
        case "callable" => PHPTOKEN.CALLABLE
        case "case" => PHPTOKEN.CASE
        case "catch" => PHPTOKEN.CATCH
        case "const" => PHPTOKEN.CONST
        case "class" => PHPTOKEN.CLASS
        case "clone" => PHPTOKEN.CLONE
        case "const" => PHPTOKEN.CONST
        case "continue" => PHPTOKEN.CONTINUE
        case "debugger" => PHPTOKEN.DEBUGGER
        case "default" => PHPTOKEN.DEFAULT
        case "delete" => PHPTOKEN.DELETE
        case "do" => PHPTOKEN.DO
        case "each" => PHPTOKEN.EACH
        case "else" => PHPTOKEN.ELSE
        case "elseif" => PHPTOKEN.ELSEIF
        case "enum" => PHPTOKEN.ENUM
        case "export" => PHPTOKEN.EXPORT
        case "extends" => PHPTOKEN.EXTENDS
        case "final" => PHPTOKEN.FINAL
        case "finally" => PHPTOKEN.FINALLY
        case "fn" => PHPTOKEN.FN
        case "for" => PHPTOKEN.FOR
        case "foreach" => PHPTOKEN.FOREACH
        case "function" => PHPTOKEN.FUNCTION
        case "goto" => PHPTOKEN.GOTO
        case "global" => PHPTOKEN.GLOBAL
        case "if" => PHPTOKEN.IF
        case "implements" => PHPTOKEN.IMPLEMENTS
        case "import" => PHPTOKEN.IMPORT
        case "in" => PHPTOKEN.IN
        case "include" => PHPTOKEN.INCLUDE
        case "include_once" => PHPTOKEN.INCLUDE_ONCE
        case "instanceof" => PHPTOKEN.INSTANCEOF
        case "insteadof" => PHPTOKEN.INSTEADOF
        case "interface" => PHPTOKEN.INTERFACE
        case "let" => PHPTOKEN.LET
        case "namespace" => PHPTOKEN.NAMESPACE
        case "native" => PHPTOKEN.NATIVE
        case "new" => PHPTOKEN.NEW
        case "package" => PHPTOKEN.PACKAGE
        case "parent" => PHPTOKEN.PARENT
        case "private" => PHPTOKEN.PRIVATE
        case "protected" => PHPTOKEN.PROTECTED
        case "public" => PHPTOKEN.PUBLIC
        case "readonly" => PHPTOKEN.READONLY
        case "require" => PHPTOKEN.REQUIRE
        case "require_once" => PHPTOKEN.REQUIRE_ONCE
        case "return" => PHPTOKEN.RETURN
        case "self" => PHPTOKEN.SELF
        case "static" => PHPTOKEN.STATIC
        case "super" => PHPTOKEN.SUPER
        case "switch" => PHPTOKEN.SWITCH
        case "synchronized" => PHPTOKEN.SYNCHRONIZED
        case "this" => PHPTOKEN.THIS
        case "throw" => PHPTOKEN.THROW
        case "throws" => PHPTOKEN.THROWS
        case "typeof" => PHPTOKEN.TYPEOF
        case "trait" => PHPTOKEN.TRAIT
        case "transient" => PHPTOKEN.TRANSIENT
        case "try" => PHPTOKEN.TRY
        case "var" | "var_modifier" => PHPTOKEN.VAR
        case "void" => PHPTOKEN.VOID
        case "volatile" => PHPTOKEN.VOLATILE
        case "while" => PHPTOKEN.WHILE
        case "with" => PHPTOKEN.WITH
        case "boolean" | "bool" => PHPTOKEN.BOOLEAN
        case "byte" => PHPTOKEN.BYTE
        case "char" => PHPTOKEN.CHAR
        case "double" => PHPTOKEN.DOUBLE
        case "float" => PHPTOKEN.FLOAT
        case "int" => PHPTOKEN.INT
        case "long" => PHPTOKEN.LONG
        case "short" => PHPTOKEN.SHORT
        case "string" => PHPTOKEN.STRING
        case "mixed" => PHPTOKEN.MIXED
        case "true" => PHPTOKEN.TRUE
        case "false" => PHPTOKEN.FALSE
        case "null" => PHPTOKEN.NULL
        case "NaN" => PHPTOKEN.NAN
        case "Infinity" => PHPTOKEN.INFINITY
        case "array" => PHPTOKEN.ARRAY
        case "die" => PHPTOKEN.DIE
        case "echo" => PHPTOKEN.ECHO
        case "empty" => PHPTOKEN.EMPTY
        case "escape" => PHPTOKEN.ESCAPE
        case "eval" => PHPTOKEN.EVAL
        case "exit" => PHPTOKEN.EXIT
        case "list" => PHPTOKEN.LIST
        case "parseInt" => PHPTOKEN.PARSEINT
        case "parseFloat" => PHPTOKEN.PARSEFLOAT
        case "print" => PHPTOKEN.PRINT
        case "unescape" => PHPTOKEN.UNESCAPE
        case "unset" => PHPTOKEN.UNSET
        case "isset" => PHPTOKEN.ISSET
        case "isNaN" => PHPTOKEN.ISNAN
        case "isFinite" => PHPTOKEN.ISFINITE
        case "+" => PHPTOKEN.PLUS
        case "-" => PHPTOKEN.MINUS
        case "<=" => PHPTOKEN.LTEQ
        case "^" => PHPTOKEN.XOR
        case "++" => PHPTOKEN.PLUSPLUS
        case "<" | "<>" => PHPTOKEN.LT
        case "*" | "**" => PHPTOKEN.MULT
        case ">=" | "<=>" => PHPTOKEN.GTEQ
        case "%" => PHPTOKEN.MOD
        case "--" => PHPTOKEN.MINUSMINUS
        case ">" | "\\?>" | "=>" => PHPTOKEN.GT
        case "/" | "\\"=> PHPTOKEN.DIV
        case "!=" | "!==" => PHPTOKEN.NOTEQ
        case "?" => PHPTOKEN.QUEST
        case ">>" => PHPTOKEN.GTGT
        case "!" => PHPTOKEN.NOT
        case "&" | "$" | "|" => PHPTOKEN.AND
        case "==" | "===" => PHPTOKEN.EQEQ
        case ":" | "::" => PHPTOKEN.COLON
        case "~" => PHPTOKEN.TILDA
        case "||" => PHPTOKEN.OROR
        case "&&" => PHPTOKEN.ANDAND
        case ">>>" | "<<<" => PHPTOKEN.GTGTGT
        case "=" | ".=" | "\\?\\?=" | "**=" => PHPTOKEN.EQ
        case "-=" => PHPTOKEN.MINUSEQ
        case "*=" => PHPTOKEN.MULTEQ
        case "/=" => PHPTOKEN.DIVEQ
        case "|=" => PHPTOKEN.OREQ
        case "&=" => PHPTOKEN.ANDEQ
        case "^=" => PHPTOKEN.XOREQ
        case "+=" => PHPTOKEN.PLUSEQ
        case "%=" => PHPTOKEN.MODEQ
        case "<<=" | "<<" => PHPTOKEN.LTLTEQ
        case ">>=" | ">>" => PHPTOKEN.GTGTEQ
        case ">>>=" => PHPTOKEN.GTGTGTEQ
        case "(" => PHPTOKEN.LPAREN
        case ")" => PHPTOKEN.RPAREN
        case "{" => PHPTOKEN.LBRACE
        case "}" => PHPTOKEN.RBRACE
        case "[" | "#[" => PHPTOKEN.LBRACK
        case "]" => PHPTOKEN.RBRACK
        case "->" | "\\?->" => PHPTOKEN.ARROW
        case ";" => PHPTOKEN.SEMICOLON
        case "," => PHPTOKEN.COMMA
        case "." => PHPTOKEN.DOT
        case "." => PHPTOKEN.WHITESPACE
        case "@" => PHPTOKEN.AT
        case "variable_name" => PHPTOKEN.VARIABLE_NAME
        case "name" => PHPTOKEN.IDENTIFIER
        case "string_content" | "\""  => PHPTOKEN.DOUBLE_QUOTED_STRING
        case "'" | "`" => PHPTOKEN.SINGLE_QUOTED_STRING
        case "comment" => PHPTOKEN.COMMENT
        case _ => PHPTOKEN.BAD_CHARACTER
    }
    token
}