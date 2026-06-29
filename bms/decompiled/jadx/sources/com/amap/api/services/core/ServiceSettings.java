package com.amap.api.services.core;

import android.content.Context;
import com.amap.api.col.p1093sl.C0643fp;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0682ha;
import com.amap.api.col.p1093sl.C0718ij;
import com.amap.api.col.p1093sl.C0722in;
import com.amap.api.col.p1093sl.C0725iq;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import com.nostra13.dcloudimageloader.core.download.BaseImageDownloader;

/* JADX INFO: loaded from: classes.dex */
public class ServiceSettings {
    public static final String CHINESE = "zh-CN";
    public static final String ENGLISH = "en";
    public static final int HTTP = 1;
    public static final int HTTPS = 2;

    /* JADX INFO: renamed from: c */
    private static ServiceSettings f3306c;

    /* JADX INFO: renamed from: a */
    private String f3307a = "zh-CN";

    /* JADX INFO: renamed from: b */
    private int f3308b = 1;

    /* JADX INFO: renamed from: d */
    private int f3309d = BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT;

    /* JADX INFO: renamed from: e */
    private int f3310e = BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT;

    public int getConnectionTimeOut() {
        return this.f3309d;
    }

    public String getLanguage() {
        return this.f3307a;
    }

    public int getProtocol() {
        return this.f3308b;
    }

    public int getSoTimeOut() {
        return this.f3310e;
    }

    public void setConnectionTimeOut(int i) {
        if (i < 5000) {
            this.f3309d = 5000;
        } else if (i > 30000) {
            this.f3309d = HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT;
        } else {
            this.f3309d = i;
        }
    }

    public void setLanguage(String str) {
        this.f3307a = str;
    }

    public void setSoTimeOut(int i) {
        if (i < 5000) {
            this.f3310e = 5000;
        } else if (i > 30000) {
            this.f3310e = HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT;
        } else {
            this.f3310e = i;
        }
    }

    private ServiceSettings() {
    }

    public static ServiceSettings getInstance() {
        if (f3306c == null) {
            f3306c = new ServiceSettings();
        }
        return f3306c;
    }

    public void setProtocol(int i) {
        this.f3308b = i;
        C0722in.m2574a().m2581a(this.f3308b == 2);
    }

    public void setApiKey(String str) {
        C0718ij.m2480a(str);
    }

    public void destroyInnerAsynThreadPool() {
        try {
            C0682ha.m2233b();
        } catch (Throwable th) {
            C0644fq.m1911a(th, "ServiceSettings", "destroyInnerAsynThreadPool");
        }
    }

    public static synchronized void updatePrivacyShow(Context context, boolean z, boolean z2) {
        C0725iq.m2605a(context, z, z2, C0643fp.m1895a(false));
    }

    public static synchronized void updatePrivacyAgree(Context context, boolean z) {
        C0725iq.m2604a(context, z, C0643fp.m1895a(false));
    }
}
