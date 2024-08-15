/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_c.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class CStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let cProcessor = CProcessor()
        cProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = cProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case CTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.TRIGRAPH
                    | CTOKEN.EQ
                    | CTOKEN.PLUS
                    | CTOKEN.MINUS
                    | CTOKEN.MULT
                    | CTOKEN.DIV
                    | CTOKEN.MOD
                    | CTOKEN.TILDA
                    | CTOKEN.LT
                    | CTOKEN.GT
                    | CTOKEN.LTLT
                    | CTOKEN.GTGT
                    | CTOKEN.EQEQ
                    | CTOKEN.PLUSEQ
                    | CTOKEN.MINUSEQ
                    | CTOKEN.MULTEQ
                    | CTOKEN.DIVEQ
                    | CTOKEN.MODEQ
                    | CTOKEN.ANDEQ
                    | CTOKEN.OREQ
                    | CTOKEN.XOREQ
                    | CTOKEN.GTEQ
                    | CTOKEN.LTEQ
                    | CTOKEN.NOTEQ
                    | CTOKEN.GTGTEQ
                    | CTOKEN.LTLTEQ
                    | CTOKEN.XOR
                    | CTOKEN.AND
                    | CTOKEN.ANDAND
                    | CTOKEN.OR
                    | CTOKEN.OROR
                    | CTOKEN.QUEST
                    | CTOKEN.COLON
                    | CTOKEN.NOT
                    | CTOKEN.PLUSPLUS
                    | CTOKEN.MINUSMINUS
                    | CTOKEN.LPAREN
                    | CTOKEN.RPAREN
                    | CTOKEN.LBRACE
                    | CTOKEN.RBRACE
                    | CTOKEN.LBRACK
                    | CTOKEN.RBRACK
                    | CTOKEN.LBRACK_LBRACK
                    | CTOKEN.RBRACK_RBRACK => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.SEMICOLON
                    | CTOKEN.COMMA
                    | CTOKEN.DOT
                    | CTOKEN.IDENTIFIER
                    | CTOKEN.WHITESPACE
                    | CTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.AUTO
                    | CTOKEN.BREAK
                    | CTOKEN.CASE
                    | CTOKEN.CONST
                    | CTOKEN.CONTINUE
                    | CTOKEN.DEFAULT
                    | CTOKEN.DO
                    | CTOKEN.ELSE
                    | CTOKEN.ENUM
                    | CTOKEN.EXTERN
                    | CTOKEN.FOR
                    | CTOKEN.GOTO
                    | CTOKEN.IF
                    | CTOKEN.REGISTER
                    | CTOKEN.SIZEOF
                    | CTOKEN.STATIC
                    | CTOKEN.STRUCT
                    | CTOKEN.SWITCH
                    | CTOKEN.TYPEDEF
                    | CTOKEN.UNION
                    | CTOKEN.VOLATILE
                    | CTOKEN.WHILE
                    | CTOKEN.RETURN
                    | CTOKEN.RESTRICT
                    | CTOKEN.ASM => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.PRIMITIVE_TYPE
                    | CTOKEN.TYPE_IDENTIFIER
                    | CTOKEN.LONG
                    | CTOKEN.SHORT
                    | CTOKEN.SIGNED
                    | CTOKEN.UNSIGNED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.TRUE
                    | CTOKEN.FALSE
                    | CTOKEN.NULL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.__DATE__
                    | CTOKEN.__TIME__
                    | CTOKEN.__FILE__
                    | CTOKEN.__LINE__
                    | CTOKEN.__STDC__
                    | CTOKEN.PREPROCESSOR => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case CTOKEN.EOF | CTOKEN.NONE => break
            }
        }
        return syntaxHighlightResults
    }
}