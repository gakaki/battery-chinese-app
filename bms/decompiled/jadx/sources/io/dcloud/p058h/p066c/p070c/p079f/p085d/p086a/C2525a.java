package io.dcloud.p058h.p066c.p070c.p079f.p085d.p086a;

import android.app.Activity;
import androidx.fragment.app.Fragment;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.p098v3.p099cp.DCContentPage;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.a.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2525a extends C2533a implements AOLLoader.ContentPageVideoListener {
    public C2525a(Activity activity, int i) {
        super(activity, i);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a
    /* JADX INFO: renamed from: a */
    public void mo6943a(DCloudAOLSlot dCloudAOLSlot, InterfaceC2515c interfaceC2515c) {
        try {
            Class.forName("com.kwad.sdk.api.KsContentPage");
            super.mo6943a(dCloudAOLSlot, interfaceC2515c);
        } catch (ClassNotFoundException unused) {
            if (interfaceC2515c != null) {
                interfaceC2515c.onError(-5050, "当前环境没有快手内容联盟SDK", null);
            }
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onComplete(DCContentPage.ContentPageItem contentPageItem) {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener instanceof AOLLoader.ContentPageVideoListener) {
            ((AOLLoader.ContentPageVideoListener) vAOLInteractionListener).onComplete(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onError(DCContentPage.ContentPageItem contentPageItem) {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener instanceof AOLLoader.ContentPageVideoListener) {
            ((AOLLoader.ContentPageVideoListener) vAOLInteractionListener).onError(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onPause(DCContentPage.ContentPageItem contentPageItem) {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener instanceof AOLLoader.ContentPageVideoListener) {
            ((AOLLoader.ContentPageVideoListener) vAOLInteractionListener).onPause(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onResume(DCContentPage.ContentPageItem contentPageItem) {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener instanceof AOLLoader.ContentPageVideoListener) {
            ((AOLLoader.ContentPageVideoListener) vAOLInteractionListener).onResume(contentPageItem);
        }
    }

    @Override // io.dcloud.sdk.core.interfaces.AOLLoader.ContentPageVideoListener
    public void onStart(DCContentPage.ContentPageItem contentPageItem) {
        AOLLoader.VAOLInteractionListener vAOLInteractionListener = this.f6631r;
        if (vAOLInteractionListener instanceof AOLLoader.ContentPageVideoListener) {
            ((AOLLoader.ContentPageVideoListener) vAOLInteractionListener).onStart(contentPageItem);
        }
    }

    /* JADX INFO: renamed from: s */
    public Fragment m6944s() {
        DCBaseAOL dCBaseAOL = this.f6633t;
        if (dCBaseAOL == null) {
            return null;
        }
        try {
            return (Fragment) dCBaseAOL.getClass().getDeclaredMethod("getContentPage", new Class[0]).invoke(this.f6633t, new Object[0]);
        } catch (Exception unused) {
            return null;
        }
    }
}
