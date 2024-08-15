/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cpp.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class CppStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let CppProcessor = CppProcessor()
        CppProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = CppProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case CPPTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.TRIGRAPH
                     | CPPTOKEN.EQ
                     | CPPTOKEN.PLUS
                     | CPPTOKEN.MINUS
                     | CPPTOKEN.MULT
                     | CPPTOKEN.DIV
                     | CPPTOKEN.MOD
                     | CPPTOKEN.TILDA
                     | CPPTOKEN.LT
                     | CPPTOKEN.GT
                     | CPPTOKEN.LTLT
                     | CPPTOKEN.GTGT
                     | CPPTOKEN.EQEQ
                     | CPPTOKEN.PLUSEQ
                     | CPPTOKEN.MINUSEQ
                     | CPPTOKEN.MULTEQ
                     | CPPTOKEN.DIVEQ
                     | CPPTOKEN.MODEQ
                     | CPPTOKEN.ANDEQ
                     | CPPTOKEN.OREQ
                     | CPPTOKEN.XOREQ
                     | CPPTOKEN.GTEQ
                     | CPPTOKEN.LTEQ
                     | CPPTOKEN.NOTEQ
                     | CPPTOKEN.GTGTEQ
                     | CPPTOKEN.LTLTEQ
                     | CPPTOKEN.XOR
                     | CPPTOKEN.AND
                     | CPPTOKEN.ANDAND
                     | CPPTOKEN.OR
                     | CPPTOKEN.OROR
                     | CPPTOKEN.QUEST
                     | CPPTOKEN.COLON
                     | CPPTOKEN.NOT
                     | CPPTOKEN.PLUSPLUS
                     | CPPTOKEN.MINUSMINUS
                     | CPPTOKEN.LPAREN
                     | CPPTOKEN.RPAREN
                     | CPPTOKEN.LBRACE
                     | CPPTOKEN.RBRACE
                     | CPPTOKEN.LBRACK
                     | CPPTOKEN.RBRACK
                     | CPPTOKEN.LBRACK_LBRACK
                     | CPPTOKEN.RBRACK_RBRACK
                     | CPPTOKEN.DOT_DOT_DOT
                     | CPPTOKEN.COLON_COLON
                     | CPPTOKEN.THREE_COMPARION
                     | CPPTOKEN.DOT_MULTI
                     | CPPTOKEN.ARROW
                     | CPPTOKEN.ARROW_MULTI
                     | CPPTOKEN.LRPAREN
                     | CPPTOKEN.LRBRACK => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.AUTO
                     | CPPTOKEN.BREAK
                     | CPPTOKEN.CASE
                     | CPPTOKEN.CATCH
                     | CPPTOKEN.CLASS
                     | CPPTOKEN.CONST
                     | CPPTOKEN.CONST_CAST
                     | CPPTOKEN.CONTINUE
                     | CPPTOKEN.DEFAULT
                     | CPPTOKEN.DELETE
                     | CPPTOKEN.DO
                     | CPPTOKEN.DYNAMIC_CAST
                     | CPPTOKEN.ELSE
                     | CPPTOKEN.ENUM
                     | CPPTOKEN.EXPLICIT
                     | CPPTOKEN.EXTERN
                     | CPPTOKEN.FOR
                     | CPPTOKEN.FRIEND
                     | CPPTOKEN.GOTO
                     | CPPTOKEN.IF
                     | CPPTOKEN.INLINE
                     | CPPTOKEN.MUTABLE
                     | CPPTOKEN.NAMESPACE
                     | CPPTOKEN.NEW
                     | CPPTOKEN.OPERATOR
                     | CPPTOKEN.PRIVATE
                     | CPPTOKEN.PROTECTED
                     | CPPTOKEN.PUBLIC
                     | CPPTOKEN.REGISTER
                     | CPPTOKEN.REINTERPRET_CAST
                     | CPPTOKEN.SIZEOF
                     | CPPTOKEN.STATIC
                     | CPPTOKEN.STATIC_CAST
                     | CPPTOKEN.STRUCT
                     | CPPTOKEN.SWITCH
                     | CPPTOKEN.TEMPLATE
                     | CPPTOKEN.THIS
                     | CPPTOKEN.THROW
                     | CPPTOKEN.TRY
                     | CPPTOKEN.TYPEDEF
                     | CPPTOKEN.TYPEID
                     | CPPTOKEN.TYPENAME
                     | CPPTOKEN.UNION
                     | CPPTOKEN.USING
                     | CPPTOKEN.VIRTUAL
                     | CPPTOKEN.VOLATILE
                     | CPPTOKEN.WHILE
                     | CPPTOKEN.RETURN
                     | CPPTOKEN.RESTRICT
                     | CPPTOKEN.OPERATOR_KEYWORD
                     | CPPTOKEN.THREAD_LOCAL
                     | CPPTOKEN.NOEXCEPT
                     | CPPTOKEN.CONSTEXPR
                     | CPPTOKEN.CONSTINIT
                     | CPPTOKEN.CONSTEVAL
                     | CPPTOKEN.CONCEPT
                     | CPPTOKEN.CO_RETURN
                     | CPPTOKEN.CO_YIELD
                     | CPPTOKEN.CO_AWAIT
                     | CPPTOKEN.REQUIES
                     | CPPTOKEN.OVERRIDE
                     | CPPTOKEN.FINAL
                     | CPPTOKEN.STATIC_ASSERT
                     | CPPTOKEN.ASM
                     | CPPTOKEN.ALIGNAS
                     | CPPTOKEN.ALIGNOF
                     | CPPTOKEN.NORETURN
                     | CPPTOKEN.COMPL
                     | CPPTOKEN.EXTERNAL_KEYWORD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.PRIMITIVE_TYPE
                     | CPPTOKEN.UNSIGNED
                     | CPPTOKEN.LONG
                     | CPPTOKEN.SHORT
                     | CPPTOKEN.SIGNED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.TRUE
                     | CPPTOKEN.FALSE
                     | CPPTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.__DATE__
                     | CPPTOKEN.__TIME__
                     | CPPTOKEN.__FILE__
                     | CPPTOKEN.__LINE__
                     | CPPTOKEN.__STDC__
                     | CPPTOKEN.PREPROCESSOR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case CPPTOKEN.IDENTIFIER
                     | CPPTOKEN.WHITESPACE
                     | CPPTOKEN.SEMICOLON
                     | CPPTOKEN.COMMA
                     | CPPTOKEN.DOT
                     | CPPTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}