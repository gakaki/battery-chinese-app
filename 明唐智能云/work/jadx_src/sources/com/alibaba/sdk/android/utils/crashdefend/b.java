package com.alibaba.sdk.android.utils.crashdefend;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: CrashDefendManager.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    private static b b;
    private Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.alibaba.sdk.android.utils.c f297a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private c f299a;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private ExecutorService f302b;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private com.alibaba.sdk.android.utils.crashdefend.a f298a = new com.alibaba.sdk.android.utils.crashdefend.a();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final List<c> f300a = new ArrayList();
    private Map<String, String> e = new HashMap();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final int[] f301a = new int[5];

    public void d(String str, String str2) {
    }

    public static synchronized b a(Context context, com.alibaba.sdk.android.utils.c cVar) {
        if (b == null) {
            b = new b(context, cVar);
        }
        return b;
    }

    private b(Context context, com.alibaba.sdk.android.utils.c cVar) {
        this.f302b = null;
        this.a = context;
        this.f297a = cVar;
        this.f302b = new f().a();
        for (int i = 0; i < 5; i++) {
            this.f301a[i] = (i * 5) + 5;
        }
        this.e.put("sdkId", "utils");
        this.e.put("sdkVersion", "1.1.4");
        try {
            a();
            b();
        } catch (Exception e) {
            Log.d("UtilsSDK", e.getMessage(), e);
        }
    }

    private void a() {
        if (e.m149a(this.a, this.f298a, this.f300a)) {
            this.f298a.a++;
        } else {
            this.f298a.a = 1L;
        }
    }

    private void b() {
        this.f299a = null;
        ArrayList arrayList = new ArrayList();
        synchronized (this.f300a) {
            for (c cVar : this.f300a) {
                if (cVar.crashCount >= cVar.a) {
                    arrayList.add(cVar);
                }
            }
            Iterator it = arrayList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                c cVar2 = (c) it.next();
                if (cVar2.c < 5) {
                    if (cVar2.f303a < this.f298a.a - ((long) this.f301a[cVar2.c])) {
                        this.f299a = cVar2;
                        break;
                    }
                } else {
                    Log.i("UtilsSDK", "SDK " + cVar2.f305a + " has been closed");
                }
            }
            if (this.f299a == null) {
                Log.i("UtilsSDK", "NO SDK restore");
            } else {
                this.f299a.c++;
                Log.i("UtilsSDK", this.f299a.f305a + " will restore --- startSerialNumber:" + this.f299a.f303a + "   crashCount:" + this.f299a.crashCount);
            }
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m147a(c cVar, SDKMessageCallback sDKMessageCallback) {
        c cVarA;
        if (cVar != null && sDKMessageCallback != null) {
            try {
                if (TextUtils.isEmpty(cVar.f307b) || TextUtils.isEmpty(cVar.f305a) || (cVarA = a(cVar, sDKMessageCallback)) == null) {
                    return false;
                }
                boolean zM146a = m146a(cVarA);
                if (cVarA.crashCount == cVarA.a) {
                    a(cVarA.f305a, cVarA.f307b, cVarA.crashCount, cVarA.a);
                }
                cVarA.crashCount++;
                e.a(this.a, this.f298a, this.f300a);
                if (zM146a) {
                    a(cVarA);
                    Log.i("UtilsSDK", "START:" + cVarA.f305a + " --- limit:" + cVarA.a + "  count:" + (cVarA.crashCount - 1) + "  restore:" + cVarA.c + "  startSerialNumber:" + cVarA.f303a + "  registerSerialNumber:" + cVarA.f306b);
                } else {
                    sDKMessageCallback.crashDefendMessage(cVarA.a, cVarA.crashCount - 1);
                    Log.i("UtilsSDK", "STOP:" + cVarA.f305a + " --- limit:" + cVarA.a + "  count:" + (cVarA.crashCount - 1) + "  restore:" + cVarA.c + "  startSerialNumber:" + cVarA.f303a + "  registerSerialNumber:" + cVarA.f306b);
                }
                return true;
            } catch (Exception e) {
                Log.d("UtilsSDK", e.getMessage(), e);
            }
        }
        return false;
    }

    private c a(c cVar, SDKMessageCallback sDKMessageCallback) {
        synchronized (this.f300a) {
            c cVar2 = null;
            if (this.f300a != null && this.f300a.size() > 0) {
                Iterator<c> it = this.f300a.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    c next = it.next();
                    if (next != null && next.f305a.equals(cVar.f305a)) {
                        if (!next.f307b.equals(cVar.f307b)) {
                            next.f307b = cVar.f307b;
                            next.a = cVar.a;
                            next.b = cVar.b;
                            next.crashCount = 0;
                            next.c = 0;
                        }
                        if (next.d) {
                            Log.i("UtilsSDK", "SDK " + cVar.f305a + " has been registered");
                            return null;
                        }
                        next.d = true;
                        next.f304a = sDKMessageCallback;
                        next.f306b = this.f298a.a;
                        cVar2 = next;
                    }
                }
            }
            if (cVar2 == null) {
                cVar2 = (c) cVar.clone();
                cVar2.d = true;
                cVar2.f304a = sDKMessageCallback;
                cVar2.crashCount = 0;
                cVar2.f306b = this.f298a.a;
                this.f300a.add(cVar2);
            }
            return cVar2;
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private boolean m146a(c cVar) {
        if (cVar.crashCount < cVar.a) {
            cVar.f303a = cVar.f306b;
            return true;
        }
        c cVar2 = this.f299a;
        if (cVar2 == null || !cVar2.f305a.equals(cVar.f305a)) {
            return false;
        }
        cVar.crashCount = cVar.a - 1;
        cVar.f303a = cVar.f306b;
        return true;
    }

    private void a(c cVar) {
        if (cVar == null) {
            return;
        }
        d dVar = new d();
        dVar.b = cVar;
        dVar.d = cVar.b;
        a(dVar);
        if (cVar.f304a != null) {
            cVar.f304a.crashDefendMessage(cVar.a, cVar.crashCount - 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(c cVar) {
        if (cVar == null) {
            return;
        }
        if (cVar.c > 0) {
            b(cVar.f305a, cVar.f307b, cVar.c, 5);
        }
        cVar.crashCount = 0;
        cVar.c = 0;
    }

    private void a(d dVar) {
        if (dVar == null || dVar.b == null) {
            return;
        }
        this.f302b.execute(new a(dVar));
    }

    private void a(String str, String str2, int i, int i2) {
        if (this.f297a == null) {
            return;
        }
        HashMap map = new HashMap();
        map.putAll(this.e);
        map.put("crashSdkId", str);
        map.put("crashSdkVer", str2);
        map.put("curCrashCount", String.valueOf(i));
        map.put("crashThreshold", String.valueOf(i2));
        this.f297a.sendCustomHit("utils_biz_crash", 0L, map);
    }

    private void b(String str, String str2, int i, int i2) {
        if (this.f297a == null) {
            return;
        }
        HashMap map = new HashMap();
        map.putAll(this.e);
        map.put("crashSdkId", str);
        map.put("crashSdkVer", str2);
        map.put("recoverCount", String.valueOf(i));
        map.put("recoverThreshold", String.valueOf(i2));
        this.f297a.sendCustomHit("utils_biz_recover", 0L, map);
    }

    /* JADX INFO: compiled from: CrashDefendManager.java */
    private class a implements Runnable {
        private d a;

        a(d dVar) {
            this.a = dVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            do {
                try {
                    Thread.sleep(1000L);
                    d dVar = this.a;
                    dVar.d--;
                } catch (InterruptedException unused) {
                    return;
                } catch (Exception e) {
                    Log.d("UtilsSDK", e.getMessage(), e);
                }
            } while (this.a.d > 0);
            if (this.a.d <= 0) {
                b.this.b(this.a.b);
                e.a(b.this.a, b.this.f298a, (List<c>) b.this.f300a);
                return;
            }
            return;
        }
    }
}
