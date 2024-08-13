/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.processor

internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Tree

public abstract class LanguageProcessor {

    public func pushTokenList(source: String, node: Node, parent: Option<Node>): Unit

    public func getTokenInfoList(source: String, node: Node, parent: Option<Node>): Unit

    public func execute(spansValue: String, oldTree: Tree): Unit
}