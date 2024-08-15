/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_kotlin.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class KotlinStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let kotlinProcessor = KotlinProcessor()
        kotlinProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = kotlinProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case KOTLINTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.EQEQ
                     | KOTLINTOKEN.NOTEQ
                     | KOTLINTOKEN.OROR
                     | KOTLINTOKEN.PLUSPLUS
                     | KOTLINTOKEN.MINUSMINUS
                     | KOTLINTOKEN.LT
                     | KOTLINTOKEN.LTLT
                     | KOTLINTOKEN.LTEQ
                     | KOTLINTOKEN.LTLTEQ
                     | KOTLINTOKEN.GT
                     | KOTLINTOKEN.GTGT
                     | KOTLINTOKEN.GTGTGT
                     | KOTLINTOKEN.GTEQ
                     | KOTLINTOKEN.GTGTEQ
                     | KOTLINTOKEN.AND
                     | KOTLINTOKEN.ANDAND
                     | KOTLINTOKEN.PLUSEQ
                     | KOTLINTOKEN.MINUSEQ
                     | KOTLINTOKEN.MULTEQ
                     | KOTLINTOKEN.DIVEQ
                     | KOTLINTOKEN.ANDEQ
                     | KOTLINTOKEN.OREQ
                     | KOTLINTOKEN.XOREQ
                     | KOTLINTOKEN.MODEQ
                     | KOTLINTOKEN.LPAREN
                     | KOTLINTOKEN.RPAREN
                     | KOTLINTOKEN.LBRACE
                     | KOTLINTOKEN.RBRACE
                     | KOTLINTOKEN.LBRACK
                     | KOTLINTOKEN.RBRACK
                     | KOTLINTOKEN.EQ
                     | KOTLINTOKEN.NOT
                     | KOTLINTOKEN.TILDE
                     | KOTLINTOKEN.QUEST
                     | KOTLINTOKEN.COLON
                     | KOTLINTOKEN.PLUS
                     | KOTLINTOKEN.MINUS
                     | KOTLINTOKEN.MULT
                     | KOTLINTOKEN.DIV
                     | KOTLINTOKEN.OR
                     | KOTLINTOKEN.XOR
                     | KOTLINTOKEN.MOD
                     | KOTLINTOKEN.ELVIS
                     | KOTLINTOKEN.SAFENAV
                     | KOTLINTOKEN.ELLIPSIS
                     | KOTLINTOKEN.DOUBLE_COLON
                     | KOTLINTOKEN.ARROW
                     | KOTLINTOKEN.AT
                     | KOTLINTOKEN.DOTMULT
                     | KOTLINTOKEN.DOTDOT
                     | KOTLINTOKEN.DOLLAR
                     | KOTLINTOKEN.NOTEQUAL
                     | KOTLINTOKEN.DOUBLENOT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.ABSTRACT
                     | KOTLINTOKEN.ACTUAL
                     | KOTLINTOKEN.ANNOTATION_KEYWORD
                     | KOTLINTOKEN.AS
                     | KOTLINTOKEN.AS_QUEST
                     | KOTLINTOKEN.BREAK
                     | KOTLINTOKEN.BY
                     | KOTLINTOKEN.CATCH
                     | KOTLINTOKEN.CLASS
                     | KOTLINTOKEN.COMPANION
                     | KOTLINTOKEN.CONSTRUCTOR
                     | KOTLINTOKEN.CONTINUE
                     | KOTLINTOKEN.DATA
                     | KOTLINTOKEN.DO
                     | KOTLINTOKEN.ELSE
                     | KOTLINTOKEN.ENUM
                     | KOTLINTOKEN.EXPECT
                     | KOTLINTOKEN.FINALLY
                     | KOTLINTOKEN.FOR
                     | KOTLINTOKEN.FUN
                     | KOTLINTOKEN.GET
                     | KOTLINTOKEN.IF
                     | KOTLINTOKEN.IMPLEMENTS
                     | KOTLINTOKEN.IMPORT
                     | KOTLINTOKEN.INTERFACE
                     | KOTLINTOKEN.IN
                     | KOTLINTOKEN.INFIX
                     | KOTLINTOKEN.INIT
                     | KOTLINTOKEN.INTERNAL
                     | KOTLINTOKEN.INLINE
                     | KOTLINTOKEN.IS
                     | KOTLINTOKEN.LATEINIT
                     | KOTLINTOKEN.NATIVE
                     | KOTLINTOKEN.OBJECT
                     | KOTLINTOKEN.OPEN
                     | KOTLINTOKEN.OPERATOR
                     | KOTLINTOKEN.OR_KEYWORD
                     | KOTLINTOKEN.OUT
                     | KOTLINTOKEN.OVERRIDE
                     | KOTLINTOKEN.PACKAGE
                     | KOTLINTOKEN.PRIVATE
                     | KOTLINTOKEN.PROTECTED
                     | KOTLINTOKEN.INNER
                     | KOTLINTOKEN.PUBLIC
                     | KOTLINTOKEN.EXTERNAL
                     | KOTLINTOKEN.FINAL
                     | KOTLINTOKEN.CROSSINLINE
                     | KOTLINTOKEN.NOINLINE
                     | KOTLINTOKEN.TAILREC
                     | KOTLINTOKEN.REIFIED
                     | KOTLINTOKEN.USESITETARGET
                     | KOTLINTOKEN.RETURN
                     | KOTLINTOKEN.SEALED
                     | KOTLINTOKEN.SET
                     | KOTLINTOKEN.SUPER
                     | KOTLINTOKEN.DYNAMIC
                     | KOTLINTOKEN.THIS
                     | KOTLINTOKEN.THROW
                     | KOTLINTOKEN.TRY
                     | KOTLINTOKEN.TYPEALIAS
                     | KOTLINTOKEN.VAL
                     | KOTLINTOKEN.VAR
                     | KOTLINTOKEN.VARARGS
                     | KOTLINTOKEN.WHEN
                     | KOTLINTOKEN.WHERE
                     | KOTLINTOKEN.WHILE
                     | KOTLINTOKEN.SUSPEND
                     | KOTLINTOKEN.PROPERTY_MODIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.BACKTICK_IDENTIFIER
                     | KOTLINTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.TRUE
                     | KOTLINTOKEN.FALSE
                     | KOTLINTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.ANNOTATION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                               syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.DOUBLE_QUOTED_STRING
                     | KOTLINTOKEN.SINGLE_QUOTED_STRING=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.LINE_COMMENT
                     | KOTLINTOKEN.BLOCK_COMMENT
                     | KOTLINTOKEN.SHEBANG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case KOTLINTOKEN.IDENTIFIER
                     | KOTLINTOKEN.SIMPLE_IDENTIFIER
                     | KOTLINTOKEN.SEMICOLON
                     | KOTLINTOKEN.COMMA
                     | KOTLINTOKEN.DOT
                     | KOTLINTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}