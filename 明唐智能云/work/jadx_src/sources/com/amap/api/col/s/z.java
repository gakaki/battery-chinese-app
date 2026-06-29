package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.services.core.AMapException;

/* JADX INFO: compiled from: NearbyDeleteHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class z extends f<String, Integer> {
    private Context g;
    private String h;

    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final /* synthetic */ Object a(String str) throws AMapException {
        return j();
    }

    public z(Context context, String str) {
        super(context, str);
        this.g = context;
        this.h = str;
    }

    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final String a_() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("key=");
        stringBuffer.append(bw.f(this.g));
        stringBuffer.append("&userid=");
        stringBuffer.append(this.h);
        return stringBuffer.toString();
    }

    private static Integer j() throws AMapException {
        return 0;
    }

    @Override // com.amap.api.col.s.dz
    public final String b() {
        return m.d() + "/nearby/data/delete";
    }
}
