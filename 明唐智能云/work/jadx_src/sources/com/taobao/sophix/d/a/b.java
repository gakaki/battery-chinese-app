package com.taobao.sophix.d.a;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: Sophix */
/* JADX INFO: loaded from: classes2.dex */
public class b implements c {
    private HttpURLConnection a;

    @Override // com.taobao.sophix.d.a.c
    public void a(String str) {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        this.a = httpURLConnection;
        httpURLConnection.setConnectTimeout(5000);
        this.a.setReadTimeout(5000);
        this.a.setUseCaches(false);
        this.a.setDoInput(true);
        this.a.setInstanceFollowRedirects(false);
    }

    @Override // com.taobao.sophix.d.a.c
    public void a(String str, String str2) {
        HttpURLConnection httpURLConnection = this.a;
        if (httpURLConnection != null) {
            httpURLConnection.addRequestProperty(str, str2);
        }
    }

    @Override // com.taobao.sophix.d.a.c
    public void a() {
        this.a.connect();
    }

    @Override // com.taobao.sophix.d.a.c
    public int b() {
        return this.a.getResponseCode();
    }

    @Override // com.taobao.sophix.d.a.c
    public Map<String, List<String>> c() {
        return this.a.getHeaderFields();
    }

    @Override // com.taobao.sophix.d.a.c
    public InputStream d() {
        return this.a.getInputStream();
    }

    @Override // com.taobao.sophix.d.a.c
    public void e() {
        HttpURLConnection httpURLConnection = this.a;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
    }
}
