package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapProvince;
import io.dcloud.common.constant.AbsoluteConst;
import java.io.File;
import java.util.Iterator;
import java.util.List;
import java.util.Vector;
import org.json.JSONException;

/* JADX INFO: renamed from: com.amap.api.col.3sl.az */
/* JADX INFO: compiled from: OfflineDownloadManager.java */
/* JADX INFO: loaded from: classes.dex */
public class C0518az {

    /* JADX INFO: renamed from: a */
    public static String f379a = "";

    /* JADX INFO: renamed from: b */
    public static boolean f380b = false;

    /* JADX INFO: renamed from: d */
    public static String f381d = "";

    /* JADX INFO: renamed from: k */
    private static volatile C0518az f382k;

    /* JADX INFO: renamed from: f */
    public C0523bd f385f;

    /* JADX INFO: renamed from: g */
    C0525bf f386g;

    /* JADX INFO: renamed from: i */
    private Context f388i;

    /* JADX INFO: renamed from: l */
    private a f390l;

    /* JADX INFO: renamed from: m */
    private C0528bi f391m;

    /* JADX INFO: renamed from: n */
    private C0534bo f392n;

    /* JADX INFO: renamed from: j */
    private boolean f389j = true;

    /* JADX INFO: renamed from: c */
    List<C0517ay> f383c = new Vector();

    /* JADX INFO: renamed from: o */
    private C0820md f393o = null;

    /* JADX INFO: renamed from: p */
    private C0820md f394p = null;

    /* JADX INFO: renamed from: q */
    private C0820md f395q = null;

    /* JADX INFO: renamed from: e */
    b f384e = null;

    /* JADX INFO: renamed from: h */
    C0522bc f387h = null;

    /* JADX INFO: renamed from: r */
    private boolean f396r = true;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.az$a */
    /* JADX INFO: compiled from: OfflineDownloadManager.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo1052a();

        /* JADX INFO: renamed from: a */
        void mo1053a(C0517ay c0517ay);

        /* JADX INFO: renamed from: b */
        void mo1054b(C0517ay c0517ay);

        /* JADX INFO: renamed from: c */
        void mo1055c(C0517ay c0517ay);
    }

    /* JADX INFO: renamed from: k */
    private static void m1030k() {
        f382k = null;
        f380b = true;
    }

    /* JADX INFO: renamed from: k */
    private static void m1031k(String str) {
        f379a = str;
    }

    /* JADX INFO: renamed from: a */
    public final void m1035a(a aVar) {
        this.f390l = aVar;
    }

    /* JADX INFO: renamed from: f */
    static /* synthetic */ boolean m1022f(C0518az c0518az) {
        c0518az.f389j = false;
        return false;
    }

    private C0518az(Context context) {
        this.f388i = context;
    }

    /* JADX INFO: renamed from: a */
    public static C0518az m1012a(Context context) {
        if (f382k == null) {
            synchronized (C0518az.class) {
                if (f382k == null && !f380b) {
                    f382k = new C0518az(context.getApplicationContext());
                }
            }
        }
        return f382k;
    }

    /* JADX INFO: renamed from: a */
    public final void m1033a() {
        this.f392n = C0534bo.m1143a(this.f388i.getApplicationContext());
        m1023g();
        this.f384e = new b(this.f388i.getMainLooper());
        this.f385f = new C0523bd(this.f388i);
        this.f391m = C0528bi.m1111a();
        m1031k(C0598dy.m1568c(this.f388i));
        try {
            m1024h();
        } catch (Throwable th) {
            th.printStackTrace();
        }
        synchronized (this.f383c) {
            Iterator<OfflineMapProvince> it = this.f385f.m1089a().iterator();
            while (it.hasNext()) {
                for (OfflineMapCity offlineMapCity : it.next().getCityList()) {
                    if (offlineMapCity != null) {
                        this.f383c.add(new C0517ay(this.f388i, offlineMapCity));
                    }
                }
            }
        }
        C0522bc c0522bc = new C0522bc(this.f388i);
        this.f387h = c0522bc;
        c0522bc.start();
    }

    /* JADX INFO: renamed from: g */
    private void m1023g() {
        try {
            C0529bj c0529bjM1149a = this.f392n.m1149a("000001");
            if (c0529bjM1149a != null) {
                this.f392n.m1155c("000001");
                c0529bjM1149a.m1131c("100000");
                this.f392n.m1151a(c0529bjM1149a);
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "OfflineDownloadManager", "changeBadCase");
        }
    }

    /* JADX INFO: renamed from: h */
    private void m1024h() {
        String strM1207c;
        if ("".equals(C0598dy.m1568c(this.f388i))) {
            return;
        }
        File file = new File(C0598dy.m1568c(this.f388i) + "offlinemapv4.png");
        if (!file.exists()) {
            strM1207c = C0542bw.m1197a(this.f388i, "offlinemapv4.png");
        } else {
            strM1207c = C0542bw.m1207c(file);
        }
        if (strM1207c != null) {
            try {
                m1025h(strM1207c);
            } catch (JSONException e) {
                if (file.exists()) {
                    file.delete();
                }
                C0759jx.m2895c(e, "MapDownloadManager", "paseJson io");
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: h */
    private void m1025h(String str) throws JSONException {
        C0523bd c0523bd;
        List<OfflineMapProvince> listM1199a = C0542bw.m1199a(str, this.f388i.getApplicationContext());
        if (listM1199a == null || listM1199a.size() == 0 || (c0523bd = this.f385f) == null) {
            return;
        }
        c0523bd.m1091a(listM1199a);
    }

    /* JADX INFO: renamed from: i */
    private void m1027i() {
        for (C0529bj c0529bj : this.f392n.m1150a()) {
            if (c0529bj != null && c0529bj.m1130c() != null && c0529bj.m1134e().length() > 0) {
                if (c0529bj.f445l != 4 && c0529bj.f445l != 7 && c0529bj.f445l >= 0) {
                    c0529bj.f445l = 3;
                }
                C0517ay c0517ayM1026i = m1026i(c0529bj.m1130c());
                if (c0517ayM1026i != null) {
                    String strD = c0529bj.m1132d();
                    if (strD != null && m1017b(f381d, strD)) {
                        c0517ayM1026i.m974a(7);
                    } else {
                        c0517ayM1026i.m974a(c0529bj.f445l);
                        c0517ayM1026i.setCompleteCode(c0529bj.m1136g());
                    }
                    if (c0529bj.m1132d().length() > 0) {
                        c0517ayM1026i.setVersion(c0529bj.m1132d());
                    }
                    List<String> listM1153b = this.f392n.m1153b(c0529bj.m1134e());
                    StringBuffer stringBuffer = new StringBuffer();
                    Iterator<String> it = listM1153b.iterator();
                    while (it.hasNext()) {
                        stringBuffer.append(it.next());
                        stringBuffer.append(";");
                    }
                    c0517ayM1026i.m979a(stringBuffer.toString());
                    C0523bd c0523bd = this.f385f;
                    if (c0523bd != null) {
                        c0523bd.m1090a(c0517ayM1026i);
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1037b() {
        m1027i();
        a aVar = this.f390l;
        if (aVar != null) {
            try {
                aVar.mo1052a();
            } catch (Throwable th) {
                C0759jx.m2895c(th, "OfflineDownloadManager", "verifyCallBack");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1036a(final String str) {
        try {
            if (str != null) {
                if (this.f393o == null) {
                    this.f393o = C0597dx.m1510a("AMapOfflineCheckUpdate");
                }
                this.f393o.m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.az.1
                    @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                    public final void runTask() {
                        C0517ay c0517ayM1026i = C0518az.this.m1026i(str);
                        if (c0517ayM1026i != null) {
                            try {
                                if (!c0517ayM1026i.m983c().equals(c0517ayM1026i.f360c) && !c0517ayM1026i.m983c().equals(c0517ayM1026i.f362e)) {
                                    String pinyin = c0517ayM1026i.getPinyin();
                                    if (pinyin.length() > 0) {
                                        String strM1156d = C0518az.this.f392n.m1156d(pinyin);
                                        if (strM1156d == null) {
                                            strM1156d = c0517ayM1026i.getVersion();
                                        }
                                        if (C0518az.f381d.length() > 0 && strM1156d != null && C0518az.m1017b(C0518az.f381d, strM1156d)) {
                                            c0517ayM1026i.m990j();
                                        }
                                    }
                                }
                                if (C0518az.this.f390l != null) {
                                    synchronized (C0518az.this) {
                                        try {
                                            C0518az.this.f390l.mo1054b(c0517ayM1026i);
                                        } finally {
                                        }
                                    }
                                    return;
                                }
                                return;
                            } catch (Exception unused) {
                                if (C0518az.this.f390l != null) {
                                    synchronized (C0518az.this) {
                                        try {
                                            C0518az.this.f390l.mo1054b(c0517ayM1026i);
                                        } finally {
                                            return;
                                        }
                                        return;
                                    }
                                }
                                return;
                            } catch (Throwable th) {
                                if (C0518az.this.f390l != null) {
                                    synchronized (C0518az.this) {
                                        try {
                                            C0518az.this.f390l.mo1054b(c0517ayM1026i);
                                        } finally {
                                            throw th;
                                        }
                                    }
                                }
                                throw th;
                            }
                        }
                        C0518az.this.m1029j();
                        C0520ba c0520baC = new C0521bb(C0518az.this.f388i, C0518az.f381d).m1212c();
                        if (C0518az.this.f390l != null) {
                            if (c0520baC == null) {
                                if (C0518az.this.f390l != null) {
                                    synchronized (C0518az.this) {
                                        try {
                                            C0518az.this.f390l.mo1054b(c0517ayM1026i);
                                        } finally {
                                        }
                                    }
                                    return;
                                }
                                return;
                            }
                            if (c0520baC.m1063a()) {
                                C0518az.this.m1040c();
                            }
                        }
                        if (C0518az.this.f390l != null) {
                            synchronized (C0518az.this) {
                                try {
                                    C0518az.this.f390l.mo1054b(c0517ayM1026i);
                                } finally {
                                }
                            }
                        }
                    }
                });
            } else {
                a aVar = this.f390l;
                if (aVar != null) {
                    aVar.mo1054b(null);
                }
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "OfflineDownloadManager", "checkUpdate");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: j */
    public void m1029j() throws AMapException {
        if (!C0598dy.m1570d(this.f388i)) {
            throw new AMapException(AMapException.ERROR_CONNECTION);
        }
    }

    /* JADX INFO: renamed from: c */
    protected final void m1040c() throws AMapException {
        if (this.f385f == null) {
            return;
        }
        C0526bg c0526bg = new C0526bg(this.f388i, "");
        c0526bg.m1110a(this.f388i);
        List<OfflineMapProvince> listC = c0526bg.m1212c();
        if (this.f383c != null) {
            this.f385f.m1091a(listC);
        }
        List<C0517ay> list = this.f383c;
        if (list != null) {
            synchronized (list) {
                Iterator<OfflineMapProvince> it = this.f385f.m1089a().iterator();
                while (it.hasNext()) {
                    for (OfflineMapCity offlineMapCity : it.next().getCityList()) {
                        for (C0517ay c0517ay : this.f383c) {
                            if (offlineMapCity.getPinyin().equals(c0517ay.getPinyin())) {
                                String version = c0517ay.getVersion();
                                if (c0517ay.getState() == 4 && f381d.length() > 0 && m1017b(f381d, version)) {
                                    c0517ay.m990j();
                                    c0517ay.setUrl(offlineMapCity.getUrl());
                                    c0517ay.m999s();
                                } else {
                                    c0517ay.setCity(offlineMapCity.getCity());
                                    c0517ay.setUrl(offlineMapCity.getUrl());
                                    c0517ay.m999s();
                                    c0517ay.setAdcode(offlineMapCity.getAdcode());
                                    c0517ay.setVersion(offlineMapCity.getVersion());
                                    c0517ay.setSize(offlineMapCity.getSize());
                                    c0517ay.setCode(offlineMapCity.getCode());
                                    c0517ay.setJianpin(offlineMapCity.getJianpin());
                                    c0517ay.setPinyin(offlineMapCity.getPinyin());
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static boolean m1017b(String str, String str2) {
        for (int i = 0; i < str2.length(); i++) {
            try {
                if (str.charAt(i) > str2.charAt(i)) {
                    return true;
                }
                if (str.charAt(i) < str2.charAt(i)) {
                    return false;
                }
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    public final boolean m1039b(String str) {
        return m1026i(str) != null;
    }

    /* JADX INFO: renamed from: c */
    public final void m1042c(String str) {
        C0517ay c0517ayM1026i = m1026i(str);
        if (c0517ayM1026i != null) {
            m1044d(c0517ayM1026i);
            m1014a(c0517ayM1026i, true);
            return;
        }
        a aVar = this.f390l;
        if (aVar != null) {
            try {
                aVar.mo1055c(c0517ayM1026i);
            } catch (Throwable th) {
                C0759jx.m2895c(th, "OfflineDownloadManager", AbsoluteConst.XML_REMOVE);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m1034a(C0517ay c0517ay) {
        m1014a(c0517ay, false);
    }

    /* JADX INFO: renamed from: a */
    private void m1014a(final C0517ay c0517ay, final boolean z) {
        if (this.f386g == null) {
            this.f386g = new C0525bf(this.f388i);
        }
        if (this.f394p == null) {
            this.f394p = C0597dx.m1510a("AMapOfflineRemove");
        }
        try {
            this.f394p.m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.az.2
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    try {
                        if (c0517ay.m983c().equals(c0517ay.f358a)) {
                            if (C0518az.this.f390l != null) {
                                C0518az.this.f390l.mo1055c(c0517ay);
                                return;
                            }
                            return;
                        }
                        if (c0517ay.getState() != 7 && c0517ay.getState() != -1) {
                            C0518az.this.f386g.m1108a(c0517ay);
                            if (C0518az.this.f390l != null) {
                                C0518az.this.f390l.mo1055c(c0517ay);
                                return;
                            }
                            return;
                        }
                        C0518az.this.f386g.m1108a(c0517ay);
                        if (!z || C0518az.this.f390l == null) {
                            return;
                        }
                        C0518az.this.f390l.mo1055c(c0517ay);
                    } catch (Throwable th) {
                        C0759jx.m2895c(th, "requestDelete", "removeExcecRunnable");
                    }
                }
            });
        } catch (Throwable th) {
            C0759jx.m2895c(th, "requestDelete", "removeExcecRunnable");
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m1038b(C0517ay c0517ay) {
        try {
            C0528bi c0528bi = this.f391m;
            if (c0528bi != null) {
                c0528bi.m1116a(c0517ay, this.f388i);
            }
        } catch (C0715ig e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    public final void m1041c(C0517ay c0517ay) {
        C0523bd c0523bd = this.f385f;
        if (c0523bd != null) {
            c0523bd.m1090a(c0517ay);
        }
        b bVar = this.f384e;
        if (bVar != null) {
            Message messageObtainMessage = bVar.obtainMessage();
            messageObtainMessage.obj = c0517ay;
            this.f384e.sendMessage(messageObtainMessage);
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m1043d() {
        synchronized (this.f383c) {
            for (C0517ay c0517ay : this.f383c) {
                if (c0517ay.m983c().equals(c0517ay.f360c) || c0517ay.m983c().equals(c0517ay.f359b)) {
                    m1044d(c0517ay);
                    c0517ay.m987g();
                }
            }
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m1046e() {
        synchronized (this.f383c) {
            Iterator<C0517ay> it = this.f383c.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                C0517ay next = it.next();
                if (next.m983c().equals(next.f360c)) {
                    next.m987g();
                    break;
                }
            }
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m1045d(String str) {
        C0517ay c0517ayM1026i = m1026i(str);
        if (c0517ayM1026i != null) {
            c0517ayM1026i.m986f();
        }
    }

    /* JADX INFO: renamed from: f */
    public final void m1049f() {
        C0820md c0820md = this.f393o;
        if (c0820md != null) {
            c0820md.m3344e();
        }
        C0820md c0820md2 = this.f395q;
        if (c0820md2 != null) {
            c0820md2.m3344e();
            this.f395q = null;
        }
        C0522bc c0522bc = this.f387h;
        if (c0522bc != null) {
            if (c0522bc.isAlive()) {
                this.f387h.interrupt();
            }
            this.f387h = null;
        }
        b bVar = this.f384e;
        if (bVar != null) {
            bVar.removeCallbacksAndMessages(null);
            this.f384e = null;
        }
        C0528bi c0528bi = this.f391m;
        if (c0528bi != null) {
            c0528bi.m1117b();
            this.f391m = null;
        }
        C0523bd c0523bd = this.f385f;
        if (c0523bd != null) {
            c0523bd.m1099g();
        }
        m1030k();
        this.f389j = true;
        m1032l();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: i */
    public C0517ay m1026i(String str) {
        if (str == null || str.length() <= 0) {
            return null;
        }
        synchronized (this.f383c) {
            for (C0517ay c0517ay : this.f383c) {
                if (str.equals(c0517ay.getCity()) || str.equals(c0517ay.getPinyin())) {
                    return c0517ay;
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: j */
    private C0517ay m1028j(String str) {
        if (str == null || str.length() <= 0) {
            return null;
        }
        synchronized (this.f383c) {
            for (C0517ay c0517ay : this.f383c) {
                if (str.equals(c0517ay.getCode())) {
                    return c0517ay;
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m1048e(String str) throws AMapException {
        C0517ay c0517ayM1026i = m1026i(str);
        if (str == null || str.length() <= 0 || c0517ayM1026i == null) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        m1021f(c0517ayM1026i);
    }

    /* JADX INFO: renamed from: f */
    public final void m1050f(String str) throws AMapException {
        C0517ay c0517ayM1028j = m1028j(str);
        if (c0517ayM1028j != null) {
            m1021f(c0517ayM1028j);
            return;
        }
        throw new AMapException("无效的参数 - IllegalArgumentException");
    }

    /* JADX INFO: renamed from: f */
    private void m1021f(final C0517ay c0517ay) throws AMapException {
        m1029j();
        if (c0517ay == null) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        if (this.f395q == null) {
            this.f395q = C0597dx.m1510a("AMapOfflineDownload");
        }
        try {
            this.f395q.m3341a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.az.3
                @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                public final void runTask() {
                    try {
                        if (C0518az.this.f389j) {
                            C0518az.this.m1029j();
                            C0520ba c0520baC = new C0521bb(C0518az.this.f388i, C0518az.f381d).m1212c();
                            if (c0520baC != null) {
                                C0518az.m1022f(C0518az.this);
                                if (c0520baC.m1063a()) {
                                    C0518az.this.m1040c();
                                }
                            }
                        }
                        c0517ay.setVersion(C0518az.f381d);
                        c0517ay.m986f();
                    } catch (AMapException e) {
                        e.printStackTrace();
                    } catch (Throwable th) {
                        C0759jx.m2895c(th, "OfflineDownloadManager", "startDownloadRunnable");
                    }
                }
            });
        } catch (Throwable th) {
            C0759jx.m2895c(th, "startDownload", "downloadExcecRunnable");
        }
    }

    /* JADX INFO: renamed from: d */
    public final void m1044d(C0517ay c0517ay) {
        C0528bi c0528bi = this.f391m;
        if (c0528bi != null) {
            c0528bi.m1115a(c0517ay);
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m1047e(C0517ay c0517ay) {
        C0528bi c0528bi = this.f391m;
        if (c0528bi != null) {
            c0528bi.m1118b(c0517ay);
        }
    }

    /* JADX INFO: renamed from: l */
    private void m1032l() {
        synchronized (this) {
            this.f390l = null;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.az$b */
    /* JADX INFO: compiled from: OfflineDownloadManager.java */
    class b extends Handler {
        public b(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            try {
                message.getData();
                Object obj = message.obj;
                if (obj instanceof C0517ay) {
                    C0517ay c0517ay = (C0517ay) obj;
                    c0517ay.getCity();
                    c0517ay.getcompleteCode();
                    c0517ay.getState();
                    if (C0518az.this.f390l != null) {
                        C0518az.this.f390l.mo1053a(c0517ay);
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: g */
    public final String m1051g(String str) {
        C0517ay c0517ayM1026i;
        return (str == null || (c0517ayM1026i = m1026i(str)) == null) ? "" : c0517ayM1026i.getAdcode();
    }
}
