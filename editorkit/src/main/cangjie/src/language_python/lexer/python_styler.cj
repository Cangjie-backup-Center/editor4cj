/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_python.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class PythonStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let PythonProcessor = PythonProcessor()
        PythonProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = PythonProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case PYTHONTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.PLUSEQ
                     | PYTHONTOKEN.MINUSEQ
                     | PYTHONTOKEN.EXPEQ
                     | PYTHONTOKEN.MULTEQ
                     | PYTHONTOKEN.ATEQ
                     | PYTHONTOKEN.FLOORDIVEQ
                     | PYTHONTOKEN.DIVEQ
                     | PYTHONTOKEN.MODEQ
                     | PYTHONTOKEN.ANDEQ
                     | PYTHONTOKEN.OREQ
                     | PYTHONTOKEN.XOREQ
                     | PYTHONTOKEN.GTGTEQ
                     | PYTHONTOKEN.LTLTEQ
                     | PYTHONTOKEN.LTLT
                     | PYTHONTOKEN.GTGT
                     | PYTHONTOKEN.EXP
                     | PYTHONTOKEN.FLOORDIV
                     | PYTHONTOKEN.LTEQ
                     | PYTHONTOKEN.GTEQ
                     | PYTHONTOKEN.EQEQ
                     | PYTHONTOKEN.NOTEQ
                     | PYTHONTOKEN.NOTEQ_OLD
                     | PYTHONTOKEN.RARROW
                     | PYTHONTOKEN.PLUS
                     | PYTHONTOKEN.MINUS
                     | PYTHONTOKEN.MULT
                     | PYTHONTOKEN.DIV
                     | PYTHONTOKEN.MOD
                     | PYTHONTOKEN.AND
                     | PYTHONTOKEN.OR
                     | PYTHONTOKEN.XOR
                     | PYTHONTOKEN.TILDE
                     | PYTHONTOKEN.LT
                     | PYTHONTOKEN.GT
                     | PYTHONTOKEN.AT
                     | PYTHONTOKEN.COLON
                     | PYTHONTOKEN.TICK
                     | PYTHONTOKEN.EQ
                     | PYTHONTOKEN.COLONEQ
                     | PYTHONTOKEN.LPAREN
                     | PYTHONTOKEN.RPAREN
                     | PYTHONTOKEN.LBRACE
                     | PYTHONTOKEN.RBRACE
                     | PYTHONTOKEN.LBRACK
                     | PYTHONTOKEN.RBRACK
                     | PYTHONTOKEN.ELLIPSIS => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.AND_KEYWORD
                     | PYTHONTOKEN.AS
                     | PYTHONTOKEN.ASSERT
                     | PYTHONTOKEN.BREAK
                     | PYTHONTOKEN.CLASS
                     | PYTHONTOKEN.CONTINUE
                     | PYTHONTOKEN.DEF
                     | PYTHONTOKEN.DEL
                     | PYTHONTOKEN.ELIF
                     | PYTHONTOKEN.ELSE
                     | PYTHONTOKEN.EXCEPT
                     | PYTHONTOKEN.EXEC
                     | PYTHONTOKEN.FINALLY
                     | PYTHONTOKEN.FOR
                     | PYTHONTOKEN.FROM
                     | PYTHONTOKEN.GLOBAL
                     | PYTHONTOKEN.IF
                     | PYTHONTOKEN.IMPORT
                     | PYTHONTOKEN.IN
                     | PYTHONTOKEN.IS
                     | PYTHONTOKEN.LAMBDA
                     | PYTHONTOKEN.NOT_KEYWORD
                     | PYTHONTOKEN.OR_KEYWORD
                     | PYTHONTOKEN.PASS
                     | PYTHONTOKEN.PRINT
                     | PYTHONTOKEN.RAISE
                     | PYTHONTOKEN.RETURN
                     | PYTHONTOKEN.TRY
                     | PYTHONTOKEN.WHILE
                     | PYTHONTOKEN.YIELD
                     | PYTHONTOKEN.NOT_IN
                     | PYTHONTOKEN.IS_NOT
                     | PYTHONTOKEN.ASYNC
                     | PYTHONTOKEN.AWAIT
                     | PYTHONTOKEN.WITH
                     | PYTHONTOKEN.EXCEPT_MULTI
                     | PYTHONTOKEN.NONLOCAL
                     | PYTHONTOKEN.MATCH
                     | PYTHONTOKEN.CASE
                     | PYTHONTOKEN.OTHER_KEY => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.TRUE
                     | PYTHONTOKEN.FALSE
                     | PYTHONTOKEN.NONE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case PYTHONTOKEN.IDENTIFIER
                     | PYTHONTOKEN.WHITESPACE
                     | PYTHONTOKEN.SEMICOLON
                     | PYTHONTOKEN.COMMA
                     | PYTHONTOKEN.DOT
                     | PYTHONTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}