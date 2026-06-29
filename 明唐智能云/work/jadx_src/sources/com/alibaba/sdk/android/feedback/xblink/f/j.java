package com.alibaba.sdk.android.feedback.xblink.f;

import android.content.Context;
import android.content.Intent;
import com.alibaba.sdk.android.feedback.xblink.webview.XBHybridWebView;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class j {
    private Context a;
    private XBHybridWebView b;
    private Map c = new HashMap();

    public j(Context context, XBHybridWebView xBHybridWebView) {
        this.a = null;
        this.b = null;
        this.a = context;
        this.b = xBHybridWebView;
    }

    public synchronized Object a(String str) {
        a aVarA;
        Object obj = this.c.get(str);
        if (obj != null || (aVarA = k.a(str, this.a, this.b)) == null) {
            return obj;
        }
        this.c.put(str, aVarA);
        return aVarA;
    }

    public synchronized void a() {
        for (Object obj : this.c.values()) {
            if (obj instanceof a) {
                ((a) obj).a();
            }
        }
    }

    public synchronized void a(int i, int i2, Intent intent) {
        for (Object obj : this.c.values()) {
            if (obj instanceof a) {
                ((a) obj).a(i, i2, intent);
            }
        }
    }

    public synchronized void a(String str, Object obj) {
        this.c.put(str, obj);
    }

    public synchronized void b() {
        for (Object obj : this.c.values()) {
            if (obj instanceof a) {
                ((a) obj).b();
            }
        }
    }

    public synchronized void c() {
        for (Object obj : this.c.values()) {
            if (obj instanceof a) {
                ((a) obj).c();
            }
        }
    }
}
