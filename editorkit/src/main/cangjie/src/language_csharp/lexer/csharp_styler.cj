/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_csharp.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class CSharpStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let CSharpProcessor = CSharpProcessor()
        CSharpProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = CSharpProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case CSHARPTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.PLUS
                     | CSHARPTOKEN.MINUSMINUS
                     | CSHARPTOKEN.DIV
                     | CSHARPTOKEN.PLUSPLUS
                     | CSHARPTOKEN.MOD
                     | CSHARPTOKEN.MULT
                     | CSHARPTOKEN.MINUS
                     | CSHARPTOKEN.PLUSEQ
                     | CSHARPTOKEN.DIVEQ
                     | CSHARPTOKEN.MODEQ
                     | CSHARPTOKEN.MULTEQ
                     | CSHARPTOKEN.MINUSEQ
                     | CSHARPTOKEN.EQ
                     | CSHARPTOKEN.AND
                     | CSHARPTOKEN.LTLT
                     | CSHARPTOKEN.TILDE
                     | CSHARPTOKEN.OR
                     | CSHARPTOKEN.GTGT
                     | CSHARPTOKEN.XOR
                     | CSHARPTOKEN.ANDEQ
                     | CSHARPTOKEN.LTLTEQ
                     | CSHARPTOKEN.OREQ
                     | CSHARPTOKEN.GTGTEQ
                     | CSHARPTOKEN.XOREQ
                     | CSHARPTOKEN.EQEQ
                     | CSHARPTOKEN.GT
                     | CSHARPTOKEN.GTEQ
                     | CSHARPTOKEN.NOTEQ
                     | CSHARPTOKEN.LT
                     | CSHARPTOKEN.LTEQ
                     | CSHARPTOKEN.ANDAND
                     | CSHARPTOKEN.NOT
                     | CSHARPTOKEN.OROR
                     | CSHARPTOKEN.LPAREN
                     | CSHARPTOKEN.RPAREN
                     | CSHARPTOKEN.LBRACE
                     | CSHARPTOKEN.RBRACE
                     | CSHARPTOKEN.LBRACK
                     | CSHARPTOKEN.RBRACK
                     | CSHARPTOKEN.QUEST
                     | CSHARPTOKEN.COLON
                     | CSHARPTOKEN.COLONCOLON
                     | CSHARPTOKEN.QUESTQUEST
                     | CSHARPTOKEN.ARROW
                     | CSHARPTOKEN.DOTDOT
                     | CSHARPTOKEN.DOUBLE_QUEST_EQUAL
                     | CSHARPTOKEN.DOLLAR_QUOTED
                     | CSHARPTOKEN.DOLLAR_AT_QUOTED
                     | CSHARPTOKEN.AT_DOLLAR_QUOTED
                     | CSHARPTOKEN.LBRACE_LBRACE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.ABSTRACT
                     | CSHARPTOKEN.AS
                     | CSHARPTOKEN.ASYNC
                     | CSHARPTOKEN.AWAIT
                     | CSHARPTOKEN.BASE
                     | CSHARPTOKEN.BREAK
                     | CSHARPTOKEN.CASE
                     | CSHARPTOKEN.CATCH
                     | CSHARPTOKEN.CHECKED
                     | CSHARPTOKEN.CLASS
                     | CSHARPTOKEN.CONST
                     | CSHARPTOKEN.CONTINUE
                     | CSHARPTOKEN.DECIMAL
                     | CSHARPTOKEN.DEFAULT
                     | CSHARPTOKEN.DELEGATE
                     | CSHARPTOKEN.DO
                     | CSHARPTOKEN.DYNAMIC
                     | CSHARPTOKEN.ELSE
                     | CSHARPTOKEN.ENUM
                     | CSHARPTOKEN.EVENT
                     | CSHARPTOKEN.EXPLICIT
                     | CSHARPTOKEN.EXTERN
                     | CSHARPTOKEN.FINALLY
                     | CSHARPTOKEN.FIXED
                     | CSHARPTOKEN.FOR
                     | CSHARPTOKEN.FOREACH
                     | CSHARPTOKEN.GOTO
                     | CSHARPTOKEN.IF
                     | CSHARPTOKEN.IMPLICIT
                     | CSHARPTOKEN.IN
                     | CSHARPTOKEN.INTERFACE
                     | CSHARPTOKEN.INTERNAL
                     | CSHARPTOKEN.IS
                     | CSHARPTOKEN.LOCK
                     | CSHARPTOKEN.NAMESPACE
                     | CSHARPTOKEN.NEW
                     | CSHARPTOKEN.OPERATOR
                     | CSHARPTOKEN.OUT
                     | CSHARPTOKEN.OVERRIDE
                     | CSHARPTOKEN.PARAMS
                     | CSHARPTOKEN.PRIVATE
                     | CSHARPTOKEN.PROTECTED
                     | CSHARPTOKEN.PUBLIC
                     | CSHARPTOKEN.READONLY
                     | CSHARPTOKEN.REF
                     | CSHARPTOKEN.RETURN
                     | CSHARPTOKEN.SEALED
                     | CSHARPTOKEN.SIZEOF
                     | CSHARPTOKEN.STACKALLOC
                     | CSHARPTOKEN.STATIC
                     | CSHARPTOKEN.STRUCT
                     | CSHARPTOKEN.SWITCH
                     | CSHARPTOKEN.THIS
                     | CSHARPTOKEN.THROW
                     | CSHARPTOKEN.TYPEOF
                     | CSHARPTOKEN.UNCHECKED
                     | CSHARPTOKEN.UNSAFE
                     | CSHARPTOKEN.USING
                     | CSHARPTOKEN.VAR
                     | CSHARPTOKEN.VIRTUAL
                     | CSHARPTOKEN.VOID
                     | CSHARPTOKEN.VOLATILE
                     | CSHARPTOKEN.WHILE
                     | CSHARPTOKEN.ALIAS
                     | CSHARPTOKEN.GLOBAL
                     | CSHARPTOKEN.FIELD
                     | CSHARPTOKEN.METHOD
                     | CSHARPTOKEN.RELATIONAL_KEYWORD
                     | CSHARPTOKEN.ACCESSOR_KEYWORD
                     | CSHARPTOKEN.CALLING_CONVENTION
                     | CSHARPTOKEN.PARAMETER_MODIFIER
                     | CSHARPTOKEN.FROM
                     | CSHARPTOKEN.JOIN
                     | CSHARPTOKEN.ON
                     | CSHARPTOKEN.EQUALS
                     | CSHARPTOKEN.ASCENDING
                     | CSHARPTOKEN.DEASCENDING
                     | CSHARPTOKEN.GROUP
                     | CSHARPTOKEN.BY
                     | CSHARPTOKEN.INTO
                     | CSHARPTOKEN.LET
                     | CSHARPTOKEN.ORDERBY
                     | CSHARPTOKEN.SELECT
                     | CSHARPTOKEN.NAMEOF
                     | CSHARPTOKEN.NOTNULL
                     | CSHARPTOKEN.UNMANAGED
                     | CSHARPTOKEN.WHEN
                     | CSHARPTOKEN.YIELD
                     | CSHARPTOKEN.WHERE
                     | CSHARPTOKEN.RECORD
                     | CSHARPTOKEN.TRY
                     | CSHARPTOKEN.PARTIAL
                     | CSHARPTOKEN.REQUIRED
                     | CSHARPTOKEN.PROPERTY
                     | CSHARPTOKEN.PARAM
                     | CSHARPTOKEN.TYPE
                     | CSHARPTOKEN.MANAGED
                     | CSHARPTOKEN.DISCARD
                     | CSHARPTOKEN.NULLABLE
                     | CSHARPTOKEN.ASSEMBLY
                     | CSHARPTOKEN.MODULE
                     | CSHARPTOKEN.WITH
                     | CSHARPTOKEN.HIDDEN => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.PREDEFINED_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.TRUE
                     | CSHARPTOKEN.FALSE
                     | CSHARPTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.PREPROCESSOR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.DOUBLE_QUOTED_STRING
                     | CSHARPTOKEN.SINGLE_QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case CSHARPTOKEN.IDENTIFIER
                     | CSHARPTOKEN.WHITESPACE
                     | CSHARPTOKEN.SEMICOLON
                     | CSHARPTOKEN.COMMA
                     | CSHARPTOKEN.DOT
                     | CSHARPTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}