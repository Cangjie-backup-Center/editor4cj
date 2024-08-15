/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_rust.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class RustStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let RustProcessor = RustProcessor()
        RustProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = RustProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case RUSTTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                                   syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.AS
                     | RUSTTOKEN.BOX
                     | RUSTTOKEN.BREAK
                     | RUSTTOKEN.CONST
                     | RUSTTOKEN.CONTINUE
                     | RUSTTOKEN.CRATE
                     | RUSTTOKEN.DYN
                     | RUSTTOKEN.ELSE
                     | RUSTTOKEN.ENUM
                     | RUSTTOKEN.EXTERN
                     | RUSTTOKEN.FN
                     | RUSTTOKEN.FOR
                     | RUSTTOKEN.IF
                     | RUSTTOKEN.IMPL
                     | RUSTTOKEN.IN
                     | RUSTTOKEN.LET
                     | RUSTTOKEN.LOOP
                     | RUSTTOKEN.MACRO
                     | RUSTTOKEN.MATCH
                     | RUSTTOKEN.MOD
                     | RUSTTOKEN.MOVE
                     | RUSTTOKEN.MUT
                     | RUSTTOKEN.PUB
                     | RUSTTOKEN.REF
                     | RUSTTOKEN.RETURN
                     | RUSTTOKEN.CSELF
                     | RUSTTOKEN.SELF
                     | RUSTTOKEN.STATIC
                     | RUSTTOKEN.STRUCT
                     | RUSTTOKEN.SUPER
                     | RUSTTOKEN.TRAIT
                     | RUSTTOKEN.TYPE
                     | RUSTTOKEN.UNSAFE
                     | RUSTTOKEN.USE
                     | RUSTTOKEN.WHERE
                     | RUSTTOKEN.WHILE
                     | RUSTTOKEN.YIELD
                     | RUSTTOKEN.ASYNC
                     | RUSTTOKEN.AWAIT
                     | RUSTTOKEN.DEFAULT
                     | RUSTTOKEN.UNION
                     | RUSTTOKEN.TRY => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.LBRACE
                     | RUSTTOKEN.RBRACE
                     | RUSTTOKEN.LBRACK
                     | RUSTTOKEN.RBRACK
                     | RUSTTOKEN.LPAREN
                     | RUSTTOKEN.RPAREN
                     | RUSTTOKEN.ANDAND
                     | RUSTTOKEN.OROR
                     | RUSTTOKEN.LTLT
                     | RUSTTOKEN.GTGT
                     | RUSTTOKEN.LTLTEQ
                     | RUSTTOKEN.GTGTEQ
                     | RUSTTOKEN.GTEQ
                     | RUSTTOKEN.LTEQ
                     | RUSTTOKEN.DOUBLE_COLON
                     | RUSTTOKEN.COLON
                     | RUSTTOKEN.DOTDOT
                     | RUSTTOKEN.DOTDOTDOT
                     | RUSTTOKEN.DOTDOTEQ
                     | RUSTTOKEN.EQ
                     | RUSTTOKEN.EXCLEQ
                     | RUSTTOKEN.EQEQ
                     | RUSTTOKEN.EXCL
                     | RUSTTOKEN.PLUSEQ
                     | RUSTTOKEN.PLUS
                     | RUSTTOKEN.MINUSEQ
                     | RUSTTOKEN.MINUS
                     | RUSTTOKEN.SHA
                     | RUSTTOKEN.OREQ
                     | RUSTTOKEN.ANDEQ
                     | RUSTTOKEN.AND
                     | RUSTTOKEN.OR
                     | RUSTTOKEN.LT
                     | RUSTTOKEN.XOREQ
                     | RUSTTOKEN.XOR
                     | RUSTTOKEN.MULEQ
                     | RUSTTOKEN.MUL
                     | RUSTTOKEN.DIVEQ
                     | RUSTTOKEN.DIV
                     | RUSTTOKEN.REMEQ
                     | RUSTTOKEN.REM
                     | RUSTTOKEN.GT
                     | RUSTTOKEN.ARROW
                     | RUSTTOKEN.FAT_ARROW
                     | RUSTTOKEN.QUEST
                     | RUSTTOKEN.TILDE
                     | RUSTTOKEN.AT
                     | RUSTTOKEN.DOLLAR
                     | RUSTTOKEN.SINGLE_QUOTED
                     | RUSTTOKEN.UNDERLINE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                           syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.PRIMITIVE_TYPE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                      syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.TRUE
                     | RUSTTOKEN.FALSE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.LANG_CONST, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.DOUBLE_QUOTED_STRING
                     | RUSTTOKEN.SINGLE_QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.FUNCTION
                     | RUSTTOKEN.FIELD_IDENTIFIER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.METHOD, tokenInfo.getStart(), tokenInfo.getEnd())
                                             syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.LINE_COMMENT
                     | RUSTTOKEN.BLOCK_COMMENT
                     | RUSTTOKEN.SHEBANG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case RUSTTOKEN.IDENTIFIER
                     | RUSTTOKEN.WHITESPACE
                     | RUSTTOKEN.SEMICOLON
                     | RUSTTOKEN.COMMA
                     | RUSTTOKEN.DOT
                     | RUSTTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }
        return syntaxHighlightResults
    }
}