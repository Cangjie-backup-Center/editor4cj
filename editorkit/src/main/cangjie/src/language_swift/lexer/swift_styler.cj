/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_swift.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class SwiftStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let SwiftProcessor = SwiftProcessor()
        SwiftProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = SwiftProcessor.getTokenList()
        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case SWIFTTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.EQEQ
                     | SWIFTTOKEN.NOTEQ
                     | SWIFTTOKEN.OROR
                     | SWIFTTOKEN.PLUSPLUS
                     | SWIFTTOKEN.MINUSMINUS
                     | SWIFTTOKEN.LT
                     | SWIFTTOKEN.LTLT
                     | SWIFTTOKEN.LTEQ
                     | SWIFTTOKEN.GT
                     | SWIFTTOKEN.GTGT
                     | SWIFTTOKEN.GTEQ
                     | SWIFTTOKEN.AND
                     | SWIFTTOKEN.ANDAND
                     | SWIFTTOKEN.PLUSEQ
                     | SWIFTTOKEN.MINUSEQ
                     | SWIFTTOKEN.MULTEQ
                     | SWIFTTOKEN.DIVEQ
                     | SWIFTTOKEN.MODEQ
                     | SWIFTTOKEN.LPAREN
                     | SWIFTTOKEN.RPAREN
                     | SWIFTTOKEN.LBRACE
                     | SWIFTTOKEN.RBRACE
                     | SWIFTTOKEN.LBRACK
                     | SWIFTTOKEN.RBRACK
                     | SWIFTTOKEN.EQ
                     | SWIFTTOKEN.NOT
                     | SWIFTTOKEN.TILDE
                     | SWIFTTOKEN.QUEST
                     | SWIFTTOKEN.TRIDOT
                     | SWIFTTOKEN.DOTDOTLT
                     | SWIFTTOKEN.NOTEQEQ
                     | SWIFTTOKEN.EQEQEQ
                     | SWIFTTOKEN.WILDCARD
                     | SWIFTTOKEN.BANG
                     | SWIFTTOKEN.COLON
                     | SWIFTTOKEN.PLUS
                     | SWIFTTOKEN.MINUS
                     | SWIFTTOKEN.MULT
                     | SWIFTTOKEN.DIV
                     | SWIFTTOKEN.OR
                     | SWIFTTOKEN.XOR
                     | SWIFTTOKEN.MOD
                     | SWIFTTOKEN.ARROW
                     | SWIFTTOKEN.AT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.AS
                     | SWIFTTOKEN.BREAK
                     | SWIFTTOKEN.CONTINUE
                     | SWIFTTOKEN.DO
                     | SWIFTTOKEN.ENUM
                     | SWIFTTOKEN.FOR
                     | SWIFTTOKEN.IF
                     | SWIFTTOKEN.IMPORT
                     | SWIFTTOKEN.SWITCH
                     | SWIFTTOKEN.FALLTHROUGH
                     | SWIFTTOKEN.CASE
                     | SWIFTTOKEN.GUARD
                     | SWIFTTOKEN.SELF
                     | SWIFTTOKEN.ACTOR
                     | SWIFTTOKEN.ASYNC
                     | SWIFTTOKEN.AWAIT
                     | SWIFTTOKEN.EACH
                     | SWIFTTOKEN.PROTOCOL
                     | SWIFTTOKEN.IN
                     | SWIFTTOKEN.IS
                     | SWIFTTOKEN.RETURN
                     | SWIFTTOKEN.SUPER
                     | SWIFTTOKEN.TRY
                     | SWIFTTOKEN.STRUCT
                     | SWIFTTOKEN.WHILE
                     | SWIFTTOKEN.FUNC
                     | SWIFTTOKEN.LAZY
                     | SWIFTTOKEN.REPEAT
                     | SWIFTTOKEN.SOME
                     | SWIFTTOKEN.ANY
                     | SWIFTTOKEN.CONVENIENCE
                     | SWIFTTOKEN.DYNAMIC
                     | SWIFTTOKEN.DIDSET
                     | SWIFTTOKEN.FINAL
                     | SWIFTTOKEN.GET
                     | SWIFTTOKEN.SET
                     | SWIFTTOKEN.INFIX
                     | SWIFTTOKEN.INOUT
                     | SWIFTTOKEN.MUTATING
                     | SWIFTTOKEN.NONMUTATING
                     | SWIFTTOKEN.OPTIONAL
                     | SWIFTTOKEN.OVERRIDE
                     | SWIFTTOKEN.POSTFIX
                     | SWIFTTOKEN.PREFIX
                     | SWIFTTOKEN.REQUIRED
                     | SWIFTTOKEN.WEAK
                     | SWIFTTOKEN.UNOWNED
                     | SWIFTTOKEN.WILLSET
                     | SWIFTTOKEN.CLASS
                     | SWIFTTOKEN.EXTENSION
                     | SWIFTTOKEN.INTERNAL
                     | SWIFTTOKEN.OPERATOR
                     | SWIFTTOKEN.PRIVATE
                     | SWIFTTOKEN.TYPEALIAS
                     | SWIFTTOKEN.CATCH
                     | SWIFTTOKEN.DEINIT
                     | SWIFTTOKEN.SUBSCRIPT
                     | SWIFTTOKEN.PUBLIC
                     | SWIFTTOKEN.STATIC
                     | SWIFTTOKEN.YIELD
                     | SWIFTTOKEN.THROW
                     | SWIFTTOKEN.MACRO
                     | SWIFTTOKEN.INDIRECT
                     | SWIFTTOKEN.THROWS
                     | SWIFTTOKEN.ELSE
                     | SWIFTTOKEN.PARAM
                     | SWIFTTOKEN.SETPARAM
                     | SWIFTTOKEN.DEFAULT
                     | SWIFTTOKEN.WHERE
                     | SWIFTTOKEN.NONISOLATED
                     | SWIFTTOKEN.FILEPRIVATE
                     | SWIFTTOKEN.DISTRIBUTED
                     | SWIFTTOKEN.OWNERSHIP_PARAM
                     | SWIFTTOKEN.PRECEDENCEGROUP
                     | SWIFTTOKEN.ASSOCIATEDTYPE
                     | SWIFTTOKEN.OPEN => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.LET
                     | SWIFTTOKEN.VAR
                     | SWIFTTOKEN.EXTERNAL_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.TRUE
                     | SWIFTTOKEN.FALSE
                     | SWIFTTOKEN.NIL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.PREPROCESSOR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                               syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.DOUBLE_QUOTED_STRING
                     | SWIFTTOKEN.SINGLE_QUOTED_STRING=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.COMMENT
                     | SWIFTTOKEN.SHEBANG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case SWIFTTOKEN.IDENTIFIER
                     | SWIFTTOKEN.WHITESPACE
                     | SWIFTTOKEN.SEMICOLON
                     | SWIFTTOKEN.COMMA
                     | SWIFTTOKEN.DOT
                     | SWIFTTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}