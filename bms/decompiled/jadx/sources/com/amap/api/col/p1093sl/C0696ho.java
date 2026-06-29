package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.geocoder.GeocodeAddress;
import com.amap.api.services.geocoder.GeocodeQuery;
import com.amap.api.services.geocoder.GeocodeResult;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.amap.api.services.geocoder.RegeocodeAddress;
import com.amap.api.services.geocoder.RegeocodeQuery;
import com.amap.api.services.geocoder.RegeocodeResult;
import com.amap.api.services.interfaces.IGeocodeSearch;
import com.dmcbig.mediapicker.PickerConfig;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ho */
/* JADX INFO: compiled from: GeocodeSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0696ho implements IGeocodeSearch {

    /* JADX INFO: renamed from: a */
    private Context f1270a;

    /* JADX INFO: renamed from: b */
    private GeocodeSearch.OnGeocodeSearchListener f1271b;

    /* JADX INFO: renamed from: c */
    private Handler f1272c;

    @Override // com.amap.api.services.interfaces.IGeocodeSearch
    public final void setOnGeocodeSearchListener(GeocodeSearch.OnGeocodeSearchListener onGeocodeSearchListener) {
        this.f1271b = onGeocodeSearchListener;
    }

    public C0696ho(Context context) throws AMapException {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1270a = context.getApplicationContext();
        this.f1272c = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IGeocodeSearch
    public final RegeocodeAddress getFromLocation(RegeocodeQuery regeocodeQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1270a);
            if (!m2280a(regeocodeQuery)) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            return new C0674gt(this.f1270a, regeocodeQuery).m1872d();
        } catch (AMapException e) {
            C0644fq.m1911a(e, "GeocodeSearch", "getFromLocationAsyn");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IGeocodeSearch
    public final List<GeocodeAddress> getFromLocationName(GeocodeQuery geocodeQuery) throws AMapException {
        try {
            C0653fz.m2029a(this.f1270a);
            if (geocodeQuery == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            return new C0650fw(this.f1270a, geocodeQuery).m1872d();
        } catch (AMapException e) {
            C0644fq.m1911a(e, "GeocodeSearch", "getFromLocationName");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IGeocodeSearch
    public final void getFromLocationAsyn(final RegeocodeQuery regeocodeQuery) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.ho.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    try {
                        try {
                            messageObtainMessage.arg1 = 2;
                            messageObtainMessage.what = PickerConfig.CODE_PICKER_CROP;
                            HandlerC0656gb.l lVar = new HandlerC0656gb.l();
                            lVar.f1102b = C0696ho.this.f1271b;
                            messageObtainMessage.obj = lVar;
                            lVar.f1101a = new RegeocodeResult(regeocodeQuery, C0696ho.this.getFromLocation(regeocodeQuery));
                            messageObtainMessage.arg2 = 1000;
                        } catch (AMapException e) {
                            messageObtainMessage.arg2 = e.getErrorCode();
                        }
                    } finally {
                        C0696ho.this.f1272c.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "GeocodeSearch", "getFromLocationAsyn_threadcreate");
        }
    }

    @Override // com.amap.api.services.interfaces.IGeocodeSearch
    public final void getFromLocationNameAsyn(final GeocodeQuery geocodeQuery) {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.ho.2
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    try {
                        try {
                            messageObtainMessage.what = 200;
                            messageObtainMessage.arg1 = 2;
                            messageObtainMessage.arg2 = 1000;
                            HandlerC0656gb.f fVar = new HandlerC0656gb.f();
                            fVar.f1090b = C0696ho.this.f1271b;
                            messageObtainMessage.obj = fVar;
                            fVar.f1089a = new GeocodeResult(geocodeQuery, C0696ho.this.getFromLocationName(geocodeQuery));
                        } catch (AMapException e) {
                            messageObtainMessage.arg2 = e.getErrorCode();
                        }
                    } finally {
                        C0696ho.this.f1272c.sendMessage(messageObtainMessage);
                    }
                }
            });
        } catch (Throwable th) {
            C0644fq.m1911a(th, "GeocodeSearch", "getFromLocationNameAsynThrowable");
        }
    }

    /* JADX INFO: renamed from: a */
    private static boolean m2280a(RegeocodeQuery regeocodeQuery) {
        return (regeocodeQuery == null || regeocodeQuery.getPoint() == null || regeocodeQuery.getLatLonType() == null) ? false : true;
    }
}
