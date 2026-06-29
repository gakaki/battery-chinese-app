package com.g.gysdk;

/* JADX INFO: loaded from: classes.dex */
public class GyPreloginResult {
    private boolean a;
    private String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f414c;
    private String d;

    public String getOperator() {
        return this.d;
    }

    public String getPrivacyName() {
        return this.b;
    }

    public String getPrivacyUrl() {
        return this.f414c;
    }

    public boolean isValid() {
        return this.a;
    }

    public void setOperator(String str) {
        this.d = str;
    }

    public void setPrivacyName(String str) {
        this.b = str;
    }

    public void setPrivacyUrl(String str) {
        this.f414c = str;
    }

    public void setValid(boolean z) {
        this.a = z;
    }
}
