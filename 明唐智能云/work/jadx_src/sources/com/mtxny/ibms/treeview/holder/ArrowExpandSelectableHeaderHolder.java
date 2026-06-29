package com.mtxny.ibms.treeview.holder;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.TextView;
import com.github.johnkil.print.PrintView;
import com.mtxny.ibms.R;
import com.mtxny.ibms.bean.LeftMenuBean;
import com.mtxny.ibms.treeview.holder.IconTreeItemHolder;
import com.mtxny.ibms.treeview.model.TreeNode;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public class ArrowExpandSelectableHeaderHolder extends TreeNode.BaseNodeViewHolder<IconTreeItemHolder.IconTreeItem> {
    private PrintView arrowView;
    private CheckBox nodeSelector;
    private TextView tvValue;

    public ArrowExpandSelectableHeaderHolder(Context context) {
        super(context);
    }

    @Override // com.mtxny.ibms.treeview.model.TreeNode.BaseNodeViewHolder
    public View createNodeView(final TreeNode treeNode, IconTreeItemHolder.IconTreeItem iconTreeItem) {
        View viewInflate = LayoutInflater.from(this.context).inflate(R.layout.layout_selectable_header, (ViewGroup) null, false);
        TextView textView = (TextView) viewInflate.findViewById(R.id.node_value);
        this.tvValue = textView;
        textView.setText(iconTreeItem.text);
        LeftMenuBean.DataBean dataBean = (LeftMenuBean.DataBean) iconTreeItem.obj;
        if (dataBean.getType().equals("operator")) {
            iconTreeItem.icon = R.string.ic_people;
        } else if (dataBean.getType().equals("manufacturer")) {
            iconTreeItem.icon = R.string.ic_hotel;
        } else if (dataBean.getType().equals("store")) {
            iconTreeItem.icon = R.string.ic_home;
        }
        PrintView printView = (PrintView) viewInflate.findViewById(R.id.icon);
        if (iconTreeItem.icon != 0) {
            printView.setIconText(this.context.getResources().getString(iconTreeItem.icon));
        } else {
            printView.setVisibility(8);
        }
        PrintView printView2 = (PrintView) viewInflate.findViewById(R.id.arrow_icon);
        this.arrowView = printView2;
        printView2.setPadding(10, 10, 0, 10);
        if (treeNode.isLeaf()) {
            this.arrowView.setVisibility(4);
        }
        this.arrowView.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.treeview.holder.ArrowExpandSelectableHeaderHolder.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ArrowExpandSelectableHeaderHolder.this.tView.toggleNode(treeNode);
            }
        });
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.node_selector);
        this.nodeSelector = checkBox;
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.mtxny.ibms.treeview.holder.ArrowExpandSelectableHeaderHolder.2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                treeNode.setSelected(z);
                Iterator<TreeNode> it = treeNode.getChildren().iterator();
                while (it.hasNext()) {
                    ArrowExpandSelectableHeaderHolder.this.getTreeView().selectNode(it.next(), z);
                }
            }
        });
        this.nodeSelector.setChecked(treeNode.isSelected());
        return viewInflate;
    }

    @Override // com.mtxny.ibms.treeview.model.TreeNode.BaseNodeViewHolder
    public void toggle(boolean z) {
        this.arrowView.setIconText(this.context.getResources().getString(z ? R.string.ic_keyboard_arrow_down : R.string.ic_keyboard_arrow_right));
    }

    @Override // com.mtxny.ibms.treeview.model.TreeNode.BaseNodeViewHolder
    public void toggleSelectionMode(boolean z) {
        this.nodeSelector.setVisibility(z ? 0 : 8);
        this.nodeSelector.setChecked(this.mNode.isSelected());
    }

    public TextView getTextView() {
        return this.tvValue;
    }
}
