/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_r.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class RStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let rProcessor = RProcessor()
        rProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = rProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case RTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.IF
                    | RTOKEN.ELSE
                    | RTOKEN.WHILE
                    | RTOKEN.REPEAT
                    | RTOKEN.BREAK
                    | RTOKEN.KEY_FUNCTION
                    | RTOKEN.RETURN
                    | RTOKEN.FOR
                    | RTOKEN.IN
                    | RTOKEN.NEXT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.TRUE
                     | RTOKEN.FALSE
                     | RTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.LPAREN
                    | RTOKEN.RPAREN
                    | RTOKEN.LBRACE
                    | RTOKEN.RBRACE
                    | RTOKEN.LBRACK
                    | RTOKEN.RBRACK
                    | RTOKEN.EQ
                    | RTOKEN.TILDA
                    | RTOKEN.NOT
                    | RTOKEN.PLUS
                    | RTOKEN.MINUS
                    | RTOKEN.ARROW
                    | RTOKEN.OR
                    | RTOKEN.AND
                    | RTOKEN.OROR
                    | RTOKEN.ANDAND
                    | RTOKEN.LT
                    | RTOKEN.LTEQ
                    | RTOKEN.GT
                    | RTOKEN.GTEQ
                    | RTOKEN.EQEQ
                    | RTOKEN.NOTEQ
                    | RTOKEN.MULT
                    | RTOKEN.DIV
                    | RTOKEN.MULT_MULT
                    | RTOKEN.XOR
                    | RTOKEN.COLON
                    | RTOKEN.DOLLAR
                    | RTOKEN.AT
                    | RTOKEN.COLON_COLON
                    | RTOKEN.LBRACK_LBRACK
                    | RTOKEN.RBRACK_RBRACK
                    | RTOKEN.BACKSLASH
                    | RTOKEN.LT_MINUS
                    | RTOKEN.LT_LT_MINUS
                    | RTOKEN.COLON_EQ
                    | RTOKEN.MINUS_GT_GT
                    | RTOKEN.OR_GT
                    | RTOKEN.COLON_COLON_COLON => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.PRIMITIVE_TYPE=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RTOKEN.COMMA
                     | RTOKEN.IDENTIFIER
                     | RTOKEN.WHITESPACE
                     | RTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}