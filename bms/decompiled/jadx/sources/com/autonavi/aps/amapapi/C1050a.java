package com.autonavi.aps.amapapi;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.a */
/* JADX INFO: compiled from: AMapLocationStaticsEntity.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1050a implements Parcelable {
    public static final Parcelable.Creator<C1050a> CREATOR = new Parcelable.Creator<C1050a>() { // from class: com.autonavi.aps.amapapi.a.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ C1050a createFromParcel(Parcel parcel) {
            return m4204a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ C1050a[] newArray(int i) {
            return m4205a(i);
        }

        /* JADX INFO: renamed from: a */
        private static C1050a m4204a(Parcel parcel) {
            C1050a c1050a = new C1050a();
            c1050a.m4194c(parcel.readString());
            c1050a.m4197d(parcel.readString());
            c1050a.m4199e(parcel.readString());
            c1050a.m4201f(parcel.readString());
            c1050a.m4191b(parcel.readString());
            c1050a.m4193c(parcel.readLong());
            c1050a.m4196d(parcel.readLong());
            c1050a.m4187a(parcel.readLong());
            c1050a.m4190b(parcel.readLong());
            c1050a.m4188a(parcel.readString());
            return c1050a;
        }

        /* JADX INFO: renamed from: a */
        private static C1050a[] m4205a(int i) {
            return new C1050a[i];
        }
    };

    /* JADX INFO: renamed from: e */
    private String f3982e;

    /* JADX INFO: renamed from: f */
    private String f3983f;

    /* JADX INFO: renamed from: a */
    private long f3978a = 0;

    /* JADX INFO: renamed from: b */
    private long f3979b = 0;

    /* JADX INFO: renamed from: c */
    private long f3980c = 0;

    /* JADX INFO: renamed from: d */
    private long f3981d = 0;

    /* JADX INFO: renamed from: g */
    private String f3984g = "first";

    /* JADX INFO: renamed from: h */
    private String f3985h = "";

    /* JADX INFO: renamed from: i */
    private String f3986i = "";

    /* JADX INFO: renamed from: j */
    private String f3987j = null;

    /* JADX INFO: renamed from: a */
    public final long m4186a() {
        long j = this.f3981d;
        long j2 = this.f3980c;
        if (j - j2 <= 0) {
            return 0L;
        }
        return j - j2;
    }

    /* JADX INFO: renamed from: a */
    public final void m4187a(long j) {
        this.f3980c = j;
    }

    /* JADX INFO: renamed from: a */
    public final void m4188a(String str) {
        this.f3986i = str;
    }

    /* JADX INFO: renamed from: b */
    public final String m4189b() {
        return this.f3986i;
    }

    /* JADX INFO: renamed from: b */
    public final void m4190b(long j) {
        this.f3981d = j;
    }

    /* JADX INFO: renamed from: b */
    public final void m4191b(String str) {
        this.f3987j = str;
    }

    /* JADX INFO: renamed from: c */
    public final String m4192c() {
        return this.f3987j;
    }

    /* JADX INFO: renamed from: c */
    public final void m4193c(long j) {
        this.f3978a = j;
    }

    /* JADX INFO: renamed from: c */
    public final void m4194c(String str) {
        this.f3982e = str;
    }

    /* JADX INFO: renamed from: d */
    public final String m4195d() {
        return this.f3982e;
    }

    /* JADX INFO: renamed from: d */
    public final void m4196d(long j) {
        this.f3979b = j;
    }

    /* JADX INFO: renamed from: d */
    public final void m4197d(String str) {
        this.f3983f = str;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    /* JADX INFO: renamed from: e */
    public final String m4198e() {
        return this.f3983f;
    }

    /* JADX INFO: renamed from: e */
    public final void m4199e(String str) {
        this.f3984g = str;
    }

    /* JADX INFO: renamed from: f */
    public final String m4200f() {
        return this.f3984g;
    }

    /* JADX INFO: renamed from: f */
    public final void m4201f(String str) {
        this.f3985h = str;
    }

    /* JADX INFO: renamed from: g */
    public final String m4202g() {
        return this.f3985h;
    }

    /* JADX INFO: renamed from: h */
    public final long m4203h() {
        long j = this.f3979b;
        long j2 = this.f3978a;
        if (j <= j2) {
            return 0L;
        }
        return j - j2;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        try {
            parcel.writeString(this.f3982e);
            parcel.writeString(this.f3983f);
            parcel.writeString(this.f3984g);
            parcel.writeString(this.f3985h);
            parcel.writeString(this.f3987j);
            parcel.writeLong(this.f3978a);
            parcel.writeLong(this.f3979b);
            parcel.writeLong(this.f3980c);
            parcel.writeLong(this.f3981d);
            parcel.writeString(this.f3986i);
        } catch (Throwable unused) {
        }
    }
}
