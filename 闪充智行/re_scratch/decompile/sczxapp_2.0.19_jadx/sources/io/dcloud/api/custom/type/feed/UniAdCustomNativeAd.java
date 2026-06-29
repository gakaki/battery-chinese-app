package io.dcloud.api.custom.type.feed;

import android.view.View;
import io.dcloud.p.w1;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public abstract class UniAdCustomNativeAd {
    protected w1 a;
    private int b = 0;

    public void a(w1 w1Var) {
        this.a = w1Var;
        render();
    }

    public abstract void destroy();

    public final int getBidPrice() {
        return this.b;
    }

    public abstract View getNativeAd();

    public final void onAdClicked() {
        w1 w1Var = this.a;
        if (w1Var != null) {
            w1Var.onAdClicked();
        }
    }

    public final void onAdClosed(String str) {
        w1 w1Var = this.a;
        if (w1Var != null) {
            w1Var.a(str);
        }
    }

    public final void onAdShow() {
        w1 w1Var = this.a;
        if (w1Var != null) {
            w1Var.onAdShow();
        }
    }

    public void onBidFail(int i, int i2) {
    }

    public void onBidSuccess(int i, int i2) {
    }

    public void onRenderFail(int i, String str) {
        w1 w1Var = this.a;
        if (w1Var != null) {
            w1Var.onRenderFail();
        }
    }

    public void onRenderSuccess() {
        w1 w1Var = this.a;
        if (w1Var != null) {
            w1Var.onRenderSuccess();
        }
    }

    public final void onShowError(int i, String str) {
        w1 w1Var = this.a;
        if (w1Var != null) {
            w1Var.onShowError(i, str);
        }
    }

    public abstract void render();

    public final void setBidPrice(int i) {
        this.b = i;
    }
}
