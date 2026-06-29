package io.dcloud.api.custom.base;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class UniAdSlot {
    private String a;
    private int b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f615c = 0;
    private int d = 3;
    private String e;
    private String f;

    public int getAdCount() {
        return this.d;
    }

    public String getExtra() {
        return this.e;
    }

    public int getHeight() {
        return this.f615c;
    }

    public String getSlotId() {
        return this.a;
    }

    public String getUserId() {
        return this.f;
    }

    public int getWidth() {
        return this.b;
    }

    public void setAdCount(int i) {
        this.d = i;
    }

    public void setExtra(String str) {
        this.e = str;
    }

    public void setHeight(int i) {
        this.f615c = i;
    }

    public void setSlotId(String str) {
        this.a = str;
    }

    public void setUserId(String str) {
        this.f = str;
    }

    public void setWidth(int i) {
        this.b = i;
    }

    public String toString() {
        return "UniAdSlot{slotId='" + this.a + "', width=" + this.b + ", height=" + this.f615c + ", adCount=" + this.d + ", extra='" + this.e + "', userId='" + this.f + "'}";
    }
}
