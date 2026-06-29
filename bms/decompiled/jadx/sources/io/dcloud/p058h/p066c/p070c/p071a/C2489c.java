package io.dcloud.p058h.p066c.p070c.p071a;

import android.text.TextUtils;
import androidtranscoder.format.MediaFormatExtraConstants;
import androidx.core.app.NotificationCompat;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.adapter.IWXUserTrackAdapter;
import com.taobao.weex.common.Constants;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.a.c */
/* JADX INFO: loaded from: classes.dex */
public class C2489c {

    /* JADX INFO: renamed from: b */
    private String f6444b;

    /* JADX INFO: renamed from: c */
    private String f6445c;

    /* JADX INFO: renamed from: d */
    private String f6446d;

    /* JADX INFO: renamed from: e */
    private String f6447e;

    /* JADX INFO: renamed from: f */
    private int f6448f;

    /* JADX INFO: renamed from: g */
    private int f6449g;

    /* JADX INFO: renamed from: h */
    private String f6450h;

    /* JADX INFO: renamed from: i */
    private JSONObject f6451i;

    /* JADX INFO: renamed from: k */
    private int f6453k;

    /* JADX INFO: renamed from: m */
    private String f6455m;

    /* JADX INFO: renamed from: n */
    private String f6456n;

    /* JADX INFO: renamed from: a */
    private long f6443a = 0;

    /* JADX INFO: renamed from: j */
    private boolean f6452j = true;

    /* JADX INFO: renamed from: l */
    private boolean f6454l = false;

    /* JADX INFO: renamed from: a */
    public int m6673a() {
        return this.f6449g;
    }

    /* JADX INFO: renamed from: a */
    public C2489c m6674a(int i) {
        this.f6453k = i;
        return this;
    }

    /* JADX INFO: renamed from: a */
    public C2489c m6676a(long j) {
        this.f6443a = j;
        return this;
    }

    /* JADX INFO: renamed from: a */
    public C2489c m6677a(String str) {
        this.f6455m = str;
        return this;
    }

    /* JADX INFO: renamed from: b */
    public C2489c m6678b(int i) {
        this.f6448f = i;
        return this;
    }

    /* JADX INFO: renamed from: b */
    public C2489c m6679b(String str) {
        this.f6456n = str;
        return this;
    }

    /* JADX INFO: renamed from: c */
    public C2489c m6681c(String str) {
        this.f6445c = str;
        return this;
    }

    /* JADX INFO: renamed from: c */
    public String m6682c() {
        return this.f6446d;
    }

    /* JADX INFO: renamed from: d */
    public int m6683d() {
        return this.f6448f;
    }

    /* JADX INFO: renamed from: d */
    public C2489c m6684d(String str) {
        this.f6444b = str;
        return this;
    }

    /* JADX INFO: renamed from: e */
    public C2489c m6685e(String str) {
        this.f6446d = str;
        return this;
    }

    /* JADX INFO: renamed from: e */
    public boolean m6686e() {
        return this.f6452j;
    }

    /* JADX INFO: renamed from: f */
    public C2489c m6687f(String str) {
        this.f6447e = str;
        return this;
    }

    /* JADX INFO: renamed from: f */
    public void m6688f() {
        this.f6454l = true;
    }

    /* JADX INFO: renamed from: g */
    public JSONObject m6689g() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(Constants.Value.TIME, this.f6443a);
            jSONObject.put("ret", this.f6448f);
            if (this.f6448f == 0) {
                jSONObject.put(IWXUserTrackAdapter.MONITOR_ERROR_MSG, this.f6451i);
            }
            jSONObject.put("tid", this.f6447e);
            jSONObject.put("mediaId", this.f6445c);
            jSONObject.put("slotId", this.f6446d);
            jSONObject.put("provider", this.f6444b);
            jSONObject.put(MediaFormatExtraConstants.KEY_LEVEL, this.f6453k);
            if (this.f6454l) {
                jSONObject.put("use", 1);
            }
            if (!TextUtils.isEmpty(this.f6455m)) {
                jSONObject.put("cav", this.f6455m);
            }
            if (!TextUtils.isEmpty(this.f6456n)) {
                jSONObject.put("csv", this.f6456n);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public String toString() {
        return m6689g().toString();
    }

    /* JADX INFO: renamed from: b */
    public JSONObject m6680b() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(ContextChain.TAG_PRODUCT, this.f6444b);
            jSONObject.put("id", this.f6446d);
            jSONObject.put("code", this.f6449g);
            jSONObject.put(NotificationCompat.CATEGORY_MESSAGE, this.f6450h);
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    /* JADX INFO: renamed from: a */
    public C2489c m6675a(int i, String str) {
        this.f6452j = i != -9999;
        this.f6449g = i;
        this.f6450h = str;
        JSONObject jSONObject = new JSONObject();
        this.f6451i = jSONObject;
        try {
            jSONObject.put("code", i);
            this.f6451i.put(NotificationCompat.CATEGORY_MESSAGE, str);
        } catch (JSONException unused) {
        }
        return this;
    }
}
