/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_haskell.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class HaskellStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let haskellProcessor = HaskellProcessor()
        haskellProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = haskellProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case HASKELLTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.QUANTIFIED_VARIABLES => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.VARIABLE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.CASE
                    | HASKELLTOKEN.OF
                    | HASKELLTOKEN.DO
                    | HASKELLTOKEN.IF
                    | HASKELLTOKEN.ELSE
                    | HASKELLTOKEN.THEN
                    | HASKELLTOKEN.MDO
                    | HASKELLTOKEN.BY
                    | HASKELLTOKEN.OTHER_KEY => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.LBRACE
                    | HASKELLTOKEN.RBRACE
                    | HASKELLTOKEN.MULT
                    | HASKELLTOKEN.EQ
                    | HASKELLTOKEN.OR
                    | HASKELLTOKEN.AT
                    | HASKELLTOKEN.NOT
                    | HASKELLTOKEN.TILDA
                    | HASKELLTOKEN.MOD
                    | HASKELLTOKEN.LPAREN
                    | HASKELLTOKEN.RPAREN
                    | HASKELLTOKEN.RBRACK
                    | HASKELLTOKEN.COLON_COLON
                    | HASKELLTOKEN.UNDERLINE
                    | HASKELLTOKEN.DOT_DOT
                    | HASKELLTOKEN.POUND
                    | HASKELLTOKEN.ARROW
                    | HASKELLTOKEN.POUND_RPAREN
                    | HASKELLTOKEN.ARROW_DOT
                    | HASKELLTOKEN.LT_MINUS
                    | HASKELLTOKEN.LPAREN_POUND
                    | HASKELLTOKEN.DOLLAR
                    | HASKELLTOKEN.DOLLAR_DOLLAR
                    | HASKELLTOKEN.LBRACK
                    | HASKELLTOKEN.OR_RBRACK
                    | HASKELLTOKEN.OROR
                    | HASKELLTOKEN.OROR_RBRACK
                    | HASKELLTOKEN.OPERATOR
                    | HASKELLTOKEN.MINUSGT
                    | HASKELLTOKEN.SINGLEQUOTE
                    | HASKELLTOKEN.BACKTICK
                    | HASKELLTOKEN.SINGLE_SINGLE_QUOTE
                    | HASKELLTOKEN.MINUS
                    | HASKELLTOKEN.BACKSLASH => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.FUNCTION
                     | HASKELLTOKEN.SPECIFIED_OPERATORS => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.PRIMITIVE_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.ENTITY_REF, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.IMPORT_ID => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TAG, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.BOOL_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case HASKELLTOKEN.SEMICOLON
                     | HASKELLTOKEN.COMMA
                     | HASKELLTOKEN.DOT
                     | HASKELLTOKEN.IDENTIFIER
                     | HASKELLTOKEN.VARIABLE
                     | HASKELLTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}