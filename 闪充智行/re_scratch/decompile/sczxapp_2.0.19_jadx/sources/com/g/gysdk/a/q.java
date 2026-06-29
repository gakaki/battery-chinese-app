package com.g.gysdk.a;

import cn.com.chinatelecom.account.api.CtAuth;
import cn.com.chinatelecom.account.api.CtSetting;
import cn.com.chinatelecom.account.api.ResultListener;
import cn.com.chinatelecom.account.api.TraceLogger;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.o;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class q extends o implements TraceLogger {
    q() {
        super(ax.CT);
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
            a((w) null);
        }
        aVar.a(vVar);
    }

    @Override // com.g.gysdk.a.o
    public void a(int i, final o.b bVar) {
        final long jCurrentTimeMillis = System.currentTimeMillis();
        CtSetting ctSetting = new CtSetting();
        ctSetting.setTotalTimeout(i);
        CtAuth.getInstance().requestPreLogin(ctSetting, new ResultListener() { // from class: com.g.gysdk.a.q.1
            @Override // cn.com.chinatelecom.account.api.ResultListener
            public void onResult(String str) {
                StringBuilder sb = new StringBuilder("ct.preLogin: ");
                sb.append(str != null ? str : "");
                ap.a(sb.toString());
                w wVar = new w(q.this.a, str, jCurrentTimeMillis);
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    int i2 = jSONObject.getInt("result");
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                    if (i2 != 0 || jSONObjectOptJSONObject == null) {
                        GyErrorCode gyErrorCodeA = aw.a(d.b);
                        if (gyErrorCodeA == GyErrorCode.SUCCESS) {
                            gyErrorCodeA = i2 == 80000 ? GyErrorCode.OPERATE_TIMEOUT : GyErrorCode.OPERATOR_RETURN_ERROR;
                        }
                        wVar.a(gyErrorCodeA);
                    } else {
                        wVar.a(jSONObjectOptJSONObject.getString("accessCode"));
                        long j = jSONObjectOptJSONObject.getLong("expiredTime");
                        if (j > 3600) {
                            j = 3600;
                        }
                        wVar.a(System.currentTimeMillis() + (j * 1000));
                        wVar.b(jSONObjectOptJSONObject.getString("number"));
                        wVar.c(jSONObjectOptJSONObject.getString("gwAuth"));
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
    void a(final String str, int i, final o.c cVar) {
        final long jCurrentTimeMillis = System.currentTimeMillis();
        CtSetting ctSetting = new CtSetting();
        ctSetting.setTotalTimeout(i);
        CtAuth.getInstance().requestPreLogin(ctSetting, new ResultListener() { // from class: com.g.gysdk.a.q.2
            @Override // cn.com.chinatelecom.account.api.ResultListener
            public void onResult(String str2) {
                StringBuilder sb = new StringBuilder("ct.preVerify: ");
                sb.append(str2 != null ? str2 : "");
                ap.a(sb.toString());
                x xVar = new x(q.this.a, str2, jCurrentTimeMillis);
                try {
                    JSONObject jSONObject = new JSONObject(str2);
                    int i2 = jSONObject.getInt("result");
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                    if (i2 != 0 || jSONObjectOptJSONObject == null) {
                        GyErrorCode gyErrorCodeA = aw.a(d.b);
                        if (gyErrorCodeA == GyErrorCode.SUCCESS) {
                            gyErrorCodeA = i2 == 80000 ? GyErrorCode.OPERATE_TIMEOUT : GyErrorCode.OPERATOR_RETURN_ERROR;
                        }
                        xVar.a(gyErrorCodeA);
                    } else {
                        xVar.a(jSONObjectOptJSONObject.getString("accessCode"));
                        long j = jSONObjectOptJSONObject.getLong("expiredTime");
                        if (j > 3600) {
                            j = 3600;
                        }
                        xVar.a(System.currentTimeMillis() + (j * 1000));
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
        CtAuth.mTraceLogger = z ? this : null;
    }

    @Override // com.g.gysdk.a.o
    void b() {
        CtAuth.getInstance().init(ab.a(), this.b, this.f443c, this.d ? this : null);
    }

    @Override // cn.com.chinatelecom.account.api.TraceLogger
    public void debug(String str, String str2) {
        if (this.d) {
            if (str == null) {
                str = "";
            }
            if (str2 == null) {
                str2 = "";
            }
            ao.a("CtAuth_D " + str + ":" + str2);
        }
    }

    @Override // cn.com.chinatelecom.account.api.TraceLogger
    public void info(String str, String str2) {
        if (this.d) {
            if (str == null) {
                str = "";
            }
            if (str2 == null) {
                str2 = "";
            }
            ao.a("CtAuth_I " + str + ":" + str2);
        }
    }

    @Override // cn.com.chinatelecom.account.api.TraceLogger
    public void warn(String str, String str2, Throwable th) {
        if (this.d) {
            if (str == null) {
                str = "";
            }
            if (str2 == null) {
                str2 = "";
            }
            ao.b("CtAuth_W " + str + ":" + str2);
        }
    }
}
