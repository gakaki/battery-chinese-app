package io.dcloud.api.custom.type.draw;

import io.dcloud.api.custom.type.feed.UniAdCustomNativeAd;
import io.dcloud.p058h.p066c.p070c.p079f.p081b.p082c.InterfaceC2519b;

/* JADX INFO: loaded from: classes2.dex */
public abstract class UniAdCustomDrawAd extends UniAdCustomNativeAd {
    public void onVideoPlayEnd() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b instanceof InterfaceC2519b.a) {
            ((InterfaceC2519b.a) interfaceC2519b).onVideoPlayEnd();
        }
    }

    public void onVideoPlayError() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b instanceof InterfaceC2519b.a) {
            ((InterfaceC2519b.a) interfaceC2519b).mo6900d();
        }
    }

    public void onVideoPlayPause() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b instanceof InterfaceC2519b.a) {
            ((InterfaceC2519b.a) interfaceC2519b).mo6902j();
        }
    }

    public void onVideoPlayResume() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b instanceof InterfaceC2519b.a) {
            ((InterfaceC2519b.a) interfaceC2519b).mo6901f();
        }
    }

    public void onVideoPlayStart() {
        InterfaceC2519b interfaceC2519b = this.f4775a;
        if (interfaceC2519b instanceof InterfaceC2519b.a) {
            ((InterfaceC2519b.a) interfaceC2519b).mo6903l();
        }
    }
}
