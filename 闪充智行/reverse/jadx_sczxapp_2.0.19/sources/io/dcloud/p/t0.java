package io.dcloud.p;

import androidtranscoder.format.MediaFormatExtraConstants;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.ui.component.WXComponent;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.p.t4;
import io.dcloud.sdk.core.util.Const;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class t0 {
    private String a;
    private int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f795c;
    private int d;
    private List e;
    private int f = 0;
    private boolean g = false;
    private int h = 1;
    private final List i = new ArrayList();

    public t0 a(JSONObject jSONObject, int i) {
        this.a = jSONObject.optString("adpid");
        this.b = jSONObject.optInt("type", -1);
        int iOptInt = jSONObject.optInt("tto", 18000);
        this.f795c = iOptInt;
        if (iOptInt < 1000) {
            this.f795c = 18000;
        }
        int iOptInt2 = jSONObject.optInt("dsto", 5000);
        this.d = iOptInt2;
        if (iOptInt2 < 1000) {
            this.d = 5000;
        }
        this.f = jSONObject.optInt("sr", 0);
        this.g = jSONObject.optInt("ord", 0) == 1;
        int iOptInt3 = jSONObject.optInt("ft", 1);
        this.h = jSONObject.optInt("mt", 1);
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("cfgs");
        if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
            if (this.e == null) {
                this.e = new ArrayList();
            }
            for (int i2 = 0; i2 < jSONArrayOptJSONArray.length(); i2++) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                if (jSONObjectOptJSONObject != null) {
                    int iOptInt4 = jSONObjectOptJSONObject.has("sto") ? jSONObjectOptJSONObject.optInt("sto", 5000) : this.d;
                    if (iOptInt4 < 1000) {
                        iOptInt4 = 5000;
                    }
                    t4 t4VarA = new t4.b().d(jSONObjectOptJSONObject.optString("sid")).c(jSONObjectOptJSONObject.optInt("cpm", -1)).c(jSONObjectOptJSONObject.optInt("bdt", 0) == 1).f(jSONObjectOptJSONObject.optInt(MediaFormatExtraConstants.KEY_LEVEL, -1)).g(jSONObjectOptJSONObject.optInt(WXComponent.PROP_FS_MATCH_PARENT, -1)).c(jSONObjectOptJSONObject.optString(ContextChain.TAG_PRODUCT)).i(jSONObjectOptJSONObject.optInt("ss", -1)).j(iOptInt4).k(jSONObjectOptJSONObject.optInt(WXComponent.PROP_FS_WRAP_CONTENT, -1)).d(iOptInt3).b(this.b).a(jSONObjectOptJSONObject.optString("mrt")).b(jSONObjectOptJSONObject.optString(AbsoluteConst.XML_PATH)).h(jSONObjectOptJSONObject.optInt("mt", -1)).a(jSONObjectOptJSONObject.optInt("end", 0) == 1).a(jSONObjectOptJSONObject.optJSONObject("params")).a(jSONObjectOptJSONObject.optInt("acpt", 0)).e(this.h).b(this.b != 5).a();
                    if (!t4VarA.l().equals(Const.TYPE_HW) || i != 3) {
                        this.i.add(t4VarA.l());
                        this.e.add(t4VarA);
                    }
                }
            }
        }
        return this;
    }

    public int b() {
        return this.f;
    }

    public List c() {
        return this.e;
    }

    public int d() {
        return this.f795c;
    }

    public int e() {
        return this.b;
    }

    public boolean f() {
        return this.g;
    }

    public String a() {
        return this.a;
    }
}
