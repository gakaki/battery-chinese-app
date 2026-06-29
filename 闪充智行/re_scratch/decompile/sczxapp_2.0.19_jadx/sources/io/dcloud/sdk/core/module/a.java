package io.dcloud.sdk.core.module;

import android.app.Activity;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.p.b3;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.util.Const;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends DCBaseAOL {
    private String A;
    private boolean B;
    private long C;
    private long x;
    private int y;
    private JSONObject z;

    public a(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
        this.x = 0L;
        this.y = -1;
        this.A = "";
        this.B = true;
        this.C = 0L;
    }

    public void c(int i, String str) {
        this.B = i != -9999;
        b3.b("uniAD", getDCloudId() + ":" + getType() + ":" + i + ":" + str + ";id:" + getSlotId());
        this.y = 0;
        this.x = System.currentTimeMillis() - this.C;
        JSONObject jSONObject = new JSONObject();
        this.z = jSONObject;
        try {
            jSONObject.put("code", i);
            this.z.put("msg", str);
        } catch (JSONException unused) {
        }
        if (getType().equals(Const.TYPE_GDT) && i == 6000) {
            this.A = getType() + ":" + i + Operators.BRACKET_START_STR + str + Operators.BRACKET_END_STR;
            return;
        }
        if (getType().equals(Const.TYPE_BD) && i == -1) {
            this.A = getType() + ":" + str;
            return;
        }
        this.A = getType() + ":" + i;
    }

    protected void d(int i) {
        this.y = i;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public int getAdStatus() {
        return this.y;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void startLoadTime() {
        this.C = System.currentTimeMillis();
    }

    protected final long u() {
        return this.x;
    }

    protected void v() {
        this.x = System.currentTimeMillis() - this.C;
    }

    public void w() {
        b3.b("uniAD", getDCloudId() + ":" + getType() + ":success;id:" + getSlotId());
        this.y = 1;
        this.x = System.currentTimeMillis() - this.C;
    }
}
