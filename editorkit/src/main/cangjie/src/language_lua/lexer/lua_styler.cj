/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_lua.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class LuaStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let luaProcessor = LuaProcessor()
        luaProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = luaProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case LUATOKEN.NUMBER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.LT
                     | LUATOKEN.GT
                     | LUATOKEN.LTEQ
                     | LUATOKEN.GTEQ
                     | LUATOKEN.EQEQ
                     | LUATOKEN.TILDEEQ
                     | LUATOKEN.CONCAT
                     | LUATOKEN.EQ
                     | LUATOKEN.NOT_OPERATOR
                     | LUATOKEN.TILDE
                     | LUATOKEN.COLON
                     | LUATOKEN.PLUS
                     | LUATOKEN.MINUS
                     | LUATOKEN.MULT
                     | LUATOKEN.DIV
                     | LUATOKEN.OR_OPERATOR
                     | LUATOKEN.XOR
                     | LUATOKEN.MOD
                     | LUATOKEN.QUEST
                     | LUATOKEN.LPAREN
                     | LUATOKEN.RPAREN
                     | LUATOKEN.LBRACE
                     | LUATOKEN.RBRACE
                     | LUATOKEN.LBRACK
                     | LUATOKEN.RBRACK
                     | LUATOKEN.QUOTED => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.BREAK
                     | LUATOKEN.DO
                     | LUATOKEN.ELSE
                     | LUATOKEN.ELSEIF
                     | LUATOKEN.END
                     | LUATOKEN.FOR
                     | LUATOKEN.FUNCTION
                     | LUATOKEN.GOTO
                     | LUATOKEN.IF
                     | LUATOKEN.IN
                     | LUATOKEN.LOCAL
                     | LUATOKEN.NIL
                     | LUATOKEN.REPEAT
                     | LUATOKEN.RETURN
                     | LUATOKEN.THEN
                     | LUATOKEN.UNTIL
                     | LUATOKEN.WHILE
                     | LUATOKEN.AND
                     | LUATOKEN.OR
                     | LUATOKEN.NOT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.METHOD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.TRUE
                     | LUATOKEN.FALSE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.SEMICOLON
                     | LUATOKEN.COMMA
                     | LUATOKEN.DOT
                     | LUATOKEN.IDENTIFIER
                     | LUATOKEN.WHITESPACE
                     | LUATOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case LUATOKEN.EOF => break
            }
        }
        return syntaxHighlightResults
    }
}