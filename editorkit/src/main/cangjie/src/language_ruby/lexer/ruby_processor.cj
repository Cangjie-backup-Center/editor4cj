/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_ruby.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class RubyProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<RUBYTOKEN>>()
    private let methodList = ["method"]
    private let leafNodeList = ["string", "comment"]

    public func getTokenList() {
        this.tokenList
    }

    public func pushTokenList(source: String, node: Node, parent: Option<Node>): Unit {
        let nodeType = node.getNodeType().toString()
        let startByte = UIntNative(node.getStartByte())
        let endByte = UIntNative(node.getEndByte())
        let nameStr = source[Int64(startByte)..Int64(endByte)]

        if (endByte - startByte > 0 && nameStr == "\n") {
            return
        }

        var tsType = getRubyTOKENFromStr(nodeType)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNode.hasError() && !pNodeIsMissing) {
                                    if (pNode.getNodeType().toString() == "method" && nodeType == "identifier") {
                                        tsType = RUBYTOKEN.METHOD
                                    } else if (pNode.getNodeType().toString() == "call" && nodeType == "identifier") {
                                        let specificMethodArray = ["(", " "]
                                        if (specificMethodArray.contains(source[Int64(endByte)..Int64(endByte+1)])) {
                                            tsType = RUBYTOKEN.METHOD
                                        } else if (startByte >= 1 && source[Int64(startByte-1)..Int64(startByte)] == ".") {
                                            tsType = RUBYTOKEN.METHOD
                                        }
                                    }
                                    if (pNode.getNodeType().toString() == "block_parameters" && nodeType == "identifier") {
                                        tsType = RUBYTOKEN.BLOCK
                                    }
                                }
            case None => "none"
        }
        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)
    }

    public override func getTokenInfoList(source: String, node: Node, parent: Option<Node>): Unit {
        if (node.isNull()) {
            return
        }

        if (!node.isMissing()) {
            if (leafNodeList.contains(node.getNodeType().toString())) {
                pushTokenList(source, node, parent)
                return
            }
        }

        var count: UInt32 = node.getChildCount()
        if (count == 0) {
            let leafIsMissing: Bool = node.isMissing()
            if (!node.hasError() && !leafIsMissing) {
                pushTokenList(source, node, parent)
            }
            return
        }

        for (i in 0..count) {
            var child: Node = node.getChild(i)
            getTokenInfoList(source, child, node)
        }
    }

    public func execute(spansValue: String, oldTree: Tree): Unit {
        try {
            let parser = Parser()
            let language = getLanguageFromStr("Ruby")
            parser.setLanguage(language)
            let pContent = getProcessedContent(spansValue)
            var tree: Tree
            if (oldTree.isNull()) {
                tree = parser.parseString(pContent)
            } else {
                tree = parser.parseStringWithOldtree(pContent, oldTree)
            }
            let rootNode: Node = tree.getRootNode()

            this.tokenList.clear()
            getTokenInfoList(pContent, rootNode, Option<Node>.None)
            oldTree.setTree(tree.clone())
            tree.close()
            parser.close()
        } catch (e: Exception) {
            this.tokenList.clear()
        }
    }
}