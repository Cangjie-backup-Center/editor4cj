/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base

internal import editorkit.language_base.styler.LanguageStyler

public interface Language {
    func getStyler(): LanguageStyler
}



