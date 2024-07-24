/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_scala.lexer

public enum SCALATOKEN {
    // Number literals include long, int, float, and double.
    | NUMBER_LITERAL

    // Keyword
    | CASE
    | TRAIT
    | IF
    | WHILE
    | FOR
    | MATCH
    | TRY
    | NEW
    | THIS
    | TYPE
    | DEF
    | WITH
    | ABSTRACT
    | FINAL
    | SEALED
    | IMPLICIT
    | LAZY
    | OVERRIDE
    | PRIVATE
    | PROTECTED
    | EXTENDS
    | ELSE
    | CATCH
    | FINALLY
    | RETURN
    | THROW
    | DO
    | YIELD
    | OBJECT
    | ENUM
    | EXPORT
    | GIVEN
    | AS
    | EXTENSION
    | OPAQUE
    | INLINE
    | INFIX
    | OPEN
    | TRANSPARENT
    | DERIVES
    | USING
    | THEN
    | IMPORT
    | PACKAGE
    | CLASS
    | SELF

    | NULL
    | TRUE
    | FALSE

    // var void ...
    | VAL
    | VAR
    // Int Short Long Float Double ...
    | TYPE_IDENTIFIER

    // SYMBOL
    | COLON
    | LBRACE
    | RBRACE
    | DOT
    | NOT
    | TILDA
    | LBRACK
    | RBRACK
    | PLUS
    | MINUS
    | ARROW
    | MULT
    | EQLTLT
    | OR
    | LPAREN
    | RPAREN
    | SEMICOLON
    | EQ
    | OPERATOR
    | COMMA
    | UNDERLINE
    | LTCOLON
    | GTCOLON
    | LTMOD
    | LTMINUS
    | DOLLAR
    | SINGLEQUOTE
    | POUND
    | LT

    // annotation 
    | ANNOTATION
    
    // Quoted strings include single-quoted strings and double-quoted strings
    | QUOTED_STRING

    // Comments include single-line comments and block comments.
    | COMMENT

    // function
    | METHOD

    | IDENTIFIER
    | BAD_CHARACTER

}

public func printScalaTOKEN(scalaToken: SCALATOKEN) {
    match (scalaToken) {
        case SCALATOKEN.NUMBER_LITERAL => "NUMBER_LITERAL"
        case SCALATOKEN.CASE => "CASE"
        case SCALATOKEN.TRAIT => "TRAIT"
        case SCALATOKEN.IF => "IF"
        case SCALATOKEN.WHILE => "WHILE"
        case SCALATOKEN.FOR => "FOR"
        case SCALATOKEN.MATCH => "MATCH"
        case SCALATOKEN.TRY => "TRY"
        case SCALATOKEN.NEW => "NEW"
        case SCALATOKEN.THIS => "THIS"
        case SCALATOKEN.VAL => "VAL"
        case SCALATOKEN.TYPE => "TYPE"
        case SCALATOKEN.DEF => "DEF"
        case SCALATOKEN.WITH => "WITH"
        case SCALATOKEN.ABSTRACT => "ABSTRACT"
        case SCALATOKEN.FINAL => "FINAL"
        case SCALATOKEN.SEALED => "SEALED"
        case SCALATOKEN.IMPLICIT => "IMPLICIT"
        case SCALATOKEN.LAZY => "LAZY"
        case SCALATOKEN.OVERRIDE => "OVERRIDE"
        case SCALATOKEN.PRIVATE => "PRIVATE"
        case SCALATOKEN.PROTECTED => "PROTECTED"
        case SCALATOKEN.EXTENDS => "EXTENDS"
        case SCALATOKEN.ELSE => "ELSE"
        case SCALATOKEN.CATCH => "CATCH"
        case SCALATOKEN.FINALLY => "FINALLY"
        case SCALATOKEN.RETURN => "RETURN"
        case SCALATOKEN.THROW => "THROW"
        case SCALATOKEN.DO => "DO"
        case SCALATOKEN.YIELD => "YIELD"
        case SCALATOKEN.OBJECT => "OBJECT"
        case SCALATOKEN.ENUM => "ENUM"
        case SCALATOKEN.EXPORT => "EXPORT"
        case SCALATOKEN.GIVEN => "GIVEN"
        case SCALATOKEN.AS => "AS"
        case SCALATOKEN.EXTENSION => "EXTENSION"
        case SCALATOKEN.OPAQUE => "OPAQUE"
        case SCALATOKEN.INLINE => "INLINE"
        case SCALATOKEN.INFIX => "INFIX"
        case SCALATOKEN.OPEN => "OPEN"
        case SCALATOKEN.TRANSPARENT => "TRANSPARENT"
        case SCALATOKEN.DERIVES => "DERIVES"
        case SCALATOKEN.USING => "USING"
        case SCALATOKEN.THEN => "THEN"
        case SCALATOKEN.IMPORT => "IMPORT"
        case SCALATOKEN.PACKAGE => "PACKAGE"
        case SCALATOKEN.CLASS => "CLASS"
        case SCALATOKEN.SELF => "SELF"
        case SCALATOKEN.NULL => "NULL"
        case SCALATOKEN.TRUE => "TRUE"
        case SCALATOKEN.FALSE => "FALSE"
        case SCALATOKEN.VAR => "VAR"
        case SCALATOKEN.TYPE_IDENTIFIER => "TYPE_IDENTIFIER"
        case SCALATOKEN.METHOD => "METHOD"
        case SCALATOKEN.COLON => "COLON"
        case SCALATOKEN.LBRACE => "LBRACE"
        case SCALATOKEN.RBRACE => "RBRACE"
        case SCALATOKEN.DOT => "DOT"
        case SCALATOKEN.NOT => "NOT"
        case SCALATOKEN.TILDA => "TILDA"
        case SCALATOKEN.LBRACK => "LBRACK"
        case SCALATOKEN.RBRACK => "RBRACK"
        case SCALATOKEN.PLUS => "PLUS"
        case SCALATOKEN.MINUS => "MINUS"
        case SCALATOKEN.ARROW => "ARROW"
        case SCALATOKEN.MULT => "MULT"
        case SCALATOKEN.EQLTLT => "EQLTLT"
        case SCALATOKEN.OR => "OR"
        case SCALATOKEN.LPAREN => "LPAREN"
        case SCALATOKEN.RPAREN => "RPAREN"
        case SCALATOKEN.SEMICOLON => "SEMICOLON"
        case SCALATOKEN.EQ => "EQ"
        case SCALATOKEN.OPERATOR => "OPERATOR"
        case SCALATOKEN.COMMA => "COMMA"
        case SCALATOKEN.UNDERLINE => "UNDERLINE"
        case SCALATOKEN.LTCOLON => "LTCOLON"
        case SCALATOKEN.GTCOLON => "GTCOLON"
        case SCALATOKEN.LTMOD => "LTMOD"
        case SCALATOKEN.LTMINUS => "LTMINUS"
        case SCALATOKEN.DOLLAR => "DOLLAR"
        case SCALATOKEN.SINGLEQUOTE => "SINGLEQUOTE"
        case SCALATOKEN.POUND => "POUND"
        case SCALATOKEN.LT => "LT"
        case SCALATOKEN.QUOTED_STRING => "QUOTED_STRING"
        case SCALATOKEN.ANNOTATION => "ANNOTATION"
        case SCALATOKEN.COMMENT => "COMMENT"
        case SCALATOKEN.IDENTIFIER => "IDENTIFIER"
        case SCALATOKEN.BAD_CHARACTER => "BAD_CHARACTER"
    }
}