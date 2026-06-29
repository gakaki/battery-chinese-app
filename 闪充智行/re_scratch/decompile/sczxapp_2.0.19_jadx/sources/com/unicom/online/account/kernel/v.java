package com.unicom.online.account.kernel;

import android.content.Context;
import android.text.TextUtils;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.common.WXConfig;
import com.taobao.weex.common.WXModule;
import com.taobao.weex.http.WXHttpUtil;
import com.taobao.weex.performance.WXInstanceApm;
import com.unicom.online.account.kernel.ac;
import io.dcloud.common.constant.AbsoluteConst;
import java.net.URLDecoder;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.spec.X509EncodedKeySpec;
import java.util.HashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import javax.crypto.Cipher;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class v {
    w a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ExecutorService f566c = Executors.newSingleThreadExecutor();
    private ScheduledExecutorService b = Executors.newScheduledThreadPool(1);

    static String a(Context context, int i) {
        String str;
        String strA;
        String strA2;
        String strA3;
        String string = "";
        try {
            String strB = ah.b();
            StringBuilder sb = new StringBuilder();
            sb.append(System.currentTimeMillis());
            String string2 = sb.toString();
            String strC = aa.c();
            String packageName = context.getPackageName();
            String strB2 = ai.b(2);
            String strA4 = ai.a();
            String strSubstring = strA4.substring(0, 16);
            String strSubstring2 = strA4.substring(16, 32);
            e.a().f561c = System.currentTimeMillis();
            if (aa.a) {
                str = "3.1";
                strA = n.a(q.a(strB2.getBytes("Utf-8"), strSubstring.getBytes(), strSubstring2.getBytes()));
                strA2 = n.a(q.a(strA4.getBytes(), o.a("045C5DD4890819CEB16B0A66ED62B2FFA29B08F3CBF344A52A3A100ECB271BBEF3A9BC3743E753CA16EF238A1E55B72E95659A70425064D506B48F8EE3442786F7")));
            } else {
                str = "2.1";
                strA = ai.a(strB2, strSubstring, strSubstring2);
                PublicKey publicKeyGeneratePublic = KeyFactory.getInstance(com.alipay.sdk.m.p.d.a).generatePublic(new X509EncodedKeySpec(n.b("MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCVc1ecjpc5k7TkabF935iQONDZ0/E5XWPVv9FEsI59XTRW0+BCMK1MODRSWMvHFrPMh9ZilnRr7qXuAKCBEynQEghmpIVvMYhFu48FAI9bKfkI5lKuQK+tc4X0+zTbNrpedNoKXK4C7dDjTETBH6prwWE9j5WsAf0gbjUbIs3FxwIDAQAB")));
                Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
                cipher.init(1, publicKeyGeneratePublic);
                strA2 = n.a(cipher.doFinal(strA4.getBytes()));
            }
            String strA5 = aa.e.equalsIgnoreCase("sm3") ? ai.a(context, context.getPackageName()) : ai.a(context, context.getPackageName(), aa.e);
            if (aa.a(i)) {
                strA3 = ah.a();
                if (!TextUtils.isEmpty(strA3)) {
                    strA3 = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
                }
            } else {
                strA3 = "";
            }
            String str2 = strA5 + "\n" + strB + "\n" + str + "\njson\n" + strA3 + "\n" + packageName + "\n" + strA + "\n" + strC + "\n" + strA2 + "\n" + string2;
            String strReplaceAll = str2.replaceAll("\n", "");
            String strC2 = aa.a ? ai.c(strReplaceAll) : ai.a(strReplaceAll);
            ag.a("unSignDebugInfo=".concat(String.valueOf(str2)));
            String strA6 = n.a(strA);
            String strA7 = n.a(strA2);
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("androidMd5", strA5);
            jSONObject.put("apiKey", strB);
            jSONObject.put(com.alipay.sdk.m.n.c.m, str);
            jSONObject.put(AbsoluteConst.JSON_KEY_FORMAT, "json");
            if (aa.a(i)) {
                jSONObject.put("operator", strA3);
            }
            jSONObject.put("packName", packageName);
            jSONObject.put("privateIp", strA6);
            jSONObject.put("sdkVersion", strC);
            jSONObject.put("secretKey", strA7);
            jSONObject.put("timeStamp", string2);
            jSONObject.put("sign", strC2);
            string = jSONObject.toString();
            ag.b("getPreCheckParam_CU_Oath: param ok  \n");
            return string;
        } catch (Exception unused) {
            ag.b();
            return string;
        }
    }

    private void a(final Context context, final int i, final x xVar) throws Throwable {
        ag.b("\n■★■★■★■★■★■★■★■★■★■\nrequestPreCheck()\n■★■★■★■★■★■★■★■★■★■\n");
        try {
            int iB = ai.b(context.getApplicationContext());
            ah.d(iB);
            ag.b("-1=NULL; 0=流量; 1=双开; 2=WIFI; networkType = ".concat(String.valueOf(iB)));
            try {
                if (iB == 1) {
                    final long jCurrentTimeMillis = System.currentTimeMillis();
                    ac.a().a(context, new ac.a() { // from class: com.unicom.online.account.kernel.v.3
                        @Override // com.unicom.online.account.kernel.ac.a
                        public final void a(boolean z, Object obj) throws Throwable {
                            if (!z) {
                                xVar.a(i, 410003, "无法切换至数据网络");
                                return;
                            }
                            long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
                            e.a().b = jCurrentTimeMillis2;
                            ag.b("selectDataChannel:".concat(String.valueOf(jCurrentTimeMillis2)));
                            v.this.a(context, i, obj, xVar);
                        }
                    });
                    return;
                } else if (iB != 0) {
                    xVar.a(i, 410004, "数据网络未开启");
                    return;
                } else {
                    e.a().b = 0L;
                    a(context, i, (Object) null, xVar);
                    return;
                }
            } catch (Exception e) {
                e = e;
            }
        } catch (Exception e2) {
            e = e2;
        }
        ag.b();
        xVar.a(i, 410005, "网络判断异常" + e.getMessage());
    }

    static /* synthetic */ void a(v vVar) {
        try {
            ScheduledExecutorService scheduledExecutorService = vVar.b;
            if (scheduledExecutorService != null) {
                scheduledExecutorService.shutdownNow();
                vVar.b = null;
            }
        } catch (Exception unused) {
            ag.b();
        }
    }

    private void b(Context context, int i) throws Throwable {
        a(context, i, new x() { // from class: com.unicom.online.account.kernel.v.2
            @Override // com.unicom.online.account.kernel.x
            public final void a(int i2, int i3, String str) {
                synchronized (v.this) {
                    if (v.this.a == null) {
                        return;
                    }
                    if (i3 == 1) {
                        try {
                            JSONObject jSONObject = new JSONObject(str);
                            int iOptInt = jSONObject.optInt("code");
                            String strOptString = jSONObject.optString("msg");
                            String strOptString2 = jSONObject.optString("data");
                            String strOptString3 = jSONObject.optString("seq");
                            if (iOptInt == 100) {
                                String strA = ai.a();
                                String strSubstring = strA.substring(0, 16);
                                String strSubstring2 = strA.substring(16, 32);
                                String str2 = aa.a ? new String(q.b(n.b(strOptString2), strSubstring.getBytes(), strSubstring2.getBytes())) : URLDecoder.decode(ai.b(strOptString2, strSubstring, strSubstring2), "UTF-8");
                                if (TextUtils.isEmpty(str2)) {
                                    ag.a(2, "\nmsg=" + strOptString + "\ndata=" + strOptString2 + "\nseq=" + strOptString3 + "\n");
                                    v.this.a.a(i2, 410002, "数据异常", strOptString2, strOptString3);
                                } else {
                                    ag.a(2, "\nmsg=" + strOptString + "\ncontent=" + str2 + "\nseq=" + strOptString3 + "\n");
                                    w wVar = v.this.a;
                                    try {
                                        if (wVar.a != null) {
                                            JSONObject jSONObject2 = new JSONObject();
                                            jSONObject2.put(WXModule.RESULT_CODE, 100);
                                            jSONObject2.put("resultMsg", strOptString);
                                            jSONObject2.put("seq", strOptString3);
                                            if (TextUtils.isEmpty(str2)) {
                                                jSONObject2.put("resultData", "");
                                            } else {
                                                try {
                                                    jSONObject2.put("resultData", new JSONObject(str2));
                                                } catch (JSONException unused) {
                                                    jSONObject2.put("resultData", str2);
                                                }
                                                if (aa.b(i2)) {
                                                    jSONObject2.put("exp", System.currentTimeMillis() + 60000);
                                                }
                                            }
                                            wVar.a.onResult(jSONObject2.toString());
                                            wVar.a = null;
                                        }
                                    } catch (Exception unused2) {
                                        ag.b();
                                    }
                                }
                            } else {
                                if (iOptInt == -2 && !TextUtils.isEmpty(ah.e())) {
                                    strOptString = strOptString + "apn is " + ah.e();
                                }
                                String str3 = strOptString;
                                ag.a(2, "\nmsg=" + str3 + "\ndata=" + strOptString2 + "\nseq=" + strOptString3 + "\n");
                                v.this.a.a(i2, iOptInt, str3, strOptString2, strOptString3);
                            }
                        } catch (Exception e) {
                            ag.a(2, "\nresponse=" + str + "\n");
                            v.this.a.a(i2, 410002, "异常" + e.getMessage(), str, "");
                        }
                    } else {
                        ag.a(2, "\nresponse=" + str + "\n");
                        v.this.a.a(i2, i3, str, "", "seqAndroidEmpty");
                    }
                    v.this.a = null;
                    v.a(v.this);
                }
            }
        });
    }

    public final void a(Context context, int i, final int i2, h hVar) throws Throwable {
        w wVar = new w();
        this.a = wVar;
        wVar.a = hVar;
        try {
            this.b.schedule(new Runnable() { // from class: com.unicom.online.account.kernel.v.1
                @Override // java.lang.Runnable
                public final void run() {
                    synchronized (v.this) {
                        if (v.this.a != null) {
                            v.this.a.a(i2, 410000, "请求超时", "", "");
                            v.this.a = null;
                            v.a(v.this);
                        }
                    }
                }
            }, i, TimeUnit.MILLISECONDS);
            b(context, i2);
        } catch (Exception unused) {
            ag.b();
        }
    }

    final void a(final Context context, int i, final Object obj, x xVar) throws Throwable {
        final int i2;
        final x xVar2;
        synchronized (this) {
            try {
                try {
                    i2 = i;
                    xVar2 = xVar;
                    try {
                        this.f566c.submit(new Runnable() { // from class: com.unicom.online.account.kernel.v.4
                            @Override // java.lang.Runnable
                            public final void run() {
                                try {
                                    int i3 = i2;
                                    if (i3 != 2 && i3 != 3 && i3 != 4 && i3 != 5 && i3 != 24 && i3 != 25) {
                                        xVar2.a(i3, 410009, "410009no this type");
                                        return;
                                    }
                                    String str = ah.b(i2) + ae.a(v.a(context, i2), com.alipay.sdk.m.w.a.p);
                                    e.a().d = 0;
                                    y yVar = new y();
                                    Context context2 = context;
                                    HashMap<String, String> map = new HashMap<>();
                                    map.put(WXHttpUtil.KEY_USER_AGENT, "Mozilla/5.0 (Linux; U; Android %s) AppleWebKit/533.1 (KHTML, like Gecko) Version/4.0 %sSafari/533.1");
                                    map.put("netType", "2");
                                    map.put(WXConfig.os, WXEnvironment.OS);
                                    map.put("Accept", "*/*");
                                    String strA = yVar.a(context2, str, map, obj);
                                    if (ah.g() == 1) {
                                        try {
                                            ac.a().b();
                                            ag.b("\n  WIFI + 流量 \n call releaseNetwork() \n");
                                        } catch (Exception unused) {
                                            ag.b();
                                        }
                                    }
                                    if (TextUtils.isEmpty(strA)) {
                                        xVar2.a(i2, 410002, "网络请求响应为空");
                                    } else {
                                        xVar2.a(i2, 1, strA);
                                    }
                                } catch (Exception unused2) {
                                    ag.b();
                                }
                            }
                        });
                    } catch (Exception e) {
                        e = e;
                        xVar2.a(i2, 410009, "410009" + e.getMessage());
                    }
                } catch (Throwable th) {
                    th = th;
                    throw th;
                }
            } catch (Exception e2) {
                e = e2;
                i2 = i;
                xVar2 = xVar;
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        }
    }
}
