package com.g.gysdk.a;

import com.g.gysdk.GyErrorCode;
import com.getui.gtc.base.crypt.CryptTools;
import io.dcloud.common.util.Md5Utils;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
abstract class u {
    private static final AtomicInteger h = new AtomicInteger(0);
    protected final ax a;
    protected final String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected String f458c;
    protected final long d;
    protected GyErrorCode e = GyErrorCode.UNKNOWN_ERROR;
    protected String f;
    protected long g;

    u(ax axVar, String str, long j) {
        this.a = axVar;
        this.b = str == null ? "null" : str;
        this.f458c = i();
        if (j > 0) {
            this.d = System.currentTimeMillis() - j;
        } else {
            this.d = 0L;
        }
    }

    private static String i() {
        try {
            return CryptTools.digestToHexString(Md5Utils.ALGORITHM, (d.h + System.currentTimeMillis() + h.addAndGet(1)).getBytes());
        } catch (Throwable th) {
            ap.e(th);
            return "";
        }
    }

    public long a() {
        return this.d;
    }

    public void a(long j) {
        this.g = j;
    }

    public void a(GyErrorCode gyErrorCode) {
        this.e = gyErrorCode;
    }

    public void a(String str) {
        this.f = str;
    }

    public boolean b() {
        return this.e == GyErrorCode.SUCCESS;
    }

    public String c() {
        return this.f;
    }

    public long d() {
        return this.g;
    }

    public ax e() {
        return this.a;
    }

    public String f() {
        return this.f458c;
    }

    public String g() {
        return this.b;
    }

    protected JSONObject h() {
        JSONObject jSONObject = new JSONObject();
        if (!b()) {
            try {
                try {
                    jSONObject.put("metadata", new JSONObject(this.b));
                } catch (JSONException unused) {
                    jSONObject.put("metadata", this.b);
                }
            } catch (JSONException e) {
                ap.e(e);
            }
        }
        try {
            jSONObject.put("process_id", this.f458c);
            jSONObject.put("operatorType", String.valueOf(this.a.g));
            jSONObject.put("clienttype", "1");
        } catch (Throwable th) {
            ap.e(th);
        }
        return jSONObject;
    }
}
