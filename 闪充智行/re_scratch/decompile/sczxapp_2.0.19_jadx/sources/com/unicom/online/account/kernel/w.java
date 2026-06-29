package com.unicom.online.account.kernel;

import com.taobao.weex.common.WXModule;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class w {
    h a = null;

    public final void a(int i, int i2, String str, String str2, String str3) {
        ag.b("typeTokenUaid=".concat(String.valueOf(i)));
        try {
            if (this.a == null) {
                return;
            }
            JSONObject jSONObject = new JSONObject();
            jSONObject.put(WXModule.RESULT_CODE, i2);
            jSONObject.put("resultMsg", str);
            jSONObject.put("resultData", str2);
            jSONObject.put("seq", str3);
            this.a.onResult(jSONObject.toString());
            this.a = null;
            if (i2 < 0) {
                af.c();
            }
        } catch (Exception unused) {
            ag.b();
        }
    }
}
