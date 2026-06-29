package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0536bq;
import com.amap.api.col.p1093sl.InterfaceC0545bz;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapStatus;
import com.taobao.weex.p023el.parse.Operators;
import java.io.File;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ay */
/* JADX INFO: compiled from: CityObject.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0517ay extends OfflineMapCity implements InterfaceC0527bh, InterfaceC0544by {
    public static final Parcelable.Creator<C0517ay> CREATOR = new Parcelable.Creator<C0517ay>() { // from class: com.amap.api.col.3sl.ay.2
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ C0517ay createFromParcel(Parcel parcel) {
            return m1009a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ C0517ay[] newArray(int i) {
            return m1010a(i);
        }

        /* JADX INFO: renamed from: a */
        private static C0517ay m1009a(Parcel parcel) {
            return new C0517ay(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static C0517ay[] m1010a(int i) {
            return new C0517ay[i];
        }
    };

    /* JADX INFO: renamed from: a */
    public final AbstractC0549cc f358a;

    /* JADX INFO: renamed from: b */
    public final AbstractC0549cc f359b;

    /* JADX INFO: renamed from: c */
    public final AbstractC0549cc f360c;

    /* JADX INFO: renamed from: d */
    public final AbstractC0549cc f361d;

    /* JADX INFO: renamed from: e */
    public final AbstractC0549cc f362e;

    /* JADX INFO: renamed from: f */
    public final AbstractC0549cc f363f;

    /* JADX INFO: renamed from: g */
    public final AbstractC0549cc f364g;

    /* JADX INFO: renamed from: h */
    public final AbstractC0549cc f365h;

    /* JADX INFO: renamed from: i */
    public final AbstractC0549cc f366i;

    /* JADX INFO: renamed from: j */
    public final AbstractC0549cc f367j;

    /* JADX INFO: renamed from: k */
    public final AbstractC0549cc f368k;

    /* JADX INFO: renamed from: l */
    AbstractC0549cc f369l;

    /* JADX INFO: renamed from: m */
    Context f370m;

    /* JADX INFO: renamed from: n */
    boolean f371n;

    /* JADX INFO: renamed from: o */
    private String f372o;

    /* JADX INFO: renamed from: p */
    private String f373p;

    /* JADX INFO: renamed from: q */
    private long f374q;

    /* JADX INFO: renamed from: a */
    public final String m973a() {
        return this.f373p;
    }

    /* JADX INFO: renamed from: a */
    public final void m979a(String str) {
        this.f373p = str;
    }

    /* JADX INFO: renamed from: b */
    public final AbstractC0549cc m980b(int i) {
        switch (i) {
            case 101:
                return this.f366i;
            case 102:
                return this.f367j;
            case OfflineMapStatus.EXCEPTION_SDCARD /* 103 */:
                return this.f368k;
            default:
                return this.f365h;
        }
    }

    /* JADX INFO: renamed from: c */
    public final AbstractC0549cc m983c() {
        return this.f369l;
    }

    @Override // com.amap.api.maps.offlinemap.OfflineMapCity, com.amap.api.maps.offlinemap.City, android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0527bh
    /* JADX INFO: renamed from: b */
    public final String mo981b() {
        return getUrl();
    }

    public C0517ay(Context context, OfflineMapCity offlineMapCity) {
        this(context, offlineMapCity.getState());
        setCity(offlineMapCity.getCity());
        setUrl(offlineMapCity.getUrl());
        setState(offlineMapCity.getState());
        setCompleteCode(offlineMapCity.getcompleteCode());
        setAdcode(offlineMapCity.getAdcode());
        setVersion(offlineMapCity.getVersion());
        setSize(offlineMapCity.getSize());
        setCode(offlineMapCity.getCode());
        setJianpin(offlineMapCity.getJianpin());
        setPinyin(offlineMapCity.getPinyin());
        m999s();
    }

    private C0517ay(Context context, int i) {
        this.f358a = new C0551ce(this);
        this.f359b = new C0558cl(this);
        this.f360c = new C0554ch(this);
        this.f361d = new C0556cj(this);
        this.f362e = new C0557ck(this);
        this.f363f = new C0550cd(this);
        this.f364g = new C0555ci(this);
        this.f365h = new C0552cf(-1, this);
        this.f366i = new C0552cf(101, this);
        this.f367j = new C0552cf(102, this);
        this.f368k = new C0552cf(OfflineMapStatus.EXCEPTION_SDCARD, this);
        this.f372o = null;
        this.f373p = "";
        this.f371n = false;
        this.f374q = 0L;
        this.f370m = context;
        m974a(i);
    }

    /* JADX INFO: renamed from: a */
    public final void m974a(int i) {
        if (i == -1) {
            this.f369l = this.f365h;
        } else if (i == 0) {
            this.f369l = this.f360c;
        } else if (i == 1) {
            this.f369l = this.f362e;
        } else if (i == 2) {
            this.f369l = this.f359b;
        } else if (i == 3) {
            this.f369l = this.f361d;
        } else if (i == 4) {
            this.f369l = this.f363f;
        } else if (i == 6) {
            this.f369l = this.f358a;
        } else if (i != 7) {
            switch (i) {
                case 101:
                    this.f369l = this.f366i;
                    break;
                case 102:
                    this.f369l = this.f367j;
                    break;
                case OfflineMapStatus.EXCEPTION_SDCARD /* 103 */:
                    this.f369l = this.f368k;
                    break;
                default:
                    if (i < 0) {
                        this.f369l = this.f365h;
                    }
                    break;
            }
        } else {
            this.f369l = this.f364g;
        }
        setState(i);
    }

    /* JADX INFO: renamed from: a */
    public final void m978a(AbstractC0549cc abstractC0549cc) {
        this.f369l = abstractC0549cc;
        setState(abstractC0549cc.m1222b());
    }

    /* JADX INFO: renamed from: d */
    public final void m984d() {
        C0518az c0518azM1012a = C0518az.m1012a(this.f370m);
        if (c0518azM1012a != null) {
            c0518azM1012a.m1041c(this);
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m985e() {
        C0518az c0518azM1012a = C0518az.m1012a(this.f370m);
        if (c0518azM1012a != null) {
            c0518azM1012a.m1047e(this);
            m984d();
        }
    }

    /* JADX INFO: renamed from: f */
    public final void m986f() {
        m983c().m1222b();
        if (this.f369l.equals(this.f361d)) {
            this.f369l.mo1225d();
            return;
        }
        if (this.f369l.equals(this.f360c)) {
            this.f369l.mo1226e();
            return;
        }
        if (this.f369l.equals(this.f364g) || this.f369l.equals(this.f365h)) {
            m972z();
            this.f371n = true;
        } else if (this.f369l.equals(this.f367j) || this.f369l.equals(this.f366i) || this.f369l.m1221a(this.f368k)) {
            this.f369l.mo1224c();
        } else {
            m983c().mo1229h();
        }
    }

    /* JADX INFO: renamed from: g */
    public final void m987g() {
        this.f369l.mo1226e();
    }

    /* JADX INFO: renamed from: h */
    public final void m988h() {
        this.f369l.mo1220a(this.f368k.m1222b());
    }

    /* JADX INFO: renamed from: i */
    public final void m989i() {
        this.f369l.mo1219a();
        if (this.f371n) {
            this.f369l.mo1229h();
        }
        this.f371n = false;
    }

    /* JADX INFO: renamed from: j */
    public final void m990j() {
        this.f369l.equals(this.f363f);
        this.f369l.mo1227f();
    }

    /* JADX INFO: renamed from: z */
    private void m972z() {
        C0518az c0518azM1012a = C0518az.m1012a(this.f370m);
        if (c0518azM1012a != null) {
            c0518azM1012a.m1034a(this);
        }
    }

    /* JADX INFO: renamed from: k */
    public final void m991k() {
        C0518az c0518azM1012a = C0518az.m1012a(this.f370m);
        if (c0518azM1012a != null) {
            c0518azM1012a.m1038b(this);
        }
    }

    /* JADX INFO: renamed from: l */
    public final void m992l() {
        C0518az c0518azM1012a = C0518az.m1012a(this.f370m);
        if (c0518azM1012a != null) {
            c0518azM1012a.m1044d(this);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0545bz
    /* JADX INFO: renamed from: m */
    public final void mo993m() {
        this.f374q = 0L;
        this.f369l.equals(this.f359b);
        this.f369l.mo1224c();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0545bz
    /* JADX INFO: renamed from: a */
    public final void mo976a(long j, long j2) {
        int i = (int) ((j2 * 100) / j);
        if (i != getcompleteCode()) {
            setCompleteCode(i);
            m984d();
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0545bz
    /* JADX INFO: renamed from: n */
    public final void mo994n() {
        this.f369l.equals(this.f360c);
        this.f369l.mo1228g();
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.ay$3, reason: invalid class name */
    /* JADX INFO: compiled from: CityObject.java */
    static /* synthetic */ class AnonymousClass3 {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f378a;

        static {
            int[] iArr = new int[InterfaceC0545bz.a.values().length];
            f378a = iArr;
            try {
                iArr[InterfaceC0545bz.a.amap_exception.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f378a[InterfaceC0545bz.a.file_io_exception.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f378a[InterfaceC0545bz.a.network_exception.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0545bz
    /* JADX INFO: renamed from: a */
    public final void mo977a(InterfaceC0545bz.a aVar) {
        int iM1222b;
        int i = AnonymousClass3.f378a[aVar.ordinal()];
        if (i == 1) {
            iM1222b = this.f367j.m1222b();
        } else if (i == 2) {
            iM1222b = this.f368k.m1222b();
        } else {
            iM1222b = i != 3 ? 6 : this.f366i.m1222b();
        }
        if (this.f369l.equals(this.f360c) || this.f369l.equals(this.f359b)) {
            this.f369l.mo1220a(iM1222b);
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0545bz
    /* JADX INFO: renamed from: o */
    public final void mo995o() {
        m985e();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0537br
    /* JADX INFO: renamed from: p */
    public final void mo996p() {
        this.f374q = 0L;
        setCompleteCode(0);
        this.f369l.equals(this.f362e);
        this.f369l.mo1224c();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0537br
    /* JADX INFO: renamed from: q */
    public final void mo997q() {
        this.f369l.equals(this.f362e);
        this.f369l.mo1220a(this.f365h.m1222b());
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0537br
    /* JADX INFO: renamed from: a */
    public final void mo975a(long j) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - this.f374q > 500) {
            int i = (int) j;
            if (i > getcompleteCode()) {
                setCompleteCode(i);
                m984d();
            }
            this.f374q = jCurrentTimeMillis;
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0537br
    /* JADX INFO: renamed from: b */
    public final void mo982b(String str) {
        this.f369l.equals(this.f362e);
        this.f373p = str;
        String strM966A = m966A();
        String strM967B = m967B();
        if (TextUtils.isEmpty(strM966A) || TextUtils.isEmpty(strM967B)) {
            mo997q();
            return;
        }
        File file = new File(strM967B + "/");
        File file2 = new File(C0598dy.m1532a(this.f370m) + File.separator + "map/");
        File file3 = new File(C0598dy.m1532a(this.f370m));
        if (file3.exists() || file3.mkdir()) {
            if (file2.exists() || file2.mkdir()) {
                m971a(file, file2, strM966A);
            }
        }
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0537br
    /* JADX INFO: renamed from: r */
    public final void mo998r() {
        m985e();
    }

    /* JADX INFO: renamed from: s */
    protected final void m999s() {
        String str = C0518az.f379a;
        String strM1202b = C0542bw.m1202b(getUrl());
        if (strM1202b != null) {
            this.f372o = str + strM1202b + ".zip.tmp";
            return;
        }
        this.f372o = str + getPinyin() + ".zip.tmp";
    }

    /* JADX INFO: renamed from: A */
    private String m966A() {
        if (TextUtils.isEmpty(this.f372o)) {
            return null;
        }
        String str = this.f372o;
        return str.substring(0, str.lastIndexOf(Operators.DOT_STR));
    }

    /* JADX INFO: renamed from: B */
    private String m967B() {
        if (TextUtils.isEmpty(this.f372o)) {
            return null;
        }
        String strM966A = m966A();
        return strM966A.substring(0, strM966A.lastIndexOf(46));
    }

    /* JADX INFO: renamed from: a */
    private void m971a(final File file, File file2, final String str) {
        new C0536bq().m1160a(file, file2, -1L, C0542bw.m1195a(file), new C0536bq.a() { // from class: com.amap.api.col.3sl.ay.1
            @Override // com.amap.api.col.p1093sl.C0536bq.a
            /* JADX INFO: renamed from: a */
            public final void mo1007a(float f) {
                int i = C0517ay.this.getcompleteCode();
                double d = f;
                Double.isNaN(d);
                int i2 = (int) ((d * 0.39d) + 60.0d);
                if (i2 - i <= 0 || System.currentTimeMillis() - C0517ay.this.f374q <= 1000) {
                    return;
                }
                C0517ay.this.setCompleteCode(i2);
                C0517ay.this.f374q = System.currentTimeMillis();
            }

            @Override // com.amap.api.col.p1093sl.C0536bq.a
            /* JADX INFO: renamed from: a */
            public final void mo1006a() {
                try {
                    if (new File(str).delete()) {
                        C0542bw.m1205b(file);
                        C0517ay.this.setCompleteCode(100);
                        C0517ay.this.f369l.mo1228g();
                    }
                } catch (Exception unused) {
                    C0517ay.this.f369l.mo1220a(C0517ay.this.f368k.m1222b());
                }
            }

            @Override // com.amap.api.col.p1093sl.C0536bq.a
            /* JADX INFO: renamed from: b */
            public final void mo1008b() {
                C0517ay.this.f369l.mo1220a(C0517ay.this.f368k.m1222b());
            }
        });
    }

    /* JADX INFO: renamed from: C */
    private boolean m968C() {
        C0542bw.m1194a();
        getSize();
        getcompleteCode();
        getSize();
        return false;
    }

    /* JADX INFO: renamed from: t */
    public final C0529bj m1000t() {
        setState(this.f369l.m1222b());
        C0529bj c0529bj = new C0529bj(this, this.f370m);
        c0529bj.m1122a(m973a());
        m973a();
        return c0529bj;
    }

    @Override // com.amap.api.maps.offlinemap.OfflineMapCity, com.amap.api.maps.offlinemap.City, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        super.writeToParcel(parcel, i);
        parcel.writeString(this.f373p);
    }

    public C0517ay(Parcel parcel) {
        super(parcel);
        this.f358a = new C0551ce(this);
        this.f359b = new C0558cl(this);
        this.f360c = new C0554ch(this);
        this.f361d = new C0556cj(this);
        this.f362e = new C0557ck(this);
        this.f363f = new C0550cd(this);
        this.f364g = new C0555ci(this);
        this.f365h = new C0552cf(-1, this);
        this.f366i = new C0552cf(101, this);
        this.f367j = new C0552cf(102, this);
        this.f368k = new C0552cf(OfflineMapStatus.EXCEPTION_SDCARD, this);
        this.f372o = null;
        this.f373p = "";
        this.f371n = false;
        this.f374q = 0L;
        this.f373p = parcel.readString();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0544by
    /* JADX INFO: renamed from: u */
    public final boolean mo1001u() {
        return m968C();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0544by
    /* JADX INFO: renamed from: v */
    public final String mo1002v() {
        StringBuffer stringBuffer = new StringBuffer();
        String strM1202b = C0542bw.m1202b(getUrl());
        if (strM1202b != null) {
            stringBuffer.append(strM1202b);
        } else {
            stringBuffer.append(getPinyin());
        }
        stringBuffer.append(".zip");
        return stringBuffer.toString();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0544by
    /* JADX INFO: renamed from: w */
    public final String mo1003w() {
        return getAdcode();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0538bs
    /* JADX INFO: renamed from: x */
    public final String mo1004x() {
        return m966A();
    }

    @Override // com.amap.api.col.p1093sl.InterfaceC0538bs
    /* JADX INFO: renamed from: y */
    public final String mo1005y() {
        return m967B();
    }
}
