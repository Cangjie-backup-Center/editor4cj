/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objcpp.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class ObjCppStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let objcppProcessor = ObjCppProcessor()
        objcppProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = objcppProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case OBJCPPTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.TYPEDEF
                    | OBJCPPTOKEN.EXTERN
                    | OBJCPPTOKEN.STATIC
                    | OBJCPPTOKEN.AUTO
                    | OBJCPPTOKEN.REGISTER
                    | OBJCPPTOKEN.CONST
                    | OBJCPPTOKEN.VOLATILE
                    | OBJCPPTOKEN.RESTRICT
                    | OBJCPPTOKEN.ENUM
                    | OBJCPPTOKEN.STRUCT
                    | OBJCPPTOKEN.UNION
                    | OBJCPPTOKEN.IF
                    | OBJCPPTOKEN.ELSE
                    | OBJCPPTOKEN.SWITCH
                    | OBJCPPTOKEN.CASE
                    | OBJCPPTOKEN.DEFAULT
                    | OBJCPPTOKEN.WHILE
                    | OBJCPPTOKEN.DO
                    | OBJCPPTOKEN.FOR
                    | OBJCPPTOKEN.RETURN
                    | OBJCPPTOKEN.BREAK
                    | OBJCPPTOKEN.CONTINUE
                    | OBJCPPTOKEN.GOTO
                    | OBJCPPTOKEN.SIZEOF
                    | OBJCPPTOKEN.OPTIONAL
                    | OBJCPPTOKEN.REQUIRED
                    | OBJCPPTOKEN.TRY
                    | OBJCPPTOKEN.CATCH
                    | OBJCPPTOKEN.FINALLY
                    | OBJCPPTOKEN.THROW
                    | OBJCPPTOKEN.AUTORELEASEPOOL
                    | OBJCPPTOKEN.SYNCCHRONIZED
                    | OBJCPPTOKEN.NEW
                    | OBJCPPTOKEN.DELETE
                    | OBJCPPTOKEN.USING
                    | OBJCPPTOKEN.PROGRAMA => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.NOT
                    | OBJCPPTOKEN.TILDA
                    | OBJCPPTOKEN.MINUS
                    | OBJCPPTOKEN.PLUS
                    | OBJCPPTOKEN.MULT
                    | OBJCPPTOKEN.DIV
                    | OBJCPPTOKEN.MOD
                    | OBJCPPTOKEN.OROR
                    | OBJCPPTOKEN.ANDAND
                    | OBJCPPTOKEN.OR
                    | OBJCPPTOKEN.XOR
                    | OBJCPPTOKEN.AND
                    | OBJCPPTOKEN.EQEQ
                    | OBJCPPTOKEN.NOTEQ
                    | OBJCPPTOKEN.GT
                    | OBJCPPTOKEN.GTEQ
                    | OBJCPPTOKEN.LTEQ
                    | OBJCPPTOKEN.LT
                    | OBJCPPTOKEN.LTLT
                    | OBJCPPTOKEN.GTGT
                    | OBJCPPTOKEN.LBRACE
                    | OBJCPPTOKEN.RBRACE
                    | OBJCPPTOKEN.LBRACK
                    | OBJCPPTOKEN.RBRACK
                    | OBJCPPTOKEN.EQ
                    | OBJCPPTOKEN.MULTEQ
                    | OBJCPPTOKEN.DIVEQ
                    | OBJCPPTOKEN.MODEQ
                    | OBJCPPTOKEN.PLUSEQ
                    | OBJCPPTOKEN.MINUSEQ
                    | OBJCPPTOKEN.LTLTEQ
                    | OBJCPPTOKEN.GTGTEQ
                    | OBJCPPTOKEN.ANDEQ
                    | OBJCPPTOKEN.XOREQ
                    | OBJCPPTOKEN.OREQ
                    | OBJCPPTOKEN.MINUSMINUS
                    | OBJCPPTOKEN.PLUSPLUS
                    | OBJCPPTOKEN.LPAREN
                    | OBJCPPTOKEN.RPAREN
                    | OBJCPPTOKEN.COLON
                    | OBJCPPTOKEN.ARROW
                    | OBJCPPTOKEN.DOT_DOT_DOT
                    | OBJCPPTOKEN.AT
                    | OBJCPPTOKEN.DOT_MULT
                    | OBJCPPTOKEN.ARROW_MULT
                    | OBJCPPTOKEN.LPAREN_RPAREN
                    | OBJCPPTOKEN.LBRACK_RBRACK
                    | OBJCPPTOKEN.COLON_COLON
                    | OBJCPPTOKEN.LBRACK_LBRACK
                    | OBJCPPTOKEN.RBRACK_RBRACK
                    | OBJCPPTOKEN.SOR
                    | OBJCPPTOKEN.SAND
                    | OBJCPPTOKEN.SBITOR
                    | OBJCPPTOKEN.SXOR
                    | OBJCPPTOKEN.SBITAND
                    | OBJCPPTOKEN.SNOT_EQ
                    | OBJCPPTOKEN.SAND_EQ
                    | OBJCPPTOKEN.SOR_EQ
                    | OBJCPPTOKEN.SXOR_EQ
                    | OBJCPPTOKEN.SNOT
                    | OBJCPPTOKEN.THREE_WAY_COMPARE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.PREPROCESSOR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.PLATFORM_VERSION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TAG, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.PRIMITIVE_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.ENTITY_REF, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.TRUE
                     | OBJCPPTOKEN.FALSE
                     | OBJCPPTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCPPTOKEN.SEMICOLON
                     | OBJCPPTOKEN.COMMA
                     | OBJCPPTOKEN.DOT
                     | OBJCPPTOKEN.IDENTIFIER
                     | OBJCPPTOKEN.WHITESPACE
                     | OBJCPPTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}