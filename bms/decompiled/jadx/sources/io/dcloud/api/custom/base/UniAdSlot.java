package io.dcloud.api.custom.base;

/* JADX INFO: loaded from: classes2.dex */
public class UniAdSlot {

    /* JADX INFO: renamed from: a */
    private String f4768a;

    /* JADX INFO: renamed from: b */
    private int f4769b = 0;

    /* JADX INFO: renamed from: c */
    private int f4770c = 0;

    /* JADX INFO: renamed from: d */
    private int f4771d = 3;

    /* JADX INFO: renamed from: e */
    private String f4772e;

    /* JADX INFO: renamed from: f */
    private String f4773f;

    public int getAdCount() {
        return this.f4771d;
    }

    public String getExtra() {
        return this.f4772e;
    }

    public int getHeight() {
        return this.f4770c;
    }

    public String getSlotId() {
        return this.f4768a;
    }

    public String getUserId() {
        return this.f4773f;
    }

    public int getWidth() {
        return this.f4769b;
    }

    public void setAdCount(int i) {
        this.f4771d = i;
    }

    public void setExtra(String str) {
        this.f4772e = str;
    }

    public void setHeight(int i) {
        this.f4770c = i;
    }

    public void setSlotId(String str) {
        this.f4768a = str;
    }

    public void setUserId(String str) {
        this.f4773f = str;
    }

    public void setWidth(int i) {
        this.f4769b = i;
    }

    public String toString() {
        return "UniAdSlot{slotId='" + this.f4768a + "', width=" + this.f4769b + ", height=" + this.f4770c + ", adCount=" + this.f4771d + ", extra='" + this.f4772e + "', userId='" + this.f4773f + "'}";
    }
}
