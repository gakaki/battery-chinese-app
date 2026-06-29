package com.g.gysdk.a;

import android.content.Context;
import android.text.TextUtils;
import com.g.gysdk.EloginActivityParam;
import com.g.gysdk.GYResponse;
import com.g.gysdk.GyCallBack;
import com.g.gysdk.GyCode;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.GyPreloginResult;
import com.g.gysdk.a.as;
import com.getui.gtc.api.GtcIdCallback;
import com.getui.gtc.api.GtcManager;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.dim.Caller;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public class c {
    private static final com.g.gysdk.a[] a = new com.g.gysdk.a[0];
    private static final AtomicInteger b = new AtomicInteger(0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final AtomicInteger f433c = new AtomicInteger(0);
    private static final List<com.g.gysdk.a> d = new ArrayList();
    private static final AtomicInteger e = new AtomicInteger(0);
    private static final AtomicInteger f = new AtomicInteger(0);
    private static final AtomicInteger g = new AtomicInteger(0);

    static class a extends com.g.gysdk.a {
        public a(GyCallBack gyCallBack, boolean z) {
            super(gyCallBack, z);
        }
    }

    public static GyPreloginResult a() {
        GyPreloginResult gyPreloginResult = new GyPreloginResult();
        gyPreloginResult.setValid(a(false));
        gyPreloginResult.setOperator(aw.a(-2).f);
        String[] strArrI = t.a().i();
        gyPreloginResult.setPrivacyName(strArrI[0]);
        gyPreloginResult.setPrivacyUrl(strArrI[1]);
        return gyPreloginResult;
    }

    public static void a(final int i, final com.g.gysdk.a aVar) {
        List<com.g.gysdk.a> list = d;
        synchronized (list) {
            AtomicInteger atomicInteger = f433c;
            if (atomicInteger.get() == 1) {
                list.add(aVar);
                return;
            }
            atomicInteger.set(1);
            final long jCurrentTimeMillis = System.currentTimeMillis();
            as.a("preLogin", i).a("gy_init").a(new as.b() { // from class: com.g.gysdk.a.c.3
                @Override // com.g.gysdk.a.as.b
                public void a(final as asVar) {
                    if (c.b.get() != 2) {
                        asVar.a(new com.g.gysdk.b(GyCode.PRELOGIN_ERROR, GyErrorCode.SDK_INIT_ERROR, ""));
                    } else {
                        t.a().a(jCurrentTimeMillis, i, new s() { // from class: com.g.gysdk.a.c.3.1
                            @Override // com.g.gysdk.a.s
                            public void a(com.g.gysdk.b bVar) {
                                asVar.a(bVar);
                            }
                        });
                    }
                }

                @Override // com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    com.g.gysdk.b bVarB = c.b(GyCode.PRELOGIN_ERROR, obj, th);
                    bVarB.a("timeout", Integer.valueOf(i));
                    if (bVarB.a()) {
                        ao.a("preLogin success, response:" + bVarB.toString());
                    } else {
                        ao.b("preLogin failed, response:" + bVarB.toString());
                    }
                    if (bVarB.d() == null) {
                        bVarB.a("preLogin", "");
                    }
                    bVarB.a("isAuto", Boolean.valueOf(aVar instanceof a));
                    bVarB.a("fetchInfo", (Serializable) ac.a().b());
                    com.g.gysdk.a.a(aVar, bVarB);
                    synchronized (c.d) {
                        c.f433c.set(bVarB.a() ? 2 : 3);
                        if (c.d.isEmpty()) {
                            return;
                        }
                        com.g.gysdk.a[] aVarArr = (com.g.gysdk.a[]) c.d.toArray(c.a);
                        c.d.clear();
                        for (com.g.gysdk.a aVar2 : aVarArr) {
                            bVarB.a("isAuto", Boolean.valueOf(aVar2 instanceof a));
                            com.g.gysdk.a.a(aVar2, bVarB);
                        }
                    }
                }
            });
        }
    }

    public static void a(final Context context, final com.g.gysdk.a aVar) {
        try {
            if (context == null) {
                throw new IllegalArgumentException("context is null");
            }
            if (!CommonUtil.isMainProcess(context)) {
                throw new IllegalStateException("not main process");
            }
            AtomicInteger atomicInteger = b;
            if (atomicInteger.compareAndSet(0, 1)) {
                as.b("gy_init").a(new as.b() { // from class: com.g.gysdk.a.c.1
                    private void a() {
                        String strInitialize = GtcManager.getInstance().initialize(d.c(), Caller.GY, new GtcIdCallback.Stub() { // from class: com.g.gysdk.a.c.1.1
                            @Override // com.getui.gtc.api.GtcIdCallback
                            public void onFailure(String str) {
                                StringBuilder sb = new StringBuilder("gtc init error: ");
                                if (str == null) {
                                    str = "null";
                                }
                                sb.append(str);
                                ap.e(sb.toString());
                            }

                            @Override // com.getui.gtc.api.GtcIdCallback
                            public void onSuccess(String str) {
                            }
                        });
                        d.g = strInitialize;
                        d.h = strInitialize;
                        e.c();
                        k.a();
                        c.j();
                        b.a();
                        com.g.gysdk.view.b.b();
                    }

                    @Override // com.g.gysdk.a.as.b
                    public void a(as asVar) {
                        GyErrorCode gyErrorCodeA = d.a(context);
                        if (gyErrorCodeA != GyErrorCode.SUCCESS) {
                            asVar.a(new com.g.gysdk.b(GyCode.UNKNOWN_ERROR, gyErrorCodeA, ""));
                            return;
                        }
                        com.g.gysdk.view.c.a().a(context);
                        t.a().d();
                        asVar.a(new com.g.gysdk.b(GyCode.SUCCESS, GyErrorCode.SUCCESS, ""));
                        a();
                    }

                    @Override // com.g.gysdk.a.as.b
                    public void a(Object obj, Throwable th) {
                        com.g.gysdk.b bVarA = com.g.gysdk.b.a(obj);
                        if (bVarA == null) {
                            bVarA = com.g.gysdk.b.a(GyCode.UNKNOWN_ERROR, th);
                        }
                        if (bVarA.a()) {
                            ao.a("gy init success");
                        } else {
                            ao.b("gy init error, response:" + bVarA.toString());
                        }
                        aVar.a(true);
                        bVarA.a("init", "");
                        c.b.set(bVarA.a() ? 2 : 3);
                        com.g.gysdk.a.a(aVar, bVarA);
                    }
                });
                return;
            }
            ao.b("gysdk already inited, please not init again!");
            int i = atomicInteger.get();
            if (i == 2) {
                com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.SUCCESS, GyErrorCode.SUCCESS, "already inited"));
            } else if (i == 3) {
                com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.UNKNOWN_ERROR, GyErrorCode.SDK_INIT_ERROR, "already inited"));
            } else {
                com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.UNKNOWN_ERROR, GyErrorCode.OPERATE_DOING, "Initializing"));
            }
        } catch (Throwable th) {
            ao.a("gysdk init exception:", th);
            com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.UNKNOWN_ERROR, GyErrorCode.SDK_INIT_ERROR, ar.a(th)));
        }
    }

    public static void a(final String str, final int i, final com.g.gysdk.a aVar) {
        AtomicInteger atomicInteger = f;
        if (atomicInteger.get() == 1) {
            ao.b("preVerify doing, pls retry later");
            com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.PREVERIFY_ERROR, GyErrorCode.OPERATE_DOING, "").a("getAccessCode", ""));
        } else {
            atomicInteger.set(1);
            final long jCurrentTimeMillis = System.currentTimeMillis();
            as.a("preVerify", i).a("gy_init").a(new as.b() { // from class: com.g.gysdk.a.c.5
                @Override // com.g.gysdk.a.as.b
                public void a(final as asVar) {
                    if (c.b.get() != 2) {
                        asVar.a(new com.g.gysdk.b(GyCode.PREVERIFY_ERROR, GyErrorCode.SDK_INIT_ERROR, ""));
                    } else {
                        t.a().a(str, jCurrentTimeMillis, i, new s() { // from class: com.g.gysdk.a.c.5.1
                            @Override // com.g.gysdk.a.s
                            public void a(com.g.gysdk.b bVar) {
                                asVar.a(bVar);
                            }
                        });
                    }
                }

                @Override // com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    com.g.gysdk.b bVarB = c.b(GyCode.PREVERIFY_ERROR, obj, th);
                    if (bVarB.a()) {
                        c.f.set(2);
                        ao.a("preVerify success, response:" + bVarB.toString());
                    } else {
                        c.f.set(3);
                        ao.b("preVerify failed, response:" + bVarB.toString());
                    }
                    if (bVarB.d() == null) {
                        bVarB.a("getAccessCode", "");
                    }
                    com.g.gysdk.a.a(aVar, bVarB);
                }
            });
        }
    }

    public static void a(final String str, final String str2, final String str3, final int i, final int i2, final com.g.gysdk.a aVar) {
        AtomicInteger atomicInteger = g;
        if (atomicInteger.get() == 1) {
            ao.b("verify doing, pls retry later");
            com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.VERIFY_ERROR, GyErrorCode.OPERATE_DOING, ""));
        } else {
            atomicInteger.set(1);
            final long jCurrentTimeMillis = System.currentTimeMillis();
            as.a("verify", i2).a(1, 2).a(new as.b() { // from class: com.g.gysdk.a.c.6
                @Override // com.g.gysdk.a.as.b
                public void a(final as asVar) {
                    if (c.b.get() != 2) {
                        asVar.a(new com.g.gysdk.b(GyCode.VERIFY_ERROR, GyErrorCode.SDK_INIT_ERROR, ""));
                    } else {
                        t.a().a(str, str2, str3, i, jCurrentTimeMillis, i2, new s() { // from class: com.g.gysdk.a.c.6.1
                            @Override // com.g.gysdk.a.s
                            public void a(com.g.gysdk.b bVar) {
                                asVar.a(bVar);
                            }
                        });
                    }
                }

                @Override // com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    com.g.gysdk.b bVarB = c.b(GyCode.VERIFY_ERROR, obj, th);
                    if (bVarB.a()) {
                        c.g.set(2);
                        ao.a("verify success, response:" + bVarB.toString());
                    } else {
                        c.g.set(3);
                        ao.b("verify failed, response:" + bVarB.toString());
                    }
                    com.g.gysdk.a.a(aVar, bVarB);
                }
            });
        }
    }

    public static void a(final boolean z, final EloginActivityParam eloginActivityParam, final int i, final com.g.gysdk.a aVar) {
        AtomicInteger atomicInteger = e;
        if (atomicInteger.get() == 1) {
            ao.b("login doing, pls retry later");
            com.g.gysdk.a.a(aVar, new com.g.gysdk.b(GyCode.LOGIN_ERROR, GyErrorCode.OPERATE_DOING, "重复").a("eLogin", t.a().f()));
        } else {
            atomicInteger.set(1);
            final long jCurrentTimeMillis = System.currentTimeMillis();
            as.a("login", i).a(1, 2).a(new as.b() { // from class: com.g.gysdk.a.c.4
                @Override // com.g.gysdk.a.as.b
                public void a(final as asVar) {
                    if (c.b.get() != 2) {
                        asVar.a(new com.g.gysdk.b(GyCode.LOGIN_ERROR, GyErrorCode.SDK_INIT_ERROR, ""));
                        return;
                    }
                    if (!t.a().e()) {
                        asVar.a(new com.g.gysdk.b(GyCode.LOGIN_ERROR, GyErrorCode.INVALID_PRELOGIN, "预登录无效"));
                    } else if (z) {
                        asVar.a(new com.g.gysdk.b(GyCode.SUCCESS, GyErrorCode.SUCCESS, "开启页面监听"));
                    } else {
                        b.a("clickOnLogin", GyErrorCode.SUCCESS, t.a().f(), d.a());
                        t.a().b(jCurrentTimeMillis, i, new s() { // from class: com.g.gysdk.a.c.4.1
                            @Override // com.g.gysdk.a.s
                            public void a(com.g.gysdk.b bVar) {
                                asVar.a(bVar);
                            }
                        });
                    }
                }

                @Override // com.g.gysdk.a.as.b
                public void a(Object obj, Throwable th) {
                    com.g.gysdk.b bVarB = c.b(GyCode.LOGIN_ERROR, obj, th);
                    if (bVarB.a()) {
                        c.e.set(2);
                        if (z) {
                            ao.a("login, start UIHelper");
                            com.g.gysdk.view.b.a(eloginActivityParam, i, aVar);
                            return;
                        } else {
                            ao.a("login success, response:" + bVarB.toString());
                        }
                    } else {
                        c.e.set(3);
                        ao.b("login failed, response:" + bVarB.toString());
                    }
                    if (bVarB.d() == null) {
                        bVarB.a("eLogin", t.a().f());
                    }
                    com.g.gysdk.a.a(aVar, bVarB);
                }
            });
        }
    }

    public static boolean a(boolean z) {
        return t.a().b(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static com.g.gysdk.b b(GyCode gyCode, Object obj, Throwable th) {
        if (b.get() == 0) {
            return new com.g.gysdk.b(gyCode, GyErrorCode.SDK_NOT_INITED, "");
        }
        com.g.gysdk.b bVarA = com.g.gysdk.b.a(obj);
        if (bVarA != null && bVarA.a()) {
            return bVarA;
        }
        if (bVarA == null) {
            bVarA = e.a();
        }
        return bVarA == null ? com.g.gysdk.b.a(gyCode, th) : bVarA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void j() {
        if (!d.i) {
            ap.a("checkAutoPreLogin not allow");
            return;
        }
        if (aw.a(d.c()) != GyErrorCode.SUCCESS) {
            ap.a("checkAutoPreLogin skipped, because no mobile data");
            return;
        }
        if (k.d()) {
            String strA = h.a().a(4);
            if (!TextUtils.isEmpty(strA)) {
                try {
                    if (System.currentTimeMillis() - Long.parseLong(strA) <= k.e() * 1000) {
                        return;
                    }
                } catch (Throwable th) {
                    ap.e("lastAutoPreLoginTime convert to long failed", th);
                }
            }
            a(10000, new a(new GyCallBack() { // from class: com.g.gysdk.a.c.2
                @Override // com.g.gysdk.GyCallBack
                public void onFailed(GYResponse gYResponse) {
                    ap.e("auto prelogin failed:" + gYResponse);
                }

                @Override // com.g.gysdk.GyCallBack
                public void onSuccess(GYResponse gYResponse) {
                    h.a().a(4, String.valueOf(System.currentTimeMillis()));
                    ap.a("auto prelogin success:" + gYResponse);
                }
            }, true));
        }
    }
}
