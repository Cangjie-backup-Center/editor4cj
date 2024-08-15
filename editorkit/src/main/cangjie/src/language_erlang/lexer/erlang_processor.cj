/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_erlang.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class ErlangProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<ERLANGTOKEN>>()
    private let methodNodeArray = ["function_clause", "call", "spec", "remote", "fa"]
    private let typeNodeArray = ["remote_module", "record_decl", "module_attribute", "behaviour_attribute", "export_attribute", "import_attribute", "export_type_attribute",
                                "optional_callbacks_attribute", "compile_options_attribute", "feature_attribute", "file_attribute", "deprecated_attribute"]
    private let keyNodeArray = ["guard_clause", "attr_name", "type_name", "clause_body"]
    private let leafNodeTypes = ["comment"]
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

        var tsType = getErlangTokenFromStr(nodeType, nameStr)
        if (nameStr != "case") {
            match(parent) {
                case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                    if (!pNodeIsMissing) {
                                        if (methodNodeArray.contains(pNode.getNodeType().toString()) && nodeType == "atom") {
                                            tsType = ERLANGTOKEN.METHOD
                                        } else if (typeNodeArray.contains(pNode.getNodeType().toString()) && nodeType == "atom") {
                                            tsType = ERLANGTOKEN.TYPE_IDENTIFIER
                                        } else if (keyNodeArray.contains(pNode.getNodeType().toString()) && nodeType == "atom") {
                                            tsType = ERLANGTOKEN.OTHER_KEY
                                        }
                                    }
                case None => "none"
            }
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

    public func lexer(spansValue: String, oldTree: Tree, languageName: String): Unit {
        this.tokenList.clear()
        if (!super.execute(spansValue, oldTree, languageName)) {
            this.tokenList.clear()
        }
    }
}