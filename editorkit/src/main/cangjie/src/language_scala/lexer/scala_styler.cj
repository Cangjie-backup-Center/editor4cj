/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_scala.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class ScalaStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let scalaProcessor = ScalaProcessor()
        scalaProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = scalaProcessor.getTokenList()
        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case SCALATOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.CASE
                    | SCALATOKEN.TRAIT
                    | SCALATOKEN.IF
                    | SCALATOKEN.WHILE
                    | SCALATOKEN.FOR
                    | SCALATOKEN.MATCH
                    | SCALATOKEN.TRY
                    | SCALATOKEN.NEW
                    | SCALATOKEN.THIS
                    | SCALATOKEN.TYPE
                    | SCALATOKEN.DEF
                    | SCALATOKEN.WITH
                    | SCALATOKEN.ABSTRACT
                    | SCALATOKEN.FINAL
                    | SCALATOKEN.SEALED
                    | SCALATOKEN.IMPLICIT
                    | SCALATOKEN.LAZY
                    | SCALATOKEN.OVERRIDE
                    | SCALATOKEN.PRIVATE
                    | SCALATOKEN.PROTECTED
                    | SCALATOKEN.EXTENDS
                    | SCALATOKEN.ELSE
                    | SCALATOKEN.CATCH
                    | SCALATOKEN.FINALLY
                    | SCALATOKEN.RETURN
                    | SCALATOKEN.THROW
                    | SCALATOKEN.DO
                    | SCALATOKEN.YIELD
                    | SCALATOKEN.OBJECT
                    | SCALATOKEN.ENUM
                    | SCALATOKEN.EXPORT
                    | SCALATOKEN.GIVEN
                    | SCALATOKEN.AS
                    | SCALATOKEN.EXTENSION
                    | SCALATOKEN.OPAQUE
                    | SCALATOKEN.INLINE
                    | SCALATOKEN.INFIX
                    | SCALATOKEN.OPEN
                    | SCALATOKEN.TRANSPARENT
                    | SCALATOKEN.DERIVES
                    | SCALATOKEN.USING
                    | SCALATOKEN.THEN
                    | SCALATOKEN.IMPORT
                    | SCALATOKEN.PACKAGE
                    | SCALATOKEN.CLASS
                    | SCALATOKEN.SELF
                    | SCALATOKEN.VAL
                    | SCALATOKEN.VAR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                         syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.COLON
                    | SCALATOKEN.LBRACE
                    | SCALATOKEN.RBRACE
                    | SCALATOKEN.DOT
                    | SCALATOKEN.NOT
                    | SCALATOKEN.TILDA
                    | SCALATOKEN.LBRACK
                    | SCALATOKEN.RBRACK
                    | SCALATOKEN.PLUS
                    | SCALATOKEN.MINUS
                    | SCALATOKEN.ARROW
                    | SCALATOKEN.MULT
                    | SCALATOKEN.EQLTLT
                    | SCALATOKEN.OR
                    | SCALATOKEN.LPAREN
                    | SCALATOKEN.RPAREN
                    | SCALATOKEN.SEMICOLON
                    | SCALATOKEN.EQ
                    | SCALATOKEN.OPERATOR
                    | SCALATOKEN.COMMA
                    | SCALATOKEN.UNDERLINE
                    | SCALATOKEN.LTCOLON
                    | SCALATOKEN.GTCOLON
                    | SCALATOKEN.LTMOD
                    | SCALATOKEN.LTMINUS
                    | SCALATOKEN.DOLLAR
                    | SCALATOKEN.SINGLEQUOTE
                    | SCALATOKEN.POUND
                    | SCALATOKEN.LT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.TRUE
                     | SCALATOKEN.FALSE
                     | SCALATOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.ANNOTATION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.METHOD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case SCALATOKEN.IDENTIFIER
                     | SCALATOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}