package io.dcloud.api.custom.type.draw;

import io.dcloud.api.custom.type.feed.UniAdCustomNativeAd;
import io.dcloud.p.w1;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public abstract class UniAdCustomDrawAd extends UniAdCustomNativeAd {
    public void onVideoPlayEnd() {
        w1 w1Var = this.a;
        if (w1Var instanceof w1.a) {
            ((w1.a) w1Var).onVideoPlayEnd();
        }
    }

    public void onVideoPlayError() {
        w1 w1Var = this.a;
        if (w1Var instanceof w1.a) {
            ((w1.a) w1Var).a();
        }
    }

    public void onVideoPlayPause() {
        w1 w1Var = this.a;
        if (w1Var instanceof w1.a) {
            ((w1.a) w1Var).c();
        }
    }

    public void onVideoPlayResume() {
        w1 w1Var = this.a;
        if (w1Var instanceof w1.a) {
            ((w1.a) w1Var).i();
        }
    }

    public void onVideoPlayStart() {
        w1 w1Var = this.a;
        if (w1Var instanceof w1.a) {
            ((w1.a) w1Var).e();
        }
    }
}
