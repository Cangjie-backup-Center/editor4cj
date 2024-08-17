/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.treesitter

public class Tree {
    private var tree: CPointer<Unit>

    public init() {
        this.tree = CPointer<Unit>()
    }

    public init(tree: CPointer<Unit>) {
        this.tree = tree
    }

    public func isNull() {
        if (this.tree.isNull()) {
            return true
        }
        return false
    }

    public func setTree(tree: CPointer<Unit>) {
        if(!isNull()) {
            cjtsTreeDelete(this.tree)
        }
        this.tree = tree
    }

    public func getRootNode(): Node {
        let node = cjtsTreeRootNode(this.tree)
        Node(node)
    }

    public func clone(): CPointer<Unit> {
        cjtsTreeCopy(this.tree)
    }

    public func getTree() {
        tree
    }

    public func close() {
        if(!isNull()) {
            cjtsTreeDelete(this.tree)
        }
    }
}