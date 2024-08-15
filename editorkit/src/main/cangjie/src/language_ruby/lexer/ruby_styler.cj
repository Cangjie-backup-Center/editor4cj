/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_ruby.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class RubyStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let rubyProcessor = RubyProcessor()
        rubyProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = rubyProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case RUBYTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.LPAREN
                     | RUBYTOKEN.RPAREN
                     | RUBYTOKEN.LBRACE
                     | RUBYTOKEN.RBRACE
                     | RUBYTOKEN.LBRACK
                     | RUBYTOKEN.RBRACK
                     | RUBYTOKEN.PLUS
                     | RUBYTOKEN.MINUS
                     | RUBYTOKEN.MULT
                     | RUBYTOKEN.POW
                     | RUBYTOKEN.DIV
                     | RUBYTOKEN.MOD
                     | RUBYTOKEN.LT
                     | RUBYTOKEN.GT
                     | RUBYTOKEN.EQ
                     | RUBYTOKEN.LTLT
                     | RUBYTOKEN.GTGT
                     | RUBYTOKEN.XOR
                     | RUBYTOKEN.TILDE
                     | RUBYTOKEN.OR
                     | RUBYTOKEN.AND
                     | RUBYTOKEN.LTEQ
                     | RUBYTOKEN.GTEQ
                     | RUBYTOKEN.EQEQ
                     | RUBYTOKEN.NOTEQ
                     | RUBYTOKEN.LTGT
                     | RUBYTOKEN.COMMA
                     | RUBYTOKEN.COLON
                     | RUBYTOKEN.DOT
                     | RUBYTOKEN.RANGE
                     | RUBYTOKEN.BACKTICK
                     | RUBYTOKEN.SEMICOLON
                     | RUBYTOKEN.PLUSEQ
                     | RUBYTOKEN.MINUSEQ
                     | RUBYTOKEN.MULTEQ
                     | RUBYTOKEN.DIVEQ
                     | RUBYTOKEN.MODEQ
                     | RUBYTOKEN.ANDEQ
                     | RUBYTOKEN.OREQ
                     | RUBYTOKEN.XOREQ
                     | RUBYTOKEN.GTGTEQ
                     | RUBYTOKEN.LTLTEQ
                     | RUBYTOKEN.POWEQ
                     | RUBYTOKEN.ANDAND
                     | RUBYTOKEN.OROR
                     | RUBYTOKEN.NOT
                     | RUBYTOKEN.SEMICOLON
                     | RUBYTOKEN.COMMA
                     | RUBYTOKEN.DOT=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.IDENTIFIER
                    | RUBYTOKEN.WHITESPACE
                    | RUBYTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.ALIAS
                     | RUBYTOKEN.SUPER
                     | RUBYTOKEN.SELF
                     | RUBYTOKEN.UNDEF
                     | RUBYTOKEN.CLASS
                     | RUBYTOKEN.DEF
                     | RUBYTOKEN.END
                     | RUBYTOKEN.MODULE
                     | RUBYTOKEN.AND_KEYWORD
                     | RUBYTOKEN.BEGIN
                     | RUBYTOKEN.BREAK
                     | RUBYTOKEN.DO
                     | RUBYTOKEN.ENSURE
                     | RUBYTOKEN.FOR
                     | RUBYTOKEN.IN
                     | RUBYTOKEN.NEXT
                     | RUBYTOKEN.NOT_KEYWORD
                     | RUBYTOKEN.OR_KEYWORD
                     | RUBYTOKEN.REDO
                     | RUBYTOKEN.RESCUE
                     | RUBYTOKEN.RETRY
                     | RUBYTOKEN.YIELD
                     | RUBYTOKEN.UNLESS
                     | RUBYTOKEN.WHILE
                     | RUBYTOKEN.IF
                     | RUBYTOKEN.CASE
                     | RUBYTOKEN.WHEN
                     | RUBYTOKEN.THEN
                     | RUBYTOKEN.ELSE
                     | RUBYTOKEN.ELSIF
                     | RUBYTOKEN.UNTIL
                     | RUBYTOKEN.RETURN
                     | RUBYTOKEN.CONSTANT
                     | RUBYTOKEN.BLOCK => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.METHOD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN._ENCODING
                    | RUBYTOKEN._FILE
                    | RUBYTOKEN._LINE
                    | RUBYTOKEN.DEFINED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.PREPROCESSOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.INSTANCE_VARIABLE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.TRUE
                    | RUBYTOKEN.FALSE
                    | RUBYTOKEN.NIL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case RUBYTOKEN.EOF => break
            }
        }
        return syntaxHighlightResults
    }
}