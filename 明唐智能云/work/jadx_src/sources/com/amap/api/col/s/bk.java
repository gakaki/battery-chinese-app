package com.amap.api.col.s;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.s.cf;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.district.DistrictResult;
import com.amap.api.services.district.DistrictSearch;
import com.amap.api.services.district.DistrictSearchQuery;
import com.amap.api.services.interfaces.IDistrictSearch;
import java.util.HashMap;

/* JADX INFO: compiled from: DistrictSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class bk implements IDistrictSearch {
    private static HashMap<Integer, DistrictResult> f;
    private Context a;
    private DistrictSearchQuery b;
    private DistrictSearch.OnDistrictSearchListener c;
    private DistrictSearchQuery d;
    private int e;
    private Handler g;

    public bk(Context context) throws AMapException {
        cg cgVarA = cf.a(context, m.a(false));
        if (cgVarA.a != cf.c.SuccessCode) {
            throw new AMapException(cgVarA.b, 1, cgVarA.b, cgVarA.a.a());
        }
        this.a = context.getApplicationContext();
        this.g = y.a();
    }

    private void a(DistrictResult districtResult) {
        int i;
        f = new HashMap<>();
        DistrictSearchQuery districtSearchQuery = this.b;
        if (districtSearchQuery == null || districtResult == null || (i = this.e) <= 0 || i <= districtSearchQuery.getPageNum()) {
            return;
        }
        f.put(Integer.valueOf(this.b.getPageNum()), districtResult);
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final DistrictSearchQuery getQuery() {
        return this.b;
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void setQuery(DistrictSearchQuery districtSearchQuery) {
        this.b = districtSearchQuery;
    }

    private boolean a() {
        return this.b != null;
    }

    private DistrictResult a(int i) throws AMapException {
        if (!b(i)) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        return f.get(Integer.valueOf(i));
    }

    private boolean b(int i) {
        return i < this.e && i >= 0;
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final DistrictResult searchDistrict() throws AMapException {
        DistrictResult districtResultA;
        try {
            DistrictResult districtResult = new DistrictResult();
            w.a(this.a);
            if (!a()) {
                this.b = new DistrictSearchQuery();
            }
            districtResult.setQuery(this.b.m171clone());
            if (!this.b.weakEquals(this.d)) {
                this.e = 0;
                this.d = this.b.m171clone();
                if (f != null) {
                    f.clear();
                }
            }
            if (this.e == 0) {
                districtResultA = new p(this.a, this.b.m171clone()).c();
                if (districtResultA == null) {
                    return districtResultA;
                }
                this.e = districtResultA.getPageCount();
                a(districtResultA);
            } else {
                districtResultA = a(this.b.getPageNum());
                if (districtResultA == null) {
                    districtResultA = new p(this.a, this.b.m171clone()).c();
                    if (this.b != null && districtResultA != null && this.e > 0 && this.e > this.b.getPageNum()) {
                        f.put(Integer.valueOf(this.b.getPageNum()), districtResultA);
                    }
                }
            }
            return districtResultA;
        } catch (AMapException e) {
            n.a(e, "DistrictSearch", "searchDistrict");
            throw e;
        }
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void searchDistrictAsyn() {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.bk.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    DistrictResult districtResult = new DistrictResult();
                    districtResult.setQuery(bk.this.b);
                    try {
                        try {
                            districtResult = bk.this.searchDistrict();
                            if (districtResult != null) {
                                districtResult.setAMapException(new AMapException());
                            }
                        } finally {
                            messageObtainMessage.arg1 = 4;
                            messageObtainMessage.obj = bk.this.c;
                            Bundle bundle = new Bundle();
                            bundle.putParcelable("result", districtResult);
                            messageObtainMessage.setData(bundle);
                            if (bk.this.g != null) {
                                bk.this.g.sendMessage(messageObtainMessage);
                            }
                        }
                    } catch (AMapException e) {
                        districtResult.setAMapException(e);
                        messageObtainMessage.arg1 = 4;
                        messageObtainMessage.obj = bk.this.c;
                        Bundle bundle2 = new Bundle();
                        bundle2.putParcelable("result", districtResult);
                        messageObtainMessage.setData(bundle2);
                        if (bk.this.g != null) {
                            bk.this.g.sendMessage(messageObtainMessage);
                        }
                    } catch (Throwable th) {
                        n.a(th, "DistrictSearch", "searchDistrictAnsyThrowable");
                        messageObtainMessage.arg1 = 4;
                        messageObtainMessage.obj = bk.this.c;
                        Bundle bundle3 = new Bundle();
                        bundle3.putParcelable("result", districtResult);
                        messageObtainMessage.setData(bundle3);
                        if (bk.this.g != null) {
                            bk.this.g.sendMessage(messageObtainMessage);
                        }
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void searchDistrictAnsy() {
        searchDistrictAsyn();
    }

    @Override // com.amap.api.services.interfaces.IDistrictSearch
    public final void setOnDistrictSearchListener(DistrictSearch.OnDistrictSearchListener onDistrictSearchListener) {
        this.c = onDistrictSearchListener;
    }
}
