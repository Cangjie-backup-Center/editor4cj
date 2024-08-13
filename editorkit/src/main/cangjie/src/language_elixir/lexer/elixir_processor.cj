/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_elixir.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class ElixirProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<ELIXIRTOKEN>>()
    private let leafNodeTypes = ["comment", "string", "charlist", "sigil"]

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

        var tsType = getElixirTokenFromStr(nodeType)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNodeIsMissing) {
                                    if (pNode.getNodeType().toString() == "call" && nodeType == "identifier") {
                                        tsType = ELIXIRTOKEN.METHOD
                                    } else if (pNode.getNodeType().toString() == "dot" && nodeType == "identifier") {
                                        if (Int64(endByte+1) < source.size && ["(", " "].contains(source[Int64(endByte)..Int64(endByte+1)])) {
                                            tsType = ELIXIRTOKEN.METHOD
                                        }
                                    }
                                }
            case None => "none"
        }
        if (this.tokenList.size > 0) {
            if (this.tokenList[this.tokenList.size-1].getName() == "defmodule") {
                tsType = ELIXIRTOKEN.ALIAS
            } else if (this.tokenList[this.tokenList.size-1].getName() == "@") {
                tsType = ELIXIRTOKEN.ANNOTATION
            } else if (this.tokenList[this.tokenList.size-1].getName() == "def") {
                tsType = ELIXIRTOKEN.METHOD
            }
        }

        if (ELIXIR_KEY_ARRAY.contains(nameStr)) {
            tsType = ELIXIRTOKEN.OTHER_KEY
        } else if (PREDEFINED_ARRAY.contains(nameStr)) {
            tsType = ELIXIRTOKEN.PREDEFINED
        }

        let token = TokenInfo(startByte, endByte, nameStr, tsType)
        this.tokenList.append(token)

    }

    public override func getTokenInfoList(source: String, node: Node, parent: Option<Node>): Unit {
        if (node.isNull()) {
            return
        }

        if (!node.isMissing()) {
            if (leafNodeTypes.contains(node.getNodeType().toString())) {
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
            let language = getLanguageFromStr("Elixir")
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