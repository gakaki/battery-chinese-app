package com.amap.api.col.p1093sl;

import android.content.Context;
import android.graphics.Color;
import android.os.Handler;
import android.os.Message;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.offlinemap.DownloadProgressView;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapManager;
import com.amap.api.maps.offlinemap.OfflineMapStatus;
import uni.UNI064073C.C3448R;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ey */
/* JADX INFO: compiled from: OfflineChild.java */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnClickListenerC0625ey implements View.OnClickListener {

    /* JADX INFO: renamed from: b */
    private Context f952b;

    /* JADX INFO: renamed from: c */
    private TextView f953c;

    /* JADX INFO: renamed from: d */
    private TextView f954d;

    /* JADX INFO: renamed from: e */
    private ImageView f955e;

    /* JADX INFO: renamed from: f */
    private TextView f956f;

    /* JADX INFO: renamed from: g */
    private OfflineMapManager f957g;

    /* JADX INFO: renamed from: h */
    private OfflineMapCity f958h;

    /* JADX INFO: renamed from: k */
    private View f961k;

    /* JADX INFO: renamed from: l */
    private DownloadProgressView f962l;

    /* JADX INFO: renamed from: a */
    private int f951a = 0;

    /* JADX INFO: renamed from: i */
    private boolean f959i = false;

    /* JADX INFO: renamed from: j */
    private Handler f960j = new Handler() { // from class: com.amap.api.col.3sl.ey.1
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            super.handleMessage(message);
            try {
                ViewOnClickListenerC0625ey.this.m1768a(message.arg1, message.arg2);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    };

    /* JADX INFO: renamed from: a */
    public final View m1782a() {
        return this.f961k;
    }

    /* JADX INFO: renamed from: a */
    public final void m1783a(int i) {
        this.f951a = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m1768a(int i, int i2) throws Exception {
        if (this.f951a == 2 && i2 > 3 && i2 < 100) {
            this.f962l.setVisibility(0);
            this.f962l.setProgress(i2);
        } else {
            this.f962l.setVisibility(8);
        }
        if (i == -1) {
            m1775f();
            return;
        }
        if (i == 0) {
            if (this.f951a == 1) {
                this.f955e.setVisibility(8);
                this.f956f.setText("下载中");
                this.f956f.setTextColor(Color.parseColor("#4287ff"));
                return;
            }
            m1779j();
            return;
        }
        if (i == 1) {
            m1778i();
            return;
        }
        if (i == 2) {
            m1774e();
            return;
        }
        if (i == 3) {
            m1776g();
            return;
        }
        if (i == 4) {
            m1777h();
            return;
        }
        if (i == 6) {
            m1772c();
        } else {
            if (i != 7) {
                switch (i) {
                    case 101:
                    case 102:
                    case OfflineMapStatus.EXCEPTION_SDCARD /* 103 */:
                        m1775f();
                        break;
                }
                return;
            }
            m1773d();
        }
    }

    public ViewOnClickListenerC0625ey(Context context, OfflineMapManager offlineMapManager) {
        this.f952b = context;
        m1770b();
        this.f957g = offlineMapManager;
    }

    /* JADX INFO: renamed from: b */
    private void m1770b() {
        View viewM1810a = C0630fc.m1810a(this.f952b, C3448R.bool.abc_config_actionMenuItemAllCaps);
        this.f961k = viewM1810a;
        this.f962l = (DownloadProgressView) viewM1810a.findViewById(C3448R.id.accessibility_custom_action_17);
        this.f953c = (TextView) this.f961k.findViewById(C3448R.id.accessibility_custom_action_12);
        this.f954d = (TextView) this.f961k.findViewById(C3448R.id.accessibility_custom_action_16);
        this.f955e = (ImageView) this.f961k.findViewById(C3448R.id.accessibility_custom_action_15);
        this.f956f = (TextView) this.f961k.findViewById(C3448R.id.accessibility_custom_action_14);
        this.f955e.setOnClickListener(this);
    }

    /* JADX INFO: renamed from: a */
    public final void m1784a(OfflineMapCity offlineMapCity) {
        if (offlineMapCity != null) {
            this.f958h = offlineMapCity;
            this.f953c.setText(offlineMapCity.getCity());
            double size = offlineMapCity.getSize();
            Double.isNaN(size);
            double d = (int) (((size / 1024.0d) / 1024.0d) * 100.0d);
            Double.isNaN(d);
            this.f954d.setText(String.valueOf(d / 100.0d) + " M");
            m1771b(this.f958h.getState(), this.f958h.getcompleteCode());
        }
    }

    /* JADX INFO: renamed from: b */
    private void m1771b(int i, int i2) {
        OfflineMapCity offlineMapCity = this.f958h;
        if (offlineMapCity != null) {
            offlineMapCity.setState(i);
            this.f958h.setCompleteCode(i2);
        }
        Message message = new Message();
        message.arg1 = i;
        message.arg2 = i2;
        this.f960j.sendMessage(message);
    }

    /* JADX INFO: renamed from: c */
    private void m1772c() {
        this.f956f.setVisibility(8);
        this.f955e.setVisibility(0);
        this.f955e.setImageResource(C3448R.attr.actionBarPopupTheme);
    }

    /* JADX INFO: renamed from: d */
    private void m1773d() {
        this.f956f.setVisibility(0);
        this.f955e.setVisibility(0);
        this.f955e.setImageResource(C3448R.attr.actionBarPopupTheme);
        this.f956f.setText("已下载-有更新");
    }

    /* JADX INFO: renamed from: e */
    private void m1774e() {
        if (this.f951a == 1) {
            this.f955e.setVisibility(8);
            this.f956f.setVisibility(0);
            this.f956f.setText("等待中");
            this.f956f.setTextColor(Color.parseColor("#4287ff"));
            return;
        }
        this.f956f.setVisibility(0);
        this.f955e.setVisibility(8);
        this.f956f.setTextColor(Color.parseColor("#4287ff"));
        this.f956f.setText("等待中");
    }

    /* JADX INFO: renamed from: f */
    private void m1775f() {
        this.f956f.setVisibility(0);
        this.f955e.setVisibility(8);
        this.f956f.setTextColor(-65536);
        this.f956f.setText("下载出现异常");
    }

    /* JADX INFO: renamed from: g */
    private void m1776g() {
        this.f956f.setVisibility(0);
        this.f955e.setVisibility(8);
        this.f956f.setTextColor(-7829368);
        this.f956f.setText("暂停");
    }

    /* JADX INFO: renamed from: h */
    private void m1777h() {
        this.f956f.setVisibility(0);
        this.f955e.setVisibility(8);
        this.f956f.setText("已下载");
        this.f956f.setTextColor(Color.parseColor("#898989"));
    }

    /* JADX INFO: renamed from: i */
    private void m1778i() {
        if (this.f951a == 1) {
            return;
        }
        this.f956f.setVisibility(0);
        this.f955e.setVisibility(8);
        this.f956f.setText("解压中");
        this.f956f.setTextColor(Color.parseColor("#898989"));
    }

    /* JADX INFO: renamed from: j */
    private void m1779j() {
        if (this.f958h == null) {
            return;
        }
        this.f956f.setVisibility(0);
        this.f956f.setText("下载中");
        this.f955e.setVisibility(8);
        this.f956f.setTextColor(Color.parseColor("#4287ff"));
    }

    /* JADX INFO: renamed from: k */
    private synchronized void m1780k() {
        this.f957g.pause();
        this.f957g.restart();
    }

    /* JADX INFO: renamed from: l */
    private synchronized boolean m1781l() {
        try {
            this.f957g.downloadByCityName(this.f958h.getCity());
        } catch (AMapException e) {
            e.printStackTrace();
            Toast.makeText(this.f952b, e.getErrorMessage(), 0).show();
            return false;
        }
        return true;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        try {
            if (!C0598dy.m1570d(this.f952b)) {
                Toast.makeText(this.f952b, "无网络连接", 0).show();
                return;
            }
            OfflineMapCity offlineMapCity = this.f958h;
            if (offlineMapCity != null) {
                int state = offlineMapCity.getState();
                this.f958h.getcompleteCode();
                if (state == 0) {
                    m1780k();
                    m1776g();
                } else {
                    if (state == 1 || state == 4) {
                        return;
                    }
                    if (m1781l()) {
                        m1774e();
                    } else {
                        m1775f();
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
