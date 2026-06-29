package com.alipay.sdk.m.h0;

import android.content.Context;
import com.alipay.android.phone.mrpc.core.ab;
import com.alipay.android.phone.mrpc.core.h;
import com.alipay.android.phone.mrpc.core.x;
import com.alipay.tscenter.biz.rpc.deviceFp.BugTrackMessageService;
import com.alipay.tscenter.biz.rpc.report.general.DataReportService;
import com.alipay.tscenter.biz.rpc.report.general.model.DataReportRequest;
import com.alipay.tscenter.biz.rpc.report.general.model.DataReportResult;
import com.taobao.weex.ui.component.WXImage;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class c implements a {
    public static c d;
    public static DataReportResult e;
    public x a;
    public BugTrackMessageService b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public DataReportService f291c;

    public c(Context context, String str) {
        this.a = null;
        this.b = null;
        this.f291c = null;
        ab abVar = new ab();
        abVar.a(str);
        h hVar = new h(context);
        this.a = hVar;
        this.b = (BugTrackMessageService) hVar.a(BugTrackMessageService.class, abVar);
        this.f291c = (DataReportService) this.a.a(DataReportService.class, abVar);
    }

    public static synchronized c a(Context context, String str) {
        if (d == null) {
            d = new c(context, str);
        }
        return d;
    }

    @Override // com.alipay.sdk.m.h0.a
    public DataReportResult a(DataReportRequest dataReportRequest) throws InterruptedException {
        if (dataReportRequest == null) {
            return null;
        }
        if (this.f291c != null) {
            e = null;
            new Thread(new b(this, dataReportRequest)).start();
            for (int i = com.alipay.sdk.m.i0.a.a; e == null && i >= 0; i -= 50) {
                Thread.sleep(50L);
            }
        }
        return e;
    }

    @Override // com.alipay.sdk.m.h0.a
    public boolean logCollect(String str) {
        BugTrackMessageService bugTrackMessageService;
        String strLogCollect;
        if (com.alipay.sdk.m.c0.a.a(str) || (bugTrackMessageService = this.b) == null) {
            return false;
        }
        try {
            strLogCollect = bugTrackMessageService.logCollect(com.alipay.sdk.m.c0.a.f(str));
        } catch (Throwable unused) {
            strLogCollect = null;
        }
        if (com.alipay.sdk.m.c0.a.a(strLogCollect)) {
            return false;
        }
        return ((Boolean) new JSONObject(strLogCollect).get(WXImage.SUCCEED)).booleanValue();
    }
}
