package com.alibaba.sdk.android.httpdns.d;

import android.app.Application;
import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.sdk.android.utils.AlicloudTracker;
import com.alibaba.sdk.android.utils.AlicloudTrackerManager;
import com.alibaba.sdk.android.utils.crashdefend.SDKMessageCallback;
import com.taobao.accs.common.Constants;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static volatile b b;
    private AlicloudTracker a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private AlicloudTrackerManager f208a;
    private boolean q = true;
    private boolean r = false;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private a f209b = new a();

    private b(Context context) {
        this.a = null;
        this.f208a = null;
        if (context == null || !(context.getApplicationContext() instanceof Application)) {
            return;
        }
        AlicloudTrackerManager alicloudTrackerManager = AlicloudTrackerManager.getInstance((Application) context.getApplicationContext());
        this.f208a = alicloudTrackerManager;
        if (alicloudTrackerManager != null) {
            this.a = alicloudTrackerManager.getTracker("httpdns", "1.3.2.3");
        }
    }

    public static b a() {
        return b;
    }

    public static b a(Context context) {
        if (b == null) {
            synchronized (b.class) {
                if (b == null) {
                    b = new b(context);
                }
            }
        }
        return b;
    }

    public void a(String str, int i, int i2, int i3) {
        String str2;
        if (!this.q) {
            str2 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report http dns succes failed due to tacker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && ((i == 0 || i == 1) && ((i2 == 0 || i2 == 1) && (i3 == 0 || i3 == 1)))) {
                final HashMap map = new HashMap();
                map.put(Constants.KEY_HOST, str);
                map.put(com.taobao.agoo.a.a.b.JSON_SUCCESS, String.valueOf(i));
                map.put("ipv6", String.valueOf(i2));
                map.put("cacheOpen", String.valueOf(i3));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.5
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("perf_getip", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str2 = "report http dns success failed due to invalid params";
        }
        Log.e("HttpDns:ReportManager", str2);
    }

    public void a(String str, long j, int i) {
        String str2;
        if (!this.q) {
            str2 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report sc request time cost failed due to tacker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && j > 0 && (i == 0 || i == 1)) {
                if (j > 30000) {
                    j = 30000;
                }
                final HashMap map = new HashMap();
                map.put("scAddr", str);
                map.put("cost", String.valueOf(j));
                map.put("ipv6", String.valueOf(i));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.3
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("perf_sc", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str2 = "report sc request time cost failed due to invalid params";
        }
        Log.e("HttpDns:ReportManager", str2);
    }

    public void a(String str, String str2, String str3) {
        String str4;
        if (!this.q) {
            str4 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report sniffer failed due to tracker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3)) {
                final HashMap map = new HashMap();
                map.put(Constants.KEY_HOST, str);
                map.put("scAddr", str2);
                map.put("srvAddr", str3);
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.8
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("biz_sniffer", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str4 = "report sniffer failed due to missing params";
        }
        Log.e("HttpDns:ReportManager", str4);
    }

    public void a(String str, String str2, String str3, int i) {
        String str4;
        if (!this.q) {
            str4 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report error sc failed due to tacker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3) && (i == 0 || i == 1)) {
                final HashMap map = new HashMap();
                map.put("scAddr", str);
                map.put("errCode", str2);
                map.put("errMsg", str3);
                map.put("ipv6", String.valueOf(i));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.13
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("err_sc", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str4 = "report error sc failed, due to invalid params";
        }
        Log.e("HttpDns:ReportManager", str4);
    }

    public void a(String str, String str2, String str3, int i, int i2) {
        try {
            if (!this.q) {
                Log.e("HttpDns:ReportManager", "report is disabled");
                return;
            }
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report error http dns request failed due to tacker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3) && ((i == 0 || i == 1) && (i2 == 0 || i2 == 1))) {
                final HashMap map = new HashMap();
                map.put("srvAddr", str);
                map.put("errCode", str2);
                map.put("errMsg", str3);
                map.put("ipv6", String.valueOf(i));
                map.put("ipv6_srv", String.valueOf(i2));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.14
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("err_srv", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            Log.e("HttpDns:ReportManager", "report error http dns request failed, due to invalid params");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void a(String str, String str2, String str3, long j, long j2, int i) {
        String str4;
        if (!this.q) {
            str4 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report ip selection failed due to tacker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3) && i > 0) {
                if (j > com.heytap.mcssdk.constant.a.r) {
                    j = 5000;
                }
                if (j2 > com.heytap.mcssdk.constant.a.r) {
                    j2 = 5000;
                }
                final HashMap map = new HashMap();
                map.put(Constants.KEY_HOST, str);
                map.put("defaultIp", str2);
                map.put("selectedIp", str3);
                map.put("defaultIpCost", String.valueOf(j));
                map.put("selectedIpCost", String.valueOf(j2));
                map.put("ipCount", String.valueOf(i));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.7
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("perf_ipselection", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str4 = "report ip selection failed due to invalid params";
        }
        Log.e("HttpDns:ReportManager", str4);
    }

    public boolean a(SDKMessageCallback sDKMessageCallback) {
        try {
            if (this.f208a != null) {
                return this.f208a.registerCrashDefend("httpdns", "1.3.2.3", 2, 7, sDKMessageCallback);
            }
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public void b(String str, int i, int i2, int i3) {
        String str2;
        if (!this.q) {
            str2 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report http dns succes failed due to tacker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && ((i == 0 || i == 1) && ((i2 == 0 || i2 == 1) && (i3 == 0 || i3 == 1)))) {
                final HashMap map = new HashMap();
                map.put(Constants.KEY_HOST, str);
                map.put(com.taobao.agoo.a.a.b.JSON_SUCCESS, String.valueOf(i));
                map.put("ipv6", String.valueOf(i2));
                map.put("cacheOpen", String.valueOf(i3));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.6
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("perf_user_getip", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str2 = "report http dns success failed due to invalid params";
        }
        Log.e("HttpDns:ReportManager", str2);
    }

    public void b(String str, long j, int i) {
        String str2;
        if (!this.q) {
            str2 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report http dns request time cost failed due to tacker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && j > 0 && (i == 0 || i == 1)) {
                if (j > 30000) {
                    j = 30000;
                }
                final HashMap map = new HashMap();
                map.put("srvAddr", str);
                map.put("cost", String.valueOf(j));
                map.put("ipv6", String.valueOf(i));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.4
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("perf_srv", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str2 = "report http dns request time cost failed due to invalid param";
        }
        Log.e("HttpDns:ReportManager", str2);
    }

    public void b(String str, String str2, String str3) {
        String str4;
        if (!this.q) {
            str4 = "report is disabled";
        } else {
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report local disable failed due to tracker is null");
                return;
            }
            if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && !TextUtils.isEmpty(str3)) {
                final HashMap map = new HashMap();
                map.put(Constants.KEY_HOST, str);
                map.put("scAddr", str2);
                map.put("srvAddr", str3);
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.9
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("biz_local_disable", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str4 = "report local disable failed due to missing params";
        }
        Log.e("HttpDns:ReportManager", str4);
    }

    public void c(int i) {
        String str;
        if (!this.q) {
            str = "report is disabled";
        } else if (this.a == null) {
            Log.e("HttpDns:ReportManager", "report cache failed due to tracker is null");
            return;
        } else {
            if (i == 0 || i == 1) {
                final HashMap map = new HashMap();
                map.put("enable", String.valueOf(i));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.10
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("biz_cache", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str = "report cache failed, due to invalid param enable, enable can only be 0 or 1";
        }
        Log.e("HttpDns:ReportManager", str);
    }

    public void d(int i) {
        String str;
        if (!this.q) {
            str = "report is disabled";
        } else if (this.a == null) {
            Log.e("HttpDns:ReportManager", "report set expired ip enabled failed due to tracker is null");
            return;
        } else {
            if (i == 0 || i == 1) {
                final HashMap map = new HashMap();
                map.put("enable", String.valueOf(i));
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.11
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("biz_expired_ip", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str = "report set expired ip enabled failed, due to invalid param enable, enable can only be 0 or 1";
        }
        Log.e("HttpDns:ReportManager", str);
    }

    public void e(int i) {
        try {
            if (!this.q) {
                Log.e("HttpDns:ReportManager", "report is disabled");
                return;
            }
            if (this.a == null) {
                Log.e("HttpDns:ReportManager", "report ipv6 failed due to tracker is null");
                return;
            }
            if (i != 0 && i != 1) {
                Log.e("HttpDns:ReportManager", "report ipv6 failed, due to invalid param enable, enable can only be 0 or 1");
                return;
            }
            final HashMap map = new HashMap();
            map.put("enable", String.valueOf(i));
            this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.12
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        b.this.a.sendCustomHit("biz_ipv6_enable", map);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void e(boolean z) {
        synchronized (b.class) {
            if (!this.r) {
                this.q = z;
            }
        }
    }

    public void k() {
        synchronized (b.class) {
            this.r = true;
            this.q = false;
        }
    }

    public void k(String str) {
        String str2;
        if (!this.q) {
            str2 = "report is disabled";
        } else if (this.a == null) {
            Log.e("HttpDns:ReportManager", "report uncaught exception failed due to tacker is null");
            return;
        } else {
            if (!TextUtils.isEmpty(str)) {
                final HashMap map = new HashMap();
                map.put("exception", str);
                this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.2
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            b.this.a.sendCustomHit("err_uncaught_exception", map);
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                });
                return;
            }
            str2 = "report uncaught exception failed due to exception msg is null";
        }
        Log.e("HttpDns:ReportManager", str2);
    }

    public void l() {
        if (!this.q) {
            Log.e("HttpDns:ReportManager", "report is disabled");
        } else if (this.a != null) {
            this.f209b.b().submit(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.d.b.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        b.this.a.sendCustomHit("biz_active", null);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            });
        } else {
            Log.e("HttpDns:ReportManager", "report sdk start failed due to tracker is null");
        }
    }

    public void setAccountId(String str) {
        AlicloudTracker alicloudTracker = this.a;
        if (alicloudTracker != null) {
            alicloudTracker.setGlobalProperty("accountId", str);
        } else {
            Log.e("HttpDns:ReportManager", "tracker null, set global properties failed");
        }
    }
}
