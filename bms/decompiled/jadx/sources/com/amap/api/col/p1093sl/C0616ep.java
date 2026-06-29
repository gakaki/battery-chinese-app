package com.amap.api.col.p1093sl;

import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.maps.model.BaseOptions;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ep */
/* JADX INFO: compiled from: ContourLineOptions.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0616ep extends BaseOptions implements Parcelable {
    public static final Parcelable.Creator<C0616ep> CREATOR = new Parcelable.Creator<C0616ep>() { // from class: com.amap.api.col.3sl.ep.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ C0616ep createFromParcel(Parcel parcel) {
            return m1755a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ C0616ep[] newArray(int i) {
            return m1756a(i);
        }

        /* JADX INFO: renamed from: a */
        private static C0616ep m1755a(Parcel parcel) {
            return new C0616ep(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static C0616ep[] m1756a(int i) {
            return new C0616ep[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private float f896a;

    /* JADX INFO: renamed from: b */
    private float f897b;

    /* JADX INFO: renamed from: c */
    private float f898c;

    /* JADX INFO: renamed from: d */
    private float f899d;

    /* JADX INFO: renamed from: e */
    private float f900e;

    /* JADX INFO: renamed from: f */
    private boolean f901f;

    /* JADX INFO: renamed from: g */
    private int f902g;

    /* JADX INFO: renamed from: h */
    private double f903h;

    /* JADX INFO: renamed from: i */
    private List<C0615eo> f904i;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public C0616ep() {
        this.f896a = 3.0f;
        this.f897b = 20.0f;
        this.f898c = Float.MIN_VALUE;
        this.f899d = Float.MAX_VALUE;
        this.f900e = 200.0f;
        this.f901f = true;
        this.f902g = -3355444;
        this.f903h = 3.0d;
        this.f904i = new ArrayList();
        this.type = "ContourLineOptions";
    }

    protected C0616ep(Parcel parcel) {
        this.f896a = 3.0f;
        this.f897b = 20.0f;
        this.f898c = Float.MIN_VALUE;
        this.f899d = Float.MAX_VALUE;
        this.f900e = 200.0f;
        this.f901f = true;
        this.f902g = -3355444;
        this.f903h = 3.0d;
        this.f904i = new ArrayList();
        this.f896a = parcel.readFloat();
        this.f897b = parcel.readFloat();
        this.f898c = parcel.readFloat();
        this.f899d = parcel.readFloat();
        this.f900e = parcel.readFloat();
        boolean[] zArr = new boolean[1];
        parcel.readBooleanArray(zArr);
        this.f901f = zArr[0];
        this.f902g = parcel.readInt();
        this.f903h = parcel.readDouble();
        this.f904i = parcel.readArrayList(C0615eo.class.getClassLoader());
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeFloat(this.f896a);
        parcel.writeFloat(this.f897b);
        parcel.writeFloat(this.f898c);
        parcel.writeFloat(this.f899d);
        parcel.writeFloat(this.f900e);
        parcel.writeBooleanArray(new boolean[]{this.f901f});
        parcel.writeInt(this.f902g);
        parcel.writeDouble(this.f903h);
        parcel.writeList(this.f904i);
    }
}
