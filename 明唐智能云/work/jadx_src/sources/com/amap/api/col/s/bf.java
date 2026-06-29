package com.amap.api.col.s;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.s.cf;
import com.amap.api.col.s.y;
import com.amap.api.services.auto.AutoTChargeStationResult;
import com.amap.api.services.auto.AutoTSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IAutoTSearch;

/* JADX INFO: compiled from: AutoTSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class bf implements IAutoTSearch {
    private Context a;
    private Handler b;
    private AutoTSearch.Query c;
    private AutoTSearch.OnChargeStationListener d;

    public bf(Context context) throws AMapException {
        this.b = null;
        cg cgVarA = cf.a(context, m.a(false));
        if (cgVarA.a != cf.c.SuccessCode) {
            throw new AMapException(cgVarA.b, 1, cgVarA.b, cgVarA.a.a());
        }
        this.a = context.getApplicationContext();
        this.b = y.a();
    }

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final void setQuery(AutoTSearch.Query query) {
        this.c = query;
    }

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final void setChargeStationListener(AutoTSearch.OnChargeStationListener onChargeStationListener) {
        this.d = onChargeStationListener;
    }

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final AutoTChargeStationResult searchChargeStation() throws AMapException {
        try {
            w.a(this.a);
            if (this.c == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            return new b(this.a, this.c.m166clone()).c();
        } catch (AMapException e) {
            throw new AMapException(e.getMessage());
        }
    }

    @Override // com.amap.api.services.interfaces.IAutoTSearch
    public final void searchChargeStationAsync() {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.bf.1
                @Override // java.lang.Runnable
                public final void run() {
                    y.a aVar;
                    Message messageObtainMessage = bf.this.b.obtainMessage();
                    messageObtainMessage.arg1 = 20;
                    messageObtainMessage.what = 600;
                    Bundle bundle = new Bundle();
                    AutoTChargeStationResult autoTChargeStationResultSearchChargeStation = null;
                    try {
                        try {
                            autoTChargeStationResultSearchChargeStation = bf.this.searchChargeStation();
                            bundle.putInt("errorCode", 1000);
                            aVar = new y.a();
                        } catch (AMapException e) {
                            bundle.putInt("errorCode", e.getErrorCode());
                            aVar = new y.a();
                        }
                        aVar.b = bf.this.d;
                        aVar.a = autoTChargeStationResultSearchChargeStation;
                        messageObtainMessage.obj = aVar;
                        messageObtainMessage.setData(bundle);
                        bf.this.b.sendMessage(messageObtainMessage);
                    } catch (Throwable th) {
                        y.a aVar2 = new y.a();
                        aVar2.b = bf.this.d;
                        aVar2.a = autoTChargeStationResultSearchChargeStation;
                        messageObtainMessage.obj = aVar2;
                        messageObtainMessage.setData(bundle);
                        bf.this.b.sendMessage(messageObtainMessage);
                        throw th;
                    }
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
