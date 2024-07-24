/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_php.lexer

public enum PHPTOKEN {
    // INTEGER_LITERAL, FLOAT_LITERAL, DOUBLE_LITERAL,
    | NUMBER_LITERAL

    | VARIABLE_NAME

    // Keyword
    | PHP_TAG
    | ABSTRACT
    | AS
    | BREAK
    | CALLABLE
    | CASE
    | CATCH
    | CONST
    | CLASS
    | CLONE
    | CONTINUE
    | DEBUGGER
    | DEFAULT
    | DELETE
    | DO
    | EACH
    | ELSE
    | ELSEIF
    | ENUM
    | EXPORT
    | EXTENDS
    | FINAL
    | FINALLY
    | FN
    | FOR
    | FOREACH
    | FUNCTION
    | GOTO
    | GLOBAL
    | IF
    | IMPLEMENTS
    | IMPORT
    | IN
    | INCLUDE
    | INCLUDE_ONCE
    | INSTANCEOF
    | INSTEADOF
    | INTERFACE
    | LET
    | NAMESPACE
    | NATIVE
    | NEW
    | PACKAGE
    | PARENT
    | PRIVATE
    | PROTECTED
    | PUBLIC
    | READONLY
    | REQUIRE
    | REQUIRE_ONCE
    | RETURN
    | SELF
    | STATIC
    | SUPER
    | SWITCH
    | SYNCHRONIZED
    | THIS
    | THROW
    | THROWS
    | TYPEOF
    | TRAIT
    | TRANSIENT
    | TRY
    | VAR
    | VOID
    | VOLATILE
    | WHILE
    | WITH

    // Type
    | BOOLEAN
    | BYTE
    | CHAR
    | DOUBLE
    | FLOAT
    | INT
    | LONG
    | SHORT
    | STRING
    | MIXED

    // LANG_CONST
    | TRUE
    | FALSE
    | NULL
    | NAN
    | INFINITY

    // METHOD
    | ARRAY
    | DIE
    | ECHO
    | EMPTY
    | ESCAPE
    | EVAL
    | EXIT
    | LIST
    | PARSEINT
    | PARSEFLOAT
    | PRINT
    | UNESCAPE
    | UNSET
    | ISSET
    | ISNAN
    | ISFINITE
    | METHOD

    // operator
    | PLUS
    | MINUS
    | LTEQ
    | XOR
    | PLUSPLUS
    | LT
    | MULT
    | GTEQ
    | MOD
    | MINUSMINUS
    | GT
    | DIV
    | NOTEQ
    | QUEST
    | GTGT
    | NOT
    | AND
    | EQEQ
    | COLON
    | TILDA
    | OROR
    | ANDAND
    | GTGTGT
    | EQ
    | MINUSEQ
    | MULTEQ
    | DIVEQ
    | OREQ
    | ANDEQ
    | XOREQ
    | PLUSEQ
    | MODEQ
    | LTLTEQ
    | GTGTEQ
    | GTGTGTEQ
    | LPAREN
    | RPAREN
    | LBRACE
    | RBRACE
    | LBRACK
    | RBRACK
    | ARROW
    | AT

    // STRING
    | DOUBLE_QUOTED_STRING
    | SINGLE_QUOTED_STRING

    // COMMENT
    | COMMENT

    // continue
    | IDENTIFIER
    | WHITESPACE
    | BAD_CHARACTER
    | SEMICOLON
    | COMMA
    | DOT

    // break
    | EOF
}

public func printPhpTOKEN(phpToken: PHPTOKEN) {
    match (phpToken) {
        case PHPTOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case PHPTOKEN.VARIABLE_NAME => "VARIABLE_NAME"
        case PHPTOKEN.PHP_TAG => "PHP_TAG"
        case PHPTOKEN.ABSTRACT => "ABSTRACT"
        case PHPTOKEN.AS => "AS"
        case PHPTOKEN.BREAK => "BREAK"
        case PHPTOKEN.CALLABLE => "CALLABLE"
        case PHPTOKEN.CASE => "CASE"
        case PHPTOKEN.CATCH => "CATCH"
        case PHPTOKEN.CONST => "CONST"
        case PHPTOKEN.CLASS => "CLASS"
        case PHPTOKEN.CLONE => "CLONE"
        case PHPTOKEN.CONTINUE => "CONTINUE"
        case PHPTOKEN.DEBUGGER => "DEBUGGER"
        case PHPTOKEN.DEFAULT => "DEFAULT"
        case PHPTOKEN.DELETE => "DELETE"
        case PHPTOKEN.DO => "DO"
        case PHPTOKEN.EACH => "EACH"
        case PHPTOKEN.ELSE => "ELSE"
        case PHPTOKEN.ELSEIF => "ELSEIF"
        case PHPTOKEN.ENUM => "ENUM"
        case PHPTOKEN.EXPORT => "EXPORT"
        case PHPTOKEN.EXTENDS => "EXTENDS"
        case PHPTOKEN.FINAL => "FINAL"
        case PHPTOKEN.FINALLY => "FINALLY"
        case PHPTOKEN.FN => "FN"
        case PHPTOKEN.FOR => "FOR"
        case PHPTOKEN.FOREACH => "FOREACH"
        case PHPTOKEN.FUNCTION => "FUNCTION"
        case PHPTOKEN.GOTO => "GOTO"
        case PHPTOKEN.GLOBAL => "GLOBAL"
        case PHPTOKEN.IF => "IF"
        case PHPTOKEN.IMPLEMENTS => "IMPLEMENTS"
        case PHPTOKEN.IMPORT => "IMPORT"
        case PHPTOKEN.IN => "IN"
        case PHPTOKEN.INCLUDE => "INCLUDE"
        case PHPTOKEN.INCLUDE_ONCE => "INCLUDE_ONCE"
        case PHPTOKEN.INSTANCEOF => "INSTANCEOF"
        case PHPTOKEN.INSTEADOF => "INSTEADOF"
        case PHPTOKEN.INTERFACE => "INTERFACE"
        case PHPTOKEN.LET => "LET"
        case PHPTOKEN.NAMESPACE => "NAMESPACE"
        case PHPTOKEN.NATIVE => "NATIVE"
        case PHPTOKEN.NEW => "NEW"
        case PHPTOKEN.PACKAGE => "PACKAGE"
        case PHPTOKEN.PARENT => "PARENT"
        case PHPTOKEN.PRIVATE => "PRIVATE"
        case PHPTOKEN.PROTECTED => "PROTECTED"
        case PHPTOKEN.PUBLIC => "PUBLIC"
        case PHPTOKEN.READONLY => "READONLY"
        case PHPTOKEN.REQUIRE => "REQUIRE"
        case PHPTOKEN.REQUIRE_ONCE => "REQUIRE_ONCE"
        case PHPTOKEN.RETURN => "RETURN"
        case PHPTOKEN.SELF => "SELF"
        case PHPTOKEN.STATIC => "STATIC"
        case PHPTOKEN.SUPER => "SUPER"
        case PHPTOKEN.SWITCH => "SWITCH"
        case PHPTOKEN.SYNCHRONIZED => "SYNCHRONIZED"
        case PHPTOKEN.THIS => "THIS"
        case PHPTOKEN.THROW => "THROW"
        case PHPTOKEN.THROWS => "THROWS"
        case PHPTOKEN.TYPEOF => "TYPEOF"
        case PHPTOKEN.TRAIT => "TRAIT"
        case PHPTOKEN.TRANSIENT => "TRANSIENT"
        case PHPTOKEN.TRY => "TRY"
        case PHPTOKEN.VAR => "VAR"
        case PHPTOKEN.VOID => "VOID"
        case PHPTOKEN.VOLATILE => "VOLATILE"
        case PHPTOKEN.WHILE => "WHILE"
        case PHPTOKEN.WITH => "WITH"
        case PHPTOKEN.BOOLEAN => "BOOLEAN"
        case PHPTOKEN.BYTE => "BYTE"
        case PHPTOKEN.CHAR => "CHAR"
        case PHPTOKEN.DOUBLE => "DOUBLE"
        case PHPTOKEN.FLOAT => "FLOAT"
        case PHPTOKEN.INT => "INT"
        case PHPTOKEN.LONG => "LONG"
        case PHPTOKEN.SHORT => "SHORT"
        case PHPTOKEN.STRING => "STRING"
        case PHPTOKEN.MIXED => "MIXED"
        case PHPTOKEN.TRUE => "TRUE"
        case PHPTOKEN.FALSE => "FALSE"
        case PHPTOKEN.NULL => "NULL"
        case PHPTOKEN.NAN => "NAN"
        case PHPTOKEN.INFINITY => "INFINITY"
        case PHPTOKEN.ARRAY => "ARRAY"
        case PHPTOKEN.DIE => "DIE"
        case PHPTOKEN.ECHO => "ECHO"
        case PHPTOKEN.EMPTY => "EMPTY"
        case PHPTOKEN.ESCAPE => "ESCAPE"
        case PHPTOKEN.EVAL => "EVAL"
        case PHPTOKEN.EXIT => "EXIT"
        case PHPTOKEN.LIST => "LIST"
        case PHPTOKEN.PARSEINT => "PARSEINT"
        case PHPTOKEN.PARSEFLOAT => "PARSEFLOAT"
        case PHPTOKEN.PRINT => "PRINT"
        case PHPTOKEN.UNESCAPE => "UNESCAPE"
        case PHPTOKEN.UNSET => "UNSET"
        case PHPTOKEN.ISSET => "ISSET"
        case PHPTOKEN.ISNAN => "ISNAN"
        case PHPTOKEN.ISFINITE => "ISFINITE"
        case PHPTOKEN.METHOD => "METHOD"
        case PHPTOKEN.PLUS => "PLUS"
        case PHPTOKEN.MINUS => "MINUS"
        case PHPTOKEN.LTEQ => "LTEQ"
        case PHPTOKEN.XOR => "XOR"
        case PHPTOKEN.PLUSPLUS => "PLUSPLUS"
        case PHPTOKEN.LT => "LT"
        case PHPTOKEN.MULT => "MULT"
        case PHPTOKEN.GTEQ => "GTEQ"
        case PHPTOKEN.MOD => "MOD"
        case PHPTOKEN.MINUSMINUS => "MINUSMINUS"
        case PHPTOKEN.GT => "GT"
        case PHPTOKEN.DIV => "DIV"
        case PHPTOKEN.NOTEQ => "NOTEQ"
        case PHPTOKEN.QUEST => "QUEST"
        case PHPTOKEN.GTGT => "GTGT"
        case PHPTOKEN.NOT => "NOT"
        case PHPTOKEN.AND => "AND"
        case PHPTOKEN.EQEQ => "EQEQ"
        case PHPTOKEN.COLON => "COLON"
        case PHPTOKEN.TILDA => "TILDA"
        case PHPTOKEN.OROR => "OROR"
        case PHPTOKEN.ANDAND => "ANDAND"
        case PHPTOKEN.GTGTGT => "GTGTGT"
        case PHPTOKEN.EQ => "EQ"
        case PHPTOKEN.MINUSEQ => "MINUSEQ"
        case PHPTOKEN.MULTEQ => "MULTEQ"
        case PHPTOKEN.DIVEQ => "DIVEQ"
        case PHPTOKEN.OREQ => "OREQ"
        case PHPTOKEN.ANDEQ => "ANDEQ"
        case PHPTOKEN.XOREQ => "XOREQ"
        case PHPTOKEN.PLUSEQ => "PLUSEQ"
        case PHPTOKEN.MODEQ => "MODEQ"
        case PHPTOKEN.LTLTEQ => "LTLTEQ"
        case PHPTOKEN.GTGTEQ => "GTGTEQ"
        case PHPTOKEN.GTGTGTEQ => "GTGTGTEQ"
        case PHPTOKEN.LPAREN => "LPAREN"
        case PHPTOKEN.RPAREN => "RPAREN"
        case PHPTOKEN.LBRACE => "LBRACE"
        case PHPTOKEN.RBRACE => "RBRACE"
        case PHPTOKEN.LBRACK => "LBRACK"
        case PHPTOKEN.RBRACK => "RBRACK"
        case PHPTOKEN.ARROW => "ARROW"
        case PHPTOKEN.AT => "AT"
        case PHPTOKEN.DOUBLE_QUOTED_STRING => "DOUBLE_QUOTED_STRING"
        case PHPTOKEN.SINGLE_QUOTED_STRING => "SINGLE_QUOTED_STRING"
        case PHPTOKEN.COMMENT => "COMMENT"
        case PHPTOKEN.IDENTIFIER => "IDENTIFIER"
        case PHPTOKEN.WHITESPACE => "WHITESPACE"
        case PHPTOKEN.BAD_CHARACTER => "BAD_CHARACTER"
        case PHPTOKEN.SEMICOLON => "SEMICOLON"
        case PHPTOKEN.COMMA => "COMMA"
        case PHPTOKEN.DOT => "DOT"
        case PHPTOKEN.EOF => "EOF"
    }
}