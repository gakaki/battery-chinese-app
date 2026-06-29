package com.autonavi.aps.amapapi.restruct;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0721im;
import com.amap.api.col.p1093sl.C0862ns;
import com.amap.api.col.p1093sl.C0865nv;
import com.autonavi.aps.amapapi.security.C1068a;
import com.autonavi.aps.amapapi.utils.C1087j;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.restruct.g */
/* JADX INFO: compiled from: HistoryLocationRecorder.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1063g {

    /* JADX INFO: renamed from: b */
    private File f4173b;

    /* JADX INFO: renamed from: d */
    private Handler f4175d;

    /* JADX INFO: renamed from: e */
    private String f4176e;

    /* JADX INFO: renamed from: f */
    private boolean f4177f;

    /* JADX INFO: renamed from: a */
    private LinkedList<C1062f> f4172a = new LinkedList<>();

    /* JADX INFO: renamed from: c */
    private boolean f4174c = false;

    /* JADX INFO: renamed from: g */
    private Runnable f4178g = new Runnable() { // from class: com.autonavi.aps.amapapi.restruct.g.1
        @Override // java.lang.Runnable
        public final void run() {
            if (C1063g.this.f4174c) {
                return;
            }
            if (C1063g.this.f4177f) {
                C1063g.this.m4405b();
                C1063g.m4409d(C1063g.this);
            }
            if (C1063g.this.f4175d != null) {
                C1063g.this.f4175d.postDelayed(C1063g.this.f4178g, 60000L);
            }
        }
    };

    /* JADX INFO: renamed from: d */
    static /* synthetic */ boolean m4409d(C1063g c1063g) {
        c1063g.f4177f = false;
        return false;
    }

    public C1063g(Context context, Handler handler) {
        this.f4176e = null;
        this.f4175d = handler;
        String path = context.getFilesDir().getPath();
        if (this.f4176e == null) {
            this.f4176e = C1087j.m4756l(context);
        }
        try {
            this.f4173b = new File(path, "hisloc");
        } catch (Throwable th) {
            C0865nv.m3591a(th);
        }
        m4402a();
        Handler handler2 = this.f4175d;
        if (handler2 != null) {
            handler2.removeCallbacks(this.f4178g);
            this.f4175d.postDelayed(this.f4178g, 60000L);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4414a(boolean z) {
        if (!z) {
            this.f4178g.run();
        }
        Handler handler = this.f4175d;
        if (handler != null) {
            handler.removeCallbacks(this.f4178g);
        }
        this.f4174c = true;
    }

    /* JADX INFO: renamed from: a */
    public final void m4413a(C1062f c1062f) {
        m4403a(c1062f, 1);
    }

    /* JADX INFO: renamed from: b */
    public final void m4415b(C1062f c1062f) {
        m4403a(c1062f, 12);
    }

    /* JADX INFO: renamed from: a */
    private void m4403a(C1062f c1062f, int i) {
        if (c1062f == null) {
            return;
        }
        C1062f c1062f2 = null;
        C1062f c1062f3 = null;
        int i2 = 0;
        for (C1062f c1062f4 : this.f4172a) {
            if (c1062f4.f4164a == i) {
                if (c1062f3 == null) {
                    c1062f3 = c1062f4;
                }
                i2++;
                c1062f2 = c1062f4;
            }
        }
        if (c1062f2 == null || c1062f.f4167d - c1062f2.f4167d >= 20000 || C1087j.m4704a(new double[]{c1062f.f4165b, c1062f.f4166c, c1062f2.f4165b, c1062f2.f4166c}) >= 20.0f) {
            if (i2 >= 5) {
                this.f4172a.remove(c1062f3);
            }
            if (this.f4172a.size() >= 10) {
                this.f4172a.removeFirst();
            }
            this.f4172a.add(c1062f);
            this.f4177f = true;
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m4416c(C1062f c1062f) {
        if (this.f4172a.size() > 0) {
            if (c1062f.f4164a == 6 || c1062f.f4164a == 5) {
                C1062f last = this.f4172a.getLast();
                if (last.f4166c == c1062f.f4166c && last.f4165b == c1062f.f4165b && last.f4168e == c1062f.f4168e) {
                    return;
                }
                if (this.f4172a.size() >= 10) {
                    this.f4172a.removeFirst();
                }
                this.f4172a.add(c1062f);
                this.f4177f = true;
                return;
            }
            if (this.f4172a.contains(c1062f)) {
                return;
            }
            if (this.f4172a.size() >= 10) {
                this.f4172a.removeFirst();
            }
            this.f4172a.add(c1062f);
            this.f4177f = true;
        }
    }

    /* JADX INFO: renamed from: a */
    public final List<C1062f> m4412a(ArrayList<C1060d> arrayList, ArrayList<C0862ns> arrayList2) {
        if (!m4407b(arrayList, arrayList2)) {
            return null;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        ArrayList arrayList3 = new ArrayList();
        int i = 0;
        for (C1062f c1062f : this.f4172a) {
            if (jCurrentTimeMillis - c1062f.f4167d < 21600000000L) {
                arrayList3.add(c1062f);
                i++;
            }
            if (i == 10) {
                break;
            }
        }
        return arrayList3;
    }

    /* JADX INFO: renamed from: b */
    private static boolean m4407b(ArrayList<C1060d> arrayList, ArrayList<C0862ns> arrayList2) {
        return arrayList == null || arrayList.size() <= 0 || arrayList2 == null || arrayList2.size() <= 0 || (((long) arrayList.size()) < 4 && ((long) arrayList2.size()) < 20);
    }

    /* JADX INFO: renamed from: a */
    private void m4402a() {
        LinkedList<C1062f> linkedList = this.f4172a;
        if (linkedList == null || linkedList.size() <= 0) {
            Iterator<String> it = C1087j.m4711a(this.f4173b).iterator();
            while (it.hasNext()) {
                try {
                    String str = new String(C1068a.m4470b(C0721im.m2569b(it.next()), this.f4176e), "UTF-8");
                    C1062f c1062f = new C1062f();
                    c1062f.m4401a(new JSONObject(str));
                    this.f4172a.add(c1062f);
                } catch (UnsupportedEncodingException e) {
                    e.printStackTrace();
                } catch (JSONException e2) {
                    e2.printStackTrace();
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m4405b() {
        StringBuilder sb = new StringBuilder();
        Iterator<C1062f> it = this.f4172a.iterator();
        while (it.hasNext()) {
            try {
                sb.append(C0721im.m2568b(C1068a.m4467a(it.next().m4400a().getBytes("UTF-8"), this.f4176e)) + "\n");
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
            }
        }
        String string = sb.toString();
        if (TextUtils.isEmpty(string)) {
            return;
        }
        C1087j.m4712a(this.f4173b, string);
    }
}
