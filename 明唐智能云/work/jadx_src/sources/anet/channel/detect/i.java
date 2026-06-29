package anet.channel.detect;

import anet.channel.RequestCb;
import anet.channel.bytes.ByteArray;
import anet.channel.statist.RequestStatistic;
import anet.channel.util.ALog;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class i implements RequestCb {
    final /* synthetic */ h a;

    @Override // anet.channel.RequestCb
    public void onDataReceive(ByteArray byteArray, boolean z) {
    }

    i(h hVar) {
        this.a = hVar;
    }

    @Override // anet.channel.RequestCb
    public void onResponseCode(int i, Map<String, List<String>> map) {
        this.a.a.reqErrorCode = i;
    }

    @Override // anet.channel.RequestCb
    public void onFinish(int i, String str, RequestStatistic requestStatistic) {
        ALog.i("anet.HorseRaceDetector", "LongLinkTask request finish", this.a.c, HiAnalyticsConstant.HaKey.BI_KEY_RESULT, Integer.valueOf(i), "msg", str);
        if (this.a.a.reqErrorCode == 0) {
            this.a.a.reqErrorCode = i;
        } else {
            this.a.a.reqRet = this.a.a.reqErrorCode == 200 ? 1 : 0;
        }
        this.a.a.reqTime = (System.currentTimeMillis() - this.a.b) + this.a.a.connTime;
        synchronized (this.a.a) {
            this.a.a.notify();
        }
    }
}
