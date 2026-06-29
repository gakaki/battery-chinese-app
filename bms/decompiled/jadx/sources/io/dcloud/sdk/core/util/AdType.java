package io.dcloud.sdk.core.util;

/* JADX INFO: loaded from: classes2.dex */
public enum AdType {
    AD_FULLSCREEN("full_screen_video"),
    AD_REWARD("rewarded"),
    AD_NONE(""),
    AD_SPLASH("splash"),
    AD_INTERSTITIAL("interstitial"),
    AD_DRAW("draw_flow"),
    AD_CONTENT_PAGE("content_page"),
    AD_TEMPLATE("template");


    /* JADX INFO: renamed from: b */
    private String f7159b;

    AdType(String str) {
        this.f7159b = str;
    }

    public static AdType getAdType(String str) {
        for (AdType adType : values()) {
            if (adType.f7159b.equals(str)) {
                return adType;
            }
        }
        return AD_NONE;
    }

    public String getType() {
        return this.f7159b;
    }
}
