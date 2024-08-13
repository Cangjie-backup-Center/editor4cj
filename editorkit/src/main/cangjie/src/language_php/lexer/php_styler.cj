/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_php.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class PhpStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let phpProcessor = PhpProcessor()
        phpProcessor.execute(spansValue, oldTree)
        var lexer = phpProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case PHPTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.VARIABLE_NAME => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.VARIABLE, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.PLUS
                     | PHPTOKEN.MINUS
                     | PHPTOKEN.LTEQ
                     | PHPTOKEN.XOR
                     | PHPTOKEN.PLUSPLUS
                     | PHPTOKEN.LT
                     | PHPTOKEN.MULT
                     | PHPTOKEN.GTEQ
                     | PHPTOKEN.MOD
                     | PHPTOKEN.MINUSMINUS
                     | PHPTOKEN.GT
                     | PHPTOKEN.DIV
                     | PHPTOKEN.NOTEQ
                     | PHPTOKEN.QUEST
                     | PHPTOKEN.GTGT
                     | PHPTOKEN.NOT
                     | PHPTOKEN.AND
                     | PHPTOKEN.EQEQ
                     | PHPTOKEN.COLON
                     | PHPTOKEN.TILDA
                     | PHPTOKEN.OROR
                     | PHPTOKEN.ANDAND
                     | PHPTOKEN.GTGTGT
                     | PHPTOKEN.EQ
                     | PHPTOKEN.MINUSEQ
                     | PHPTOKEN.MULTEQ
                     | PHPTOKEN.DIVEQ
                     | PHPTOKEN.OREQ
                     | PHPTOKEN.ANDEQ
                     | PHPTOKEN.XOREQ
                     | PHPTOKEN.PLUSEQ
                     | PHPTOKEN.MODEQ
                     | PHPTOKEN.LTLTEQ
                     | PHPTOKEN.GTGTEQ
                     | PHPTOKEN.GTGTGTEQ
                     | PHPTOKEN.LPAREN
                     | PHPTOKEN.RPAREN
                     | PHPTOKEN.LBRACE
                     | PHPTOKEN.RBRACE
                     | PHPTOKEN.LBRACK
                     | PHPTOKEN.RBRACK
                     | PHPTOKEN.ARROW
                     | PHPTOKEN.AT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.SEMICOLON
                    | PHPTOKEN.COMMA
                    | PHPTOKEN.DOT
                    | PHPTOKEN.IDENTIFIER
                    | PHPTOKEN.WHITESPACE
                    | PHPTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.ABSTRACT
                     | PHPTOKEN.PHP_TAG
                     | PHPTOKEN.AS
                     | PHPTOKEN.BREAK
                     | PHPTOKEN.CALLABLE
                     | PHPTOKEN.CASE
                     | PHPTOKEN.CATCH
                     | PHPTOKEN.CONST
                     | PHPTOKEN.CLASS
                     | PHPTOKEN.CLONE
                     | PHPTOKEN.CONTINUE
                     | PHPTOKEN.DEBUGGER
                     | PHPTOKEN.DEFAULT
                     | PHPTOKEN.DELETE
                     | PHPTOKEN.DO
                     | PHPTOKEN.EACH
                     | PHPTOKEN.ELSE
                     | PHPTOKEN.ELSEIF
                     | PHPTOKEN.ENUM
                     | PHPTOKEN.EXPORT
                     | PHPTOKEN.EXTENDS
                     | PHPTOKEN.FINAL
                     | PHPTOKEN.FINALLY
                     | PHPTOKEN.FN
                     | PHPTOKEN.FOR
                     | PHPTOKEN.FOREACH
                     | PHPTOKEN.GOTO
                     | PHPTOKEN.GLOBAL
                     | PHPTOKEN.IF
                     | PHPTOKEN.IMPLEMENTS
                     | PHPTOKEN.IMPORT
                     | PHPTOKEN.IN
                     | PHPTOKEN.INCLUDE
                     | PHPTOKEN.INCLUDE_ONCE
                     | PHPTOKEN.INSTANCEOF
                     | PHPTOKEN.INSTEADOF
                     | PHPTOKEN.INTERFACE
                     | PHPTOKEN.LET
                     | PHPTOKEN.NAMESPACE
                     | PHPTOKEN.NATIVE
                     | PHPTOKEN.NEW
                     | PHPTOKEN.PACKAGE
                     | PHPTOKEN.PARENT
                     | PHPTOKEN.PRIVATE
                     | PHPTOKEN.PROTECTED
                     | PHPTOKEN.PUBLIC
                     | PHPTOKEN.READONLY
                     | PHPTOKEN.REQUIRE
                     | PHPTOKEN.REQUIRE_ONCE
                     | PHPTOKEN.RETURN
                     | PHPTOKEN.SELF
                     | PHPTOKEN.STATIC
                     | PHPTOKEN.SUPER
                     | PHPTOKEN.SWITCH
                     | PHPTOKEN.SYNCHRONIZED
                     | PHPTOKEN.THIS
                     | PHPTOKEN.THROW
                     | PHPTOKEN.THROWS
                     | PHPTOKEN.TYPEOF
                     | PHPTOKEN.TRAIT
                     | PHPTOKEN.TRANSIENT
                     | PHPTOKEN.TRY
                     | PHPTOKEN.VAR
                     | PHPTOKEN.VOID
                     | PHPTOKEN.VOLATILE
                     | PHPTOKEN.WHILE
                     | PHPTOKEN.WITH
                     | PHPTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.ARRAY
                    | PHPTOKEN.DIE
                    | PHPTOKEN.ECHO
                    | PHPTOKEN.EMPTY
                    | PHPTOKEN.ESCAPE
                    | PHPTOKEN.EVAL
                    | PHPTOKEN.EXIT
                    | PHPTOKEN.LIST
                    | PHPTOKEN.PARSEINT
                    | PHPTOKEN.PARSEFLOAT
                    | PHPTOKEN.PRINT
                    | PHPTOKEN.UNESCAPE
                    | PHPTOKEN.UNSET
                    | PHPTOKEN.ISSET
                    | PHPTOKEN.ISNAN
                    | PHPTOKEN.ISFINITE
                    | PHPTOKEN.METHOD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.BOOLEAN
                     | PHPTOKEN.BYTE
                     | PHPTOKEN.CHAR
                     | PHPTOKEN.DOUBLE
                     | PHPTOKEN.FLOAT
                     | PHPTOKEN.INT
                     | PHPTOKEN.LONG
                     | PHPTOKEN.SHORT
                     | PHPTOKEN.STRING
                     | PHPTOKEN.MIXED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.TRUE
                    | PHPTOKEN.FALSE
                    | PHPTOKEN.NULL
                    | PHPTOKEN.NAN
                    | PHPTOKEN.INFINITY => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.DOUBLE_QUOTED_STRING
                     | PHPTOKEN.SINGLE_QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case PHPTOKEN.EOF => break
            }
        }
        return syntaxHighlightResults
    }
}