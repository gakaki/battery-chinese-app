package io.dcloud.sdk.core.entry;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class SplashAOLConfig {

    /* JADX INFO: renamed from: a */
    private int f7116a;

    /* JADX INFO: renamed from: b */
    private int f7117b;

    public static final class Builder {

        /* JADX INFO: renamed from: a */
        private int f7118a;

        /* JADX INFO: renamed from: b */
        private int f7119b;

        public SplashAOLConfig build() {
            return new SplashAOLConfig(this);
        }

        public Builder height(int i) {
            this.f7119b = i;
            return this;
        }

        public Builder width(int i) {
            this.f7118a = i;
            return this;
        }
    }

    public int getHeight() {
        return this.f7117b;
    }

    public int getWidth() {
        return this.f7116a;
    }

    private SplashAOLConfig(Builder builder) {
        this.f7116a = builder.f7118a;
        this.f7117b = builder.f7119b;
    }
}
