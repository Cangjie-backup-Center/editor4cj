/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.processor

internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Tree
internal import editorkit.treesitter.Parser
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent

public abstract class LanguageProcessor {

    public func pushTokenList(source: String, node: Node, parent: Option<Node>): Unit

    public func getTokenInfoList(source: String, node: Node, parent: Option<Node>): Unit

    public func execute(spansValue: String, oldTree: Tree, languageName: String): Bool {
        try {
            let parser = Parser()
            let language = getLanguageFromStr(languageName)
            parser.setLanguage(language)
            let pContent = getProcessedContent(spansValue)
            var tree: Tree
            if (oldTree.isNull()) {
                tree = parser.parseString(pContent)
            } else {
                tree = parser.parseStringWithOldtree(pContent, oldTree)
            }
            let rootNode: Node = tree.getRootNode()
            getTokenInfoList(pContent, rootNode, Option<Node>.None)
            oldTree.setTree(tree.clone())
            tree.close()
            parser.close()
            return true
        } catch (e: Exception) {
            return false
        }
    }
}