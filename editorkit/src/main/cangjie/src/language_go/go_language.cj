/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_go

internal import editorkit.language_base.Language
internal import editorkit.language_go.lexer.GoStyler

public class GoLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): GoStyler {
        return GoStyler(this.languageName)
    }
}