package io.dcloud.sdk.core.entry;

import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class DCloudAOLSlot {

    /* JADX INFO: renamed from: a */
    private String f7095a;

    /* JADX INFO: renamed from: b */
    private final String f7096b;

    /* JADX INFO: renamed from: c */
    private final String f7097c;

    /* JADX INFO: renamed from: d */
    private JSONObject f7098d;

    /* JADX INFO: renamed from: e */
    private final int f7099e;

    /* JADX INFO: renamed from: f */
    private final boolean f7100f;

    /* JADX INFO: renamed from: g */
    private int f7101g;

    /* JADX INFO: renamed from: h */
    private final String f7102h;

    /* JADX INFO: renamed from: i */
    private String f7103i;

    /* JADX INFO: renamed from: j */
    private final int f7104j;

    /* JADX INFO: renamed from: k */
    private final int f7105k;

    /* JADX INFO: renamed from: l */
    private int f7106l;

    public static final class Builder {

        /* JADX INFO: renamed from: a */
        private String f7107a;

        /* JADX INFO: renamed from: b */
        private String f7108b;

        /* JADX INFO: renamed from: c */
        private String f7109c;

        /* JADX INFO: renamed from: e */
        private int f7111e;

        /* JADX INFO: renamed from: f */
        private int f7112f;

        /* JADX INFO: renamed from: d */
        private int f7110d = 3;

        /* JADX INFO: renamed from: g */
        private boolean f7113g = false;

        /* JADX INFO: renamed from: h */
        private final int f7114h = 1;

        /* JADX INFO: renamed from: i */
        private String f7115i = "";

        public Builder adpid(String str) {
            this.f7107a = str;
            return this;
        }

        public DCloudAOLSlot build() {
            return new DCloudAOLSlot(this);
        }

        public Builder count(int i) {
            this.f7110d = i;
            return this;
        }

        public Builder extra(String str) {
            this.f7109c = str;
            return this;
        }

        public Builder height(int i) {
            this.f7112f = i;
            return this;
        }

        public Builder setEI(String str) {
            this.f7115i = str;
            return this;
        }

        public Builder setVideoSoundEnable(boolean z) {
            this.f7113g = z;
            return this;
        }

        public Builder userId(String str) {
            this.f7108b = str;
            return this;
        }

        public Builder width(int i) {
            this.f7111e = i;
            return this;
        }
    }

    public String getAdpid() {
        return this.f7095a;
    }

    public JSONObject getConfig() {
        return this.f7098d;
    }

    public int getCount() {
        return this.f7099e;
    }

    public String getEI() {
        return this.f7102h;
    }

    public String getExt() {
        return this.f7097c;
    }

    public String getExtra() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("extra", this.f7097c);
            jSONObject.put("ruu", this.f7103i);
        } catch (JSONException unused) {
        }
        return jSONObject.toString();
    }

    public int getHeight() {
        return this.f7105k;
    }

    public int getOrientation() {
        return this.f7101g;
    }

    public int getType() {
        return this.f7106l;
    }

    public String getUserId() {
        return this.f7096b;
    }

    public int getWidth() {
        return this.f7104j;
    }

    public boolean isVideoSoundEnable() {
        return this.f7100f;
    }

    public void setAdpid(String str) {
        this.f7095a = str;
    }

    public void setConfig(JSONObject jSONObject) {
        this.f7098d = jSONObject;
    }

    public void setRID(String str) {
        this.f7103i = str;
    }

    public void setType(int i) {
        this.f7106l = i;
    }

    private DCloudAOLSlot(Builder builder) {
        this.f7101g = 1;
        this.f7106l = -1;
        this.f7095a = builder.f7107a;
        this.f7096b = builder.f7108b;
        this.f7097c = builder.f7109c;
        this.f7099e = builder.f7110d > 0 ? Math.min(builder.f7110d, 3) : 3;
        this.f7104j = builder.f7111e;
        this.f7105k = builder.f7112f;
        this.f7101g = 1;
        this.f7100f = builder.f7113g;
        this.f7102h = builder.f7115i;
    }
}
