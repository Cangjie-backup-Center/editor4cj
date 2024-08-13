/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_perl.lexer

internal import editorkit.language_base.processor.LanguageProcessor
internal import editorkit.language_base.common.getLanguageFromStr
internal import editorkit.language_base.common.getProcessedContent
internal import editorkit.language_base.model.TokenInfo
internal import editorkit.treesitter.Node
internal import editorkit.treesitter.Parser

public class PerlProcessor <: LanguageProcessor {
    private var tokenList = ArrayList<TokenInfo<PERLTOKEN>>()
    private let methodArray = ["call_expression", "function_definition", "method_invocation"]
    // such as: class name TYPE_IDENTIFIER
    private let typeArray = ["hash_variable", "array_variable"]
    private let leafNodeTypes = ["comments", "scalar_variable", "special_scalar_variable", "string_single_quoted", "string_double_quoted", "word_list_qw", "string_q_quoted", 
    "string_qq_quoted", "command_qx_quoted", "backtick_quoted", "heredoc_initializer", "pod_statement"]
    private var typeTokenArray = ArrayList<String>()
    private var methodTokenArray = ArrayList<String>()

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

        var tsType = getPerlTokenFromStr(nodeType, nameStr)
        match(parent) {
            case Some(pNode) => let pNodeIsMissing: Bool = pNode.isMissing()
                                if (!pNodeIsMissing) {
                                    if (methodArray.contains(pNode.getNodeType().toString()) && nodeType == "identifier") {
                                        tsType = PERLTOKEN.FUNCTION
                                    } else if (pNode.getNodeType().toString() == "variable_declaration" && typeArray.contains(nodeType)) {
                                        tsType = PERLTOKEN.TYPE_IDENTIFIER
                                    } else if (pNode.getNodeType().toString() == "package_name" && nodeType == "identifier") {
                                        tsType = PERLTOKEN.TYPE_IDENTIFIER
                                    }
                                }
            case None => "none"
        }

        if (printPerlTOKEN(tsType) == "TYPE_IDENTIFIER") {
            this.typeTokenArray.append(nameStr)
        } else if (this.typeTokenArray.contains(nameStr)) {
            tsType = PERLTOKEN.TYPE_IDENTIFIER
        }

        if (printPerlTOKEN(tsType) == "FUNCTION") {
            this.methodTokenArray.append(nameStr)
        } else if (this.methodTokenArray.contains(nameStr)) {
            tsType = PERLTOKEN.FUNCTION
        }

        if (nameStr == "die") {
            tsType = PERLTOKEN.KEYWORD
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
            let language = getLanguageFromStr("Perl")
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