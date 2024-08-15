/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_dart.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class DartStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let dartProcessor = DartProcessor()
        dartProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = dartProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case DARTTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.ABSTRACT
                    | DARTTOKEN.AS
                    | DARTTOKEN.ASYNC
                    | DARTTOKEN.AWAIT
                    | DARTTOKEN.BASE
                    | DARTTOKEN.CASE
                    | DARTTOKEN.DO
                    | DARTTOKEN.ELSE
                    | DARTTOKEN.ENUM
                    | DARTTOKEN.EXTERN
                    | DARTTOKEN.FOR
                    | DARTTOKEN.BREAK
                    | DARTTOKEN.IF
                    | DARTTOKEN.CONST
                    | DARTTOKEN.YIELD
                    | DARTTOKEN.STATIC
                    | DARTTOKEN.SYNC
                    | DARTTOKEN.SWITCH
                    | DARTTOKEN.WHILE
                    | DARTTOKEN.RETURN
                    | DARTTOKEN.COVARIANT
                    | DARTTOKEN.DEFERRED
                    | DARTTOKEN.DYNAMIC
                    | DARTTOKEN.EXPORT
                    | DARTTOKEN.FACTORY
                    | DARTTOKEN.FUNCTION
                    | DARTTOKEN.GET
                    | DARTTOKEN.NATIVE
                    | DARTTOKEN.IMPLEMENTS
                    | DARTTOKEN.IMPORT
                    | DARTTOKEN.INTERFACE
                    | DARTTOKEN.SEALED
                    | DARTTOKEN.OPERATOR
                    | DARTTOKEN.MIXIN
                    | DARTTOKEN.REQUIRED
                    | DARTTOKEN.SET
                    | DARTTOKEN.TYPEDEF
                    | DARTTOKEN.NEW
                    | DARTTOKEN.WHEN
                    | DARTTOKEN.DEFAULT
                    | DARTTOKEN.CONTINUE
                    | DARTTOKEN.ON
                    | DARTTOKEN.TRY
                    | DARTTOKEN.CATCH
                    | DARTTOKEN.FINALLY
                    | DARTTOKEN.IN
                    | DARTTOKEN.SHOW
                    | DARTTOKEN.HIDE
                    | DARTTOKEN.FINAL
                    | DARTTOKEN.CLASS
                    | DARTTOKEN.EXTENSION
                    | DARTTOKEN.WITH
                    | DARTTOKEN.THIS
                    | DARTTOKEN.IS
                    | DARTTOKEN.LATE
                    | DARTTOKEN.SUPER
                    | DARTTOKEN.LIBRARY
                    | DARTTOKEN.THROW
                    | DARTTOKEN.PART
                    | DARTTOKEN.EXTENDS
                    | DARTTOKEN.ASSERT
                    | DARTTOKEN.RETHROW
                    | DARTTOKEN.VOID
                    | DARTTOKEN.VAR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.EQ
                    | DARTTOKEN.PLUS
                    | DARTTOKEN.MINUS
                    | DARTTOKEN.MULT
                    | DARTTOKEN.DIV
                    | DARTTOKEN.MOD
                    | DARTTOKEN.LT
                    | DARTTOKEN.GT
                    | DARTTOKEN.LTLT
                    | DARTTOKEN.GTGT
                    | DARTTOKEN.EQEQ
                    | DARTTOKEN.PLUSEQ
                    | DARTTOKEN.MINUSEQ
                    | DARTTOKEN.MULTEQ
                    | DARTTOKEN.DIVEQ
                    | DARTTOKEN.MODEQ
                    | DARTTOKEN.GTEQ
                    | DARTTOKEN.LTEQ
                    | DARTTOKEN.XOR
                    | DARTTOKEN.AND
                    | DARTTOKEN.OR
                    | DARTTOKEN.PLUSPLUS
                    | DARTTOKEN.LPAREN
                    | DARTTOKEN.RPAREN
                    | DARTTOKEN.LBRACE
                    | DARTTOKEN.RBRACE
                    | DARTTOKEN.LBRACK
                    | DARTTOKEN.RBRACK
                    | DARTTOKEN.COLON
                    | DARTTOKEN.TILDA_ESCAPE_EQ
                    | DARTTOKEN.LTLTEQ
                    | DARTTOKEN.GTGTEQ
                    | DARTTOKEN.GTGTGTEQ
                    | DARTTOKEN.ANDEQ
                    | DARTTOKEN.XOREQ
                    | DARTTOKEN.OREQ
                    | DARTTOKEN.GTGTGT
                    | DARTTOKEN.TILDA_ESCAPE
                    | DARTTOKEN.DOT_DOT_DOT
                    | DARTTOKEN.NOT
                    | DARTTOKEN.TILDA
                    | DARTTOKEN.DOT_DOT
                    | DARTTOKEN.ARROW
                    | DARTTOKEN.AT
                    | DARTTOKEN.LBRACK_RBRACK
                    | DARTTOKEN.LBRACK_RBRACK_EQ
                    | DARTTOKEN.ANDAND
                    | DARTTOKEN.OROR
                    | DARTTOKEN.QUEST
                    | DARTTOKEN.POUND
                    | DARTTOKEN.DOLLAR
                    | DARTTOKEN.NULL_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.TRUE
                     | DARTTOKEN.FALSE
                     | DARTTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.ANNOTATION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.METHOD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.COMMENT
                     | DARTTOKEN.SHEBANG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case DARTTOKEN.IDENTIFIER
                     | DARTTOKEN.WHITESPACE
                     | DARTTOKEN.SEMICOLON
                     | DARTTOKEN.COMMA
                     | DARTTOKEN.DOT
                     | DARTTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}