package io.dcloud.feature.p053gg.dcloud.dcmgr;

import android.app.Activity;
import android.os.SystemClock;
import android.widget.FrameLayout;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.p058h.p066c.p092d.C2534a;
import io.dcloud.sdk.core.entry.SplashAOLConfig;
import io.dcloud.sdk.core.p098v3.p103sp.DCSplashAOLLoadListener;
import io.src.dcloud.adapter.DCloudAdapterUtil;

/* JADX INFO: loaded from: classes2.dex */
public class SIAolManager {
    private static SIAolManager instance;
    private long loadTime = 0;
    C2534a wrapper;

    public void load(Activity activity) {
        this.wrapper = new C2534a(activity);
        this.wrapper.m7041a(new SplashAOLConfig.Builder().width(0).height(0).build(), (DCSplashAOLLoadListener) null, true);
        this.loadTime = SystemClock.elapsedRealtime();
    }

    public void show(Activity activity) {
        IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(activity);
        if (iActivityHandler == null || this.wrapper == null) {
            return;
        }
        FrameLayout frameLayoutObtainActivityContentView = iActivityHandler.obtainActivityContentView();
        if (this.wrapper.m7042a(this.loadTime)) {
            this.wrapper.m7039a(activity, "", frameLayoutObtainActivityContentView);
        }
    }

    public static SIAolManager getInstance() {
        if (instance == null) {
            synchronized (SIAolManager.class) {
                if (instance == null) {
                    SIAolManager sIAolManager = new SIAolManager();
                    instance = sIAolManager;
                    return sIAolManager;
                }
            }
        }
        return instance;
    }
}
