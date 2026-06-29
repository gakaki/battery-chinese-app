package com.taobao.monitor.impl.data.d;

import com.taobao.monitor.impl.logger.DataLoggerUtils;
import com.taobao.monitor.impl.trace.IDispatcher;
import com.taobao.monitor.impl.trace.g;
import com.taobao.monitor.impl.trace.m;
import com.taobao.monitor.impl.util.e;
import com.taobao.phenix.lifecycle.IPhenixLifeCycle;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: PhenixLifeCycleImpl.java */
/* JADX INFO: loaded from: classes2.dex */
public class a implements IPhenixLifeCycle {
    private m a = null;

    public a() {
        m();
    }

    private void m() {
        IDispatcher iDispatcherA = g.a("IMAGE_STAGE_DISPATCHER");
        if (iDispatcherA instanceof m) {
            this.a = (m) iDispatcherA;
        }
    }

    @Override // com.taobao.phenix.lifecycle.IPhenixLifeCycle
    public void onRequest(String str, String str2, Map<String, Object> map) {
        if (!g.a(this.a)) {
            this.a.f(0);
        }
        try {
            HashMap map2 = new HashMap(map);
            map2.put("procedureName", "ImageLib");
            map2.put("stage", "onRequest");
            map2.put("requestId", str);
            map2.put("requestUrl", str2);
            DataLoggerUtils.log("image", map2);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.taobao.phenix.lifecycle.IPhenixLifeCycle
    public void onError(String str, String str2, Map<String, Object> map) {
        if (!g.a(this.a)) {
            this.a.f(2);
        }
        HashMap map2 = new HashMap(map);
        map2.put("procedureName", "ImageLib");
        map2.put("stage", "onError");
        map2.put("requestId", str);
        map2.put("requestUrl", str2);
        DataLoggerUtils.log("image", map2);
    }

    @Override // com.taobao.phenix.lifecycle.IPhenixLifeCycle
    public void onCancel(String str, String str2, Map<String, Object> map) {
        if (!g.a(this.a)) {
            this.a.f(3);
        }
        HashMap map2 = new HashMap(map);
        map2.put("procedureName", "ImageLib");
        map2.put("stage", "onCancel");
        map2.put("requestId", str);
        map2.put("requestUrl", str2);
        DataLoggerUtils.log("image", map2);
    }

    @Override // com.taobao.phenix.lifecycle.IPhenixLifeCycle
    public void onFinished(String str, String str2, Map<String, Object> map) {
        if (!g.a(this.a)) {
            this.a.f(1);
        }
        HashMap map2 = new HashMap(map);
        map2.put("procedureName", "ImageLib");
        map2.put("stage", "onFinished");
        map2.put("requestId", str);
        map2.put("requestUrl", str2);
        DataLoggerUtils.log("image", map2);
    }

    @Override // com.taobao.phenix.lifecycle.IPhenixLifeCycle
    public void onEvent(String str, String str2, Map<String, Object> map) {
        String strA = map != null ? e.a(map.get("requestUrl"), "") : null;
        HashMap map2 = new HashMap(map);
        map2.put("procedureName", "ImageLib");
        map2.put("stage", str2);
        map2.put("requestId", str);
        map2.put("requestUrl", strA);
        DataLoggerUtils.log("image", map2);
    }
}
