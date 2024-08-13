/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_racket

internal import editorkit.language_base.Language
internal import editorkit.language_racket.lexer.RacketStyler

public class RacketLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): RacketStyler {
        RacketStyler(this.languageName)
    }
}