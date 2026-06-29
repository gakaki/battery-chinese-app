package anetwork.channel.unified;

import anet.channel.bytes.ByteArray;
import anet.channel.request.Request;
import anet.channel.statist.RequestStatistic;
import anet.channel.util.ALog;
import anet.channel.util.HttpConstant;
import anetwork.channel.aidl.DefaultFinishEvent;
import anetwork.channel.cache.Cache;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class a implements IUnifiedTask {
    private j a;
    private Cache b;
    private volatile boolean c = false;

    public a(j jVar, Cache cache) {
        this.a = null;
        this.b = null;
        this.a = jVar;
        this.b = cache;
    }

    @Override // anet.channel.request.Cancelable
    public void cancel() {
        this.c = true;
        this.a.a.b.ret = 2;
    }

    @Override // java.lang.Runnable
    public void run() {
        boolean zEquals;
        Cache.Entry entry;
        if (this.c) {
            return;
        }
        RequestStatistic requestStatistic = this.a.a.b;
        if (this.b != null) {
            String strG = this.a.a.g();
            Request requestA = this.a.a.a();
            String str = requestA.getHeaders().get("Cache-Control");
            boolean zEquals2 = "no-store".equals(str);
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (zEquals2) {
                this.b.remove(strG);
                zEquals = false;
                entry = null;
            } else {
                zEquals = "no-cache".equals(str);
                entry = this.b.get(strG);
                if (ALog.isPrintLog(2)) {
                    String str2 = this.a.c;
                    Object[] objArr = new Object[8];
                    objArr[0] = "hit";
                    objArr[1] = Boolean.valueOf(entry != null);
                    objArr[2] = "cost";
                    objArr[3] = Long.valueOf(requestStatistic.cacheTime);
                    objArr[4] = "length";
                    objArr[5] = Integer.valueOf(entry != null ? entry.data.length : 0);
                    objArr[6] = "key";
                    objArr[7] = strG;
                    ALog.i("anet.CacheTask", "read cache", str2, objArr);
                }
            }
            long jCurrentTimeMillis2 = System.currentTimeMillis();
            requestStatistic.cacheTime = jCurrentTimeMillis2 - jCurrentTimeMillis;
            if (entry != null && !zEquals && entry.isFresh()) {
                if (this.a.d.compareAndSet(false, true)) {
                    this.a.a();
                    requestStatistic.ret = 1;
                    requestStatistic.statusCode = 200;
                    requestStatistic.msg = HttpConstant.SUCCESS;
                    requestStatistic.protocolType = "cache";
                    requestStatistic.rspEnd = jCurrentTimeMillis2;
                    requestStatistic.processTime = jCurrentTimeMillis2 - requestStatistic.start;
                    if (ALog.isPrintLog(2)) {
                        ALog.i("anet.CacheTask", "hit fresh cache", this.a.c, "URL", this.a.a.f().urlString());
                    }
                    this.a.b.onResponseCode(200, entry.responseHeaders);
                    this.a.b.onDataReceiveSize(1, entry.data.length, ByteArray.wrap(entry.data));
                    this.a.b.onFinish(new DefaultFinishEvent(200, HttpConstant.SUCCESS, requestA));
                    return;
                }
                return;
            }
            if (this.c) {
                return;
            }
            e eVar = new e(this.a, zEquals2 ? null : this.b, entry);
            this.a.e = eVar;
            eVar.run();
        }
    }
}
