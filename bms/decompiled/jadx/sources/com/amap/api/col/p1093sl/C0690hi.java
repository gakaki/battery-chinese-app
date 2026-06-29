package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.auto.AutoTChargeStationResult;
import com.amap.api.services.auto.AutoTSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IAutoTSearch;
import com.autonavi.base.p001ae.gmap.glyph.FontStyle;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hi */
/* JADX INFO: compiled from: AutoTSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0690hi implements IAutoTSearch {

    /* JADX INFO: renamed from: a */
    private Context f1224a;

    /* JADX INFO: renamed from: b */
    private Handler f1225b;

    /* JADX INFO: renamed from: c */
    private AutoTSearch.Query f1226c;

    /* JADX INFO: renamed from: d */
    private AutoTSearch.OnChargeStationListener f1227d;

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final void setChargeStationListener(AutoTSearch.OnChargeStationListener onChargeStationListener) {
        this.f1227d = onChargeStationListener;
    }

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final void setQuery(AutoTSearch.Query query) {
        this.f1226c = query;
    }

    public C0690hi(Context context) throws AMapException {
        this.f1225b = null;
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1224a = context.getApplicationContext();
        this.f1225b = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final AutoTChargeStationResult searchChargeStation() throws AMapException {
        try {
            C0653fz.m2029a(this.f1224a);
            AutoTSearch.Query query = this.f1226c;
            if (query == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            return new C0632fe(this.f1224a, query.m7791clone()).m1872d();
        } catch (AMapException e) {
            throw new AMapException(e.getMessage());
        }
    }

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final void searchChargeStationAsync() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hi.1
                @Override // java.lang.Runnable
                public final void run() {
                    HandlerC0656gb.a aVar;
                    Message messageObtainMessage = C0690hi.this.f1225b.obtainMessage();
                    messageObtainMessage.arg1 = 20;
                    messageObtainMessage.what = FontStyle.WEIGHT_SEMI_BOLD;
                    Bundle bundle = new Bundle();
                    AutoTChargeStationResult autoTChargeStationResultSearchChargeStation = null;
                    try {
                        try {
                            autoTChargeStationResultSearchChargeStation = C0690hi.this.searchChargeStation();
                            bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                            aVar = new HandlerC0656gb.a();
                        } catch (AMapException e) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e.getErrorCode());
                            aVar = new HandlerC0656gb.a();
                        }
                        aVar.f1080b = C0690hi.this.f1227d;
                        aVar.f1079a = autoTChargeStationResultSearchChargeStation;
                        messageObtainMessage.obj = aVar;
                        messageObtainMessage.setData(bundle);
                        C0690hi.this.f1225b.sendMessage(messageObtainMessage);
                    } catch (Throwable th) {
                        HandlerC0656gb.a aVar2 = new HandlerC0656gb.a();
                        aVar2.f1080b = C0690hi.this.f1227d;
                        aVar2.f1079a = autoTChargeStationResultSearchChargeStation;
                        messageObtainMessage.obj = aVar2;
                        messageObtainMessage.setData(bundle);
                        C0690hi.this.f1225b.sendMessage(messageObtainMessage);
                        throw th;
                    }
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
