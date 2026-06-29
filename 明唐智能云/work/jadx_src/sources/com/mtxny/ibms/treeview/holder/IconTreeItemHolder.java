package com.mtxny.ibms.treeview.holder;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.github.johnkil.print.PrintView;
import com.mtxny.ibms.R;
import com.mtxny.ibms.treeview.model.TreeNode;

/* JADX INFO: loaded from: classes2.dex */
public class IconTreeItemHolder extends TreeNode.BaseNodeViewHolder<IconTreeItem> {
    private PrintView arrowView;
    private TextView tvValue;

    public IconTreeItemHolder(Context context) {
        super(context);
    }

    @Override // com.mtxny.ibms.treeview.model.TreeNode.BaseNodeViewHolder
    public View createNodeView(final TreeNode treeNode, IconTreeItem iconTreeItem) {
        View viewInflate = LayoutInflater.from(this.context).inflate(R.layout.layout_icon_node, (ViewGroup) null, false);
        TextView textView = (TextView) viewInflate.findViewById(R.id.node_value);
        this.tvValue = textView;
        textView.setText(iconTreeItem.text);
        ((PrintView) viewInflate.findViewById(R.id.icon)).setIconText(this.context.getResources().getString(iconTreeItem.icon));
        this.arrowView = (PrintView) viewInflate.findViewById(R.id.arrow_icon);
        viewInflate.findViewById(R.id.btn_addFolder).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.treeview.holder.IconTreeItemHolder.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                IconTreeItemHolder.this.getTreeView().addNode(treeNode, new TreeNode(new IconTreeItem(R.string.ic_folder, "New Folder", null)));
            }
        });
        viewInflate.findViewById(R.id.btn_delete).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.treeview.holder.IconTreeItemHolder.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                IconTreeItemHolder.this.getTreeView().removeNode(treeNode);
            }
        });
        if (treeNode.getLevel() == 1) {
            viewInflate.findViewById(R.id.btn_delete).setVisibility(8);
        }
        return viewInflate;
    }

    @Override // com.mtxny.ibms.treeview.model.TreeNode.BaseNodeViewHolder
    public void toggle(boolean z) {
        this.arrowView.setIconText(this.context.getResources().getString(z ? R.string.ic_keyboard_arrow_down : R.string.ic_keyboard_arrow_right));
    }

    public static class IconTreeItem {
        public int icon;
        public Object obj;
        public String text;

        public IconTreeItem(int i, String str, Object obj) {
            this.icon = i;
            this.text = str;
            this.obj = obj;
        }
    }
}
