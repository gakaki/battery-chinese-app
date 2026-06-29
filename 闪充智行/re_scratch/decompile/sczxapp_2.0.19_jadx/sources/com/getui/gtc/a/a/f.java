package com.getui.gtc.a.a;

import android.net.Network;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import com.taobao.weex.common.WXRequest;
import io.dcloud.common.util.net.NetWork;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class f {
    public String a;
    public byte[] b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Network f471c;
    public boolean d;
    public e e;
    public boolean f;
    public boolean g;
    public int h;
    public int i;
    public boolean j;
    public boolean k;
    public boolean l;
    public boolean m;
    public HashMap<String, String> n;

    public f() {
        this.f471c = null;
        this.h = HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT;
        this.i = WXRequest.DEFAULT_TIMEOUT_MS;
        this.j = true;
        this.k = true;
        this.l = false;
        this.m = true;
        this.n = new HashMap<>();
    }

    public f(String str) {
        this.f471c = null;
        this.h = HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT;
        this.i = WXRequest.DEFAULT_TIMEOUT_MS;
        this.j = true;
        this.k = true;
        this.l = false;
        this.m = true;
        HashMap<String, String> map = new HashMap<>();
        this.n = map;
        this.a = str;
        map.put(NetWork.CONTENT_TYPE, "application/x-www-form-urlencoded");
    }

    public void a() {
    }

    public void a(int i) {
    }

    public void a(Map<String, List<String>> map, byte[] bArr) {
    }
}
