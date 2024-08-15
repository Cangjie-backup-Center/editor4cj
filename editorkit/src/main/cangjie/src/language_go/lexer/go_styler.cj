/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_go.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class GoStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let goProcessor = GoProcessor()
        goProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = goProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case GOTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.BREAK
                     | GOTOKEN.CASE
                     | GOTOKEN.CHAN
                     | GOTOKEN.CONST
                     | GOTOKEN.CONTINUE
                     | GOTOKEN.DEFAULT
                     | GOTOKEN.DEFER
                     | GOTOKEN.ELSE
                     | GOTOKEN.FALLTHROUGH
                     | GOTOKEN.FOR
                     | GOTOKEN.FUNC
                     | GOTOKEN.GO
                     | GOTOKEN.GOTO
                     | GOTOKEN.IF
                     | GOTOKEN.IMPORT
                     | GOTOKEN.INTERFACE
                     | GOTOKEN.MAP
                     | GOTOKEN.PACKAGE
                     | GOTOKEN.RANGE
                     | GOTOKEN.SELECT
                     | GOTOKEN.STRUCT
                     | GOTOKEN.SWITCH
                     | GOTOKEN.TYPE
                     | GOTOKEN.VAR
                     | GOTOKEN.RETURN => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                               syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.FIELD_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                 syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.TRUE
                     | GOTOKEN.FALSE
                     | GOTOKEN.NIL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.LPAREN
                     | GOTOKEN.RPAREN
                     | GOTOKEN.LBRACE
                     | GOTOKEN.RBRACE
                     | GOTOKEN.LBRACK
                     | GOTOKEN.RBRACK
                     | GOTOKEN.TRIGRAPH
                     | GOTOKEN.EQ
                     | GOTOKEN.COLONEQ
                     | GOTOKEN.PLUS
                     | GOTOKEN.MINUS
                     | GOTOKEN.MULT
                     | GOTOKEN.DIV
                     | GOTOKEN.MOD
                     | GOTOKEN.TILDE
                     | GOTOKEN.LT
                     | GOTOKEN.ARROW
                     | GOTOKEN.GT
                     | GOTOKEN.GTGT
                     | GOTOKEN.LTLT
                     | GOTOKEN.EQEQ
                     | GOTOKEN.PLUSEQ
                     | GOTOKEN.MINUSEQ
                     | GOTOKEN.MULTEQ
                     | GOTOKEN.DIVEQ
                     | GOTOKEN.MODEQ
                     | GOTOKEN.ANDEQ
                     | GOTOKEN.OREQ
                     | GOTOKEN.XOREQ
                     | GOTOKEN.GTEQ
                     | GOTOKEN.LTEQ
                     | GOTOKEN.NOTEQ
                     | GOTOKEN.GTGTEQ
                     | GOTOKEN.LTLTEQ
                     | GOTOKEN.XOR
                     | GOTOKEN.AND
                     | GOTOKEN.ANDAND
                     | GOTOKEN.ANDXOR
                     | GOTOKEN.ANDXOREQ
                     | GOTOKEN.ELLIPSIS
                     | GOTOKEN.OR
                     | GOTOKEN.OROR
                     | GOTOKEN.QUEST
                     | GOTOKEN.NOT
                     | GOTOKEN.PLUSPLUS
                     | GOTOKEN.MINUSMINUS
                     | GOTOKEN.COLON => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.DOUBLE_QUOTED_STRING
                     | GOTOKEN.SINGLE_QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case GOTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)

                case GOTOKEN.IDENTIFIER
                     | GOTOKEN.SEMICOLON
                     | GOTOKEN.COMMA
                     | GOTOKEN.DOT
                     | GOTOKEN.WHITESPACE
                     | GOTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)

                case GOTOKEN.EOF => break
            }
        }
        return syntaxHighlightResults
    }
}