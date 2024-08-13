/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_kotlin

internal import editorkit.language_base.Language
internal import editorkit.language_kotlin.lexer.KotlinStyler

public class KotlinLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): KotlinStyler {
        return KotlinStyler(this.languageName)
    }
}