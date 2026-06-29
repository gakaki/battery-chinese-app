package com.autonavi.aps.amapapi.restruct;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0721im;
import com.autonavi.aps.amapapi.security.C1068a;
import com.autonavi.aps.amapapi.utils.C1087j;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.a */
/* JADX INFO: compiled from: AgeEstimator.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1057a<T> {

    /* JADX INFO: renamed from: a */
    public String f4084a;

    /* JADX INFO: renamed from: b */
    private File f4085b;

    /* JADX INFO: renamed from: e */
    private Handler f4088e;

    /* JADX INFO: renamed from: f */
    private String f4089f;

    /* JADX INFO: renamed from: g */
    private boolean f4090g;

    /* JADX INFO: renamed from: c */
    private boolean f4086c = false;

    /* JADX INFO: renamed from: d */
    private Map<String, a> f4087d = new ConcurrentHashMap();

    /* JADX INFO: renamed from: h */
    private Runnable f4091h = new Runnable() { // from class: com.autonavi.aps.amapapi.restruct.a.2
        @Override // java.lang.Runnable
        public final void run() {
            if (AbstractC1057a.this.f4086c) {
                if (AbstractC1057a.this.f4090g) {
                    AbstractC1057a.this.m4320e();
                    AbstractC1057a.m4321e(AbstractC1057a.this);
                }
                if (AbstractC1057a.this.f4088e != null) {
                    AbstractC1057a.this.f4088e.postDelayed(AbstractC1057a.this.f4091h, 60000L);
                }
            }
        }
    };

    /* JADX INFO: renamed from: a */
    public static int m4313a(long j, long j2) {
        if (j < j2) {
            return -1;
        }
        return j == j2 ? 0 : 1;
    }

    /* JADX INFO: renamed from: a */
    abstract void mo4326a(T t, long j);

    /* JADX INFO: renamed from: b */
    abstract long mo4329b();

    /* JADX INFO: renamed from: b */
    public abstract String mo4330b(T t);

    /* JADX INFO: renamed from: c */
    abstract int mo4331c(T t);

    /* JADX INFO: renamed from: c */
    abstract long mo4332c();

    /* JADX INFO: renamed from: d */
    abstract long mo4333d(T t);

    /* JADX INFO: renamed from: e */
    static /* synthetic */ boolean m4321e(AbstractC1057a abstractC1057a) {
        abstractC1057a.f4090g = false;
        return false;
    }

    public AbstractC1057a(Context context, String str, Handler handler) {
        this.f4089f = null;
        if (context == null) {
            return;
        }
        this.f4088e = handler;
        this.f4084a = TextUtils.isEmpty(str) ? "unknow" : str;
        this.f4089f = C1087j.m4756l(context);
        try {
            this.f4085b = new File(context.getFilesDir().getPath(), this.f4084a);
        } catch (Throwable th) {
            th.printStackTrace();
        }
        m4318d();
    }

    /* JADX INFO: renamed from: a */
    public final void m4324a() {
        Handler handler;
        if (!this.f4086c && (handler = this.f4088e) != null) {
            handler.removeCallbacks(this.f4091h);
            this.f4088e.postDelayed(this.f4091h, 60000L);
        }
        this.f4086c = true;
    }

    /* JADX INFO: renamed from: a */
    public final void m4328a(boolean z) {
        Handler handler = this.f4088e;
        if (handler != null) {
            handler.removeCallbacks(this.f4091h);
        }
        if (!z) {
            this.f4091h.run();
        }
        this.f4086c = false;
    }

    /* JADX INFO: renamed from: a */
    public final void m4325a(T t) {
        m4315b(t, C1087j.m4727b());
    }

    /* JADX INFO: renamed from: a */
    public final void m4327a(List<T> list) {
        long jM4727b = C1087j.m4727b();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            m4315b(it.next(), jM4727b);
        }
        if (this.f4087d.size() >= list.size()) {
            this.f4090g = true;
        }
        if (this.f4087d.size() > 16384 || mo4332c() <= 0) {
            this.f4087d.clear();
            for (T t : list) {
                this.f4087d.put(mo4330b(t), new a(mo4331c(t), mo4333d(t), jM4727b));
            }
        }
    }

    /* JADX INFO: renamed from: b */
    private void m4315b(T t, long j) {
        if (t == null || mo4333d(t) < 0) {
            return;
        }
        String strMo4330b = mo4330b(t);
        a aVar = this.f4087d.get(strMo4330b);
        if (aVar == null) {
            mo4326a(t, j);
            this.f4087d.put(strMo4330b, new a(mo4331c(t), mo4333d(t), j));
            this.f4090g = true;
            return;
        }
        aVar.f4096c = j;
        if (aVar.f4094a != mo4331c(t)) {
            mo4326a(t, j);
            aVar.f4094a = mo4331c(t);
            aVar.f4095b = mo4333d(t);
            this.f4090g = true;
            return;
        }
        mo4326a(t, aVar.f4095b);
    }

    /* JADX INFO: renamed from: d */
    private void m4318d() {
        long jM4727b;
        try {
            Iterator<String> it = C1087j.m4711a(this.f4085b).iterator();
            while (it.hasNext()) {
                try {
                    String[] strArrSplit = new String(C1068a.m4470b(C0721im.m2569b(it.next()), this.f4089f), "UTF-8").split(",");
                    if (strArrSplit.length >= 4) {
                        jM4727b = Long.parseLong(strArrSplit[3]);
                    } else {
                        jM4727b = C1087j.m4727b();
                    }
                    this.f4087d.put(strArrSplit[0], new a(Integer.parseInt(strArrSplit[1]), Long.parseLong(strArrSplit[2]), jM4727b));
                } catch (Throwable th) {
                    if (this.f4085b.exists()) {
                        this.f4085b.delete();
                    }
                    th.printStackTrace();
                }
            }
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public void m4320e() {
        if (mo4332c() > 0) {
            this.f4087d.size();
            if (mo4329b() > 0) {
                long jM4727b = C1087j.m4727b();
                Iterator<Map.Entry<String, a>> it = this.f4087d.entrySet().iterator();
                while (it.hasNext()) {
                    if (jM4727b - this.f4087d.get(it.next().getKey()).f4096c > mo4329b()) {
                        it.remove();
                    }
                }
            }
            if (this.f4087d.size() > mo4332c()) {
                ArrayList arrayList = new ArrayList(this.f4087d.keySet());
                Collections.sort(arrayList, new Comparator<String>() { // from class: com.autonavi.aps.amapapi.restruct.a.1
                    /* JADX INFO: Access modifiers changed from: private */
                    @Override // java.util.Comparator
                    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                    public int compare(String str, String str2) {
                        return AbstractC1057a.m4313a(((a) AbstractC1057a.this.f4087d.get(str2)).f4096c, ((a) AbstractC1057a.this.f4087d.get(str)).f4096c);
                    }
                });
                for (int iMo4332c = (int) mo4332c(); iMo4332c < arrayList.size(); iMo4332c++) {
                    this.f4087d.remove(arrayList.get(iMo4332c));
                }
            }
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<String, a> entry : this.f4087d.entrySet()) {
            try {
                sb.append(C0721im.m2568b(C1068a.m4467a((entry.getKey() + "," + entry.getValue().f4094a + "," + entry.getValue().f4095b + "," + entry.getValue().f4096c).getBytes("UTF-8"), this.f4089f)) + "\n");
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
            }
        }
        String string = sb.toString();
        if (TextUtils.isEmpty(string)) {
            return;
        }
        C1087j.m4712a(this.f4085b, string);
    }

    /* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.a$a */
    /* JADX INFO: compiled from: AgeEstimator.java */
    static class a {

        /* JADX INFO: renamed from: a */
        int f4094a;

        /* JADX INFO: renamed from: b */
        long f4095b;

        /* JADX INFO: renamed from: c */
        long f4096c;

        public a(int i, long j, long j2) {
            this.f4094a = i;
            this.f4095b = j;
            this.f4096c = j2;
        }
    }

    /* JADX INFO: renamed from: e */
    public final long m4334e(T t) {
        return (C1087j.m4727b() - mo4333d(t)) / 1000;
    }
}
