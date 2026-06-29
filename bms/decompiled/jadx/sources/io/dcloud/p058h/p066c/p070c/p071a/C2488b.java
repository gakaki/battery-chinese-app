package io.dcloud.p058h.p066c.p070c.p071a;

import androidtranscoder.format.MediaFormatExtraConstants;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.p024ui.component.WXComponent;
import io.dcloud.p058h.p066c.p070c.p071a.C2490d;
import io.dcloud.sdk.core.util.Const;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.a.b */
/* JADX INFO: loaded from: classes.dex */
public class C2488b {

    /* JADX INFO: renamed from: a */
    private String f6435a;

    /* JADX INFO: renamed from: b */
    private int f6436b;

    /* JADX INFO: renamed from: c */
    private int f6437c;

    /* JADX INFO: renamed from: d */
    private int f6438d;

    /* JADX INFO: renamed from: e */
    private List<C2490d> f6439e;

    /* JADX INFO: renamed from: f */
    private int f6440f = 0;

    /* JADX INFO: renamed from: g */
    private boolean f6441g = false;

    /* JADX INFO: renamed from: h */
    private final List<String> f6442h = new ArrayList();

    /* JADX INFO: renamed from: a */
    public C2488b m6666a(JSONObject jSONObject, int i) {
        this.f6435a = jSONObject.optString("adpid");
        this.f6436b = jSONObject.optInt("type", -1);
        int iOptInt = jSONObject.optInt("tto", 18000);
        this.f6437c = iOptInt;
        if (iOptInt < 1000) {
            this.f6437c = 18000;
        }
        int iOptInt2 = jSONObject.optInt("dsto", 5000);
        this.f6438d = iOptInt2;
        if (iOptInt2 < 1000) {
            this.f6438d = 5000;
        }
        this.f6440f = jSONObject.optInt("sr", 0);
        this.f6441g = jSONObject.optInt("ord", 0) == 1;
        int iOptInt3 = jSONObject.optInt("ft", 1);
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("cfgs");
        if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
            if (this.f6439e == null) {
                this.f6439e = new ArrayList();
            }
            for (int i2 = 0; i2 < jSONArrayOptJSONArray.length(); i2++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                if (jSONObjectOptJSONObject != null) {
                    int iOptInt4 = jSONObjectOptJSONObject.has("sto") ? jSONObjectOptJSONObject.optInt("sto", 5000) : this.f6438d;
                    if (iOptInt4 < 1000) {
                        iOptInt4 = 5000;
                    }
                    C2490d c2490dM6730a = new C2490d.b().m6737d(jSONObjectOptJSONObject.optString("sid")).m6734c(jSONObjectOptJSONObject.optInt("cpm", -1)).m6733b(jSONObjectOptJSONObject.optInt("bdt", 0) == 1).m6738e(jSONObjectOptJSONObject.optInt(MediaFormatExtraConstants.KEY_LEVEL, -1)).m6739f(jSONObjectOptJSONObject.optInt(WXComponent.PROP_FS_MATCH_PARENT, -1)).m6735c(jSONObjectOptJSONObject.optString(ContextChain.TAG_PRODUCT)).m6741h(jSONObjectOptJSONObject.optInt("ss", -1)).m6742i(iOptInt4).m6743j(jSONObjectOptJSONObject.optInt(WXComponent.PROP_FS_WRAP_CONTENT, -1)).m6736d(iOptInt3).m6731b(this.f6436b).m6727a(jSONObjectOptJSONObject.optString("mrt")).m6732b(jSONObjectOptJSONObject.optString("path")).m6740g(jSONObjectOptJSONObject.optInt("mt", -1)).m6729a(jSONObjectOptJSONObject.optInt("end", 0) == 1).m6728a(jSONObjectOptJSONObject.optJSONObject("params")).m6726a(jSONObjectOptJSONObject.optInt("acpt", 0)).m6730a();
                    if (!c2490dM6730a.m6701k().equals(Const.TYPE_HW) || i != 3) {
                        this.f6442h.add(c2490dM6730a.m6701k());
                        this.f6439e.add(c2490dM6730a);
                    }
                }
            }
        }
        return this;
    }

    /* JADX INFO: renamed from: a */
    public String m6667a() {
        return this.f6435a;
    }

    /* JADX INFO: renamed from: b */
    public int m6668b() {
        return this.f6440f;
    }

    /* JADX INFO: renamed from: c */
    public List<C2490d> m6669c() {
        return this.f6439e;
    }

    /* JADX INFO: renamed from: d */
    public int m6670d() {
        return this.f6437c;
    }

    /* JADX INFO: renamed from: e */
    public int m6671e() {
        return this.f6436b;
    }

    /* JADX INFO: renamed from: f */
    public boolean m6672f() {
        return this.f6441g;
    }
}
