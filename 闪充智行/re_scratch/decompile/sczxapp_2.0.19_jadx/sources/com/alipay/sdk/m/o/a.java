package com.alipay.sdk.m.o;

import android.text.TextUtils;
import com.alipay.sdk.m.y.f;
import java.util.Locale;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public String a = null;
    public String b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f310c = null;
    public String d = null;

    public void a(String str) {
        f.d(com.alipay.sdk.m.n.a.B, "DebugUpgradeWarnData setData:" + str);
        this.a = str;
        this.b = null;
        this.f310c = null;
        this.d = null;
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONArray jSONArray = new JSONArray(str);
            if (jSONArray.length() >= 3) {
                this.b = jSONArray.getString(0);
                this.d = jSONArray.getString(1);
                this.f310c = jSONArray.getString(2);
            }
        } catch (Throwable th) {
            f.a(th);
        }
    }

    public String b() {
        Locale locale = Locale.getDefault();
        String language = locale.getLanguage();
        String country = locale.getCountry();
        return (TextUtils.equals(language, "zh") && TextUtils.equals(country, "CN")) ? this.b : (TextUtils.equals(language, "zh") && TextUtils.equals(country, "TW")) ? this.f310c : this.d;
    }

    public String a() {
        return this.a;
    }
}
