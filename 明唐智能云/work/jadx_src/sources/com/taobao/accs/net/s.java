package com.taobao.accs.net;

import android.text.TextUtils;
import anet.channel.IAuth;
import anet.channel.RequestCb;
import anet.channel.bytes.ByteArray;
import anet.channel.statist.RequestStatistic;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;
import com.taobao.accs.AccsState;
import com.taobao.accs.net.j;
import com.taobao.accs.utl.BaseMonitor;
import com.taobao.accs.utl.UtilityImpl;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
class s implements RequestCb {
    final /* synthetic */ IAuth.AuthCallback a;
    final /* synthetic */ j.a b;

    @Override // anet.channel.RequestCb
    public void onDataReceive(ByteArray byteArray, boolean z) {
    }

    s(j.a aVar, IAuth.AuthCallback authCallback) {
        this.b = aVar;
        this.a = authCallback;
    }

    @Override // anet.channel.RequestCb
    public void onResponseCode(int i, Map<String, List<String>> map) {
        Map<String, String> mapA = UtilityImpl.a(map);
        this.b.e.d(BaseMonitor.ALARM_POINT_AUTH, "header", mapA);
        String str = mapA.get("x-at");
        if (!TextUtils.isEmpty(str)) {
            this.b.d.k = str;
        }
        if (i == 200) {
            this.b.e.i(BaseMonitor.ALARM_POINT_AUTH, "httpStatusCode", Integer.valueOf(i));
            this.a.onAuthSuccess();
            if (this.b.d instanceof j) {
                ((j) this.b.d).q();
                return;
            }
            return;
        }
        String str2 = mapA.get("s-accs-retcode");
        this.b.e.e(BaseMonitor.ALARM_POINT_AUTH, "httpStatusCode", Integer.valueOf(i));
        AccsState.getInstance().b(AccsState.RECENT_ERRORS, "auth fail " + str2);
        this.a.onAuthFail(i, "auth fail");
    }

    @Override // anet.channel.RequestCb
    public void onFinish(int i, String str, RequestStatistic requestStatistic) {
        if (i < 0) {
            this.b.e.e("auth onFinish", HiAnalyticsConstant.HaKey.BI_KEY_RESULT, Integer.valueOf(i));
            this.a.onAuthFail(i, "onFinish auth fail");
        }
    }
}
