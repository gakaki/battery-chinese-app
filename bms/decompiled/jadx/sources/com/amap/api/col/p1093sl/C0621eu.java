package com.amap.api.col.p1093sl;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ExpandableListView;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.amap.api.maps.offlinemap.OfflineMapManager;
import com.amap.api.maps.offlinemap.OfflineMapProvince;
import java.util.List;
import uni.UNI064073C.C3448R;

/* JADX INFO: renamed from: com.amap.api.col.3sl.eu */
/* JADX INFO: compiled from: OfflineListAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0621eu extends BaseExpandableListAdapter implements ExpandableListView.OnGroupCollapseListener, ExpandableListView.OnGroupExpandListener {

    /* JADX INFO: renamed from: a */
    private boolean[] f924a;

    /* JADX INFO: renamed from: b */
    private int f925b = -1;

    /* JADX INFO: renamed from: c */
    private List<OfflineMapProvince> f926c;

    /* JADX INFO: renamed from: d */
    private OfflineMapManager f927d;

    /* JADX INFO: renamed from: e */
    private Context f928e;

    @Override // android.widget.ExpandableListAdapter
    public final Object getChild(int i, int i2) {
        return null;
    }

    @Override // android.widget.ExpandableListAdapter
    public final long getChildId(int i, int i2) {
        return i2;
    }

    @Override // android.widget.ExpandableListAdapter
    public final long getGroupId(int i) {
        return i;
    }

    @Override // android.widget.ExpandableListAdapter
    public final boolean hasStableIds() {
        return true;
    }

    @Override // android.widget.ExpandableListAdapter
    public final boolean isChildSelectable(int i, int i2) {
        return true;
    }

    public C0621eu(List<OfflineMapProvince> list, OfflineMapManager offlineMapManager, Context context) {
        this.f926c = list;
        this.f927d = offlineMapManager;
        this.f928e = context;
        this.f924a = new boolean[list.size()];
    }

    @Override // android.widget.ExpandableListAdapter
    public final int getGroupCount() {
        int i = this.f925b;
        return i == -1 ? this.f926c.size() : i;
    }

    @Override // android.widget.ExpandableListAdapter
    public final Object getGroup(int i) {
        return this.f926c.get(i).getProvinceName();
    }

    @Override // android.widget.ExpandableListAdapter
    public final int getChildrenCount(int i) {
        if (m1760a(i)) {
            return this.f926c.get(i).getCityList().size();
        }
        return this.f926c.get(i).getCityList().size();
    }

    @Override // android.widget.ExpandableListAdapter
    public final View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = (RelativeLayout) C0630fc.m1810a(this.f928e, C3448R.bool.weex_is_right_to_left);
        }
        TextView textView = (TextView) view.findViewById(C3448R.id.accessibility_custom_action_18);
        ImageView imageView = (ImageView) view.findViewById(C3448R.id.accessibility_custom_action_19);
        textView.setText(this.f926c.get(i).getProvinceName());
        if (this.f924a[i]) {
            imageView.setImageDrawable(C0630fc.m1808a().getDrawable(C3448R.attr.actionBarStyle));
        } else {
            imageView.setImageDrawable(C0630fc.m1808a().getDrawable(C3448R.attr.actionBarTabBarStyle));
        }
        return view;
    }

    @Override // android.widget.ExpandableListAdapter
    public final View getChildView(int i, int i2, boolean z, View view, ViewGroup viewGroup) {
        a aVar;
        if (view != null) {
            aVar = (a) view.getTag();
        } else {
            aVar = new a();
            ViewOnClickListenerC0625ey viewOnClickListenerC0625ey = new ViewOnClickListenerC0625ey(this.f928e, this.f927d);
            viewOnClickListenerC0625ey.m1783a(1);
            View viewM1782a = viewOnClickListenerC0625ey.m1782a();
            aVar.f929a = viewOnClickListenerC0625ey;
            viewM1782a.setTag(aVar);
            view = viewM1782a;
        }
        aVar.f929a.m1784a(this.f926c.get(i).getCityList().get(i2));
        return view;
    }

    /* JADX INFO: renamed from: a */
    private boolean m1760a(int i) {
        return (i == 0 || i == getGroupCount() - 1) ? false : true;
    }

    /* JADX INFO: renamed from: a */
    public final void m1761a() {
        this.f925b = -1;
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: b */
    public final void m1762b() {
        this.f925b = 0;
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.eu$a */
    /* JADX INFO: compiled from: OfflineListAdapter.java */
    public final class a {

        /* JADX INFO: renamed from: a */
        public ViewOnClickListenerC0625ey f929a;

        public a() {
        }
    }

    @Override // android.widget.ExpandableListView.OnGroupCollapseListener
    public final void onGroupCollapse(int i) {
        this.f924a[i] = false;
    }

    @Override // android.widget.ExpandableListView.OnGroupExpandListener
    public final void onGroupExpand(int i) {
        this.f924a[i] = true;
    }
}
