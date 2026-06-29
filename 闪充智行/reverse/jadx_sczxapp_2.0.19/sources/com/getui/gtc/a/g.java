package com.getui.gtc.a;

import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkInfo;
import android.net.NetworkRequest;
import android.os.Bundle;
import android.text.TextUtils;
import com.facebook.common.util.UriUtil;
import com.getui.gtc.a.a.h;
import com.getui.gtc.a.a.i;
import com.getui.gtc.a.a.l;
import com.getui.gtc.a.a.n;
import com.getui.gtc.a.a.o;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.base.util.ScheduleQueue;
import com.getui.gtc.e.c;
import io.dcloud.WebAppActivity;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class g implements b {
    public static int e = 4;
    private static long i = 86400000;
    public int a;
    public int b;
    private boolean h = false;
    private long j = 604800000;
    private String k = "none";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f481c = true;
    public boolean d = true;
    public boolean f = false;
    public boolean g = false;
    private final AtomicBoolean l = new AtomicBoolean(true);

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final int i2) {
        if (i2 == -1) {
            com.getui.gtc.i.c.a.d("not integrate ct.");
            a(3, new o(-3));
            return;
        }
        if (!l.c()) {
            com.getui.gtc.i.c.a.d("not init ct.");
            a(3, new o(-4));
            return;
        }
        o oVarB = l.b("");
        boolean zIsEmpty = TextUtils.isEmpty(oVarB.f476c);
        if (this.l.getAndSet(false) && zIsEmpty) {
            ScheduleQueue.getInstance().addSchedule(new Runnable() { // from class: com.getui.gtc.a.g.2
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        com.getui.gtc.i.c.a.d("ct retry.");
                        g.this.a(i2);
                    } catch (Throwable th) {
                        com.getui.gtc.i.c.a.c(th);
                    }
                }
            }, WebAppActivity.SPLASH_SECOND);
        } else if (zIsEmpty && (this.b & 1) == 1) {
            l.g();
        } else {
            a(3, oVarB);
        }
    }

    public static void a(int i2, o oVar) {
        String strA;
        String str;
        try {
            String str2 = oVar.f476c;
            int i3 = 0;
            if (TextUtils.isEmpty(str2)) {
                strA = "";
                str = "";
            } else {
                if (i2 != 1) {
                    strA = n.a(str2);
                    com.getui.gtc.i.c.a.d("305 * PM: ".concat(String.valueOf(str2)));
                } else {
                    strA = n.a(h.a(str2));
                    i3 = 1;
                }
                str = "2#" + n.a();
            }
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.CHINA);
            a(a.a(simpleDateFormat.format(new Date())) + "|" + a.a(com.getui.gtc.c.b.d) + "|" + a.a(com.getui.gtc.c.b.a) + "|android|" + GtcProvider.context().getPackageName() + "|GTC-3.2.16.7|" + i2 + "|" + oVar.a + "|" + strA + "|" + oVar.b + "|" + str + "|" + i3);
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c("type 305 report error: " + th.toString());
        }
    }

    private static void a(final String str) {
        boolean z;
        String str2;
        try {
            final JSONObject jSONObjectB = c.a.a.a.b();
            if (str == null) {
                str = jSONObjectB.optString(UriUtil.LOCAL_CONTENT_SCHEME);
                z = true;
            } else {
                jSONObjectB.put("collectTime", System.currentTimeMillis());
                jSONObjectB.put(UriUtil.LOCAL_CONTENT_SCHEME, str);
                c.a.a.a.b(jSONObjectB);
                com.getui.gtc.i.c.a.a("type 305 save content");
                z = false;
            }
            if (TextUtils.isEmpty(str)) {
                str2 = "type 305 no content report";
            } else {
                boolean zEndsWith = str.endsWith("|1");
                if (System.currentTimeMillis() - jSONObjectB.optLong("reportTime") >= i) {
                    if (!zEndsWith) {
                        com.getui.gtc.h.a.a(str, 305);
                        jSONObjectB.put("reportTime", System.currentTimeMillis());
                        c.a.a.a.b(jSONObjectB);
                        return;
                    } else {
                        if (!z) {
                            ScheduleQueue.getInstance().addSchedule(new Runnable() { // from class: com.getui.gtc.a.g.3
                                @Override // java.lang.Runnable
                                public final void run() {
                                    try {
                                        com.getui.gtc.h.a.a(str, 305);
                                        jSONObjectB.put("reportTime", System.currentTimeMillis());
                                        jSONObjectB.put(UriUtil.LOCAL_CONTENT_SCHEME, "");
                                        c.a.a.a.b(jSONObjectB);
                                        com.getui.gtc.i.c.a.a("type 305 delete content");
                                    } catch (Throwable th) {
                                        com.getui.gtc.i.c.a.c(th);
                                    }
                                }
                            }, 300000L);
                            return;
                        }
                        com.getui.gtc.h.a.a(str, 305);
                        jSONObjectB.put("reportTime", System.currentTimeMillis());
                        jSONObjectB.put(UriUtil.LOCAL_CONTENT_SCHEME, "");
                        c.a.a.a.b(jSONObjectB);
                        com.getui.gtc.i.c.a.a("type 305 delete content");
                        return;
                    }
                }
                str2 = "type 305 report not expired";
            }
            com.getui.gtc.i.c.a.c(str2);
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z) {
        if (!z) {
            com.getui.gtc.i.c.a.d("not integrate cu.");
            a(2, new o(-3));
            return;
        }
        if (!l.d()) {
            com.getui.gtc.i.c.a.d("not init cu.");
            a(2, new o(-4));
            return;
        }
        o oVarE = l.e();
        boolean zIsEmpty = TextUtils.isEmpty(oVarE.f476c);
        if (this.l.getAndSet(false) && zIsEmpty) {
            ScheduleQueue.getInstance().addSchedule(new Runnable() { // from class: com.getui.gtc.a.g.1
                @Override // java.lang.Runnable
                public final void run() {
                    try {
                        com.getui.gtc.i.c.a.d("cu retry.");
                        g.this.a(true);
                    } catch (Throwable th) {
                        com.getui.gtc.i.c.a.c(th);
                    }
                }
            }, WebAppActivity.SPLASH_SECOND);
        } else if (zIsEmpty && (this.b & 2) == 2) {
            l.f();
        } else {
            a(2, oVarE);
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        o oVar;
        o oVar2;
        Map<String, String> mapA = com.getui.gtc.f.c.a(43200000L, (com.getui.gtc.f.e) null);
        if (mapA != null && mapA.size() > 0) {
            try {
                String str2 = mapA.get("sdk.gtc.type305.enable");
                if (str2 != null) {
                    this.h = Boolean.parseBoolean(str2);
                }
            } catch (Exception e2) {
                com.getui.gtc.i.c.a.b(e2);
            }
            try {
                String str3 = mapA.get("sdk.gtc.type305.interval");
                if (str3 != null) {
                    i = Long.parseLong(str3) * 1000;
                }
            } catch (Exception e3) {
                com.getui.gtc.i.c.a.b(e3);
            }
            try {
                String str4 = mapA.get("sdk.gtc.type305.collect_interval");
                if (str4 != null) {
                    this.j = Long.parseLong(str4) * 1000;
                }
            } catch (Exception e4) {
                com.getui.gtc.i.c.a.b(e4);
            }
            try {
                String str5 = mapA.get("sdk.gtc.type305.cu_path_list");
                if (str5 != null) {
                    this.k = str5;
                }
            } catch (Exception e5) {
                com.getui.gtc.i.c.a.b(e5);
            }
            try {
                String str6 = mapA.get("sdk.gtc.type305.s_pm_enable");
                if (str6 != null) {
                    this.a = Integer.parseInt(str6);
                }
            } catch (Exception e6) {
                com.getui.gtc.i.c.a.b(e6);
            }
            try {
                String str7 = mapA.get("sdk.gtc.type305.pl_enable");
                if (str7 != null) {
                    this.b = Integer.parseInt(str7);
                }
            } catch (Exception e7) {
                com.getui.gtc.i.c.a.b(e7);
            }
            try {
                String str8 = mapA.get("sdk.gtc.type305.first_call");
                if (str8 != null) {
                    e = Integer.parseInt(str8);
                }
            } catch (Exception e8) {
                com.getui.gtc.i.c.a.b(e8);
            }
            try {
                String str9 = mapA.get("sdk.gtc.type305.n_pm_enable");
                if (str9 != null) {
                    this.f = Boolean.parseBoolean(str9);
                }
            } catch (Exception e9) {
                com.getui.gtc.i.c.a.b(e9);
            }
            try {
                String str10 = mapA.get("sdk.gtc.type305.cl_enable");
                if (str10 != null) {
                    this.g = Boolean.parseBoolean(str10);
                }
            } catch (Exception e10) {
                com.getui.gtc.i.c.a.b(e10);
            }
            try {
                String str11 = mapA.get("sdk.gtc.type305.sf_enable");
                if (str11 != null) {
                    this.d = Boolean.parseBoolean(str11);
                }
            } catch (Exception e11) {
                com.getui.gtc.i.c.a.b(e11);
            }
            try {
                String str12 = mapA.get("sdk.gtc.type305.gbd.check");
                if (str12 != null) {
                    this.f481c = Boolean.parseBoolean(str12);
                }
            } catch (Exception e12) {
                com.getui.gtc.i.c.a.b(e12);
            }
        }
        if (!this.h) {
            com.getui.gtc.i.c.a.b("type 305 is not enabled");
            return;
        }
        try {
            if (this.f481c) {
                Bundle bundle = new Bundle();
                bundle.putString("cn", "com.getui.gtc.extension.distribution.gbd.stub.PushExtension");
                if (com.getui.gtc.g.b.a(bundle) != null) {
                    com.getui.gtc.i.c.a.a("type 305 exist gbd pm");
                    return;
                }
            }
            a((String) null);
            JSONObject jSONObjectB = c.a.a.a.b();
            if (System.currentTimeMillis() - jSONObjectB.optLong("collectTime") < this.j) {
                com.getui.gtc.i.c.a.c("type 305 collect time not expired");
                return;
            }
            int iOptInt = jSONObjectB.optInt("accessCount") + 1;
            jSONObjectB.put("accessCount", iOptInt);
            c.a.a.a.b(jSONObjectB);
            if (iOptInt < e) {
                com.getui.gtc.i.c.a.d("accessCount:" + iOptInt + " < starPmFirstCall:" + e + ", ignored");
                return;
            }
            try {
                int iA = l.a(GtcProvider.context());
                if (this.d && !l.b(GtcProvider.context())) {
                    com.getui.gtc.i.c.a.d("type 305 report not sf.");
                    oVar2 = new o(-1);
                } else {
                    if (l.a()) {
                        com.getui.gtc.i.c.a.d("type 305 pmEnable: " + this.a);
                        if (iA != 1) {
                            if (iA != 2) {
                                if (iA != 3) {
                                    str = "type 305 no mc or error.";
                                } else if ((this.a & 1) == 1) {
                                    com.getui.gtc.i.c.a.d("type 305 ct fetch.");
                                    a(l.b());
                                    return;
                                }
                            } else if ((this.a & 2) == 2) {
                                com.getui.gtc.i.c.a.d("type 305 cu fetch.");
                                a(l.a(this.k));
                                return;
                            }
                            com.getui.gtc.i.c.a.d("type 305 starPm disable.");
                            return;
                        }
                        if (this.f) {
                            com.getui.gtc.i.c.a.d("type 305 cm vd fetch.");
                            final i iVar = new i(GtcProvider.context());
                            boolean z = this.g;
                            final ConnectivityManager connectivityManager = (ConnectivityManager) iVar.a.getSystemService("connectivity");
                            NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
                            if (activeNetworkInfo != null) {
                                int type = activeNetworkInfo.getType();
                                if (type == 0) {
                                    com.getui.gtc.i.c.a.d("in cl.");
                                    iVar.a((Network) null);
                                    return;
                                }
                                if (type == 1) {
                                    com.getui.gtc.i.c.a.d("in wf.");
                                    if (!z) {
                                        com.getui.gtc.i.c.a.d("sc dy not allow");
                                        a(1, new o(-2, "", ""));
                                        return;
                                    }
                                    try {
                                        if (!CommonUtil.hasPermission(iVar.a, "android.permission.CHANGE_NETWORK_STATE", false)) {
                                            com.getui.gtc.i.c.a.d("sc dy not allow or no net perm.");
                                            oVar = new o(-2, "", "");
                                        } else {
                                            if (i.a(connectivityManager)) {
                                                com.getui.gtc.i.c.a.d("in wf mode, attempt 2 cl.");
                                                final AtomicBoolean atomicBoolean = new AtomicBoolean(true);
                                                NetworkRequest.Builder builder = new NetworkRequest.Builder();
                                                builder.addCapability(12);
                                                builder.addTransportType(0);
                                                NetworkRequest networkRequestBuild = builder.build();
                                                final ConnectivityManager.NetworkCallback networkCallback = new ConnectivityManager.NetworkCallback() { // from class: com.getui.gtc.a.a.i.1
                                                    @Override // android.net.ConnectivityManager.NetworkCallback
                                                    public final void onAvailable(final Network network) {
                                                        super.onAvailable(network);
                                                        com.getui.gtc.i.c.a.d("w2cl su.");
                                                        if (atomicBoolean.getAndSet(false)) {
                                                            ScheduleQueue.getInstance().addSchedule(new Runnable() { // from class: com.getui.gtc.a.a.i.1.1
                                                                @Override // java.lang.Runnable
                                                                public final void run() {
                                                                    i.this.a(network);
                                                                }
                                                            });
                                                        }
                                                    }

                                                    @Override // android.net.ConnectivityManager.NetworkCallback
                                                    public final void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
                                                        super.onCapabilitiesChanged(network, networkCapabilities);
                                                    }

                                                    @Override // android.net.ConnectivityManager.NetworkCallback
                                                    public final void onLinkPropertiesChanged(Network network, LinkProperties linkProperties) {
                                                        super.onLinkPropertiesChanged(network, linkProperties);
                                                        com.getui.gtc.i.c.a.d("onLPChanged, if name = " + linkProperties.getInterfaceName());
                                                    }

                                                    @Override // android.net.ConnectivityManager.NetworkCallback
                                                    public final void onLosing(Network network, int i2) {
                                                        super.onLosing(network, i2);
                                                    }

                                                    @Override // android.net.ConnectivityManager.NetworkCallback
                                                    public final void onLost(Network network) {
                                                        super.onLost(network);
                                                    }

                                                    @Override // android.net.ConnectivityManager.NetworkCallback
                                                    public final void onUnavailable() {
                                                        super.onUnavailable();
                                                        com.getui.gtc.i.c.a.d("w2cu f.");
                                                    }
                                                };
                                                connectivityManager.requestNetwork(networkRequestBuild, networkCallback);
                                                iVar.b = new Runnable() { // from class: com.getui.gtc.a.a.i.2
                                                    @Override // java.lang.Runnable
                                                    public final void run() {
                                                        try {
                                                            i.this.b = null;
                                                            connectivityManager.unregisterNetworkCallback(networkCallback);
                                                        } catch (Throwable th) {
                                                            com.getui.gtc.i.c.a.c(th);
                                                        }
                                                    }
                                                };
                                                ScheduleQueue.getInstance().addSchedule(new Runnable() { // from class: com.getui.gtc.a.a.i.3
                                                    @Override // java.lang.Runnable
                                                    public final void run() {
                                                        Runnable runnable = i.this.b;
                                                        if (runnable != null) {
                                                            runnable.run();
                                                        }
                                                    }
                                                }, 15000L);
                                                return;
                                            }
                                            com.getui.gtc.i.c.a.d("sc  cl closed.");
                                            oVar = new o(-5, "", "");
                                        }
                                        a(1, oVar);
                                        return;
                                    } catch (Throwable th) {
                                        com.getui.gtc.i.c.a.c(th);
                                        return;
                                    }
                                }
                                return;
                            }
                            str = "net info is null";
                        } else {
                            str = "type 305 cm vd disable.";
                        }
                        com.getui.gtc.i.c.a.d(str);
                        return;
                    }
                    com.getui.gtc.i.c.a.d("type 305 report not net.");
                    oVar2 = new o(-2);
                }
                a(iA, oVar2);
            } catch (Throwable th2) {
                com.getui.gtc.i.c.a.c(th2);
            }
        } catch (Throwable th3) {
            com.getui.gtc.i.c.a.c("type 305 report error: " + th3.toString());
        }
    }
}
