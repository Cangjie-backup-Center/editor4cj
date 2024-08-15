/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_html.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class HtmlStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let htmlProcessor = HtmlProcessor()
        htmlProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = htmlProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case HTMLTOKEN.XML_TAG_NAME
                    | HTMLTOKEN.XML_DOCTYPE
                    | HTMLTOKEN.XML_KEYWORD => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                               syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.XML_ATTR_NAME => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.ATTR_NAME, tokenInfo.getStart(), tokenInfo.getEnd())
                                               syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.XML_TAG => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TAG, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.XML_SYMBOL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TYPE, tokenInfo.getStart(), tokenInfo.getEnd())
                                          syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.QUOTED_STRING => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.STRING, tokenInfo.getStart(), tokenInfo.getEnd())
                                                syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.XML_ATTRIBUTE_VALUE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.ATTR_VALUE, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.TEXT
                    | HTMLTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.XML_COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
                case HTMLTOKEN.RAW_TEXT_SCRIPT
                    | HTMLTOKEN.RAW_TEXT_STYLE=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.TAG_NAME, tokenInfo.getStart(), tokenInfo.getEnd())
                                                    syntaxHighlightResults.append(syntaxHighlightResult)
            }
        }

        return syntaxHighlightResults
    }
}