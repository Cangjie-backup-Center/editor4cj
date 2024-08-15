/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_javascript.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class JavascriptStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let JavascriptProcessor = JavascriptProcessor()
        JavascriptProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = JavascriptProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case JAVASCRIPTTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.EQEQ
                     | JAVASCRIPTTOKEN.NOTEQ
                     | JAVASCRIPTTOKEN.OROR
                     | JAVASCRIPTTOKEN.PLUSPLUS
                     | JAVASCRIPTTOKEN.MINUSMINUS
                     | JAVASCRIPTTOKEN.LT
                     | JAVASCRIPTTOKEN.LTLT
                     | JAVASCRIPTTOKEN.LTEQ
                     | JAVASCRIPTTOKEN.LTLTEQ
                     | JAVASCRIPTTOKEN.GT
                     | JAVASCRIPTTOKEN.GTGT
                     | JAVASCRIPTTOKEN.GTGTGT
                     | JAVASCRIPTTOKEN.GTEQ
                     | JAVASCRIPTTOKEN.GTGTEQ
                     | JAVASCRIPTTOKEN.GTGTGTEQ
                     | JAVASCRIPTTOKEN.AND
                     | JAVASCRIPTTOKEN.ANDAND
                     | JAVASCRIPTTOKEN.PLUSEQ
                     | JAVASCRIPTTOKEN.MINUSEQ
                     | JAVASCRIPTTOKEN.MULTEQ
                     | JAVASCRIPTTOKEN.DIVEQ
                     | JAVASCRIPTTOKEN.ANDEQ
                     | JAVASCRIPTTOKEN.OREQ
                     | JAVASCRIPTTOKEN.XOREQ
                     | JAVASCRIPTTOKEN.MODEQ
                     | JAVASCRIPTTOKEN.LPAREN
                     | JAVASCRIPTTOKEN.RPAREN
                     | JAVASCRIPTTOKEN.LBRACE
                     | JAVASCRIPTTOKEN.RBRACE
                     | JAVASCRIPTTOKEN.LBRACK
                     | JAVASCRIPTTOKEN.RBRACK
                     | JAVASCRIPTTOKEN.ELLIPSIS
                     | JAVASCRIPTTOKEN.EQ
                     | JAVASCRIPTTOKEN.NOT
                     | JAVASCRIPTTOKEN.TILDE
                     | JAVASCRIPTTOKEN.QUEST
                     | JAVASCRIPTTOKEN.COLON
                     | JAVASCRIPTTOKEN.PLUS
                     | JAVASCRIPTTOKEN.MINUS
                     | JAVASCRIPTTOKEN.MULT
                     | JAVASCRIPTTOKEN.DIV
                     | JAVASCRIPTTOKEN.OR
                     | JAVASCRIPTTOKEN.XOR
                     | JAVASCRIPTTOKEN.MOD
                     | JAVASCRIPTTOKEN.ARROW
                     | JAVASCRIPTTOKEN.MULTI_EQ
                     | JAVASCRIPTTOKEN.AND_ED
                     | JAVASCRIPTTOKEN.OR_EQ
                     | JAVASCRIPTTOKEN.MULTI_MULTI
                     | JAVASCRIPTTOKEN.EQEQEQ
                     | JAVASCRIPTTOKEN.NOTEQEQ
                     | JAVASCRIPTTOKEN.TICK
                     | JAVASCRIPTTOKEN.DOLLAR_LBRACE
                     | JAVASCRIPTTOKEN.AT
                     | JAVASCRIPTTOKEN.QUEST_DOT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.FUNC
                     | JAVASCRIPTTOKEN.PROTOTYPE
                     | JAVASCRIPTTOKEN.DEBUGGER
                     | JAVASCRIPTTOKEN.SUPER
                     | JAVASCRIPTTOKEN.THIS
                     | JAVASCRIPTTOKEN.ASYNC
                     | JAVASCRIPTTOKEN.AWAIT
                     | JAVASCRIPTTOKEN.EXPORT
                     | JAVASCRIPTTOKEN.FROM
                     | JAVASCRIPTTOKEN.EXTENDS
                     | JAVASCRIPTTOKEN.FINAL
                     | JAVASCRIPTTOKEN.IMPLEMENTS
                     | JAVASCRIPTTOKEN.NATIVE
                     | JAVASCRIPTTOKEN.PRIVATE
                     | JAVASCRIPTTOKEN.PROTECTED
                     | JAVASCRIPTTOKEN.PUBLIC
                     | JAVASCRIPTTOKEN.STATIC
                     | JAVASCRIPTTOKEN.SYNCHRONIZED
                     | JAVASCRIPTTOKEN.THROWS
                     | JAVASCRIPTTOKEN.TRANSIENT
                     | JAVASCRIPTTOKEN.VOLATILE
                     | JAVASCRIPTTOKEN.YIELD
                     | JAVASCRIPTTOKEN.DELETE
                     | JAVASCRIPTTOKEN.NEW
                     | JAVASCRIPTTOKEN.IN
                     | JAVASCRIPTTOKEN.INSTANCEOF
                     | JAVASCRIPTTOKEN.TYPEOF
                     | JAVASCRIPTTOKEN.OF
                     | JAVASCRIPTTOKEN.WITH
                     | JAVASCRIPTTOKEN.BREAK
                     | JAVASCRIPTTOKEN.CASE
                     | JAVASCRIPTTOKEN.CATCH
                     | JAVASCRIPTTOKEN.CONTINUE
                     | JAVASCRIPTTOKEN.DEFAULT
                     | JAVASCRIPTTOKEN.DO
                     | JAVASCRIPTTOKEN.ELSE
                     | JAVASCRIPTTOKEN.FINALLY
                     | JAVASCRIPTTOKEN.FOR
                     | JAVASCRIPTTOKEN.GOTO
                     | JAVASCRIPTTOKEN.IF
                     | JAVASCRIPTTOKEN.IMPORT
                     | JAVASCRIPTTOKEN.PACKAGE
                     | JAVASCRIPTTOKEN.RETURN
                     | JAVASCRIPTTOKEN.SWITCH
                     | JAVASCRIPTTOKEN.THROW
                     | JAVASCRIPTTOKEN.TRY
                     | JAVASCRIPTTOKEN.WHILE
                     | JAVASCRIPTTOKEN.GET
                     | JAVASCRIPTTOKEN.SET
                     | JAVASCRIPTTOKEN.AS
                     | JAVASCRIPTTOKEN.STATIC_GET
                     | JAVASCRIPTTOKEN.CONST
                     | JAVASCRIPTTOKEN.VAR
                     | JAVASCRIPTTOKEN.LET => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.CLASS
                     | JAVASCRIPTTOKEN.INTERFACE
                     | JAVASCRIPTTOKEN.ENUM
                     | JAVASCRIPTTOKEN.BOOLEAN
                     | JAVASCRIPTTOKEN.BYTE
                     | JAVASCRIPTTOKEN.CHAR
                     | JAVASCRIPTTOKEN.DOUBLE
                     | JAVASCRIPTTOKEN.FLOAT
                     | JAVASCRIPTTOKEN.INT
                     | JAVASCRIPTTOKEN.LONG
                     | JAVASCRIPTTOKEN.SHORT
                     | JAVASCRIPTTOKEN.VOID => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.TRUE
                     | JAVASCRIPTTOKEN.FALSE
                     | JAVASCRIPTTOKEN.NULL
                     | JAVASCRIPTTOKEN.NAN
                     | JAVASCRIPTTOKEN.UNDEFINED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.COMMENT
                     | JAVASCRIPTTOKEN.SHEBANG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVASCRIPTTOKEN.IDENTIFIER
                     | JAVASCRIPTTOKEN.WHITESPACE
                     | JAVASCRIPTTOKEN.SEMICOLON
                     | JAVASCRIPTTOKEN.COMMA
                     | JAVASCRIPTTOKEN.DOT
                     | JAVASCRIPTTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}