package com.alipay.sdk.app;

import android.app.Activity;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import com.alipay.sdk.m.b0.c;
import com.alipay.sdk.m.l.b;
import com.alipay.sdk.m.l.d;
import com.alipay.sdk.m.w.a;
import com.alipay.sdk.m.y.f;
import com.alipay.sdk.m.y.o;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class H5PayActivity extends Activity {
    public c a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f267c;
    public String d;
    public String e;
    public boolean f;
    public String g;
    public String h = null;
    public WeakReference<a> i;

    public void a() {
        Object obj = PayTask.h;
        synchronized (obj) {
            try {
                obj.notify();
            } catch (Exception unused) {
            }
        }
    }

    public final void b() {
        try {
            super.requestWindowFeature(1);
            getWindow().addFlags(8192);
        } catch (Throwable th) {
            f.a(th);
        }
    }

    @Override // android.app.Activity
    public void finish() {
        a();
        super.finish();
    }

    @Override // android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 1010) {
            d.a((a) o.a(this.i), i, i2, intent);
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        c cVar = this.a;
        if (cVar == null) {
            finish();
            return;
        }
        if (cVar.a()) {
            cVar.b();
            return;
        }
        if (!cVar.b()) {
            super.onBackPressed();
        }
        b.a(b.a());
        finish();
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        b();
        super.onCreate(bundle);
        try {
            a aVarA = a.C0037a.a(getIntent());
            if (aVarA == null) {
                finish();
                return;
            }
            this.i = new WeakReference<>(aVarA);
            if (com.alipay.sdk.m.o.b.i().A()) {
                setRequestedOrientation(3);
            } else {
                setRequestedOrientation(1);
            }
            try {
                Bundle extras = getIntent().getExtras();
                String string = extras.getString("url", null);
                this.b = string;
                if (!o.f(string)) {
                    finish();
                    return;
                }
                this.d = extras.getString("cookie", null);
                this.f267c = extras.getString("method", null);
                this.e = extras.getString("title", null);
                this.g = extras.getString("version", c.f280c);
                this.f = extras.getBoolean("backisexit", false);
                this.h = extras.getString("cashierBizData", "");
                try {
                    com.alipay.sdk.m.b0.d dVar = new com.alipay.sdk.m.b0.d(this, aVarA, this.g);
                    setContentView(dVar);
                    dVar.a(this.e, this.f267c, this.f);
                    dVar.setCashierBizData(this.h);
                    dVar.a(this.b, this.d);
                    dVar.a(this.b);
                    this.a = dVar;
                } catch (Throwable th) {
                    com.alipay.sdk.m.m.a.a(aVarA, com.alipay.sdk.m.m.b.l, "GetInstalledAppEx", th);
                    finish();
                }
            } catch (Exception unused) {
                finish();
            }
        } catch (Exception unused2) {
            finish();
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        c cVar = this.a;
        if (cVar != null) {
            cVar.c();
        }
    }

    @Override // android.app.Activity
    public void setRequestedOrientation(int i) {
        try {
            super.setRequestedOrientation(i);
        } catch (Throwable th) {
            try {
                com.alipay.sdk.m.m.a.a((a) o.a(this.i), com.alipay.sdk.m.m.b.l, com.alipay.sdk.m.m.b.B, th);
            } catch (Throwable unused) {
            }
        }
    }
}
