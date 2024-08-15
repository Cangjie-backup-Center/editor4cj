/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objc.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class ObjCStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let objcProcessor = ObjCProcessor()
        objcProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = objcProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case OBJCTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.TYPEDEF
                    | OBJCTOKEN.EXTERN
                    | OBJCTOKEN.STATIC
                    | OBJCTOKEN.AUTO
                    | OBJCTOKEN.REGISTER
                    | OBJCTOKEN.CONST
                    | OBJCTOKEN.VOLATILE
                    | OBJCTOKEN.RESTRICT
                    | OBJCTOKEN.ENUM
                    | OBJCTOKEN.STRUCT
                    | OBJCTOKEN.UNION
                    | OBJCTOKEN.IF
                    | OBJCTOKEN.ELSE
                    | OBJCTOKEN.SWITCH
                    | OBJCTOKEN.CASE
                    | OBJCTOKEN.DEFAULT
                    | OBJCTOKEN.WHILE
                    | OBJCTOKEN.DO
                    | OBJCTOKEN.FOR
                    | OBJCTOKEN.RETURN
                    | OBJCTOKEN.BREAK
                    | OBJCTOKEN.CONTINUE
                    | OBJCTOKEN.GOTO
                    | OBJCTOKEN.SIZEOF
                    | OBJCTOKEN.OPTIONAL
                    | OBJCTOKEN.REQUIRED
                    | OBJCTOKEN.TRY
                    | OBJCTOKEN.CATCH
                    | OBJCTOKEN.FINALLY
                    | OBJCTOKEN.THROW
                    | OBJCTOKEN.AUTORELEASEPOOL
                    | OBJCTOKEN.SYNCCHRONIZED
                    | OBJCTOKEN.IMPORT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.PRIMITIVE_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.ENTITY_REF, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.PLATFORM_VERSION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TAG, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.TRUE
                     | OBJCTOKEN.FALSE
                     | OBJCTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.NOT
                    | OBJCTOKEN.TILDA
                    | OBJCTOKEN.MINUS
                    | OBJCTOKEN.PLUS
                    | OBJCTOKEN.MULT
                    | OBJCTOKEN.DIV
                    | OBJCTOKEN.MOD
                    | OBJCTOKEN.OROR
                    | OBJCTOKEN.ANDAND
                    | OBJCTOKEN.OR
                    | OBJCTOKEN.XOR
                    | OBJCTOKEN.AND
                    | OBJCTOKEN.EQEQ
                    | OBJCTOKEN.NOTEQ
                    | OBJCTOKEN.GT
                    | OBJCTOKEN.GTEQ
                    | OBJCTOKEN.LTEQ
                    | OBJCTOKEN.LT
                    | OBJCTOKEN.LTLT
                    | OBJCTOKEN.GTGT
                    | OBJCTOKEN.LBRACE
                    | OBJCTOKEN.RBRACE
                    | OBJCTOKEN.LBRACK
                    | OBJCTOKEN.RBRACK
                    | OBJCTOKEN.EQ
                    | OBJCTOKEN.MULTEQ
                    | OBJCTOKEN.DIVEQ
                    | OBJCTOKEN.MODEQ
                    | OBJCTOKEN.PLUSEQ
                    | OBJCTOKEN.MINUSEQ
                    | OBJCTOKEN.LTLTEQ
                    | OBJCTOKEN.GTGTEQ
                    | OBJCTOKEN.ANDEQ
                    | OBJCTOKEN.XOREQ
                    | OBJCTOKEN.OREQ
                    | OBJCTOKEN.MINUSMINUS
                    | OBJCTOKEN.PLUSPLUS
                    | OBJCTOKEN.LPAREN
                    | OBJCTOKEN.RPAREN
                    | OBJCTOKEN.COLON
                    | OBJCTOKEN.ARROW
                    | OBJCTOKEN.DOT_DOT_DOT
                    | OBJCTOKEN.AT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.PREPROCESSOR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case OBJCTOKEN.IDENTIFIER
                     | OBJCTOKEN.SEMICOLON
                     | OBJCTOKEN.COMMA
                     | OBJCTOKEN.DOT
                     | OBJCTOKEN.WHITESPACE
                     | OBJCTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}