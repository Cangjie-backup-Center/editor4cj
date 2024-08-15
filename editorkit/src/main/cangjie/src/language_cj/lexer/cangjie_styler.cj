/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cj.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class CJStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let cjProcessor = CangjieProcessor()
        cjProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = cjProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case CJTOKEN.INT_LITERAL
                     | CJTOKEN.FLOAT_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.ABSTRACT
                     | CJTOKEN.BREAK
                     | CJTOKEN.CASE
                     | CJTOKEN.CATCH
                     | CJTOKEN.CLASS
                     | CJTOKEN.CONST
                     | CJTOKEN.CONTINUE
                     | CJTOKEN.DO
                     | CJTOKEN.ELSE
                     | CJTOKEN.ENUM
                     | CJTOKEN.EXTENDS
                     | CJTOKEN.FINALLY
                     | CJTOKEN.FOR
                     | CJTOKEN.IF
                     | CJTOKEN.IMPLEMENTS
                     | CJTOKEN.IMPORT
                     | CJTOKEN.INTERFACE
                     | CJTOKEN.PACKAGE
                     | CJTOKEN.PRIVATE
                     | CJTOKEN.PROTECTED
                     | CJTOKEN.PUBLIC
                     | CJTOKEN.STATIC
                     | CJTOKEN.SUPER
                     | CJTOKEN.SYNCHRONIZED
                     | CJTOKEN.THIS
                     | CJTOKEN.THROW
                     | CJTOKEN.TRY
                     | CJTOKEN.WHILE
                     | CJTOKEN.RETURN
                     | CJTOKEN.WHEN
                     | CJTOKEN.FUNC
                     | CJTOKEN.TYPE
                     | CJTOKEN.INIT
                     | CJTOKEN.IS
                     | CJTOKEN.AS
                     | CJTOKEN.IN
                     | CJTOKEN.MATCH
                     | CJTOKEN.FROM
                     | CJTOKEN.WHERE
                     | CJTOKEN.EXTEND
                     | CJTOKEN.SPAWN
                     | CJTOKEN.MACRO
                     | CJTOKEN.QUOTE
                     | CJTOKEN.FOREIGN
                     | CJTOKEN.PROP
                     | CJTOKEN.MUT
                     | CJTOKEN.UNSAFE
                     | CJTOKEN.STRUCT
                     | CJTOKEN.OPERATOR
                     | CJTOKEN.OVERRIDE
                     | CJTOKEN.REDEF
                     | CJTOKEN.OPEN
                     | CJTOKEN.SEALED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.LET
                     | CJTOKEN.VAR
                     | CJTOKEN.BOOLEAN
                     | CJTOKEN.CHAR
                     | CJTOKEN.NUMBER
                     | CJTOKEN.STRING
                     | CJTOKEN.INTNATIVE
                     | CJTOKEN.UINTNATIVE
                     | CJTOKEN.NOTHING
                     | CJTOKEN.UNIT
                     | CJTOKEN.VARRAY
                     | CJTOKEN.INOUT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.TRUE
                     | CJTOKEN.FALSE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.EQEQ
                     | CJTOKEN.NOTEQ
                     | CJTOKEN.OROR
                     | CJTOKEN.PLUSPLUS
                     | CJTOKEN.MINUSMINUS
                     | CJTOKEN.LT
                     | CJTOKEN.LTLT
                     | CJTOKEN.LTEQ
                     | CJTOKEN.LTLTEQ
                     | CJTOKEN.GT
                     | CJTOKEN.GTGT
                     | CJTOKEN.GTEQ
                     | CJTOKEN.GTGTEQ
                     | CJTOKEN.AND
                     | CJTOKEN.ANDAND
                     | CJTOKEN.PLUSEQ
                     | CJTOKEN.MINUSEQ
                     | CJTOKEN.MULTEQ
                     | CJTOKEN.MULTMULTEQ
                     | CJTOKEN.DIVEQ
                     | CJTOKEN.ANDEQ
                     | CJTOKEN.ANDANDEQ
                     | CJTOKEN.OREQ
                     | CJTOKEN.OROREQ
                     | CJTOKEN.XOREQ
                     | CJTOKEN.MODEQ
                     | CJTOKEN.LPAREN
                     | CJTOKEN.RPAREN
                     | CJTOKEN.LBRACE
                     | CJTOKEN.RBRACE
                     | CJTOKEN.LBRACK
                     | CJTOKEN.RBRACK
                     | CJTOKEN.EQ
                     | CJTOKEN.NOT
                     | CJTOKEN.TILDE
                     | CJTOKEN.COLON
                     | CJTOKEN.PLUS
                     | CJTOKEN.MINUS
                     | CJTOKEN.MULT
                     | CJTOKEN.DIV
                     | CJTOKEN.OR
                     | CJTOKEN.XOR
                     | CJTOKEN.MOD
                     | CJTOKEN.ARROW
                     | CJTOKEN.DOLLAR
                     | CJTOKEN.LTCOLON
                     | CJTOKEN.AT
                     | CJTOKEN.MULTMULT
                     | CJTOKEN.QUEST
                     | CJTOKEN.QUESTQUEST
                     | CJTOKEN.ORGT
                     | CJTOKEN.TILDEGT
                     | CJTOKEN.DOTDOTEQ
                     | CJTOKEN.DOTDOT
                     | CJTOKEN.EQGT
                     | CJTOKEN.DOTDOTDOT
                     | CJTOKEN.POUND
                     | CJTOKEN.BSLASH => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case CJTOKEN.IDENTIFIER
                     | CJTOKEN.SEMICOLON
                     | CJTOKEN.COMMA
                     | CJTOKEN.DOT
                     | CJTOKEN.ESCAPE_SEQ
                     | CJTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}