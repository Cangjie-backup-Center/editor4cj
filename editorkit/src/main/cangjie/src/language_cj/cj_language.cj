/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cj

internal import editorkit.language_base.Language
internal import editorkit.language_cj.lexer.CJStyler

public class CJLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): CJStyler {
        return CJStyler(this.languageName)
    }
}