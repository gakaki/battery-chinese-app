package com.amap.api.col.p1093sl;

import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.maps.model.LatLng;
import com.amap.api.trace.LBSTraceClient;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ie */
/* JADX INFO: compiled from: TraceResultPool.java */
/* JADX INFO: loaded from: classes.dex */
public class C0713ie {

    /* JADX INFO: renamed from: b */
    private static volatile C0713ie f1442b;

    /* JADX INFO: renamed from: a */
    private Map<String, a> f1443a;

    public C0713ie() {
        this.f1443a = null;
        this.f1443a = Collections.synchronizedMap(new HashMap());
    }

    /* JADX INFO: renamed from: a */
    public static C0713ie m2378a() {
        if (f1442b == null) {
            synchronized (C0713ie.class) {
                if (f1442b == null) {
                    f1442b = new C0713ie();
                }
            }
        }
        return f1442b;
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m2382a(String str, int i, List<LatLng> list) {
        Map<String, a> map = this.f1443a;
        if (map != null) {
            map.get(str).m2385a().put(Integer.valueOf(i), list);
        }
    }

    /* JADX INFO: renamed from: a */
    public final synchronized void m2381a(String str, int i, int i2, int i3) {
        Map<String, a> map = this.f1443a;
        if (map != null) {
            map.put(str, new a(i, i2, i3, new HashMap(16)));
        }
    }

    /* JADX INFO: renamed from: a */
    public final synchronized a m2380a(String str) {
        Map<String, a> map = this.f1443a;
        if (map == null) {
            return null;
        }
        return map.get(str);
    }

    /* JADX INFO: renamed from: a */
    public static void m2379a(Handler handler, int i, String str) {
        Message messageObtainMessage = handler.obtainMessage();
        messageObtainMessage.obj = str;
        messageObtainMessage.what = 102;
        Bundle bundle = new Bundle();
        bundle.putInt("lineID", i);
        messageObtainMessage.setData(bundle);
        handler.sendMessage(messageObtainMessage);
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ie$a */
    /* JADX INFO: compiled from: TraceResultPool.java */
    class a {

        /* JADX INFO: renamed from: b */
        private int f1445b;

        /* JADX INFO: renamed from: c */
        private int f1446c;

        /* JADX INFO: renamed from: e */
        private int f1448e;

        /* JADX INFO: renamed from: g */
        private HashMap<Integer, List<LatLng>> f1450g;

        /* JADX INFO: renamed from: d */
        private int f1447d = 0;

        /* JADX INFO: renamed from: f */
        private int f1449f = 0;

        /* JADX INFO: renamed from: h */
        private List<LatLng> f1451h = new ArrayList();

        /* JADX INFO: renamed from: a */
        public final HashMap<Integer, List<LatLng>> m2385a() {
            return this.f1450g;
        }

        public a(int i, int i2, int i3, HashMap<Integer, List<LatLng>> map) {
            this.f1445b = 0;
            this.f1446c = 0;
            this.f1448e = 0;
            this.f1445b = i2;
            this.f1450g = map;
            this.f1446c = i;
            this.f1448e = i3;
        }

        /* JADX INFO: renamed from: a */
        public final void m2386a(Handler handler) {
            List<LatLng> list;
            for (int i = this.f1447d; i <= this.f1445b && (list = this.f1450g.get(Integer.valueOf(i))) != null; i++) {
                this.f1451h.addAll(list);
                m2383a(handler, list);
            }
            if (this.f1447d == this.f1445b + 1) {
                m2384b(handler);
            }
        }

        /* JADX INFO: renamed from: a */
        private void m2383a(Handler handler, List<LatLng> list) {
            Message messageObtainMessage = handler.obtainMessage();
            messageObtainMessage.obj = list;
            messageObtainMessage.what = 100;
            messageObtainMessage.arg1 = this.f1447d;
            Bundle bundle = new Bundle();
            bundle.putInt("lineID", this.f1446c);
            messageObtainMessage.setData(bundle);
            handler.sendMessage(messageObtainMessage);
            this.f1447d++;
            this.f1449f++;
        }

        /* JADX INFO: renamed from: b */
        private void m2384b(Handler handler) {
            if (this.f1449f > 0) {
                int iM2354a = C0710ib.m2354a(this.f1451h);
                Message messageObtainMessage = handler.obtainMessage();
                messageObtainMessage.obj = this.f1451h;
                messageObtainMessage.what = 101;
                messageObtainMessage.arg1 = iM2354a;
                messageObtainMessage.arg2 = this.f1448e;
                Bundle bundle = new Bundle();
                bundle.putInt("lineID", this.f1446c);
                messageObtainMessage.setData(bundle);
                handler.sendMessage(messageObtainMessage);
                return;
            }
            C0713ie.m2379a(handler, this.f1446c, LBSTraceClient.MIN_GRASP_POINT_ERROR);
        }
    }
}
