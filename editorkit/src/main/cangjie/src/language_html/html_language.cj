/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_html

internal import editorkit.language_base.Language
internal import editorkit.language_html.lexer.HtmlStyler

public class HtmlLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): HtmlStyler {
        HtmlStyler(this.languageName)
    }
}