/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_java.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class JavaStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let javaProcessor = JavaProcessor()
        javaProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = javaProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case JAVATOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.EQEQ
                     | JAVATOKEN.NOTEQ
                     | JAVATOKEN.OROR
                     | JAVATOKEN.PLUSPLUS
                     | JAVATOKEN.MINUSMINUS
                     | JAVATOKEN.LT
                     | JAVATOKEN.LTLT
                     | JAVATOKEN.LTEQ
                     | JAVATOKEN.LTLTEQ
                     | JAVATOKEN.GT
                     | JAVATOKEN.GTGT
                     | JAVATOKEN.GTGTGT
                     | JAVATOKEN.GTEQ
                     | JAVATOKEN.GTGTEQ
                     | JAVATOKEN.AND
                     | JAVATOKEN.ANDAND
                     | JAVATOKEN.PLUSEQ
                     | JAVATOKEN.MINUSEQ
                     | JAVATOKEN.MULTEQ
                     | JAVATOKEN.DIVEQ
                     | JAVATOKEN.ANDEQ
                     | JAVATOKEN.OREQ
                     | JAVATOKEN.XOREQ
                     | JAVATOKEN.MODEQ
                     | JAVATOKEN.LPAREN
                     | JAVATOKEN.RPAREN
                     | JAVATOKEN.LBRACE
                     | JAVATOKEN.RBRACE
                     | JAVATOKEN.LBRACK
                     | JAVATOKEN.RBRACK
                     | JAVATOKEN.ELLIPSIS
                     | JAVATOKEN.EQ
                     | JAVATOKEN.NOT
                     | JAVATOKEN.TILDE
                     | JAVATOKEN.QUEST
                     | JAVATOKEN.COLON
                     | JAVATOKEN.PLUS
                     | JAVATOKEN.MINUS
                     | JAVATOKEN.MULT
                     | JAVATOKEN.DIV
                     | JAVATOKEN.OR
                     | JAVATOKEN.XOR
                     | JAVATOKEN.MOD
                     | JAVATOKEN.DOUBLE_COLON
                     | JAVATOKEN.ARROW
                     | JAVATOKEN.AT
                     | JAVATOKEN.MOVERIGHT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.ABSTRACT
                     | JAVATOKEN.ASSERT
                     | JAVATOKEN.BREAK
                     | JAVATOKEN.CASE
                     | JAVATOKEN.CATCH
                     | JAVATOKEN.CLASS
                     | JAVATOKEN.CONTINUE
                     | JAVATOKEN.DEFAULT
                     | JAVATOKEN.DO
                     | JAVATOKEN.ELSE
                     | JAVATOKEN.ENUM
                     | JAVATOKEN.EXTENDS
                     | JAVATOKEN.REQUIRES
                     | JAVATOKEN.MODULE
                     | JAVATOKEN.EXPORTS
                     | JAVATOKEN.FINAL
                     | JAVATOKEN.FINALLY
                     | JAVATOKEN.FOR
                     | JAVATOKEN.IF
                     | JAVATOKEN.IMPLEMENTS
                     | JAVATOKEN.IMPORT
                     | JAVATOKEN.INSTANCEOF
                     | JAVATOKEN.INTERFACE
                     | JAVATOKEN.NATIVE
                     | JAVATOKEN.NEW
                     | JAVATOKEN.PACKAGE
                     | JAVATOKEN.PRIVATE
                     | JAVATOKEN.PROTECTED
                     | JAVATOKEN.PUBLIC
                     | JAVATOKEN.STATIC
                     | JAVATOKEN.STRICTFP
                     | JAVATOKEN.SEALED
                     | JAVATOKEN.NONSEALED
                     | JAVATOKEN.SUPER
                     | JAVATOKEN.SWITCH
                     | JAVATOKEN.SYNCHRONIZED
                     | JAVATOKEN.THIS
                     | JAVATOKEN.THROW
                     | JAVATOKEN.THROWS
                     | JAVATOKEN.TRANSIENT
                     | JAVATOKEN.TRY
                     | JAVATOKEN.VOID
                     | JAVATOKEN.VOLATILE
                     | JAVATOKEN.WHILE
                     | JAVATOKEN.RETURN
                     | JAVATOKEN.RECORD
                     | JAVATOKEN.OPEN
                     | JAVATOKEN.WITH
                     | JAVATOKEN.USES
                     | JAVATOKEN.PROVIDES
                     | JAVATOKEN.PERMITS
                     | JAVATOKEN.OPENS
                     | JAVATOKEN.YIELD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.BOOLEAN
                     | JAVATOKEN.BYTE
                     | JAVATOKEN.CHAR
                     | JAVATOKEN.DOUBLE
                     | JAVATOKEN.FLOAT
                     | JAVATOKEN.INT
                     | JAVATOKEN.LONG
                     | JAVATOKEN.SHORT
                     | JAVATOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.TRUE
                     | JAVATOKEN.FALSE
                     | JAVATOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.ANNOTATION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                               syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.DOUBLE_QUOTED_STRING
                     | JAVATOKEN.SINGLE_QUOTED_STRING=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.LINE_COMMENT
                     | JAVATOKEN.BLOCK_COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.IDENTIFIER
                     | JAVATOKEN.WHITESPACE
                     | JAVATOKEN.SEMICOLON
                     | JAVATOKEN.COMMA
                     | JAVATOKEN.DOT
                     | JAVATOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
                case JAVATOKEN.EOF => break
            }
        }
        return syntaxHighlightResults
    }
}