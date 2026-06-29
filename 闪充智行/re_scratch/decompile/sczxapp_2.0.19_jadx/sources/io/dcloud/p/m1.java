package io.dcloud.p;

import android.text.TextUtils;
import androidtranscoder.format.MediaFormatExtraConstants;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.adapter.IWXUserTrackAdapter;
import com.taobao.weex.common.Constants;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class m1 {
    private String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f775c;
    private String d;
    private String e;
    private int f;
    private int g;
    private String h;
    private JSONObject i;
    private int k;
    private String m;
    private String n;
    private long a = 0;
    private boolean j = true;
    private boolean l = false;

    public m1 a(long j) {
        this.a = j;
        return this;
    }

    public m1 b(int i) {
        this.f = i;
        return this;
    }

    public m1 c(String str) {
        this.f775c = str;
        return this;
    }

    public m1 d(String str) {
        this.b = str;
        return this;
    }

    public m1 e(String str) {
        this.d = str;
        return this;
    }

    public m1 f(String str) {
        this.e = str;
        return this;
    }

    public JSONObject g() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(Constants.Value.TIME, this.a);
            jSONObject.put("ret", this.f);
            if (this.f == 0) {
                jSONObject.put(IWXUserTrackAdapter.MONITOR_ERROR_MSG, this.i);
            }
            jSONObject.put("tid", this.e);
            jSONObject.put("mediaId", this.f775c);
            jSONObject.put("slotId", this.d);
            jSONObject.put("provider", this.b);
            jSONObject.put(MediaFormatExtraConstants.KEY_LEVEL, this.k);
            if (this.l) {
                jSONObject.put("use", 1);
            }
            if (!TextUtils.isEmpty(this.m)) {
                jSONObject.put("cav", this.m);
            }
            if (!TextUtils.isEmpty(this.n)) {
                jSONObject.put("csv", this.n);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public String toString() {
        return g().toString();
    }

    public m1 a(int i) {
        this.k = i;
        return this;
    }

    public m1 b(String str) {
        this.n = str;
        return this;
    }

    public String c() {
        return this.d;
    }

    public int d() {
        return this.f;
    }

    public boolean e() {
        return this.j;
    }

    public void f() {
        this.l = true;
    }

    public m1 a(String str) {
        this.m = str;
        return this;
    }

    public JSONObject b() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(ContextChain.TAG_PRODUCT, this.b);
            jSONObject.put("id", this.d);
            jSONObject.put("code", this.g);
            jSONObject.put("msg", this.h);
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public m1 a(int i, String str) {
        this.j = i != -9999;
        this.g = i;
        this.h = str;
        JSONObject jSONObject = new JSONObject();
        this.i = jSONObject;
        try {
            jSONObject.put("code", i);
            this.i.put("msg", str);
        } catch (JSONException unused) {
        }
        return this;
    }

    public int a() {
        return this.g;
    }
}
