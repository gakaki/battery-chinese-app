package com.amap.api.trace;

import android.content.Context;
import com.amap.api.col.p1093sl.C0598dy;
import com.amap.api.col.p1093sl.C0712id;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.C0726ir;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LBSTraceClient {
    public static final String LOCATE_TIMEOUT_ERROR = "定位超时";
    public static final String MIN_GRASP_POINT_ERROR = "轨迹点太少或距离太近,轨迹纠偏失败";
    public static final String TRACE_SUCCESS = "纠偏成功";
    public static final int TYPE_AMAP = 1;
    public static final int TYPE_BAIDU = 3;
    public static final int TYPE_GPS = 2;

    /* JADX INFO: renamed from: a */
    private static LBSTraceBase f3955a;

    /* JADX INFO: renamed from: b */
    private static volatile LBSTraceClient f3956b;

    /* JADX INFO: renamed from: a */
    private static void m4178a() {
        f3955a = null;
        f3956b = null;
    }

    public LBSTraceClient(Context context) throws Exception {
        m4179a(context);
    }

    private LBSTraceClient() {
    }

    public static LBSTraceClient getInstance(Context context) throws Exception {
        if (f3956b == null) {
            synchronized (LBSTraceClient.class) {
                if (f3956b == null) {
                    m4179a(context);
                    f3956b = new LBSTraceClient();
                }
            }
        }
        return f3956b;
    }

    /* JADX INFO: renamed from: a */
    private static void m4179a(Context context) throws Exception {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0598dy.m1529a());
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new Exception(c0726irM2596a.f1682b);
        }
        if (context != null) {
            f3955a = new C0712id(context.getApplicationContext());
        }
    }

    public void queryProcessedTrace(int i, List<TraceLocation> list, int i2, TraceListener traceListener) {
        LBSTraceBase lBSTraceBase = f3955a;
        if (lBSTraceBase != null) {
            lBSTraceBase.queryProcessedTrace(i, list, i2, traceListener);
        }
    }

    public void startTrace(TraceStatusListener traceStatusListener) {
        LBSTraceBase lBSTraceBase = f3955a;
        if (lBSTraceBase != null) {
            lBSTraceBase.startTrace(traceStatusListener);
        }
    }

    public void stopTrace() {
        LBSTraceBase lBSTraceBase = f3955a;
        if (lBSTraceBase != null) {
            lBSTraceBase.stopTrace();
        }
    }

    public void destroy() {
        LBSTraceBase lBSTraceBase = f3955a;
        if (lBSTraceBase != null) {
            lBSTraceBase.destroy();
            m4178a();
        }
    }
}
