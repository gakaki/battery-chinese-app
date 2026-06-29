package com.amap.api.maps.offlinemap;

import android.content.res.Configuration;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import com.amap.api.col.p1093sl.C0626ez;
import com.amap.api.col.p1093sl.C0630fc;
import com.amap.api.col.p1093sl.ViewOnTouchListenerC0628fa;
import com.amap.api.offlineservice.AMapPermissionActivity;
import com.amap.api.offlineservice.AbstractC0931a;

/* JADX INFO: loaded from: classes.dex */
public class OfflineMapActivity extends AMapPermissionActivity implements View.OnClickListener {

    /* JADX INFO: renamed from: a */
    private static int f3094a;

    /* JADX INFO: renamed from: b */
    private AbstractC0931a f3095b;

    /* JADX INFO: renamed from: c */
    private C0626ez f3096c;

    /* JADX INFO: renamed from: d */
    private C0626ez[] f3097d = new C0626ez[32];

    /* JADX INFO: renamed from: e */
    private int f3098e = -1;

    /* JADX INFO: renamed from: f */
    private ViewOnTouchListenerC0628fa f3099f;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        try {
            super.onCreate(bundle);
            getWindow().setSoftInputMode(32);
            getWindow().setFormat(-3);
            requestWindowFeature(1);
            C0630fc.m1812a(getApplicationContext());
            this.f3098e = -1;
            f3094a = 0;
            m3932b(new C0626ez());
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public void showScr() {
        try {
            setContentView(this.f3095b.mo1802d());
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3930a(C0626ez c0626ez) {
        try {
            AbstractC0931a abstractC0931a = this.f3095b;
            if (abstractC0931a != null) {
                abstractC0931a.mo1803e();
                this.f3095b = null;
            }
            AbstractC0931a abstractC0931aM3933c = m3933c(c0626ez);
            this.f3095b = abstractC0931aM3933c;
            if (abstractC0931aM3933c != null) {
                this.f3096c = c0626ez;
                abstractC0931aM3933c.m3957a(this);
                this.f3095b.m3956a();
                this.f3095b.mo1800b();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: b */
    private void m3932b(C0626ez c0626ez) {
        try {
            f3094a++;
            m3930a(c0626ez);
            int i = (this.f3098e + 1) % 32;
            this.f3098e = i;
            this.f3097d[i] = c0626ez;
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    private AbstractC0931a m3933c(C0626ez c0626ez) {
        try {
            if (c0626ez.f964a != 1) {
                return null;
            }
            if (this.f3099f == null) {
                this.f3099f = new ViewOnTouchListenerC0628fa();
            }
            return this.f3099f;
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    @Override // android.app.Activity
    protected void onStart() {
        try {
            super.onStart();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.offlineservice.AMapPermissionActivity, android.app.Activity
    protected void onResume() {
        try {
            super.onResume();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        try {
            super.onPause();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // android.app.Activity
    protected void onStop() {
        try {
            super.onStop();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        try {
            super.onConfigurationChanged(configuration);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public void closeScr() {
        try {
            if (m3931a((Bundle) null)) {
                return;
            }
            AbstractC0931a abstractC0931a = this.f3095b;
            if (abstractC0931a != null) {
                abstractC0931a.mo1803e();
            }
            finish();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public void closeScr(Bundle bundle) {
        try {
            if (m3931a(bundle)) {
                return;
            }
            AbstractC0931a abstractC0931a = this.f3095b;
            if (abstractC0931a != null) {
                abstractC0931a.mo1803e();
            }
            finish();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m3931a(Bundle bundle) {
        try {
            int i = f3094a;
            if ((i != 1 || this.f3095b == null) && i > 1) {
                f3094a = i - 1;
                int i2 = (this.f3098e + 31) % 32;
                this.f3098e = i2;
                C0626ez c0626ez = this.f3097d[i2];
                c0626ez.f965b = bundle;
                m3930a(c0626ez);
                return true;
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return false;
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        try {
            super.onDestroy();
            AbstractC0931a abstractC0931a = this.f3095b;
            if (abstractC0931a != null) {
                abstractC0931a.mo1803e();
                this.f3095b = null;
            }
            this.f3096c = null;
            this.f3097d = null;
            ViewOnTouchListenerC0628fa viewOnTouchListenerC0628fa = this.f3099f;
            if (viewOnTouchListenerC0628fa != null) {
                viewOnTouchListenerC0628fa.mo1803e();
                this.f3099f = null;
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        try {
            AbstractC0931a abstractC0931a = this.f3095b;
            if (abstractC0931a != null) {
                abstractC0931a.mo1797a(view);
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i == 4) {
            try {
                AbstractC0931a abstractC0931a = this.f3095b;
                if (abstractC0931a != null && !abstractC0931a.mo1801c()) {
                    return true;
                }
                if (m3931a((Bundle) null)) {
                    return false;
                }
                if (keyEvent == null) {
                    if (f3094a == 1) {
                        finish();
                    }
                    return false;
                }
                this.f3098e = -1;
                f3094a = 0;
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return super.onKeyDown(i, keyEvent);
    }
}
