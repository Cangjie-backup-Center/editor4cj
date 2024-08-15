/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_perl.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class PerlStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let perlProcessor = PerlProcessor()
        perlProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = perlProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case PERLTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.QUANTIFIED_VARIABLES => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.VARIABLE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.IF
                    | PERLTOKEN.ELSIF
                    | PERLTOKEN.ELSE
                    | PERLTOKEN.UNLESS
                    | PERLTOKEN.WHILE
                    | PERLTOKEN.UNTIL
                    | PERLTOKEN.FOR
                    | PERLTOKEN.FOREACH
                    | PERLTOKEN.NEXT
                    | PERLTOKEN.LAST
                    | PERLTOKEN.REDO
                    | PERLTOKEN.PACKAGE
                    | PERLTOKEN.USE
                    | PERLTOKEN.REQUIRE
                    | PERLTOKEN.RETURN
                    | PERLTOKEN.GOTO
                    | PERLTOKEN.WHEN
                    | PERLTOKEN.CONTINUE
                    | PERLTOKEN.REGEX_OPTION
                    | PERLTOKEN.KEYWORD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.LPAREN
                    | PERLTOKEN.RPAREN
                    | PERLTOKEN.LTLT
                    | PERLTOKEN.DOT_DOT_DOT
                    | PERLTOKEN.ARROW
                    | PERLTOKEN.COLON
                    | PERLTOKEN.EQ
                    | PERLTOKEN.LBRACE
                    | PERLTOKEN.RBRACE
                    | PERLTOKEN.COLON_COLON
                    | PERLTOKEN.PLUSPLUS
                    | PERLTOKEN.MINUSMINUS
                    | PERLTOKEN.NOT
                    | PERLTOKEN.TILDA
                    | PERLTOKEN.PLUS
                    | PERLTOKEN.MINUS
                    | PERLTOKEN.MULT
                    | PERLTOKEN.DIV
                    | PERLTOKEN.MOD
                    | PERLTOKEN.GTGT
                    | PERLTOKEN.LT
                    | PERLTOKEN.GT
                    | PERLTOKEN.LTEQ
                    | PERLTOKEN.GTEQ
                    | PERLTOKEN.EQEQ
                    | PERLTOKEN.NOTEQ
                    | PERLTOKEN.THREE_WAY_COMPARE
                    | PERLTOKEN.AND
                    | PERLTOKEN.OR
                    | PERLTOKEN.XOR
                    | PERLTOKEN.ANDAND
                    | PERLTOKEN.OROR
                    | PERLTOKEN.PLUSEQ
                    | PERLTOKEN.MULTEQ
                    | PERLTOKEN.ANDEQ
                    | PERLTOKEN.LTLTEQ
                    | PERLTOKEN.MINUSEQ
                    | PERLTOKEN.DIVEQ
                    | PERLTOKEN.OREQ
                    | PERLTOKEN.GTGTEQ
                    | PERLTOKEN.MODEQ
                    | PERLTOKEN.XOREQ
                    | PERLTOKEN.LBRACK
                    | PERLTOKEN.RBRACK
                    | PERLTOKEN.AT
                    | PERLTOKEN.MULT_MULT
                    | PERLTOKEN.EQ_TILDA
                    | PERLTOKEN.NOT_TILDA
                    | PERLTOKEN.SMULT
                    | PERLTOKEN.DOT_DOT
                    | PERLTOKEN.MULT_MULT_EQ
                    | PERLTOKEN.AND_DOT_EQ
                    | PERLTOKEN.AND_AND_EQ
                    | PERLTOKEN.OR_DOT_EQ
                    | PERLTOKEN.OR_OR_EQ
                    | PERLTOKEN.DOT_EQ
                    | PERLTOKEN.XOR_DOT_EQ
                    | PERLTOKEN.SLASH_SLASH_EQ
                    | PERLTOKEN.SMULTI_EQ
                    | PERLTOKEN.MINUS_GT_LBRACE
                    | PERLTOKEN.MINUS_GT_LBRACK
                    | PERLTOKEN.DOLLAR
                    | PERLTOKEN.POUND
                    | PERLTOKEN.SOPERATOR
                    | PERLTOKEN.FAT_COMMA
                    | PERLTOKEN.TILDA_TILDA
                    | PERLTOKEN.SLASH_SLASH
                    | PERLTOKEN.QUEST => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.FUNCTION => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.PRIMITIVE_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                 syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.TYPE_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.ENTITY_REF, tokenInfo.getStart(), tokenInfo.getEnd())
                                                  syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.TRUE
                     | PERLTOKEN.FALSE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case PERLTOKEN.SEMICOLON
                     | PERLTOKEN.COMMA
                     | PERLTOKEN.DOT
                     | PERLTOKEN.IDENTIFIER
                     | PERLTOKEN.WHITESPACE
                     | PERLTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}