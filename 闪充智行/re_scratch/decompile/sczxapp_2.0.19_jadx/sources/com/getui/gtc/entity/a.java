package com.getui.gtc.entity;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.SparseArray;
import io.dcloud.common.DHInterface.IApp;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class a {
    public final SparseArray<C0071a> a = new SparseArray<>();
    public boolean b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f521c;

    /* JADX INFO: renamed from: com.getui.gtc.entity.a$a, reason: collision with other inner class name */
    public static class C0071a implements Parcelable {
        public static final Parcelable.Creator<C0071a> CREATOR = new Parcelable.Creator<C0071a>() { // from class: com.getui.gtc.entity.a.a.1
            @Override // android.os.Parcelable.Creator
            public final /* synthetic */ C0071a createFromParcel(Parcel parcel) {
                return new C0071a(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final /* bridge */ /* synthetic */ C0071a[] newArray(int i) {
                return new C0071a[i];
            }
        };
        public int a;
        public String b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f522c;
        public String d;
        public String e;
        public String f;
        public long g;
        public String h;
        public boolean i;
        public boolean j;

        public C0071a() {
        }

        protected C0071a(Parcel parcel) {
            this.a = parcel.readInt();
            this.b = parcel.readString();
            this.f522c = parcel.readString();
            this.d = parcel.readString();
            this.e = parcel.readString();
            this.f = parcel.readString();
            this.g = parcel.readLong();
            this.h = parcel.readString();
            this.i = parcel.readByte() != 0;
            this.j = parcel.readByte() != 0;
        }

        public final String a() {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("id", this.a);
                jSONObject.put("version", this.b);
                jSONObject.put("name", this.f522c);
                jSONObject.put("cls_name", this.d);
                jSONObject.put("url", this.h);
                jSONObject.put("isdestroy", this.i);
                jSONObject.put("effective", String.valueOf(this.g));
                jSONObject.put(IApp.ConfigProperty.CONFIG_KEY, this.f);
                jSONObject.put("checksum", this.e);
            } catch (Exception e) {
                com.getui.gtc.i.c.a.b(e);
            }
            return jSONObject.toString();
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i) {
            parcel.writeInt(this.a);
            parcel.writeString(this.b);
            parcel.writeString(this.f522c);
            parcel.writeString(this.d);
            parcel.writeString(this.e);
            parcel.writeString(this.f);
            parcel.writeLong(this.g);
            parcel.writeString(this.h);
            parcel.writeByte(this.i ? (byte) 1 : (byte) 0);
            parcel.writeByte(this.j ? (byte) 1 : (byte) 0);
        }
    }

    public static a a(Map<String, String> map) {
        long j;
        String str = map.get("ext_infos");
        a aVar = null;
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            a aVar2 = new a();
            aVar2.f521c = jSONObject.getString("version");
            String str2 = map.get("sdk.gtc.gws.load.enable");
            if (!TextUtils.isEmpty(str2) && !"none".equals(str2)) {
                aVar2.b = Boolean.parseBoolean(str2);
            }
            JSONArray jSONArray = jSONObject.getJSONArray("extensions");
            if (jSONArray.length() > 0) {
                int length = jSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObject2 = jSONArray.getJSONObject(i);
                    C0071a c0071a = new C0071a();
                    c0071a.a = jSONObject2.getInt("id");
                    c0071a.b = jSONObject2.getString("version");
                    c0071a.f522c = jSONObject2.getString("name");
                    c0071a.d = jSONObject2.getString("cls_name");
                    c0071a.h = jSONObject2.getString("url");
                    c0071a.e = jSONObject2.getString("checksum");
                    c0071a.f = jSONObject2.getString(IApp.ConfigProperty.CONFIG_KEY);
                    if (jSONObject2.has("isdestroy")) {
                        c0071a.i = jSONObject2.getBoolean("isdestroy");
                    }
                    if (jSONObject2.has("effective")) {
                        try {
                            j = Long.parseLong(jSONObject2.getString("effective")) * 1000;
                        } catch (Exception e) {
                            com.getui.gtc.i.c.a.c(e);
                            j = 0;
                        }
                        c0071a.g = j;
                    }
                    aVar2.a.put(c0071a.a, c0071a);
                }
            }
            aVar = aVar2;
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.c(th);
        }
        String str3 = map.get("sdk.push.plugins");
        if (aVar != null && !TextUtils.isEmpty(str3)) {
            for (String str4 : str3.split(",")) {
                try {
                    C0071a c0071aB = aVar.b(Integer.parseInt(str4));
                    if (c0071aB != null) {
                        c0071aB.j = true;
                    }
                } catch (Exception unused) {
                }
            }
        }
        return aVar;
    }

    public final C0071a a(int i) {
        SparseArray<C0071a> sparseArray = this.a;
        return sparseArray.get(sparseArray.keyAt(i));
    }

    public final String a() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("version", this.f521c);
            JSONArray jSONArray = new JSONArray();
            jSONObject.put("extensions", jSONArray);
            int size = this.a.size();
            for (int i = 0; i < size; i++) {
                SparseArray<C0071a> sparseArray = this.a;
                jSONArray.put(i, new JSONObject(sparseArray.get(sparseArray.keyAt(i)).a()));
            }
        } catch (Exception e) {
            com.getui.gtc.i.c.a.b(e);
        }
        return jSONObject.toString();
    }

    public final C0071a b(int i) {
        return this.a.get(i);
    }

    public final void c(int i) {
        this.a.removeAt(i);
    }
}
