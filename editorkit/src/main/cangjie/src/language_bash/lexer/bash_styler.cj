/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_bash.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class BashStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let bashProcessor = BashProcessor()
        bashProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = bashProcessor.getTokenList()
        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case BASHTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.FOR
                    | BASHTOKEN.SELECT
                    | BASHTOKEN.IN
                    | BASHTOKEN.WHILE
                    | BASHTOKEN.UNTIL
                    | BASHTOKEN.DO
                    | BASHTOKEN.DONE
                    | BASHTOKEN.IF
                    | BASHTOKEN.THEN
                    | BASHTOKEN.FI
                    | BASHTOKEN.ELIF
                    | BASHTOKEN.ELSE
                    | BASHTOKEN.CASE
                    | BASHTOKEN.ESAC
                    | BASHTOKEN.DECLARE
                    | BASHTOKEN.TYPESET
                    | BASHTOKEN.EXPORT
                    | BASHTOKEN.READONLY
                    | BASHTOKEN.LOCAL
                    | BASHTOKEN.UNSET
                    | BASHTOKEN.UNSETENV => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                         syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.PLUS
                    | BASHTOKEN.MINUS
                    | BASHTOKEN.LTEQ
                    | BASHTOKEN.XOR
                    | BASHTOKEN.PLUSPLUS
                    | BASHTOKEN.LT
                    | BASHTOKEN.MULT
                    | BASHTOKEN.GTEQ
                    | BASHTOKEN.MOD
                    | BASHTOKEN.MINUSMINUS
                    | BASHTOKEN.GT
                    | BASHTOKEN.DIV
                    | BASHTOKEN.NOTEQ
                    | BASHTOKEN.QUEST
                    | BASHTOKEN.GTGT
                    | BASHTOKEN.NOT
                    | BASHTOKEN.AND
                    | BASHTOKEN.EQEQ
                    | BASHTOKEN.COLON
                    | BASHTOKEN.TILDA
                    | BASHTOKEN.OROR
                    | BASHTOKEN.ANDAND
                    | BASHTOKEN.GTGTGT
                    | BASHTOKEN.EQ
                    | BASHTOKEN.MINUSEQ
                    | BASHTOKEN.MULTEQ
                    | BASHTOKEN.DIVEQ
                    | BASHTOKEN.OREQ
                    | BASHTOKEN.ANDEQ
                    | BASHTOKEN.XOREQ
                    | BASHTOKEN.PLUSEQ
                    | BASHTOKEN.MODEQ
                    | BASHTOKEN.LTLTEQ
                    | BASHTOKEN.GTGTEQ
                    | BASHTOKEN.GTGTGTEQ
                    | BASHTOKEN.LPAREN
                    | BASHTOKEN.RPAREN
                    | BASHTOKEN.LBRACE
                    | BASHTOKEN.RBRACE
                    | BASHTOKEN.LBRACK
                    | BASHTOKEN.RBRACK
                    | BASHTOKEN.ARROW
                    | BASHTOKEN.AT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.QUANTIFIED_VARIABLES => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.VARIABLE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.TRUE
                     | BASHTOKEN.FALSE
                     | BASHTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.METHOD
                    | BASHTOKEN.FUNCTION
                    | BASHTOKEN.COMMAND_NAME => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case BASHTOKEN.IDENTIFIER
                     | BASHTOKEN.SEMICOLON
                     | BASHTOKEN.COMMA
                     | BASHTOKEN.DOT
                     | BASHTOKEN.WHITESPACE
                     | BASHTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}