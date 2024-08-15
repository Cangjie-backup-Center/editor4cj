/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_typescript.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class TypescriptStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let TypescriptProcessor = TypescriptProcessor()
        TypescriptProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = TypescriptProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case TYPESCRIPTTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.EQEQ
                     | TYPESCRIPTTOKEN.NOTEQ
                     | TYPESCRIPTTOKEN.OROR
                     | TYPESCRIPTTOKEN.PLUSPLUS
                     | TYPESCRIPTTOKEN.MINUSMINUS
                     | TYPESCRIPTTOKEN.LT
                     | TYPESCRIPTTOKEN.LTLT
                     | TYPESCRIPTTOKEN.LTEQ
                     | TYPESCRIPTTOKEN.LTLTEQ
                     | TYPESCRIPTTOKEN.GT
                     | TYPESCRIPTTOKEN.GTGT
                     | TYPESCRIPTTOKEN.GTGTGT
                     | TYPESCRIPTTOKEN.GTEQ
                     | TYPESCRIPTTOKEN.GTGTEQ
                     | TYPESCRIPTTOKEN.GTGTGTEQ
                     | TYPESCRIPTTOKEN.AND
                     | TYPESCRIPTTOKEN.ANDAND
                     | TYPESCRIPTTOKEN.PLUSEQ
                     | TYPESCRIPTTOKEN.MINUSEQ
                     | TYPESCRIPTTOKEN.MULTEQ
                     | TYPESCRIPTTOKEN.DIVEQ
                     | TYPESCRIPTTOKEN.ANDEQ
                     | TYPESCRIPTTOKEN.OREQ
                     | TYPESCRIPTTOKEN.XOREQ
                     | TYPESCRIPTTOKEN.MODEQ
                     | TYPESCRIPTTOKEN.LPAREN
                     | TYPESCRIPTTOKEN.RPAREN
                     | TYPESCRIPTTOKEN.LBRACE
                     | TYPESCRIPTTOKEN.RBRACE
                     | TYPESCRIPTTOKEN.LBRACK
                     | TYPESCRIPTTOKEN.RBRACK
                     | TYPESCRIPTTOKEN.ELLIPSIS
                     | TYPESCRIPTTOKEN.EQ
                     | TYPESCRIPTTOKEN.NOT
                     | TYPESCRIPTTOKEN.TILDE
                     | TYPESCRIPTTOKEN.QUEST
                     | TYPESCRIPTTOKEN.COLON
                     | TYPESCRIPTTOKEN.PLUS
                     | TYPESCRIPTTOKEN.MINUS
                     | TYPESCRIPTTOKEN.MULT
                     | TYPESCRIPTTOKEN.DIV
                     | TYPESCRIPTTOKEN.OR
                     | TYPESCRIPTTOKEN.XOR
                     | TYPESCRIPTTOKEN.MOD
                     | TYPESCRIPTTOKEN.ARROW
                     | TYPESCRIPTTOKEN.MULTI_EQ
                     | TYPESCRIPTTOKEN.AND_ED
                     | TYPESCRIPTTOKEN.OR_EQ
                     | TYPESCRIPTTOKEN.MULTI_MULTI
                     | TYPESCRIPTTOKEN.EQEQEQ
                     | TYPESCRIPTTOKEN.NOTEQEQ
                     | TYPESCRIPTTOKEN.TICK
                     | TYPESCRIPTTOKEN.DOLLAR_LBRACE
                     | TYPESCRIPTTOKEN.AT
                     | TYPESCRIPTTOKEN.QUEST_DOT
                     | TYPESCRIPTTOKEN.FLOW_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.FUNC
                     | TYPESCRIPTTOKEN.PROTOTYPE
                     | TYPESCRIPTTOKEN.DEBUGGER
                     | TYPESCRIPTTOKEN.SUPER
                     | TYPESCRIPTTOKEN.ANY
                     | TYPESCRIPTTOKEN.THIS
                     | TYPESCRIPTTOKEN.ASYNC
                     | TYPESCRIPTTOKEN.AWAIT
                     | TYPESCRIPTTOKEN.EXPORT
                     | TYPESCRIPTTOKEN.FROM
                     | TYPESCRIPTTOKEN.EXTENDS
                     | TYPESCRIPTTOKEN.DECLARE
                     | TYPESCRIPTTOKEN.FINAL
                     | TYPESCRIPTTOKEN.IMPLEMENTS
                     | TYPESCRIPTTOKEN.NATIVE
                     | TYPESCRIPTTOKEN.PRIVATE
                     | TYPESCRIPTTOKEN.PROTECTED
                     | TYPESCRIPTTOKEN.PUBLIC
                     | TYPESCRIPTTOKEN.STATIC
                     | TYPESCRIPTTOKEN.SYNCHRONIZED
                     | TYPESCRIPTTOKEN.CONSTRUCTOR
                     | TYPESCRIPTTOKEN.THROWS
                     | TYPESCRIPTTOKEN.TRANSIENT
                     | TYPESCRIPTTOKEN.VOLATILE
                     | TYPESCRIPTTOKEN.YIELD
                     | TYPESCRIPTTOKEN.DELETE
                     | TYPESCRIPTTOKEN.NEW
                     | TYPESCRIPTTOKEN.IN
                     | TYPESCRIPTTOKEN.INSTANCEOF
                     | TYPESCRIPTTOKEN.TYPEOF
                     | TYPESCRIPTTOKEN.OF
                     | TYPESCRIPTTOKEN.KEYOF
                     | TYPESCRIPTTOKEN.TYPE
                     | TYPESCRIPTTOKEN.WITH
                     | TYPESCRIPTTOKEN.AS
                     | TYPESCRIPTTOKEN.IS
                     | TYPESCRIPTTOKEN.BREAK
                     | TYPESCRIPTTOKEN.CASE
                     | TYPESCRIPTTOKEN.CATCH
                     | TYPESCRIPTTOKEN.CONTINUE
                     | TYPESCRIPTTOKEN.DEFAULT
                     | TYPESCRIPTTOKEN.DO
                     | TYPESCRIPTTOKEN.ELSE
                     | TYPESCRIPTTOKEN.FINALLY
                     | TYPESCRIPTTOKEN.FOR
                     | TYPESCRIPTTOKEN.GOTO
                     | TYPESCRIPTTOKEN.IF
                     | TYPESCRIPTTOKEN.IMPORT
                     | TYPESCRIPTTOKEN.PACKAGE
                     | TYPESCRIPTTOKEN.READONLY
                     | TYPESCRIPTTOKEN.RETURN
                     | TYPESCRIPTTOKEN.SWITCH
                     | TYPESCRIPTTOKEN.THROW
                     | TYPESCRIPTTOKEN.TRY
                     | TYPESCRIPTTOKEN.WHILE
                     | TYPESCRIPTTOKEN.GET
                     | TYPESCRIPTTOKEN.SET
                     | TYPESCRIPTTOKEN.NAMESPACE
                     | TYPESCRIPTTOKEN.USING
                     | TYPESCRIPTTOKEN.OVERRIDE
                     | TYPESCRIPTTOKEN.ABSTRACT
                     | TYPESCRIPTTOKEN.INFER
                     | TYPESCRIPTTOKEN.SATISFIES
                     | TYPESCRIPTTOKEN.CONST
                     | TYPESCRIPTTOKEN.VAR
                     | TYPESCRIPTTOKEN.LET => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.CLASS
                     | TYPESCRIPTTOKEN.INTERFACE
                     | TYPESCRIPTTOKEN.ENUM
                     | TYPESCRIPTTOKEN.MODULE
                     | TYPESCRIPTTOKEN.BIGINT
                     | TYPESCRIPTTOKEN.PREDEFINED_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.TRUE
                     | TYPESCRIPTTOKEN.FALSE
                     | TYPESCRIPTTOKEN.NULL
                     | TYPESCRIPTTOKEN.NAN
                     | TYPESCRIPTTOKEN.UNDEFINED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.FUNCTION
                     | TYPESCRIPTTOKEN.REQUIRE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.COMMENT
                     | TYPESCRIPTTOKEN.SHEBANG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case TYPESCRIPTTOKEN.IDENTIFIER
                     | TYPESCRIPTTOKEN.WHITESPACE
                     | TYPESCRIPTTOKEN.SEMICOLON
                     | TYPESCRIPTTOKEN.COMMA
                     | TYPESCRIPTTOKEN.DOT
                     | TYPESCRIPTTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}