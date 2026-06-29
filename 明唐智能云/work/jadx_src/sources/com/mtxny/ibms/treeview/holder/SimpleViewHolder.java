package com.mtxny.ibms.treeview.holder;

import android.content.Context;
import android.view.View;
import android.widget.TextView;
import com.mtxny.ibms.treeview.model.TreeNode;

/* JADX INFO: loaded from: classes2.dex */
public class SimpleViewHolder extends TreeNode.BaseNodeViewHolder<Object> {
    @Override // com.mtxny.ibms.treeview.model.TreeNode.BaseNodeViewHolder
    public void toggle(boolean z) {
    }

    public SimpleViewHolder(Context context) {
        super(context);
    }

    @Override // com.mtxny.ibms.treeview.model.TreeNode.BaseNodeViewHolder
    public View createNodeView(TreeNode treeNode, Object obj) {
        TextView textView = new TextView(this.context);
        textView.setText(String.valueOf(obj));
        return textView;
    }
}
