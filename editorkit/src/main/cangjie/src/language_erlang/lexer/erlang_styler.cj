/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_erlang.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class ErlangStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let erlangProcessor = ErlangProcessor()
        erlangProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = erlangProcessor.getTokenList()
        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case ERLANGTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case ERLANGTOKEN.CASE
                    | ERLANGTOKEN.IMPORT
                    | ERLANGTOKEN.BEGIN
                    | ERLANGTOKEN.EXPORT
                    | ERLANGTOKEN.RECORD
                    | ERLANGTOKEN.TRY
                    | ERLANGTOKEN.FUN
                    | ERLANGTOKEN.OF
                    | ERLANGTOKEN.AFTER
                    | ERLANGTOKEN.WHEN
                    | ERLANGTOKEN.CATCH
                    | ERLANGTOKEN.FILE
                    | ERLANGTOKEN.END
                    | ERLANGTOKEN.RECEIVE
                    | ERLANGTOKEN.IF
                    | ERLANGTOKEN.INCLUDE_LIB
                    | ERLANGTOKEN.OPTIONAL_CALLBACKS
                    | ERLANGTOKEN.BEHAVIOUR
                    | ERLANGTOKEN.IFNDEF
                    | ERLANGTOKEN.IFDEF
                    | ERLANGTOKEN.DEFINE
                    | ERLANGTOKEN.EXPORT_TYPE
                    | ERLANGTOKEN.ENDIF
                    | ERLANGTOKEN.COMPILE
                    | ERLANGTOKEN.DEPRECATED
                    | ERLANGTOKEN.ELIF
                    | ERLANGTOKEN.INCLUDE
                    | ERLANGTOKEN.FEATURE
                    | ERLANGTOKEN.TYPE
                    | ERLANGTOKEN.OTHER_KEY
                    | ERLANGTOKEN.ELSE
                    | ERLANGTOKEN.SPEC
                    | ERLANGTOKEN.MAYBE
                    | ERLANGTOKEN.MODULE
                    | ERLANGTOKEN.ARITY => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                         syntaxHighlightResults.append(syntaxHighlightResult)
                case ERLANGTOKEN.DOT
                    | ERLANGTOKEN.MINUS
                    | ERLANGTOKEN.GTGT
                    | ERLANGTOKEN.EQ
                    | ERLANGTOKEN.ARROW
                    | ERLANGTOKEN.EQLT
                    | ERLANGTOKEN.COLON
                    | ERLANGTOKEN.EQEQ
                    | ERLANGTOKEN.SOR
                    | ERLANGTOKEN.GTEQ
                    | ERLANGTOKEN.GT
                    | ERLANGTOKEN.LT
                    | ERLANGTOKEN.EXCLAMATION
                    | ERLANGTOKEN.PLUS
                    | ERLANGTOKEN.DIVEQ
                    | ERLANGTOKEN.MULT
                    | ERLANGTOKEN.PLUSPLUS
                    | ERLANGTOKEN.LTLT
                    | ERLANGTOKEN.SDIV
                    | ERLANGTOKEN.POUND
                    | ERLANGTOKEN.COLONCOLON
                    | ERLANGTOKEN.MINUSMINUS
                    | ERLANGTOKEN.OROR
                    | ERLANGTOKEN.SARROW
                    | ERLANGTOKEN.NOT
                    | ERLANGTOKEN.AND
                    | ERLANGTOKEN.OR
                    | ERLANGTOKEN.XOR
                    | ERLANGTOKEN.ANDALSO
                    | ERLANGTOKEN.ORELSE
                    | ERLANGTOKEN.BAND
                    | ERLANGTOKEN.BOR
                    | ERLANGTOKEN.BXOR
                    | ERLANGTOKEN.BNOT
                    | ERLANGTOKEN.BSL
                    | ERLANGTOKEN.BSR
                    | ERLANGTOKEN.DIV
                    | ERLANGTOKEN.REM
                    | ERLANGTOKEN.EQCOLONEQ
                    | ERLANGTOKEN.LTMINUS
                    | ERLANGTOKEN.LBRACK
                    | ERLANGTOKEN.DOTDOT
                    | ERLANGTOKEN.RBRACE
                    | ERLANGTOKEN.SEMICOLON
                    | ERLANGTOKEN.LTEQ
                    | ERLANGTOKEN.RPAREN
                    | ERLANGTOKEN.LBRACE
                    | ERLANGTOKEN.LPAREN
                    | ERLANGTOKEN.RBRACK
                    | ERLANGTOKEN.COLONEQ
                    | ERLANGTOKEN.EQDIVEQ
                    | ERLANGTOKEN.MINUSGT
                    | ERLANGTOKEN.COMMA
                    | ERLANGTOKEN.DOT_DOT_DOT
                    | ERLANGTOKEN.DEFAULT_VALUE
                    | ERLANGTOKEN.UNDERLINE
                    | ERLANGTOKEN.ATOM => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case ERLANGTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case ERLANGTOKEN.QUOTED_CHAR
                     | ERLANGTOKEN.QUOTED_STRING=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case ERLANGTOKEN.METHOD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case ERLANGTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case ERLANGTOKEN.IDENTIFIER
                     | ERLANGTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}