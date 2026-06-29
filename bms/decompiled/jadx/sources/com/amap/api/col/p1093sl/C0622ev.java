package com.amap.api.col.p1093sl;

import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.offlinemap.OfflineMapActivity;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapManager;
import java.util.ArrayList;
import java.util.List;
import uni.UNI064073C.C3448R;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ev */
/* JADX INFO: compiled from: SearchListAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0622ev extends BaseAdapter {

    /* JADX INFO: renamed from: a */
    private List<OfflineMapCity> f931a = new ArrayList();

    /* JADX INFO: renamed from: b */
    private OfflineMapManager f932b;

    /* JADX INFO: renamed from: c */
    private Activity f933c;

    /* JADX INFO: renamed from: a */
    public final void m1764a(List<OfflineMapCity> list) {
        this.f931a = list;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i) {
        return i;
    }

    public C0622ev(OfflineMapManager offlineMapManager, OfflineMapActivity offlineMapActivity) {
        this.f932b = offlineMapManager;
        this.f933c = offlineMapActivity;
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return this.f931a.size();
    }

    @Override // android.widget.Adapter
    public final Object getItem(int i) {
        return this.f931a.get(i);
    }

    /* JADX WARN: Removed duplicated region for block: B:28:0x00f4 A[Catch: Exception -> 0x0101, TRY_LEAVE, TryCatch #0 {Exception -> 0x0101, blocks: (B:2:0x0000, B:4:0x000a, B:6:0x004e, B:8:0x007d, B:21:0x00b1, B:23:0x00b5, B:24:0x00c0, B:25:0x00cd, B:26:0x00da, B:27:0x00e7, B:28:0x00f4, B:5:0x0048), top: B:33:0x0000 }] */
    @Override // android.widget.Adapter
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final View getView(int i, View view, ViewGroup viewGroup) {
        final a aVar;
        try {
            final OfflineMapCity offlineMapCity = this.f931a.get(i);
            if (view == null) {
                aVar = new a();
                view = C0630fc.m1810a(this.f933c, C3448R.bool.abc_config_actionMenuItemAllCaps);
                aVar.f937a = (TextView) view.findViewById(C3448R.id.accessibility_custom_action_12);
                aVar.f938b = (TextView) view.findViewById(C3448R.id.accessibility_custom_action_16);
                aVar.f939c = (TextView) view.findViewById(C3448R.id.accessibility_custom_action_14);
                aVar.f940d = (ImageView) view.findViewById(C3448R.id.accessibility_custom_action_15);
                view.setTag(aVar);
            } else {
                aVar = (a) view.getTag();
            }
            aVar.f940d.setOnClickListener(new View.OnClickListener() { // from class: com.amap.api.col.3sl.ev.1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    aVar.f940d.setVisibility(8);
                    aVar.f939c.setVisibility(0);
                    aVar.f939c.setText("下载中");
                    try {
                        C0622ev.this.f932b.downloadByCityName(offlineMapCity.getCity());
                    } catch (AMapException e) {
                        e.printStackTrace();
                    }
                }
            });
            aVar.f939c.setVisibility(0);
            aVar.f937a.setText(offlineMapCity.getCity());
            double size = offlineMapCity.getSize();
            Double.isNaN(size);
            double d = (int) (((size / 1024.0d) / 1024.0d) * 100.0d);
            Double.isNaN(d);
            double d2 = d / 100.0d;
            aVar.f938b.setText(String.valueOf(d2) + " M");
            int state = offlineMapCity.getState();
            if (state == -1) {
                aVar.f940d.setVisibility(8);
                aVar.f939c.setText("下载失败");
            } else if (state == 0 || state == 1) {
                aVar.f940d.setVisibility(8);
                aVar.f939c.setText("下载中");
            } else if (state == 2) {
                aVar.f940d.setVisibility(8);
                aVar.f939c.setText("等待下载");
            } else if (state == 3) {
                aVar.f940d.setVisibility(8);
                aVar.f939c.setText("暂停中");
            } else if (state == 4) {
                aVar.f940d.setVisibility(8);
                aVar.f939c.setText("已下载");
            } else if (state != 6) {
                switch (state) {
                }
            } else {
                aVar.f940d.setVisibility(0);
                aVar.f939c.setVisibility(8);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return view;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ev$a */
    /* JADX INFO: compiled from: SearchListAdapter.java */
    public final class a {

        /* JADX INFO: renamed from: a */
        public TextView f937a;

        /* JADX INFO: renamed from: b */
        public TextView f938b;

        /* JADX INFO: renamed from: c */
        public TextView f939c;

        /* JADX INFO: renamed from: d */
        public ImageView f940d;

        public a() {
        }
    }
}
