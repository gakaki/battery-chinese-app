package io.dcloud.sdk.core.module;

import android.app.Activity;
import androidx.core.app.NotificationCompat;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.util.Const;
import io.dcloud.sdk.poly.base.utils.C2668e;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.core.module.a */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2654a extends DCBaseAOL {

    /* JADX INFO: renamed from: A */
    private long f7152A;

    /* JADX INFO: renamed from: v */
    private long f7153v;

    /* JADX INFO: renamed from: w */
    private int f7154w;

    /* JADX INFO: renamed from: x */
    private JSONObject f7155x;

    /* JADX INFO: renamed from: y */
    private String f7156y;

    /* JADX INFO: renamed from: z */
    private boolean f7157z;

    public AbstractC2654a(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        super(dCloudAOLSlot, activity);
        this.f7153v = 0L;
        this.f7154w = -1;
        this.f7156y = "";
        this.f7157z = true;
        this.f7152A = 0L;
    }

    /* JADX INFO: renamed from: c */
    protected void m7451c(int i) {
        this.f7154w = i;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public int getAdStatus() {
        return this.f7154w;
    }

    @Override // io.dcloud.sdk.core.module.DCBaseAOL
    public void startLoadTime() {
        this.f7152A = System.currentTimeMillis();
    }

    /* JADX INFO: renamed from: w */
    protected final long m7453w() {
        return this.f7153v;
    }

    /* JADX INFO: renamed from: x */
    protected void m7454x() {
        this.f7153v = System.currentTimeMillis() - this.f7152A;
    }

    /* JADX INFO: renamed from: y */
    public void m7455y() {
        C2668e.m7495b("uniAD", getDCloudId() + ":" + getType() + ":success;id:" + getSlotId());
        this.f7154w = 1;
        this.f7153v = System.currentTimeMillis() - this.f7152A;
    }

    /* JADX INFO: renamed from: c */
    public void m7452c(int i, String str) {
        this.f7157z = i != -9999;
        C2668e.m7495b("uniAD", getDCloudId() + ":" + getType() + ":" + i + ":" + str + ";id:" + getSlotId());
        this.f7154w = 0;
        this.f7153v = System.currentTimeMillis() - this.f7152A;
        JSONObject jSONObject = new JSONObject();
        this.f7155x = jSONObject;
        try {
            jSONObject.put("code", i);
            this.f7155x.put(NotificationCompat.CATEGORY_MESSAGE, str);
        } catch (JSONException unused) {
        }
        if (getType().equals(Const.TYPE_GDT) && i == 6000) {
            this.f7156y = getType() + ":" + i + Operators.BRACKET_START_STR + str + Operators.BRACKET_END_STR;
            return;
        }
        if (getType().equals(Const.TYPE_BD) && i == -1) {
            this.f7156y = getType() + ":" + str;
            return;
        }
        this.f7156y = getType() + ":" + i;
    }
}
