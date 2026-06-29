package com.mtxny.ibms;

import android.graphics.Color;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.BaseExpandableListAdapter;
import android.widget.ExpandableListView;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.mtxny.ibms.TreeViewAdapter;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class SuperTreeViewAdapter extends BaseExpandableListAdapter {
    private HomeBottomFragment2 parentContext;
    private ExpandableListView.OnChildClickListener stvClickEvent;
    private List<SuperTreeNode> superTreeNodes = new ArrayList();

    public static class SuperTreeNode {
        List<TreeViewAdapter.TreeNode> childs = new ArrayList();
        Object parent;
    }

    @Override // android.widget.ExpandableListAdapter
    public long getChildId(int i, int i2) {
        return i2;
    }

    @Override // android.widget.ExpandableListAdapter
    public long getGroupId(int i) {
        return i;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean hasStableIds() {
        return true;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean isChildSelectable(int i, int i2) {
        return true;
    }

    public SuperTreeViewAdapter(HomeBottomFragment2 homeBottomFragment2, ExpandableListView.OnChildClickListener onChildClickListener) {
        this.parentContext = homeBottomFragment2;
        this.stvClickEvent = onChildClickListener;
    }

    public List<SuperTreeNode> GetTreeNode() {
        return this.superTreeNodes;
    }

    public void UpdateTreeNode(List<SuperTreeNode> list) {
        this.superTreeNodes = list;
    }

    public void RemoveAll() {
        this.superTreeNodes.clear();
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getChild(int i, int i2) {
        return this.superTreeNodes.get(i).childs.get(i2);
    }

    @Override // android.widget.ExpandableListAdapter
    public int getChildrenCount(int i) {
        return this.superTreeNodes.get(i).childs.size();
    }

    public ExpandableListView getExpandableListView() {
        AbsListView.LayoutParams layoutParams = new AbsListView.LayoutParams(-1, 40);
        ExpandableListView expandableListView = new ExpandableListView(this.parentContext.getContext());
        expandableListView.setLayoutParams(layoutParams);
        return expandableListView;
    }

    @Override // android.widget.ExpandableListAdapter
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        final ExpandableListView expandableListView = getExpandableListView();
        TreeViewAdapter treeViewAdapter = new TreeViewAdapter(this.parentContext, 0);
        List<TreeViewAdapter.TreeNode> listGetTreeNode = treeViewAdapter.GetTreeNode();
        final TreeViewAdapter.TreeNode treeNode = (TreeViewAdapter.TreeNode) getChild(i, i2);
        listGetTreeNode.add(treeNode);
        treeViewAdapter.UpdateTreeNode(listGetTreeNode);
        expandableListView.setAdapter(treeViewAdapter);
        expandableListView.setOnChildClickListener(this.stvClickEvent);
        expandableListView.setOnGroupExpandListener(new ExpandableListView.OnGroupExpandListener() { // from class: com.mtxny.ibms.SuperTreeViewAdapter.1
            @Override // android.widget.ExpandableListView.OnGroupExpandListener
            public void onGroupExpand(int i3) {
                expandableListView.setLayoutParams(new AbsListView.LayoutParams(-1, ((treeNode.childs.size() + 1) * 40) + 10));
            }
        });
        expandableListView.setOnGroupCollapseListener(new ExpandableListView.OnGroupCollapseListener() { // from class: com.mtxny.ibms.SuperTreeViewAdapter.2
            @Override // android.widget.ExpandableListView.OnGroupCollapseListener
            public void onGroupCollapse(int i3) {
                expandableListView.setLayoutParams(new AbsListView.LayoutParams(-1, 40));
            }
        });
        expandableListView.setPadding(20, 0, 0, 0);
        return expandableListView;
    }

    @Override // android.widget.ExpandableListAdapter
    public View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        TreeViewAdapter.GroupViewHolder groupViewHolder;
        if (view == null) {
            view = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.expand_parent_item, viewGroup, false);
            groupViewHolder = new TreeViewAdapter.GroupViewHolder();
            groupViewHolder.parent_tv = (TextView) view.findViewById(R.id.parent_tv);
            groupViewHolder.parent_image = (ImageView) view.findViewById(R.id.parent_image);
            view.setTag(groupViewHolder);
            view.setPadding(100, 0, 0, 0);
        } else {
            groupViewHolder = (TreeViewAdapter.GroupViewHolder) view.getTag();
        }
        groupViewHolder.parent_tv.setText(getGroup(i).toString());
        groupViewHolder.parent_tv.setTextColor(Color.parseColor("#FF333333"));
        groupViewHolder.parent_tv.setTextSize(15.0f);
        groupViewHolder.parent_tv.setLines(1);
        groupViewHolder.parent_tv.setEllipsize(TextUtils.TruncateAt.END);
        if (z) {
            groupViewHolder.parent_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.expand_icon_down));
        } else {
            groupViewHolder.parent_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.expand_icon_right));
        }
        return view;
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getGroup(int i) {
        return this.superTreeNodes.get(i).parent;
    }

    @Override // android.widget.ExpandableListAdapter
    public int getGroupCount() {
        return this.superTreeNodes.size();
    }
}
