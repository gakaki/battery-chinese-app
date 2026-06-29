package io.dcloud.p036e.p037b;

import android.app.Activity;
import android.text.TextUtils;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.util.BaseInfo;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: renamed from: io.dcloud.e.b.c */
/* JADX INFO: loaded from: classes2.dex */
class C2057c {

    /* JADX INFO: renamed from: a */
    C2055a f5318a;

    /* JADX INFO: renamed from: b */
    private ArrayList<C2059e> f5319b = new ArrayList<>();

    /* JADX INFO: renamed from: c */
    private ArrayList<String> f5320c;

    C2057c(C2055a c2055a) {
        this.f5318a = null;
        ArrayList<String> arrayList = new ArrayList<>();
        BaseInfo.sRunningApp = arrayList;
        this.f5320c = arrayList;
        this.f5318a = c2055a;
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0022  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    boolean m5645a(C2059e c2059e, ISysEventListener.SysEventType sysEventType, Object obj) {
        boolean z = c2059e == null;
        int size = this.f5319b.size();
        int i = size - 1;
        C2059e c2059e2 = null;
        boolean zOnExecute = false;
        while (true) {
            if (i < 0) {
                break;
            }
            C2059e c2059e3 = this.f5319b.get(i);
            if (z) {
                if (!z) {
                    continue;
                }
                i--;
            } else {
                if (c2059e3 == c2059e) {
                    zOnExecute |= c2059e3.onExecute(sysEventType, obj);
                    if (zOnExecute && !C2059e.m5666a(sysEventType)) {
                        c2059e2 = c2059e3;
                        break;
                    }
                    c2059e2 = c2059e3;
                } else {
                    continue;
                }
                i--;
            }
        }
        if (zOnExecute || !sysEventType.equals(ISysEventListener.SysEventType.onKeyUp) || size <= 1 || c2059e2 == null || ((Integer) ((Object[]) obj)[0]).intValue() != 4) {
            return zOnExecute;
        }
        this.f5318a.processEvent(IMgr.MgrType.WindowMgr, 20, c2059e2);
        return true;
    }

    /* JADX INFO: renamed from: b */
    C2059e m5647b(String str) {
        C2059e next;
        Iterator<C2059e> it = this.f5319b.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            if (TextUtils.equals(next.obtainAppId(), str)) {
                break;
            }
        }
        Logger.m5244d("AppCache", "removeWebApp " + next + ";mAppIdList=" + this.f5320c);
        this.f5319b.remove(next);
        this.f5320c.remove(str);
        return next;
    }

    /* JADX INFO: renamed from: c */
    public C2059e m5648c() {
        ArrayList<C2059e> arrayList = this.f5319b;
        if (arrayList != null && arrayList.size() == 1) {
            return this.f5319b.get(0);
        }
        ArrayList<C2059e> arrayList2 = this.f5319b;
        if (arrayList2 == null || arrayList2.size() < 1) {
            return null;
        }
        C2059e c2059e = this.f5319b.get(0);
        long j = c2059e.f5412h1;
        for (int i = 1; i < this.f5319b.size(); i++) {
            C2059e c2059e2 = this.f5319b.get(i);
            long j2 = c2059e2.f5412h1;
            if (j < j2) {
                c2059e = c2059e2;
                j = j2;
            }
        }
        return c2059e;
    }

    /* JADX INFO: renamed from: d */
    public C2059e m5649d() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        C2059e c2059e = null;
        for (int i = 0; i < this.f5319b.size(); i++) {
            C2059e c2059e2 = this.f5319b.get(i);
            long j = c2059e2.f5412h1;
            if (j < jCurrentTimeMillis) {
                c2059e = c2059e2;
                jCurrentTimeMillis = j;
            }
        }
        return c2059e;
    }

    /* JADX INFO: renamed from: e */
    protected int m5650e() {
        return this.f5319b.size();
    }

    /* JADX INFO: renamed from: b */
    protected C2059e m5646b() {
        long j = 0;
        C2059e c2059e = null;
        for (int size = this.f5319b.size() - 1; size >= 0; size--) {
            C2059e c2059e2 = this.f5319b.get(size);
            if (c2059e2.f5439u == 3) {
                long j2 = c2059e2.f5412h1;
                if (j2 > j) {
                    c2059e = c2059e2;
                    j = j2;
                }
            }
        }
        return c2059e;
    }

    /* JADX INFO: renamed from: a */
    protected C2059e m5642a(String str) {
        int iIndexOf = this.f5320c.indexOf(str);
        if (iIndexOf >= 0) {
            return this.f5319b.get(iIndexOf);
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    void m5644a(String str, C2059e c2059e) {
        this.f5320c.add(str);
        this.f5319b.add(c2059e);
    }

    /* JADX INFO: renamed from: a */
    protected C2059e m5641a(Activity activity, C2059e c2059e) {
        if (this.f5319b.contains(c2059e)) {
            return null;
        }
        System.currentTimeMillis();
        if (this.f5319b.size() >= BaseInfo.s_Runing_App_Count_Max) {
            return m5649d();
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    void m5643a() {
        this.f5319b.clear();
        this.f5320c.clear();
    }
}
