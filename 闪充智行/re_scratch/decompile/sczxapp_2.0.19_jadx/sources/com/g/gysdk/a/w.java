package com.g.gysdk.a;

import android.text.TextUtils;
import com.g.gysdk.GyCode;
import com.g.gysdk.GyErrorCode;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class w extends u {
    protected String h;
    private String i;
    private boolean j;

    w(ax axVar, String str, long j) {
        super(axVar, str, j);
    }

    static w a(int i, String str) {
        if (i <= 0) {
            return null;
        }
        try {
            String strA = h.a().a(i);
            if (!TextUtils.isEmpty(strA)) {
                JSONObject jSONObject = new JSONObject(strA);
                jSONObject.getString("processId");
                int i2 = jSONObject.getInt("operatorType");
                if (!jSONObject.getString("sdkAgent").equals(str)) {
                    return null;
                }
                String string = jSONObject.getString("accessCode");
                long j = jSONObject.getLong("expireTime");
                String strOptString = jSONObject.optString(com.alipay.sdk.m.m.b.n, null);
                String string2 = jSONObject.getString("number");
                w wVar = new w(ax.a(i2), "", -1L);
                wVar.a(string);
                wVar.c(strOptString);
                wVar.a(j);
                wVar.b(string2);
                wVar.a(GyErrorCode.SUCCESS);
                wVar.j = true;
                return wVar;
            }
        } catch (Throwable th) {
            ap.e("pre from db", th);
        }
        return null;
    }

    static void a(int i, w wVar) {
        i iVarA;
        String string;
        if (i <= 0) {
            return;
        }
        if (wVar != null) {
            try {
                if (wVar.k()) {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("processId", wVar.f458c);
                    jSONObject.put("operatorType", wVar.a.g);
                    jSONObject.put("sdkAgent", wVar.a.i);
                    jSONObject.put("accessCode", wVar.f);
                    jSONObject.put("expireTime", wVar.g);
                    jSONObject.put(com.alipay.sdk.m.m.b.n, wVar.h);
                    jSONObject.put("number", wVar.i);
                    iVarA = h.a();
                    string = jSONObject.toString();
                } else {
                    iVarA = h.a();
                    string = "";
                }
            } catch (Throwable th) {
                ap.e("pre save db", th);
                return;
            }
        } else {
            iVarA = h.a();
            string = "";
        }
        iVarA.a(i, string);
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ long a() {
        return super.a();
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ void a(long j) {
        super.a(j);
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ void a(GyErrorCode gyErrorCode) {
        super.a(gyErrorCode);
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ void a(String str) {
        super.a(str);
    }

    public void b(String str) {
        this.i = str;
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ boolean b() {
        return super.b();
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ String c() {
        return super.c();
    }

    public void c(String str) {
        this.h = str;
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ long d() {
        return super.d();
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ ax e() {
        return super.e();
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ String f() {
        return super.f();
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ String g() {
        return super.g();
    }

    public String i() {
        return this.i;
    }

    public boolean j() {
        return this.j;
    }

    public boolean k() {
        if (b()) {
            return (this.a == ax.CM || !TextUtils.isEmpty(this.f)) && this.g > System.currentTimeMillis() - 15000;
        }
        return false;
    }

    public com.g.gysdk.b l() {
        JSONObject jSONObjectH = h();
        try {
            if (b()) {
                jSONObjectH.put("accessCode", this.f);
                jSONObjectH.put("number", this.i);
                jSONObjectH.put("expiredTime", this.g);
            }
        } catch (Throwable th) {
            ap.e(th);
        }
        return new com.g.gysdk.b(b() ? GyCode.SUCCESS : GyCode.PRELOGIN_ERROR, this.e, jSONObjectH.toString()).a("preLogin", this.f458c).a("costTime", Long.valueOf(a())).b(g());
    }
}
