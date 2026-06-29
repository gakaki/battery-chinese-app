package com.alibaba.sdk.android.httpdns;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.text.TextUtils;
import com.mtxny.ibms.constant.URLConstant;
import java.net.URLEncoder;

/* JADX INFO: loaded from: classes.dex */
public class n {
    private static volatile n a = null;
    private static boolean d = false;
    private static long e = 0;
    private static String g = "https://";
    private static String h = null;

    /* JADX INFO: renamed from: h, reason: collision with other field name */
    public static boolean f217h = false;
    private String c;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    private boolean f221e;

    /* JADX INFO: renamed from: e, reason: collision with other field name */
    private int f220e = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private SharedPreferences f218a = null;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    private long f222f = 0;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    private long f224g = 0;
    private int f = 0;

    /* JADX INFO: renamed from: f, reason: collision with other field name */
    private boolean f223f = false;

    /* JADX INFO: renamed from: g, reason: collision with other field name */
    private boolean f225g = true;
    private String i = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Handler f219a = null;

    private n() {
    }

    public static n a() {
        if (a == null) {
            synchronized (n.class) {
                if (a == null) {
                    a = new n();
                }
            }
        }
        return a;
    }

    private void a(String str, long j) {
        try {
            com.alibaba.sdk.android.httpdns.d.b bVarA = com.alibaba.sdk.android.httpdns.d.b.a();
            if (bVarA != null) {
                bVarA.a(str, j, com.alibaba.sdk.android.httpdns.d.c.a());
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        i.d("update server ips from StartIp schedule center.");
        this.f224g = System.currentTimeMillis();
        this.f220e = 0;
        this.f = 0;
        this.f223f = false;
        this.f221e = true;
        this.f225g = true;
        f217h = false;
        m.a().a(f.b.length - 1);
        c.a().submit(m.a());
        this.f219a = null;
    }

    private void d(Throwable th) {
        try {
            com.alibaba.sdk.android.httpdns.d.b bVarA = com.alibaba.sdk.android.httpdns.d.b.a();
            if (bVarA != null) {
                int iA = com.alibaba.sdk.android.httpdns.d.c.a(th);
                bVarA.a(m118d(), String.valueOf(iA), th.getMessage(), com.alibaba.sdk.android.httpdns.d.c.a());
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private String e() {
        return (this.f221e || this.f223f) ? f.b[this.f] : f.f212a[this.f220e];
    }

    /* JADX INFO: renamed from: e, reason: collision with other method in class */
    private void m117e() {
        this.f220e = this.f220e < f.f212a.length + (-1) ? this.f220e + 1 : 0;
    }

    private void f() {
        this.f = this.f < f.b.length + (-1) ? this.f + 1 : 0;
    }

    synchronized void a(Context context, String str) {
        try {
            if (!d) {
                synchronized (n.class) {
                    if (!d) {
                        setAccountId(str);
                        if (context != null) {
                            this.f218a = context.getSharedPreferences("httpdns_config_cache", 0);
                        }
                        this.f221e = this.f218a.getBoolean("httpdns_first_start", true);
                        h = this.f218a.getString("httpdns_server_ips", null);
                        this.i = this.f218a.getString("httpdns_region", null);
                        if (h != null) {
                            f.a(h.split(";"));
                        }
                        long j = this.f218a.getLong("schedule_center_last_request_time", 0L);
                        e = j;
                        if (j == 0 || System.currentTimeMillis() - e >= 86400000) {
                            t.a().c(false);
                            c();
                        }
                        d = true;
                    }
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    synchronized void a(o oVar, long j) {
        try {
            a(m118d(), j);
            this.f220e = 0;
            this.f = 0;
            this.f223f = false;
            this.f225g = true;
            HttpDns.switchDnsService(oVar.isEnabled());
            if (a(oVar.b())) {
                i.d("StartIp Scheduler center update success    StartIp isFirstStart：" + this.f221e);
                f217h = true;
                this.f222f = System.currentTimeMillis();
                u.i();
                if (this.f221e) {
                    SharedPreferences.Editor editorEdit = this.f218a.edit();
                    editorEdit.putBoolean("httpdns_first_start", false);
                    editorEdit.commit();
                    this.f221e = false;
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    synchronized boolean a(String[] strArr) {
        try {
            if (!f.a(strArr)) {
                return false;
            }
            StringBuilder sb = new StringBuilder();
            for (String str : strArr) {
                sb.append(str);
                sb.append(";");
            }
            sb.deleteCharAt(sb.length() - 1);
            if (this.f218a == null) {
                return false;
            }
            SharedPreferences.Editor editorEdit = this.f218a.edit();
            editorEdit.putString("httpdns_server_ips", sb.toString());
            editorEdit.putLong("schedule_center_last_request_time", System.currentTimeMillis());
            editorEdit.commit();
            return true;
        } catch (Exception e2) {
            e2.printStackTrace();
            return false;
        }
    }

    synchronized void b(Context context, String str) {
        try {
            if (str.equals(this.i)) {
                i.e("region should be different");
            } else {
                this.i = str;
                if (System.currentTimeMillis() - this.f224g >= 300000) {
                    d();
                } else {
                    long jCurrentTimeMillis = 300000 - (System.currentTimeMillis() - this.f224g);
                    i.e("The call time should be greater than 5 minutes. SDK will initiate an update request after " + (jCurrentTimeMillis / com.heytap.mcssdk.constant.a.d) + " minutes.");
                    if (this.f219a == null) {
                        Handler handler = new Handler();
                        this.f219a = handler;
                        handler.postDelayed(new Runnable() { // from class: com.alibaba.sdk.android.httpdns.n.1
                            @Override // java.lang.Runnable
                            public void run() {
                                n.this.d();
                            }
                        }, jCurrentTimeMillis);
                    }
                }
                if (this.f218a == null) {
                    if (context == null) {
                        i.f("sp failed to save, does not affect the current settings");
                        return;
                    }
                    this.f218a = context.getSharedPreferences("httpdns_config_cache", 0);
                }
                SharedPreferences.Editor editorEdit = this.f218a.edit();
                editorEdit.putString("httpdns_region", this.i);
                editorEdit.putBoolean("httpdns_first_start", true);
                editorEdit.putLong("schedule_center_last_request_time", 0L);
                editorEdit.commit();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    synchronized void c() {
        m mVarA;
        int length;
        if (System.currentTimeMillis() - this.f222f >= 300000) {
            i.d("update server ips from StartIp schedule center.");
            this.f220e = 0;
            this.f = 0;
            this.f223f = false;
            this.f225g = true;
            f217h = false;
            if (this.f221e) {
                mVarA = m.a();
                length = f.b.length;
            } else {
                mVarA = m.a();
                length = f.f212a.length;
            }
            mVarA.a(length - 1);
            c.a().submit(m.a());
        } else {
            i.d("update server ips from StartIp schedule center too often, give up. ");
            u.j();
        }
    }

    synchronized void c(Throwable th) {
        try {
            f217h = false;
            d(th);
            if (this.f221e) {
                f();
            } else {
                if (!this.f223f) {
                    m117e();
                }
                if (this.f220e == 0) {
                    this.f223f = true;
                    if (this.f225g) {
                        this.f225g = false;
                        this.f = 0;
                        i.d("StartIp Scheduler center update from StartIp");
                        m.a().a(f.b.length - 1);
                        c.a().submit(m.a());
                    } else {
                        f();
                        if (this.f == 0) {
                            this.f222f = System.currentTimeMillis();
                            i.f("StartIp Scheduler center update failed");
                            u.j();
                        }
                    }
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    synchronized String m118d() {
        StringBuilder sb;
        String str;
        try {
            sb = new StringBuilder();
            sb.append(g);
            sb.append(e());
            sb.append(URLConstant.sp);
            sb.append(this.c == null ? f.c : this.c);
            sb.append("/ss?platform=android&sdk_version=");
            sb.append("1.3.2.3");
            sb.append("&sid=");
            sb.append(com.alibaba.sdk.android.httpdns.e.a.a().getSessionId());
            sb.append("&net=");
            sb.append(com.alibaba.sdk.android.httpdns.e.a.a().m());
            sb.append("&bssid=");
            sb.append(URLEncoder.encode(com.alibaba.sdk.android.httpdns.e.a.a().j(), "UTF-8"));
            if (TextUtils.isEmpty(this.i)) {
                str = "";
            } else {
                str = "&region=" + this.i;
            }
            sb.append(str);
        } catch (Exception e2) {
            e2.printStackTrace();
            return "";
        }
        return sb.toString();
    }

    public void setAccountId(String str) {
        this.c = str;
    }
}
