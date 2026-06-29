package com.g.gysdk.a;

import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.o;
import com.taobao.weex.common.WXModule;
import com.unicom.online.account.shield.ResultListener;
import com.unicom.online.account.shield.UniAccountHelper;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class r extends o {
    r() {
        super(ax.CU);
    }

    @Override // com.g.gysdk.a.o
    public void a(int i, o.a aVar) {
        v vVar;
        w wVarE = e();
        if (wVarE == null || !wVarE.k()) {
            vVar = new v(this.a, "登录-未预登录", 0L, wVarE);
        } else {
            vVar = new v(this.a, "", 0L, wVarE);
            vVar.a(GyErrorCode.SUCCESS);
            UniAccountHelper.getInstance().clearCache();
            a((w) null);
        }
        aVar.a(vVar);
    }

    @Override // com.g.gysdk.a.o
    public void a(int i, final o.b bVar) {
        final long jCurrentTimeMillis = System.currentTimeMillis();
        UniAccountHelper.getInstance().cuGetToken(i, new ResultListener() { // from class: com.g.gysdk.a.r.1
            @Override // com.unicom.online.account.shield.ResultListener
            public void onResult(String str) {
                StringBuilder sb = new StringBuilder("cu.preLogin: ");
                sb.append(str != null ? str : "");
                ap.a(sb.toString());
                w wVar = new w(r.this.a, str, jCurrentTimeMillis);
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    String strOptString = jSONObject.optString(WXModule.RESULT_CODE);
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("resultData");
                    if (!"100".equals(strOptString) || jSONObjectOptJSONObject == null) {
                        GyErrorCode gyErrorCodeA = aw.a(d.b);
                        if (gyErrorCodeA == GyErrorCode.SUCCESS) {
                            gyErrorCodeA = "410000".equals(strOptString) ? GyErrorCode.OPERATE_TIMEOUT : GyErrorCode.OPERATOR_RETURN_ERROR;
                        }
                        wVar.a(gyErrorCodeA);
                    } else {
                        wVar.a(jSONObjectOptJSONObject.getString("accessCode"));
                        wVar.a(jSONObjectOptJSONObject.getLong("exp"));
                        wVar.b(jSONObjectOptJSONObject.getString("fakeMobile"));
                        wVar.a(GyErrorCode.SUCCESS);
                    }
                } catch (Throwable th) {
                    ap.c(th);
                    wVar.a(GyErrorCode.OPERATOR_RETURN_ERROR);
                }
                bVar.a(wVar);
            }
        });
    }

    @Override // com.g.gysdk.a.o
    public void a(final String str, int i, final o.c cVar) {
        final long jCurrentTimeMillis = System.currentTimeMillis();
        UniAccountHelper.getInstance().clearCache();
        UniAccountHelper.getInstance().cuMobileAuth(i, new ResultListener() { // from class: com.g.gysdk.a.r.2
            @Override // com.unicom.online.account.shield.ResultListener
            public void onResult(String str2) {
                StringBuilder sb = new StringBuilder("cu.preVerify: ");
                sb.append(str2 != null ? str2 : "");
                ap.a(sb.toString());
                x xVar = new x(r.this.a, str2, jCurrentTimeMillis);
                try {
                    JSONObject jSONObject = new JSONObject(str2);
                    String strOptString = jSONObject.optString(WXModule.RESULT_CODE);
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("resultData");
                    if (!"100".equals(strOptString) || jSONObjectOptJSONObject == null) {
                        GyErrorCode gyErrorCodeA = aw.a(d.b);
                        if (gyErrorCodeA == GyErrorCode.SUCCESS) {
                            gyErrorCodeA = "410000".equals(strOptString) ? GyErrorCode.OPERATE_TIMEOUT : GyErrorCode.OPERATOR_RETURN_ERROR;
                        }
                        xVar.a(gyErrorCodeA);
                    } else {
                        xVar.a(jSONObjectOptJSONObject.getString("accessCode"));
                        xVar.a(jSONObjectOptJSONObject.getLong("exp"));
                        xVar.b(str);
                        xVar.a(GyErrorCode.SUCCESS);
                    }
                } catch (Throwable th) {
                    ap.c(th);
                    xVar.a(GyErrorCode.OPERATOR_RETURN_ERROR);
                }
                cVar.a(xVar);
            }
        });
    }

    @Override // com.g.gysdk.a.o
    void a(boolean z) {
        super.a(z);
        UniAccountHelper.getInstance().setLogEnable(z);
    }

    @Override // com.g.gysdk.a.o
    void b() {
        UniAccountHelper.getInstance().setLogEnable(this.d);
        UniAccountHelper.getInstance().init(ab.a(), this.b);
        UniAccountHelper.getInstance().setUseCacheFlag(true);
    }
}
