package com.g.gysdk.a;

import android.text.TextUtils;
import android.util.AndroidException;
import com.facebook.common.callercontext.ContextChain;
import com.g.gysdk.GyCode;
import com.g.gysdk.GyConfig;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.ad;
import com.g.gysdk.a.ae;
import com.g.gysdk.a.aq;
import com.g.gysdk.a.as;
import com.g.gysdk.a.d;
import com.g.gysdk.a.o;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.WebAppActivity;
import java.io.Serializable;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class t {
    public static boolean a = false;
    static boolean b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final o f452c;
    private final o d;
    private final o e;
    private volatile ae.a f;
    private volatile ae.a g;
    private volatile ae.a h;
    private boolean i;

    /* JADX INFO: renamed from: com.g.gysdk.a.t$6, reason: invalid class name */
    static /* synthetic */ class AnonymousClass6 {
        static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[ax.values().length];
            a = iArr;
            try {
                iArr[ax.CT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[ax.CM.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[ax.CU.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private static class a {
        private static final t a = new t();
    }

    private t() {
        this.i = false;
        this.f452c = new q();
        this.e = new p();
        this.d = new r();
    }

    private o a(int i) throws AndroidException {
        ax axVarA = aw.a(i);
        int i2 = AnonymousClass6.a[axVarA.ordinal()];
        o oVar = i2 != 1 ? i2 != 2 ? i2 != 3 ? null : this.d : this.e : this.f452c;
        if (oVar != null) {
            return oVar;
        }
        throw new AndroidException("unSupport operator:" + axVarA.f);
    }

    public static t a() {
        return a.a;
    }

    private static com.g.gysdk.b a(Throwable th, GyCode gyCode, String str) {
        GyErrorCode gyErrorCode = GyErrorCode.UNSUPPORT_OPERATOR;
        if (!aw.c(d.b)) {
            gyErrorCode = GyErrorCode.NO_SIM_CARD;
        }
        com.g.gysdk.b bVar = new com.g.gysdk.b(gyCode, gyErrorCode, ar.a(th));
        if (!TextUtils.isEmpty(str)) {
            bVar.a(str, "");
        }
        return bVar;
    }

    private void a(o oVar) {
        if (oVar != null && oVar.c() == 0) {
            ae.a aVar = oVar instanceof q ? this.f : oVar instanceof r ? this.g : oVar instanceof p ? this.h : null;
            if (aVar != null) {
                oVar.a(aVar);
                return;
            }
            ap.c(oVar.d() + " with key=null");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long b(long j, long j2) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (j > jCurrentTimeMillis) {
            j = jCurrentTimeMillis;
        }
        long j3 = j2 - (jCurrentTimeMillis - j);
        return j3 < 0 ? WebAppActivity.SPLASH_SECOND : j3;
    }

    public void a(long j, final int i, final s sVar) {
        try {
            final o oVarA = a(-1);
            a(oVarA);
            as.a("operator_preLogin", b(j, i)).a(oVarA.d()).a(new as.b() { // from class: com.g.gysdk.a.t.1
                @Override // com.g.gysdk.a.as.b
                public void a(final as asVar) {
                    w wVarE;
                    if (oVarA.c() != 2) {
                        asVar.a(new com.g.gysdk.b(GyCode.PRELOGIN_ERROR, GyErrorCode.UNKNOWN_ERROR, "运营商SDK初始化异常"));
                        return;
                    }
                    if (!t.b || (wVarE = oVarA.e()) == null || !wVarE.k()) {
                        oVarA.a(i, new o.b() { // from class: com.g.gysdk.a.t.1.1
                            @Override // com.g.gysdk.a.o.b
                            public void a(w wVar) {
                                com.g.gysdk.b bVarL = wVar.l();
                                if (wVar.b()) {
                                    bVarL.a("isFrom", (Serializable) 0);
                                    oVarA.a(wVar);
                                }
                                b.a("operator_preLogin", bVarL.g(), bVarL.e(), bVarL.h());
                                asVar.a(bVarL);
                            }
                        });
                        return;
                    }
                    ao.a("preLogin return cache, fromDisk=" + wVarE.j());
                    com.g.gysdk.b bVarL = wVarE.l();
                    bVarL.a("isFrom", Integer.valueOf(wVarE.j() ? 2 : 1));
                    asVar.a(bVarL);
                }

                @Override // com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    com.g.gysdk.b bVarA = com.g.gysdk.b.a(obj);
                    if (bVarA == null) {
                        bVarA = com.g.gysdk.b.a(GyCode.PRELOGIN_ERROR, th);
                    }
                    sVar.a(bVarA);
                }
            });
        } catch (Throwable th) {
            sVar.a(a(th, GyCode.PRELOGIN_ERROR, "preLogin"));
        }
    }

    public void a(GyConfig gyConfig) {
        b = gyConfig.preLoginUseCache();
        a(gyConfig.eLoginDebug());
    }

    public void a(final String str, long j, final int i, final s sVar) {
        try {
            final o oVarA = a(-1);
            a(oVarA);
            as.a("operator_preVerify", b(j, i)).a(oVarA.d()).a(new as.b() { // from class: com.g.gysdk.a.t.3
                @Override // com.g.gysdk.a.as.b
                public void a(final as asVar) {
                    if (oVarA.c() == 2) {
                        oVarA.a(str, i, new o.c() { // from class: com.g.gysdk.a.t.3.1
                            @Override // com.g.gysdk.a.o.c
                            public void a(x xVar) {
                                asVar.a(xVar.i());
                            }
                        });
                    } else {
                        asVar.a(new com.g.gysdk.b(GyCode.PREVERIFY_ERROR, GyErrorCode.UNKNOWN_ERROR, "运营商SDK初始化异常"));
                    }
                }

                @Override // com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    com.g.gysdk.b bVarA = com.g.gysdk.b.a(obj);
                    if (bVarA == null) {
                        bVarA = com.g.gysdk.b.a(GyCode.PREVERIFY_ERROR, th);
                    }
                    sVar.a(bVarA);
                }
            });
        } catch (Throwable th) {
            sVar.a(a(th, GyCode.PREVERIFY_ERROR, "getAccessCode"));
        }
    }

    public void a(String str, long j, ae.a aVar, ae.a aVar2, ae.a aVar3) {
        ap.a("ELogin saveKey from " + str);
        if (this.i) {
            ap.a("ELogin saveKey ignored, because already invoked");
            return;
        }
        this.i = true;
        this.f = aVar;
        this.h = aVar2;
        this.g = aVar3;
        try {
            a(a(-1));
        } catch (AndroidException e) {
            ap.e(e);
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT, d.e);
            jSONObject.put(ContextChain.TAG_INFRA, (j * 1000) + System.currentTimeMillis());
            if (aVar != null) {
                jSONObject.put("a", aVar.first);
                jSONObject.put("b", aVar.second);
                jSONObject.put("a1", aVar.b);
            }
            if (aVar2 != null) {
                jSONObject.put("c", aVar2.first);
                jSONObject.put("d", aVar2.second);
                jSONObject.put("c1", aVar2.b);
            }
            if (aVar3 != null) {
                jSONObject.put("g", aVar3.first);
                jSONObject.put("h", aVar3.second);
                jSONObject.put("g1", aVar3.b);
            }
            ap.a("ELogin saveKey, ctKey:" + aVar + " cu2Key:" + aVar3 + " cmKey:" + aVar2);
        } catch (Throwable th) {
            ap.e("ELogin saveKey new json error", th);
        }
        h.a().a(2, jSONObject.toString());
    }

    public void a(final String str, final String str2, final String str3, int i, long j, final int i2, final s sVar) {
        try {
            final o oVarA = a(i);
            as.a("verity_wait_register", b(j, i2)).a("register").a(new as.c() { // from class: com.g.gysdk.a.t.4
                @Override // com.g.gysdk.a.as.c, com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    if (e.b() == 2) {
                        oVarA.a(str, str2, str3, i2, new o.d() { // from class: com.g.gysdk.a.t.4.1
                            @Override // com.g.gysdk.a.o.d
                            public void a(y yVar) {
                                sVar.a(yVar.i());
                            }
                        });
                    } else {
                        sVar.a(new com.g.gysdk.b(GyCode.VERIFY_ERROR, GyErrorCode.UNKNOWN_ERROR, "注册失败或超时"));
                    }
                }
            });
        } catch (Throwable th) {
            sVar.a(a(th, GyCode.VERIFY_ERROR, (String) null));
        }
    }

    public void a(boolean z) {
        a = z;
        o oVar = this.f452c;
        if (oVar != null) {
            oVar.a(z);
        }
        o oVar2 = this.e;
        if (oVar2 != null) {
            oVar2.a(z);
        }
        o oVar3 = this.d;
        if (oVar3 != null) {
            oVar3.a(z);
        }
    }

    public String b() {
        try {
            return a(-2).a();
        } catch (Throwable unused) {
            return null;
        }
    }

    public void b(final long j, final int i, final s sVar) {
        String strI = "";
        if (!e()) {
            sVar.a(new com.g.gysdk.b(GyCode.LOGIN_ERROR, GyErrorCode.INVALID_PRELOGIN, "预登录无效").a("eLogin", ""));
            return;
        }
        try {
            o oVarA = a(-2);
            w wVarE = oVarA.e();
            if (wVarE != null) {
                strI = wVarE.i();
            }
            final String str = strI;
            oVarA.a(i, new o.a() { // from class: com.g.gysdk.a.t.2
                @Override // com.g.gysdk.a.o.a
                public void a(final v vVar) {
                    final com.g.gysdk.b bVarJ = vVar.j();
                    if (vVar.b()) {
                        as.a("login_wait_register", t.b(j, i)).a("register").a(new as.c() { // from class: com.g.gysdk.a.t.2.1
                            @Override // com.g.gysdk.a.as.c, com.g.gysdk.a.as.b
                            public void a(Object obj, Throwable th) {
                                if (e.b() == 2) {
                                    sVar.a(bVarJ);
                                    if (System.currentTimeMillis() - j < i - 100) {
                                        af.a(vVar.f(), vVar.c(), vVar.d(), vVar.e(), vVar.i(), str);
                                        return;
                                    }
                                    return;
                                }
                                com.g.gysdk.b bVarA = e.a();
                                if (bVarA == null) {
                                    bVarA = new com.g.gysdk.b(GyCode.LOGIN_ERROR, GyErrorCode.UNKNOWN_ERROR, "注册失败或超时");
                                }
                                bVarA.a("eLogin", t.a().f());
                                sVar.a(bVarA);
                            }
                        });
                    } else {
                        sVar.a(bVarJ);
                    }
                }
            });
        } catch (Throwable th) {
            sVar.a(a(th, GyCode.LOGIN_ERROR, "eLogin"));
        }
    }

    public boolean b(boolean z) {
        try {
            return a(z ? -1 : -2).f();
        } catch (Throwable th) {
            ap.a(th);
            return false;
        }
    }

    public void c() {
        aq.a(aq.b.Queue, new Runnable() { // from class: com.g.gysdk.a.t.5
            @Override // java.lang.Runnable
            public void run() {
                ad.b bVarA = ad.a();
                if (bVarA != null) {
                    t.this.a("getMenuKey", bVarA.d(), bVarA.a(), bVarA.c(), bVarA.b());
                }
            }
        });
    }

    public void d() {
        String strA = d.j ? h.a().a(2) : "";
        try {
            if (!TextUtils.isEmpty(strA)) {
                JSONObject jSONObject = new JSONObject(strA);
                if (!TextUtils.equals(jSONObject.getString(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT), d.e)) {
                    throw new IllegalStateException("not to init eLogin, gy appId changed");
                }
                long jOptLong = jSONObject.optLong(ContextChain.TAG_INFRA, -1L);
                if (jOptLong == -1) {
                    ap.c("ELogin not find parameterCacheTtl from db, ignored cache keys");
                    return;
                }
                long jCurrentTimeMillis = jOptLong - System.currentTimeMillis();
                ap.c("ELogin cache keys validTime = " + jCurrentTimeMillis);
                if (jCurrentTimeMillis <= 0) {
                    return;
                }
                String strOptString = jSONObject.optString("a");
                String strOptString2 = jSONObject.optString("a1");
                String strOptString3 = jSONObject.optString("b");
                String strOptString4 = jSONObject.optString("c");
                String strOptString5 = jSONObject.optString("c1");
                String strOptString6 = jSONObject.optString("d");
                String strOptString7 = jSONObject.optString("g");
                String strOptString8 = jSONObject.optString("g1");
                String strOptString9 = jSONObject.optString("h");
                this.f = ae.a.a(strOptString, strOptString3, strOptString2);
                this.h = ae.a.a(strOptString4, strOptString6, strOptString5);
                this.g = ae.a.a(strOptString7, strOptString9, strOptString8);
            }
            a(a(-1));
        } catch (Throwable th) {
            ap.e("ELogin init error", th);
        }
    }

    public boolean e() {
        return b(false);
    }

    public String f() {
        if (d.a(d.a.DEBUG_UI)) {
            return "proc***id";
        }
        try {
            return a(-2).e().f();
        } catch (Throwable th) {
            ap.a(th);
            return "";
        }
    }

    public String g() {
        if (d.a(d.a.DEBUG_UI)) {
            return "888***999";
        }
        try {
            return a(-2).e().i();
        } catch (Throwable th) {
            ap.a(th);
            return "";
        }
    }

    public String h() {
        if (d.a(d.a.DEBUG_UI)) {
            return "DEBUG_UI服务";
        }
        int i = AnonymousClass6.a[aw.a(-2).ordinal()];
        return i != 1 ? i != 2 ? i != 3 ? "Unknown服务" : "认证服务由联通统一认证提供" : "中国移动提供认证服务" : "天翼账号提供认证服务";
    }

    public String[] i() {
        String str;
        String str2;
        if (d.a(d.a.DEBUG_UI)) {
            str = "DEBUG_UI条款";
            str2 = "https://www.getui.com/verification";
        } else {
            int i = AnonymousClass6.a[aw.a(-2).ordinal()];
            if (i == 1) {
                str = "天翼账号服务与隐私协议";
                str2 = "https://e.189.cn/sdk/agreement/detail.do?hidetop=true";
            } else if (i == 2) {
                str = "中国移动认证服务条款";
                str2 = "https://wap.cmpassport.com/resources/html/contract.html";
            } else if (i != 3) {
                str = "Unknown条款";
                str2 = "https://unknown";
            } else {
                str = "联通统一认证服务条款";
                str2 = "https://msv6.wosms.cn/html/oauth/protocol2.html";
            }
        }
        return new String[]{str, str2};
    }
}
