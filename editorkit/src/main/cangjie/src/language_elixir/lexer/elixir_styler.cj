/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_elixir.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class ElixirStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let elixirProcessor = ElixirProcessor()
        elixirProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = elixirProcessor.getTokenList()
        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case ELIXIRTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.WHEN
                    | ELIXIRTOKEN.AFTER
                    | ELIXIRTOKEN.CATCH
                    | ELIXIRTOKEN.DO
                    | ELIXIRTOKEN.ELSE
                    | ELIXIRTOKEN.RESCUE
                    | ELIXIRTOKEN.OTHER_KEY
                    | ELIXIRTOKEN.END
                    | ELIXIRTOKEN.KEY_NOT
                    | ELIXIRTOKEN.KEY_OR
                    | ELIXIRTOKEN.KEY_AND
                    | ELIXIRTOKEN.IN
                    | ELIXIRTOKEN.FN
                    | ELIXIRTOKEN.QUOTE
                    | ELIXIRTOKEN.NOT_IN
                    | ELIXIRTOKEN.KEYWORD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                         syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.LPAREN
                    | ELIXIRTOKEN.RPAREN
                    | ELIXIRTOKEN.LBRACE
                    | ELIXIRTOKEN.RBRACE
                    | ELIXIRTOKEN.LBRACK
                    | ELIXIRTOKEN.RBRACK
                    | ELIXIRTOKEN.LT
                    | ELIXIRTOKEN.GT
                    | ELIXIRTOKEN.OR
                    | ELIXIRTOKEN.DIV
                    | ELIXIRTOKEN.TILDA
                    | ELIXIRTOKEN.LTLT
                    | ELIXIRTOKEN.GTGT
                    | ELIXIRTOKEN.MOD
                    | ELIXIRTOKEN.AND
                    | ELIXIRTOKEN.PLUS
                    | ELIXIRTOKEN.MINUS
                    | ELIXIRTOKEN.NOT
                    | ELIXIRTOKEN.XOR
                    | ELIXIRTOKEN.EQ
                    | ELIXIRTOKEN.OROR
                    | ELIXIRTOKEN.ANDAND
                    | ELIXIRTOKEN.EQEQ
                    | ELIXIRTOKEN.NOTEQ
                    | ELIXIRTOKEN.LTEQ
                    | ELIXIRTOKEN.GTEQ
                    | ELIXIRTOKEN.PLUSPLUS
                    | ELIXIRTOKEN.MINUSMINUS
                    | ELIXIRTOKEN.MULT
                    | ELIXIRTOKEN.COLON
                    | ELIXIRTOKEN.DOT_DOT_DOT
                    | ELIXIRTOKEN.DOT_DOT
                    | ELIXIRTOKEN.TILDA_TILDA_TILDA
                    | ELIXIRTOKEN.AT
                    | ELIXIRTOKEN.LTMINUS
                    | ELIXIRTOKEN.BACKSLASH_BACKSLASH
                    | ELIXIRTOKEN.COLON_COLON
                    | ELIXIRTOKEN.ARROW
                    | ELIXIRTOKEN.OR_OR_OR
                    | ELIXIRTOKEN.AND_AND_AND
                    | ELIXIRTOKEN.EQTILDA
                    | ELIXIRTOKEN.EQEQEQ
                    | ELIXIRTOKEN.NOTEQEQ
                    | ELIXIRTOKEN.ORGT
                    | ELIXIRTOKEN.LTLTLT
                    | ELIXIRTOKEN.GTGTGT
                    | ELIXIRTOKEN.LTLT_TILDA
                    | ELIXIRTOKEN.TILDA_GTGT
                    | ELIXIRTOKEN.LT_TILDA
                    | ELIXIRTOKEN.TILDA_GT
                    | ELIXIRTOKEN.LT_TILDA_GT
                    | ELIXIRTOKEN.LT_OR_GT
                    | ELIXIRTOKEN.TRI_XOR
                    | ELIXIRTOKEN.SLASH
                    | ELIXIRTOKEN.PLUS_PLUS_PLUS
                    | ELIXIRTOKEN.MINUS_MINUS_MINUS
                    | ELIXIRTOKEN.LTGT
                    | ELIXIRTOKEN.MULTMULT
                    | ELIXIRTOKEN.EQGT
                    | ELIXIRTOKEN.ATOM => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.TRUE
                     | ELIXIRTOKEN.FALSE
                     | ELIXIRTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.ALIAS => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.PREDEFINED
                     | ELIXIRTOKEN.ANNOTATION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                               syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.QUOTED_CHAR
                     | ELIXIRTOKEN.QUOTED_STRING=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.METHOD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case ELIXIRTOKEN.IDENTIFIER
                     | ELIXIRTOKEN.WHITESPACE
                     | ELIXIRTOKEN.COMMA
                     | ELIXIRTOKEN.SEMICOLON
                     | ELIXIRTOKEN.DOT
                     | ELIXIRTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}