package com.amap.api.col.p1093sl;

import android.content.Context;
import android.location.Location;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import com.amap.api.maps.CoordinateConverter;
import com.amap.api.maps.LocationSource;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.trace.LBSTraceBase;
import com.amap.api.trace.LBSTraceClient;
import com.amap.api.trace.TraceListener;
import com.amap.api.trace.TraceLocation;
import com.amap.api.trace.TraceStatusListener;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: renamed from: com.amap.api.col.3sl.id */
/* JADX INFO: compiled from: TraceManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0712id implements LocationSource.OnLocationChangedListener, LBSTraceBase {

    /* JADX INFO: renamed from: b */
    private Context f1411b;

    /* JADX INFO: renamed from: c */
    private CoordinateConverter f1412c;

    /* JADX INFO: renamed from: d */
    private C0820md f1413d;

    /* JADX INFO: renamed from: e */
    private C0820md f1414e;

    /* JADX INFO: renamed from: h */
    private TraceStatusListener f1417h;

    /* JADX INFO: renamed from: i */
    private C0516ax f1418i;

    /* JADX INFO: renamed from: n */
    private c f1423n;

    /* JADX INFO: renamed from: f */
    private long f1415f = 2000;

    /* JADX INFO: renamed from: g */
    private int f1416g = 5;

    /* JADX INFO: renamed from: j */
    private List<TraceLocation> f1419j = new ArrayList();

    /* JADX INFO: renamed from: k */
    private int f1420k = 0;

    /* JADX INFO: renamed from: l */
    private int f1421l = 0;

    /* JADX INFO: renamed from: m */
    private long f1422m = 0;

    /* JADX INFO: renamed from: o */
    private TraceLocation f1424o = null;

    /* JADX INFO: renamed from: p */
    private List<LatLng> f1425p = new ArrayList();

    /* JADX INFO: renamed from: q */
    private List<LatLng> f1426q = new ArrayList();

    /* JADX INFO: renamed from: r */
    private List<LatLng> f1427r = new ArrayList();

    /* JADX INFO: renamed from: a */
    int f1410a = Runtime.getRuntime().availableProcessors();

    /* JADX INFO: renamed from: s */
    private BlockingQueue<Runnable> f1428s = new LinkedBlockingQueue();

    /* JADX INFO: renamed from: t */
    private BlockingQueue<Runnable> f1429t = new LinkedBlockingQueue();

    @Override // com.amap.api.trace.LBSTraceBase
    public final void setLocationInterval(long j) {
        this.f1415f = j;
    }

    public C0712id(Context context) {
        Context applicationContext = context.getApplicationContext();
        this.f1411b = applicationContext;
        this.f1412c = new CoordinateConverter(applicationContext);
        this.f1423n = new c(Looper.getMainLooper());
        C0722in.m2574a().m2579a(this.f1411b);
        this.f1413d = C0597dx.m1509a(this.f1410a * 2, this.f1428s, "AMapTraceManagerProcess");
        this.f1414e = C0597dx.m1509a(this.f1410a * 2, this.f1429t, "AMapTraceManagerRequest");
    }

    @Override // com.amap.api.trace.LBSTraceBase
    public final void queryProcessedTrace(int i, List<TraceLocation> list, int i2, TraceListener traceListener) {
        try {
            this.f1413d.m3341a(new a(i, list, i2, traceListener));
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.trace.LBSTraceBase
    public final void setTraceStatusInterval(int i) {
        this.f1416g = Math.max(i, 2);
    }

    @Override // com.amap.api.trace.LBSTraceBase
    public final void startTrace(TraceStatusListener traceStatusListener) {
        if (this.f1411b == null) {
            Log.w("LBSTraceClient", "Context need to be initialized");
            return;
        }
        this.f1422m = System.currentTimeMillis();
        this.f1417h = traceStatusListener;
        if (this.f1418i == null) {
            C0516ax c0516ax = new C0516ax(this.f1411b);
            this.f1418i = c0516ax;
            c0516ax.m965a(this.f1415f);
            this.f1418i.activate(this);
        }
    }

    @Override // com.amap.api.maps.LocationSource.OnLocationChangedListener
    public final void onLocationChanged(Location location) {
        TraceStatusListener traceStatusListener;
        if (this.f1417h != null) {
            try {
                if (System.currentTimeMillis() - this.f1422m >= 30000 && (traceStatusListener = this.f1417h) != null) {
                    traceStatusListener.onTraceStatus(null, null, LBSTraceClient.LOCATE_TIMEOUT_ERROR);
                }
                this.f1422m = System.currentTimeMillis();
                Bundle extras = location.getExtras();
                int i = extras.getInt(MyLocationStyle.ERROR_CODE);
                if (i != 0) {
                    Log.w("LBSTraceClient", "Locate failed [errorCode:\"" + i + "\"  errorInfo:" + extras.getString(MyLocationStyle.ERROR_INFO) + "\"]");
                    return;
                }
                synchronized (this.f1419j) {
                    TraceLocation traceLocation = new TraceLocation(location.getLatitude(), location.getLongitude(), location.getSpeed(), location.getBearing(), location.getTime());
                    if (m2362a(this.f1424o, traceLocation)) {
                        return;
                    }
                    this.f1419j.add(traceLocation);
                    this.f1424o = traceLocation;
                    int i2 = this.f1420k + 1;
                    this.f1420k = i2;
                    if (i2 == this.f1416g) {
                        this.f1421l += i2;
                        m2360a();
                        this.f1420k = 0;
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2362a(TraceLocation traceLocation, TraceLocation traceLocation2) {
        return traceLocation != null && traceLocation.getLatitude() == traceLocation2.getLatitude() && traceLocation.getLongitude() == traceLocation2.getLongitude();
    }

    /* JADX INFO: renamed from: a */
    private void m2360a() throws Throwable {
        int size = this.f1419j.size();
        if (size < this.f1416g) {
            return;
        }
        if (size <= 50) {
            ArrayList arrayList = new ArrayList(this.f1419j);
            queryProcessedTrace(0, arrayList, 1, new b(arrayList));
            return;
        }
        int i = size - 50;
        if (i < 0) {
            return;
        }
        m2361a(new ArrayList(this.f1419j.subList(i - this.f1416g, i)));
        ArrayList arrayList2 = new ArrayList(this.f1419j.subList(i, size));
        queryProcessedTrace(i, arrayList2, 1, new b(arrayList2));
    }

    /* JADX INFO: renamed from: a */
    private void m2361a(List<TraceLocation> list) throws Throwable {
        C0712id c0712id = this;
        synchronized (c0712id.f1427r) {
            try {
                if (list.size() <= 0) {
                    return;
                }
                if (c0712id.f1427r.size() <= 0) {
                    return;
                }
                LatLng latLng = null;
                double dM2358a = 0.0d;
                TraceLocation traceLocation = null;
                double d = 0.0d;
                for (TraceLocation traceLocation2 : list) {
                    if (traceLocation2 != null) {
                        if (traceLocation != null) {
                            double dM2358a2 = m2358a(traceLocation.getLatitude(), traceLocation.getLongitude(), traceLocation2.getLatitude(), traceLocation2.getLongitude());
                            if (dM2358a2 <= 100.0d) {
                                d += dM2358a2;
                            }
                        }
                        traceLocation = traceLocation2;
                    }
                }
                Iterator<LatLng> it = c0712id.f1427r.iterator();
                while (it.hasNext()) {
                    LatLng next = it.next();
                    if (next == null) {
                        it.remove();
                    } else {
                        if (latLng == null) {
                            c0712id.f1425p.add(next);
                            it.remove();
                        } else {
                            Iterator<LatLng> it2 = it;
                            try {
                                dM2358a += m2358a(latLng.latitude, latLng.longitude, next.latitude, next.longitude);
                                if (dM2358a >= d) {
                                    break;
                                }
                                c0712id = this;
                                c0712id.f1425p.add(next);
                                it2.remove();
                                it = it2;
                            } catch (Throwable th) {
                                th = th;
                                throw th;
                            }
                        }
                        latLng = next;
                    }
                }
            } catch (Throwable th2) {
                th = th2;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static double m2358a(double d, double d2, double d3, double d4) {
        double d5 = d > d3 ? d - d3 : d3 - d;
        double d6 = d2 > d4 ? d2 - d4 : d4 - d2;
        return Math.sqrt((d5 * d5) + (d6 * d6));
    }

    @Override // com.amap.api.trace.LBSTraceBase
    public final void stopTrace() {
        m2364b();
        m2366c();
    }

    /* JADX INFO: renamed from: b */
    private void m2364b() {
        C0516ax c0516ax = this.f1418i;
        if (c0516ax != null) {
            c0516ax.deactivate();
            this.f1418i = null;
        }
    }

    /* JADX INFO: renamed from: c */
    private void m2366c() {
        this.f1428s.clear();
        this.f1429t.clear();
        List<TraceLocation> list = this.f1419j;
        if (list != null) {
            synchronized (list) {
                List<TraceLocation> list2 = this.f1419j;
                if (list2 != null) {
                    list2.clear();
                }
                this.f1421l = 0;
                this.f1420k = 0;
                this.f1422m = 0L;
                this.f1424o = null;
            }
        }
    }

    @Override // com.amap.api.trace.LBSTraceBase
    public final void destroy() {
        try {
            stopTrace();
            C0820md c0820md = this.f1413d;
            if (c0820md != null) {
                c0820md.m3344e();
                this.f1413d = null;
            }
            C0820md c0820md2 = this.f1414e;
            if (c0820md2 != null) {
                c0820md2.m3344e();
                this.f1414e = null;
            }
            this.f1419j = null;
            this.f1417h = null;
        } catch (Throwable th) {
            th.printStackTrace();
        }
        this.f1411b = null;
        this.f1412c = null;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.id$b */
    /* JADX INFO: compiled from: TraceManager.java */
    class b implements TraceListener {

        /* JADX INFO: renamed from: b */
        private final List<TraceLocation> f1440b;

        @Override // com.amap.api.trace.TraceListener
        public final void onTraceProcessing(int i, int i2, List<LatLng> list) {
        }

        public b(List<TraceLocation> list) {
            this.f1440b = list;
        }

        @Override // com.amap.api.trace.TraceListener
        public final void onRequestFailed(int i, String str) {
            ArrayList arrayList = new ArrayList();
            if (C0712id.this.f1427r != null) {
                arrayList.addAll(C0712id.this.f1427r);
            }
            List<TraceLocation> list = this.f1440b;
            if (list != null) {
                int size = list.size();
                if (this.f1440b.size() > C0712id.this.f1416g) {
                    for (int i2 = size - C0712id.this.f1416g; i2 < size; i2++) {
                        TraceLocation traceLocation = this.f1440b.get(i2);
                        if (traceLocation != null) {
                            arrayList.add(new LatLng(traceLocation.getLatitude(), traceLocation.getLongitude()));
                        }
                    }
                }
            }
            m2376a(i, arrayList);
        }

        @Override // com.amap.api.trace.TraceListener
        public final void onFinished(int i, List<LatLng> list, int i2, int i3) {
            m2376a(i, list);
        }

        /* JADX INFO: renamed from: a */
        private void m2376a(int i, List<LatLng> list) {
            try {
                synchronized (C0712id.this.f1427r) {
                    C0712id.this.f1427r.clear();
                    C0712id.this.f1427r.addAll(list);
                }
                C0712id.this.f1426q.clear();
                if (i == 0) {
                    C0712id.this.f1426q.addAll(C0712id.this.f1427r);
                } else {
                    C0712id.this.f1426q.addAll(C0712id.this.f1425p);
                    C0712id.this.f1426q.addAll(C0712id.this.f1427r);
                }
                C0712id.this.f1417h.onTraceStatus(C0712id.this.f1419j, C0712id.this.f1426q, LBSTraceClient.TRACE_SUCCESS);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.id$a */
    /* JADX INFO: compiled from: TraceManager.java */
    class a extends AbstractRunnableC0821me {

        /* JADX INFO: renamed from: c */
        private int f1432c;

        /* JADX INFO: renamed from: d */
        private int f1433d;

        /* JADX INFO: renamed from: e */
        private List<TraceLocation> f1434e;

        /* JADX INFO: renamed from: h */
        private TraceListener f1436h;

        /* JADX INFO: renamed from: b */
        private List<TraceLocation> f1431b = new ArrayList();

        /* JADX INFO: renamed from: g */
        private String f1435g = C0590dq.m1466a();

        public a(int i, List<TraceLocation> list, int i2, TraceListener traceListener) {
            this.f1432c = i2;
            this.f1433d = i;
            this.f1434e = list;
            this.f1436h = traceListener;
        }

        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
        public final void runTask() {
            try {
                C0712id.this.f1423n.m2377a(this.f1436h);
                int iM2374a = m2374a();
                List<TraceLocation> list = this.f1434e;
                if (list != null && list.size() >= 2) {
                    Iterator<TraceLocation> it = this.f1434e.iterator();
                    while (it.hasNext()) {
                        TraceLocation traceLocationCopy = it.next().copy();
                        if (traceLocationCopy != null && traceLocationCopy.getLatitude() > 0.0d && traceLocationCopy.getLongitude() > 0.0d) {
                            this.f1431b.add(traceLocationCopy);
                        }
                    }
                    int size = (this.f1431b.size() - 2) / 500;
                    C0713ie.m2378a().m2381a(this.f1435g, this.f1433d, size, iM2374a);
                    int size2 = 500;
                    int i = 0;
                    while (i <= size) {
                        if (i == size) {
                            size2 = this.f1431b.size();
                        }
                        int i2 = size2;
                        ArrayList arrayList = new ArrayList();
                        for (int i3 = 0; i3 < i2; i3++) {
                            TraceLocation traceLocationRemove = this.f1431b.remove(0);
                            if (traceLocationRemove != null) {
                                int i4 = this.f1432c;
                                if (i4 != 1) {
                                    if (i4 == 3) {
                                        C0712id.this.f1412c.from(CoordinateConverter.CoordType.BAIDU);
                                    } else if (i4 == 2) {
                                        C0712id.this.f1412c.from(CoordinateConverter.CoordType.GPS);
                                    }
                                    C0712id.this.f1412c.coord(new LatLng(traceLocationRemove.getLatitude(), traceLocationRemove.getLongitude()));
                                    LatLng latLngConvert = C0712id.this.f1412c.convert();
                                    if (latLngConvert != null) {
                                        traceLocationRemove.setLatitude(latLngConvert.latitude);
                                        traceLocationRemove.setLongitude(latLngConvert.longitude);
                                    }
                                }
                                arrayList.add(traceLocationRemove);
                            }
                        }
                        if (arrayList.size() >= 2 && arrayList.size() <= 500) {
                            final RunnableC0711ic runnableC0711ic = new RunnableC0711ic(C0712id.this.f1411b, C0712id.this.f1423n, arrayList, this.f1435g, this.f1433d, i);
                            C0712id.this.f1414e.m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.id.a.1
                                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                                public final void runTask() {
                                    runnableC0711ic.run();
                                }
                            });
                            i++;
                            try {
                                Thread.sleep(50L);
                            } catch (InterruptedException e) {
                                e.printStackTrace();
                            }
                        }
                        size2 = i2;
                    }
                    return;
                }
                C0713ie.m2378a();
                C0713ie.m2379a(C0712id.this.f1423n, this.f1433d, LBSTraceClient.MIN_GRASP_POINT_ERROR);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }

        /* JADX INFO: renamed from: a */
        private int m2374a() {
            List<TraceLocation> list = this.f1434e;
            int iM2375a = 0;
            if (list != null && list.size() != 0) {
                ArrayList arrayList = new ArrayList();
                for (TraceLocation traceLocation : this.f1434e) {
                    if (traceLocation != null) {
                        if (traceLocation.getSpeed() < 0.01d) {
                            arrayList.add(traceLocation);
                        } else {
                            iM2375a += m2375a(arrayList);
                            arrayList.clear();
                        }
                    }
                }
            }
            return iM2375a;
        }

        /* JADX INFO: renamed from: a */
        private static int m2375a(List<TraceLocation> list) {
            int size = list.size();
            if (size <= 1) {
                return 0;
            }
            TraceLocation traceLocation = list.get(0);
            TraceLocation traceLocation2 = list.get(size - 1);
            if (traceLocation == null || traceLocation2 == null || traceLocation == null || traceLocation2 == null) {
                return 0;
            }
            return (int) ((traceLocation2.getTime() - traceLocation.getTime()) / 1000);
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.id$c */
    /* JADX INFO: compiled from: TraceManager.java */
    static class c extends Handler {

        /* JADX INFO: renamed from: a */
        private TraceListener f1441a;

        /* JADX INFO: renamed from: a */
        public final void m2377a(TraceListener traceListener) {
            this.f1441a = traceListener;
        }

        public c(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            Bundle data;
            try {
                if (this.f1441a == null || (data = message.getData()) == null) {
                    return;
                }
                int i = data.getInt("lineID");
                switch (message.what) {
                    case 100:
                        this.f1441a.onTraceProcessing(i, message.arg1, (List) message.obj);
                        break;
                    case 101:
                        this.f1441a.onFinished(i, (List) message.obj, message.arg1, message.arg2);
                        break;
                    case 102:
                        this.f1441a.onRequestFailed(i, (String) message.obj);
                        break;
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }
}
