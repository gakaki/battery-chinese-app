package com.alibaba.sdk.android.feedback.xblink.c;

import com.alibaba.sdk.android.feedback.xblink.webview.HybridPlusWebView;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class a implements Runnable {
    private j a;
    private Map b;
    private int c;
    private String d;
    private byte[] e;

    public a(String str, j jVar, Map map, String str2, int i, boolean z) {
        this.c = i;
        this.a = jVar;
        if (map != null) {
            this.b = new HashMap(map);
        }
        this.d = str2;
    }

    public void a() {
    }

    public synchronized void a(j jVar) {
        this.a = jVar;
    }

    public void b() {
        Map map = this.b;
        if (map != null) {
            map.clear();
        }
    }

    @Override // java.lang.Runnable
    public void run() {
        h hVar = new h(this.d);
        hVar.a(this.b);
        hVar.a(false);
        i iVarA = new c().a(hVar);
        this.e = iVarA.c();
        synchronized (this) {
            if (this.a != null) {
                Map mapB = iVarA.b();
                mapB.put("url", this.d);
                mapB.put("response-code", iVarA.a() + "");
                mapB.put(HybridPlusWebView.HTTPSVERIFYERROR, hVar.i());
                String str = (String) mapB.get("content-type");
                if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
                    com.alibaba.sdk.android.feedback.xblink.i.g.a("HtmlDownloader", "http charset:" + str);
                }
                String strA = com.alibaba.sdk.android.feedback.xblink.i.a.a(str);
                if (strA == null) {
                    strA = "utf-8";
                    if (com.alibaba.sdk.android.feedback.xblink.i.g.a()) {
                        com.alibaba.sdk.android.feedback.xblink.i.g.a("HtmlDownloader", "default charset:utf-8");
                    }
                }
                mapB.put(HybridPlusWebView.CHARSET, strA);
                this.a.callback(this.e, mapB, this.c);
                this.b = null;
                this.a = null;
            }
        }
    }
}
