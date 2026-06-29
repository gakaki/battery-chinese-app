package com.unicom.online.account.shield;

import android.content.Context;
import android.os.Handler;
import com.taobao.weex.common.WXModule;
import com.unicom.online.account.kernel.a;
import com.unicom.online.account.kernel.aa;
import com.unicom.online.account.kernel.b;
import com.unicom.online.account.kernel.i;
import io.dcloud.common.util.Md5Utils;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class UniAccountHelper {
    public static final int CU_GET_TOKEN_GM = 3;
    public static final int CU_GET_TOKEN_IT = 2;
    public static final int CU_GET_UAID_GM = 25;
    public static final int CU_GET_UAID_IT = 24;
    public static final int CU_MOBILE_AUTH_GM = 5;
    public static final int CU_MOBILE_AUTH_IT = 4;
    private static final int ID_0_STOP_ONCE_SUCCESS = 0;
    private static final int ID_1_STOP_ALL_SEND = 1;
    private static final int LOOP_TYPE_TOKEN = 1;
    private static final int LOOP_TYPE_UAID = 2;
    private static final int LoopMaxNum = 5;
    private static int LoopTypeFlag = 0;
    private static final int SUCCESS = 100;
    private static int loopNumCommon;
    private static int loopNumToken;
    private static int loopNumUaid;
    private static volatile UniAccountHelper s_instance;
    private Context mContext = null;
    Handler mainHandler;

    private UniAccountHelper() {
    }

    private static int clrLoopTypeFlag() {
        LoopTypeFlag = 0;
        return 0;
    }

    private void cuGetTokenLoop(int i, int i2, int i3, ResultListener resultListener) throws Throwable {
        a.a("cuGetTokenLoop ---> " + System.currentTimeMillis());
        if (isInUaidLoop()) {
            initFail(i2, resultListener, "GetUaid中,稍后再试");
            return;
        }
        if (isInTokenLoop()) {
            initFail(i2, resultListener, "GetToken中,稍后再试");
            return;
        }
        setLoopTypeFlag(1);
        int iLoopNumAdd = loopNumToken + loopNumAdd(i);
        loopNumToken = iLoopNumAdd;
        loopNumCommon = iLoopNumAdd;
        cuGetTokenUaidLoopCommon(0, i2, i3, resultListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cuGetTokenUaidLoopCommon(final int i, final int i2, final int i3, final ResultListener resultListener) throws Throwable {
        if (loopNumCommon == 0) {
            cuResetLoopSrc();
        } else if (i != 1) {
            cuPreGetToken(i3, i2, "cuPreGetToken", new ResultListener() { // from class: com.unicom.online.account.shield.UniAccountHelper.1
                @Override // com.unicom.online.account.shield.ResultListener
                public void onResult(String str) throws Throwable {
                    try {
                        UniAccountHelper.this.loopNumCommonMinus();
                        JSONObject jSONObject = new JSONObject(str);
                        b.d(jSONObject.optString("seq"));
                        int i4 = jSONObject.getInt(WXModule.RESULT_CODE);
                        jSONObject.put("type", i2);
                        if (i4 == 100 || UniAccountHelper.loopNumCommon == 0) {
                            UniAccountHelper.cuResetLoopSrc();
                            resultListener.onResult(str);
                        } else if (UniAccountHelper.loopNumCommon > 0) {
                            UniAccountHelper.this.cuGetTokenUaidLoopCommon(i, i2, i3, resultListener);
                        }
                    } catch (JSONException unused) {
                        a.a();
                    }
                }
            });
        } else {
            cuPreGetToken(i3, i2, "cuPreGetToken", new ResultListener() { // from class: com.unicom.online.account.shield.UniAccountHelper.2
                @Override // com.unicom.online.account.shield.ResultListener
                public void onResult(String str) throws Throwable {
                    try {
                        UniAccountHelper.this.loopNumCommonMinus();
                        JSONObject jSONObject = new JSONObject(str);
                        b.d(jSONObject.optString("seq"));
                        jSONObject.put("type", i2);
                        resultListener.onResult(str);
                        if (UniAccountHelper.loopNumCommon == 0) {
                            UniAccountHelper.cuResetLoopSrc();
                        } else if (UniAccountHelper.loopNumCommon > 0) {
                            UniAccountHelper.this.cuGetTokenUaidLoopCommon(i, i2, i3, resultListener);
                        }
                    } catch (JSONException unused) {
                        a.a();
                    }
                }
            });
        }
    }

    private void cuGetUaid(int i, ResultListener resultListener) throws Throwable {
        cuGetUaidLoop(1, i, resultListener);
    }

    private void cuGetUaidLoop(int i, int i2, int i3, ResultListener resultListener) throws Throwable {
        a.a("cuGetUaidLoop ---> " + System.currentTimeMillis());
        if (isInTokenLoop()) {
            initFail(i2, resultListener, "GetToken中,稍后再试");
            return;
        }
        if (isInUaidLoop()) {
            initFail(i2, resultListener, "GetUaid中,稍后再试");
            return;
        }
        setLoopTypeFlag(2);
        int iLoopNumAdd = loopNumUaid + loopNumAdd(i);
        loopNumUaid = iLoopNumAdd;
        loopNumCommon = iLoopNumAdd;
        cuGetTokenUaidLoopCommon(0, i2, i3, resultListener);
    }

    private void cuGetUaidLoop(int i, int i2, ResultListener resultListener) throws Throwable {
        cuGetUaidLoop(i, aa.a ? 25 : 24, i2, resultListener);
    }

    private static boolean cuIsToken(int i) {
        return aa.a(i);
    }

    private static boolean cuIsUaid(int i) {
        return aa.b(i);
    }

    /* JADX WARN: Code restructure failed: missing block: B:21:0x0062, code lost:
    
        if (r2 > java.lang.System.currentTimeMillis()) goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0064, code lost:
    
        r11.onResult(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x007b, code lost:
    
        if (r2 > java.lang.System.currentTimeMillis()) goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:?, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void cuPreGetToken(int r8, final int r9, final java.lang.String r10, final com.unicom.online.account.shield.ResultListener r11) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 244
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unicom.online.account.shield.UniAccountHelper.cuPreGetToken(int, int, java.lang.String, com.unicom.online.account.shield.ResultListener):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void cuResetLoopSrc() {
        loopNumCommon = 0;
        loopNumToken = 0;
        loopNumUaid = 0;
        clrLoopTypeFlag();
    }

    public static String getCertFingerType() {
        return aa.e;
    }

    private String getHostName() {
        i.a();
        return i.g();
    }

    public static UniAccountHelper getInstance() {
        if (s_instance == null) {
            synchronized (UniAccountHelper.class) {
                if (s_instance == null) {
                    s_instance = new UniAccountHelper();
                }
            }
        }
        return s_instance;
    }

    private static int getLoopTypeFlag() {
        return LoopTypeFlag;
    }

    private String getSdkVersion() {
        i.a();
        return i.b();
    }

    private void initFail(int i, ResultListener resultListener, String str) {
        a.b("type:" + i + "\nmsg:" + str);
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(WXModule.RESULT_CODE, 410021);
            jSONObject.put("resultMsg", str);
            jSONObject.put("resultData", "");
            jSONObject.put("seq", "");
            cuResetLoopSrc();
            if (resultListener != null) {
                resultListener.onResult(jSONObject.toString());
            }
        } catch (Exception unused) {
            a.a();
        }
    }

    private static boolean isInTokenLoop() {
        return (LoopTypeFlag & 1) != 0;
    }

    private static boolean isInUaidLoop() {
        return (LoopTypeFlag & 2) != 0;
    }

    private int loopNumAdd(int i) {
        if (i >= 5) {
            return 5;
        }
        if (i <= 1) {
            return 1;
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loopNumCommonMinus() {
        int i = loopNumCommon;
        loopNumCommon = i > 5 ? 4 : i > 0 ? i - 1 : 0;
    }

    private static int setLoopTypeFlag(int i) {
        int i2 = i | LoopTypeFlag;
        LoopTypeFlag = i2;
        return i2;
    }

    public UniAccountHelper clearCache() {
        if (this.mContext == null) {
            a.a("clearCache sdk未初始化 ---> " + System.currentTimeMillis());
            return null;
        }
        b.a();
        i.a();
        i.e(this.mContext);
        return s_instance;
    }

    public String cuDebugInfo(String str) {
        return this.mContext == null ? "sdk 未初始化, context 为空" : i.a().a(str);
    }

    public void cuGetToken(int i, ResultListener resultListener) {
        cuPreGetToken(i, aa.a ? 3 : 2, "cuPreGetToken", resultListener);
    }

    public void cuGetTokenLoop(int i, int i2, ResultListener resultListener) throws Throwable {
        cuGetTokenLoop(i, aa.a ? 3 : 2, i2, resultListener);
    }

    public void cuMobileAuth(int i, ResultListener resultListener) {
        cuPreGetToken(i, aa.a ? 5 : 4, "cuPreGetToken", resultListener);
    }

    public boolean getUseCacheFlag() {
        return aa.d;
    }

    public UniAccountHelper init(Context context, String str) {
        return init(context, str, false);
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x00f3 A[Catch: Exception -> 0x00f7, TRY_LEAVE, TryCatch #0 {Exception -> 0x00f7, blocks: (B:15:0x0038, B:17:0x003e, B:20:0x0046, B:22:0x0050, B:23:0x0058, B:25:0x0063, B:26:0x0068, B:28:0x0089, B:31:0x00c2, B:32:0x00c5, B:33:0x00f3, B:29:0x00b0), top: B:40:0x0038, inners: #1 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public com.unicom.online.account.shield.UniAccountHelper init(android.content.Context r5, java.lang.String r6, boolean r7) {
        /*
            Method dump skipped, instruction units count: 270
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unicom.online.account.shield.UniAccountHelper.init(android.content.Context, java.lang.String, boolean):com.unicom.online.account.shield.UniAccountHelper");
    }

    public UniAccountHelper initHostName(String str) {
        i.a();
        if (i.b(str)) {
            return s_instance;
        }
        a.b("初始化参数错误");
        return null;
    }

    public void releaseNetwork() {
        i.a();
        i.j();
    }

    public UniAccountHelper setCBinMainThread(boolean z) {
        aa.f = z;
        return s_instance;
    }

    public UniAccountHelper setCertFingerType(String str) {
        if (!str.equalsIgnoreCase(Md5Utils.ALGORITHM) && !str.equalsIgnoreCase("SHA1") && !str.equalsIgnoreCase("SHA256") && !str.equalsIgnoreCase("sm3")) {
            return null;
        }
        aa.e = str.toLowerCase();
        return s_instance;
    }

    public UniAccountHelper setCryptoGM(boolean z) {
        aa.a = z;
        return s_instance;
    }

    public void setLogEnable(boolean z) {
        a.a(z);
        i.a();
        i.a(z);
    }

    public UniAccountHelper setUseCacheFlag(boolean z) {
        aa.d = z;
        return s_instance;
    }
}
