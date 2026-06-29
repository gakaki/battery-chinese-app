package com.g.gysdk.a;

import android.util.Base64;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.g.gysdk.GyCode;
import com.g.gysdk.GyErrorCode;
import com.taobao.weex.el.parse.Operators;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class v extends u {
    private String h;
    private String i;

    v(ax axVar, String str, long j, w wVar) {
        super(axVar, str, j);
        if (wVar != null) {
            this.f458c = wVar.f458c;
            this.h = wVar.h;
            this.f = wVar.f;
            this.g = wVar.g;
            this.i = wVar.i();
        }
    }

    private String a(String str, String str2, ax axVar, String str3, String str4) {
        if (str2 == null) {
            str2 = "";
        }
        if (str3 == null) {
            str3 = "";
        }
        return Base64.encodeToString((str + "|" + str2 + "|" + axVar.i + "|v3|" + axVar.g + "|" + str3 + Operators.OR + com.g.gysdk.b.c(str4)).getBytes(), 0).replaceAll("[\\s*\t\n\r]", "");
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

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ boolean b() {
        return super.b();
    }

    @Override // com.g.gysdk.a.u
    public /* bridge */ /* synthetic */ String c() {
        return super.c();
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
        return this.h;
    }

    public com.g.gysdk.b j() {
        v vVar;
        JSONObject jSONObjectH = h();
        try {
            if (b()) {
                JSONObject jSONObject = new JSONObject();
                vVar = this;
                try {
                    jSONObject.put(BindingXConstants.KEY_TOKEN, vVar.a(this.f, this.h, this.a, this.f458c, this.i));
                    jSONObject.put("expiredTime", vVar.g);
                    jSONObjectH.put("data", jSONObject);
                } catch (Throwable th) {
                    th = th;
                    ap.e(th);
                }
            } else {
                vVar = this;
            }
        } catch (Throwable th2) {
            th = th2;
            vVar = this;
        }
        return new com.g.gysdk.b(b() ? GyCode.SUCCESS : GyCode.LOGIN_ERROR, vVar.e, jSONObjectH.toString()).a("eLogin", vVar.f458c).a("costTime", Long.valueOf(a())).b(g());
    }
}
