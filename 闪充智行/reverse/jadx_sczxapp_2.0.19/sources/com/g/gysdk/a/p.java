package com.g.gysdk.a;

import android.text.TextUtils;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.cmic.gen.sdk.auth.GenTokenListener;
import com.g.gysdk.GyErrorCode;
import com.g.gysdk.a.o;
import com.taobao.weex.common.WXModule;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
class p extends o {
    p() {
        super(ax.CM);
    }

    @Override // com.g.gysdk.a.o
    public void a(int i, final o.a aVar) {
        final long jCurrentTimeMillis = System.currentTimeMillis();
        final w wVarE = e();
        if (wVarE == null || !wVarE.k()) {
            aVar.a(new v(this.a, "登录-未预登录", 0L, wVarE));
        } else {
            n.a().a(i);
            n.a().b(this.b, this.f443c, new GenTokenListener() { // from class: com.g.gysdk.a.p.2
                @Override // com.cmic.gen.sdk.auth.GenTokenListener
                public void onGetTokenComplete(int i2, JSONObject jSONObject) {
                    String string = jSONObject != null ? jSONObject.toString() : null;
                    StringBuilder sb = new StringBuilder("cm.login: ");
                    sb.append(string != null ? string : "");
                    ap.a(sb.toString());
                    v vVar = new v(p.this.a, string, jCurrentTimeMillis, wVarE);
                    try {
                        int i3 = jSONObject.getInt(WXModule.RESULT_CODE);
                        String strOptString = jSONObject.optString(BindingXConstants.KEY_TOKEN);
                        if (i3 != 103000 || TextUtils.isEmpty(strOptString)) {
                            GyErrorCode gyErrorCodeA = aw.a(d.b);
                            if (gyErrorCodeA == GyErrorCode.SUCCESS) {
                                gyErrorCodeA = i3 == 200023 ? GyErrorCode.OPERATE_TIMEOUT : GyErrorCode.OPERATOR_RETURN_ERROR;
                            }
                            vVar.a(gyErrorCodeA);
                        } else {
                            vVar.a(strOptString);
                            vVar.a(System.currentTimeMillis() + 120000);
                            vVar.a(GyErrorCode.SUCCESS);
                            p.this.a((w) null);
                        }
                    } catch (Throwable th) {
                        ap.c(th);
                        vVar.a(GyErrorCode.OPERATOR_RETURN_ERROR);
                    }
                    aVar.a(vVar);
                }
            });
        }
    }

    @Override // com.g.gysdk.a.o
    public void a(int i, final o.b bVar) {
        final long jCurrentTimeMillis = System.currentTimeMillis();
        n.a().a(i);
        n.a().a(this.b, this.f443c, new GenTokenListener() { // from class: com.g.gysdk.a.p.1
            @Override // com.cmic.gen.sdk.auth.GenTokenListener
            public void onGetTokenComplete(int i2, JSONObject jSONObject) {
                String string = jSONObject != null ? jSONObject.toString() : null;
                StringBuilder sb = new StringBuilder("cm.preLogin: ");
                sb.append(string != null ? string : "null");
                ap.a(sb.toString());
                w wVar = new w(p.this.a, string, jCurrentTimeMillis);
                try {
                    int i3 = jSONObject.getInt(WXModule.RESULT_CODE);
                    if (i3 == 103000) {
                        wVar.a(System.currentTimeMillis() + 3600000);
                        wVar.b(com.cmic.gen.sdk.e.k.b("securityphone", ""));
                        wVar.a(GyErrorCode.SUCCESS);
                    } else {
                        GyErrorCode gyErrorCodeA = aw.a(d.b);
                        if (gyErrorCodeA == GyErrorCode.SUCCESS) {
                            gyErrorCodeA = i3 == 200023 ? GyErrorCode.OPERATE_TIMEOUT : GyErrorCode.OPERATOR_RETURN_ERROR;
                        }
                        wVar.a(gyErrorCodeA);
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
        n.a().a(i);
        n.a().c(this.b, this.f443c, new GenTokenListener() { // from class: com.g.gysdk.a.p.3
            @Override // com.cmic.gen.sdk.auth.GenTokenListener
            public void onGetTokenComplete(int i2, JSONObject jSONObject) {
                String string = jSONObject != null ? jSONObject.toString() : null;
                StringBuilder sb = new StringBuilder("cm.preVerify: ");
                sb.append(string != null ? string : "");
                ap.a(sb.toString());
                x xVar = new x(p.this.a, string, jCurrentTimeMillis);
                try {
                    int i3 = jSONObject.getInt(WXModule.RESULT_CODE);
                    if (i3 == 103000) {
                        xVar.a(jSONObject.getString(BindingXConstants.KEY_TOKEN));
                        xVar.a(System.currentTimeMillis() + 120000);
                        xVar.b(str);
                        xVar.a(GyErrorCode.SUCCESS);
                    } else {
                        GyErrorCode gyErrorCodeA = aw.a(d.b);
                        if (gyErrorCodeA == GyErrorCode.SUCCESS) {
                            gyErrorCodeA = i3 == 200023 ? GyErrorCode.OPERATE_TIMEOUT : GyErrorCode.OPERATOR_RETURN_ERROR;
                        }
                        xVar.a(gyErrorCodeA);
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
        n.a(z);
    }

    @Override // com.g.gysdk.a.o
    void b() {
        n.a(this.d);
        n.a();
    }
}
