/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_r

internal import editorkit.language_base.Language
internal import editorkit.language_r.lexer.RStyler

public class RLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): RStyler {
        RStyler(this.languageName)
    }
}