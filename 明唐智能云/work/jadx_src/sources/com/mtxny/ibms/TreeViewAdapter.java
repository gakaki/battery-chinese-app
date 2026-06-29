package com.mtxny.ibms;

import android.graphics.Color;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.mtxny.ibms.util.DensityUtil;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class TreeViewAdapter extends BaseExpandableListAdapter {
    public static final int ItemHeight = 40;
    public static final int PaddingLeft = 20;
    private int myPaddingLeft;
    HomeBottomFragment2 parentContext;
    List<TreeNode> treeNodes = new ArrayList();

    public static class TreeNode {
        List<Object> childs = new ArrayList();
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

    public TreeViewAdapter(HomeBottomFragment2 homeBottomFragment2, int i) {
        this.myPaddingLeft = 0;
        this.parentContext = homeBottomFragment2;
        this.myPaddingLeft = i;
    }

    public List<TreeNode> GetTreeNode() {
        return this.treeNodes;
    }

    public void UpdateTreeNode(List<TreeNode> list) {
        this.treeNodes = list;
    }

    public void RemoveAll() {
        this.treeNodes.clear();
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getChild(int i, int i2) {
        return this.treeNodes.get(i).childs.get(i2);
    }

    @Override // android.widget.ExpandableListAdapter
    public int getChildrenCount(int i) {
        return this.treeNodes.get(i).childs.size();
    }

    @Override // android.widget.ExpandableListAdapter
    public View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        ChildViewHolder childViewHolder;
        if (view == null) {
            view = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.expand_chidren_item, viewGroup, false);
            childViewHolder = new ChildViewHolder();
            childViewHolder.child_tv = (TextView) view.findViewById(R.id.child_tv);
            childViewHolder.child_type_image = (ImageView) view.findViewById(R.id.child_type_image);
            view.setTag(childViewHolder);
            view.setPadding(DensityUtil.dip2px(this.parentContext.getContext(), 20.0f) * 2, 0, 0, 0);
        } else {
            childViewHolder = (ChildViewHolder) view.getTag();
        }
        childViewHolder.child_tv.setText(getChild(i, i2).toString().split(":")[0]);
        childViewHolder.child_tv.setTextColor(Color.parseColor("#FF333333"));
        childViewHolder.child_tv.setTextSize(15.0f);
        childViewHolder.child_tv.setLines(1);
        childViewHolder.child_tv.setEllipsize(TextUtils.TruncateAt.END);
        String str = getChild(i, i2).toString().split(":")[1];
        if (str.equals("operator")) {
            childViewHolder.child_type_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.type_operator));
        } else if (str.equals("manufacturer")) {
            childViewHolder.child_type_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.type_manufacturer));
        } else if (str.equals("store")) {
            childViewHolder.child_type_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.type_store));
        }
        return view;
    }

    @Override // android.widget.ExpandableListAdapter
    public View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        GroupViewHolder groupViewHolder;
        if (view == null) {
            view = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.expand_parent_item, viewGroup, false);
            groupViewHolder = new GroupViewHolder();
            groupViewHolder.parent_tv = (TextView) view.findViewById(R.id.parent_tv);
            groupViewHolder.parent_image = (ImageView) view.findViewById(R.id.parent_image);
            groupViewHolder.parent_type_image = (ImageView) view.findViewById(R.id.parent_type_image);
            view.setTag(groupViewHolder);
            view.setPadding(DensityUtil.dip2px(this.parentContext.getContext(), 20.0f), 0, 0, 0);
        } else {
            groupViewHolder = (GroupViewHolder) view.getTag();
        }
        groupViewHolder.parent_tv.setText(getGroup(i).toString().split(":")[0]);
        groupViewHolder.parent_tv.setTextColor(Color.parseColor("#FF333333"));
        groupViewHolder.parent_tv.setTextSize(15.0f);
        groupViewHolder.parent_tv.setLines(1);
        groupViewHolder.parent_tv.setEllipsize(TextUtils.TruncateAt.END);
        String str = getGroup(i).toString().split(":")[1];
        if (str.equals("operator")) {
            groupViewHolder.parent_type_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.type_operator));
        } else if (str.equals("manufacturer")) {
            groupViewHolder.parent_type_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.type_manufacturer));
        } else if (str.equals("store")) {
            groupViewHolder.parent_type_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.type_store));
        }
        if (z) {
            groupViewHolder.parent_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.expand_icon_right));
        } else {
            groupViewHolder.parent_image.setImageDrawable(ContextCompat.getDrawable(this.parentContext.getContext(), R.drawable.expand_icon_down));
        }
        groupViewHolder.parent_tv.setOnClickListener(new TextViewListener(i, this.parentContext));
        return view;
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getGroup(int i) {
        return this.treeNodes.get(i).parent;
    }

    @Override // android.widget.ExpandableListAdapter
    public int getGroupCount() {
        return this.treeNodes.size();
    }

    static class GroupViewHolder {
        ImageView parent_image;
        TextView parent_tv;
        ImageView parent_type_image;

        GroupViewHolder() {
        }
    }

    static class ChildViewHolder {
        TextView child_tv;
        ImageView child_type_image;

        ChildViewHolder() {
        }
    }

    class TextViewListener implements View.OnClickListener {
        private int groupPosition;
        private HomeBottomFragment2 mActivity;

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
        }

        public TextViewListener(int i, HomeBottomFragment2 homeBottomFragment2) {
            this.groupPosition = i;
            this.mActivity = homeBottomFragment2;
        }
    }
}
