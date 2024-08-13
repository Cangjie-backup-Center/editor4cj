/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objc

internal import editorkit.language_base.Language
internal import editorkit.language_objc.lexer.ObjCStyler

public class ObjCLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): ObjCStyler {
        ObjCStyler(this.languageName)
    }
}