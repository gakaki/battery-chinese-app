package com.amap.api.col.p1093sl;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseExpandableListAdapter;
import android.widget.ExpandableListView;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapManager;
import com.amap.api.maps.offlinemap.OfflineMapProvince;
import java.util.ArrayList;
import java.util.List;
import uni.UNI064073C.C3448R;

/* JADX INFO: renamed from: com.amap.api.col.3sl.et */
/* JADX INFO: compiled from: OfflineDownloadedAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0620et extends BaseExpandableListAdapter implements ExpandableListView.OnGroupCollapseListener, ExpandableListView.OnGroupExpandListener {

    /* JADX INFO: renamed from: b */
    private boolean[] f914b;

    /* JADX INFO: renamed from: c */
    private Context f915c;

    /* JADX INFO: renamed from: d */
    private ViewOnClickListenerC0625ey f916d;

    /* JADX INFO: renamed from: f */
    private ViewOnTouchListenerC0628fa f918f;

    /* JADX INFO: renamed from: g */
    private OfflineMapManager f919g;

    /* JADX INFO: renamed from: e */
    private List<OfflineMapProvince> f917e = new ArrayList();

    /* JADX INFO: renamed from: a */
    List<OfflineMapProvince> f913a = new ArrayList();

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
        return false;
    }

    @Override // android.widget.ExpandableListAdapter
    public final boolean isChildSelectable(int i, int i2) {
        return true;
    }

    public C0620et(Context context, ViewOnTouchListenerC0628fa viewOnTouchListenerC0628fa, OfflineMapManager offlineMapManager, List<OfflineMapProvince> list) {
        this.f915c = context;
        this.f918f = viewOnTouchListenerC0628fa;
        this.f919g = offlineMapManager;
        if (list != null && list.size() > 0) {
            this.f917e.clear();
            this.f917e.addAll(list);
            for (OfflineMapProvince offlineMapProvince : this.f917e) {
                if (offlineMapProvince != null && offlineMapProvince.getDownloadedCityList().size() > 0) {
                    this.f913a.add(offlineMapProvince);
                }
            }
        }
        this.f914b = new boolean[this.f913a.size()];
    }

    /* JADX INFO: renamed from: a */
    public final void m1758a() {
        for (OfflineMapProvince offlineMapProvince : this.f917e) {
            if (offlineMapProvince.getDownloadedCityList().size() > 0 && !this.f913a.contains(offlineMapProvince)) {
                this.f913a.add(offlineMapProvince);
            }
        }
        this.f914b = new boolean[this.f913a.size()];
        notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: b */
    public final void m1759b() {
        try {
            for (int size = this.f913a.size(); size > 0; size--) {
                OfflineMapProvince offlineMapProvince = this.f913a.get(size - 1);
                if (offlineMapProvince.getDownloadedCityList().size() == 0) {
                    this.f913a.remove(offlineMapProvince);
                }
            }
            this.f914b = new boolean[this.f913a.size()];
            notifyDataSetChanged();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // android.widget.ExpandableListAdapter
    public final int getGroupCount() {
        return this.f913a.size();
    }

    @Override // android.widget.ExpandableListAdapter
    public final int getChildrenCount(int i) {
        return this.f913a.get(i).getDownloadedCityList().size();
    }

    @Override // android.widget.ExpandableListAdapter
    public final Object getGroup(int i) {
        return this.f913a.get(i).getProvinceName();
    }

    @Override // android.widget.ExpandableListAdapter
    public final Object getChild(int i, int i2) {
        return this.f913a.get(i).getDownloadedCityList().get(i2);
    }

    @Override // android.widget.ExpandableListAdapter
    public final View getGroupView(int i, boolean z, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = (RelativeLayout) C0630fc.m1810a(this.f915c, C3448R.bool.weex_is_right_to_left);
        }
        TextView textView = (TextView) view.findViewById(C3448R.id.accessibility_custom_action_18);
        ImageView imageView = (ImageView) view.findViewById(C3448R.id.accessibility_custom_action_19);
        textView.setText(this.f913a.get(i).getProvinceName());
        if (this.f914b[i]) {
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
            ViewOnClickListenerC0625ey viewOnClickListenerC0625ey = new ViewOnClickListenerC0625ey(this.f915c, this.f919g);
            this.f916d = viewOnClickListenerC0625ey;
            viewOnClickListenerC0625ey.m1783a(2);
            view = this.f916d.m1782a();
            aVar.f922a = this.f916d;
            view.setTag(aVar);
        }
        OfflineMapProvince offlineMapProvince = this.f913a.get(i);
        if (i2 < offlineMapProvince.getDownloadedCityList().size()) {
            final OfflineMapCity offlineMapCity = offlineMapProvince.getDownloadedCityList().get(i2);
            aVar.f922a.m1784a(offlineMapCity);
            view.setOnClickListener(new View.OnClickListener() { // from class: com.amap.api.col.3sl.et.1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    C0620et.this.f918f.m1798a(offlineMapCity);
                }
            });
        }
        return view;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.et$a */
    /* JADX INFO: compiled from: OfflineDownloadedAdapter.java */
    public final class a {

        /* JADX INFO: renamed from: a */
        public ViewOnClickListenerC0625ey f922a;

        public a() {
        }
    }

    @Override // android.widget.ExpandableListView.OnGroupCollapseListener
    public final void onGroupCollapse(int i) {
        this.f914b[i] = false;
    }

    @Override // android.widget.ExpandableListView.OnGroupExpandListener
    public final void onGroupExpand(int i) {
        this.f914b[i] = true;
    }
}
