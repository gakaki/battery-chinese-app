package io.dcloud.feature.sensor;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorManager;
import com.taobao.weex.common.Constants;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.PdrUtil;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: renamed from: io.dcloud.feature.sensor.b */
/* JADX INFO: loaded from: classes2.dex */
public class C2262b implements IEventCallback {

    /* JADX INFO: renamed from: a */
    private HashMap<IWebview, C2261a> f5922a = new HashMap<>();

    /* JADX INFO: renamed from: b */
    Context f5923b;

    /* JADX INFO: renamed from: c */
    private SensorManager f5924c;

    /* JADX INFO: renamed from: d */
    private Sensor f5925d;

    public C2262b(Context context) {
        this.f5923b = context;
        SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        this.f5924c = sensorManager;
        this.f5925d = sensorManager.getDefaultSensor(1);
    }

    /* JADX INFO: renamed from: a */
    public String m6179a(IWebview iWebview, String str, String[] strArr) {
        if (!str.equals("start")) {
            if (!str.equals(Constants.Value.STOP)) {
                return "";
            }
            m6180a(iWebview);
            return "";
        }
        AdaFrameView adaFrameView = (AdaFrameView) iWebview.obtainFrameView();
        Logger.m5243d("AccelerometerManager.execute start listen frameView=" + adaFrameView);
        adaFrameView.addFrameViewListener(this);
        m6178a(iWebview, strArr[0], strArr[1]);
        return "";
    }

    @Override // io.dcloud.common.DHInterface.IEventCallback
    public Object onCallBack(String str, Object obj) {
        if ((!PdrUtil.isEquals(str, AbsoluteConst.EVENTS_WINDOW_CLOSE) && !PdrUtil.isEquals(str, AbsoluteConst.EVENTS_CLOSE)) || !(obj instanceof IWebview)) {
            return null;
        }
        IWebview iWebview = (IWebview) obj;
        m6180a(iWebview);
        ((AdaFrameView) iWebview.obtainFrameView()).removeFrameViewListener(this);
        return null;
    }

    /* JADX INFO: renamed from: a */
    private void m6178a(IWebview iWebview, String str, String str2) {
        C2261a c2261a = this.f5922a.get(iWebview);
        if (c2261a == null) {
            c2261a = new C2261a(this, iWebview, str);
            this.f5922a.put(iWebview, c2261a);
        }
        int i = PdrUtil.parseInt(str2, 500);
        this.f5924c.registerListener(c2261a, this.f5925d, (i >= 0 ? i : 500) * 1000);
    }

    /* JADX INFO: renamed from: a */
    void m6180a(IWebview iWebview) {
        C2261a c2261aRemove = this.f5922a.remove(iWebview);
        if (c2261aRemove != null) {
            Logger.m5243d("AccelerometerManager stop pWebViewImpl=" + iWebview);
            this.f5924c.unregisterListener(c2261aRemove);
        }
    }

    /* JADX INFO: renamed from: a */
    void m6181a(String str) {
        Collection<C2261a> collectionValues = this.f5922a.values();
        if (!collectionValues.isEmpty()) {
            Iterator<C2261a> it = collectionValues.iterator();
            while (it.hasNext()) {
                this.f5924c.unregisterListener(it.next());
            }
        }
        this.f5922a.clear();
    }
}
