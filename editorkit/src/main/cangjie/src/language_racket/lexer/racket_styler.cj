/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_racket.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class RacketStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let racketProcessor = RacketProcessor()
        racketProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = racketProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case RACKETTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case RACKETTOKEN.OTHER_KEY
                    | RACKETTOKEN.QUOTED_CHAR
                    | RACKETTOKEN.KEYWORD
                    | RACKETTOKEN.BOOLEAN
                    | RACKETTOKEN.POUND_LANG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case RACKETTOKEN.SINGLEQUOTE
                    | RACKETTOKEN.POUND
                    | RACKETTOKEN.POUND_SEMICOLON
                    | RACKETTOKEN.LBRACK
                    | RACKETTOKEN.RBRACE
                    | RACKETTOKEN.RPAREN
                    | RACKETTOKEN.LBRACE
                    | RACKETTOKEN.LPAREN
                    | RACKETTOKEN.RBRACK
                    | RACKETTOKEN.AT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RACKETTOKEN.METHOD
                     | RACKETTOKEN.POUND_AND
                     | RACKETTOKEN.SPECIFIC_CHAR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case RACKETTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RACKETTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RACKETTOKEN.DOT
                     | RACKETTOKEN.IDENTIFIER
                     | RACKETTOKEN.WHITESPACE
                     | RACKETTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}