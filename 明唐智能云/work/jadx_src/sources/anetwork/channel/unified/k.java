package anetwork.channel.unified;

import android.os.Looper;
import android.text.TextUtils;
import anet.channel.appmonitor.AppMonitor;
import anet.channel.request.Request;
import anet.channel.statist.ExceptionStatistic;
import anet.channel.statist.RequestStatistic;
import anet.channel.thread.ThreadPoolExecutorFactory;
import anet.channel.util.ALog;
import anet.channel.util.ErrorConstant;
import anetwork.channel.aidl.DefaultFinishEvent;
import anetwork.channel.cache.Cache;
import anetwork.channel.cache.CacheManager;
import anetwork.channel.config.NetworkConfigCenter;
import anetwork.channel.interceptor.Callback;
import anetwork.channel.interceptor.Interceptor;
import anetwork.channel.interceptor.InterceptorManager;
import anetwork.channel.util.RequestConstant;
import com.alibaba.sdk.android.oss.common.OSSConstants;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class k {
    protected j a;

    public k(anetwork.channel.entity.g gVar, anetwork.channel.entity.c cVar) {
        cVar.a(gVar.e);
        this.a = new j(gVar, cVar);
    }

    /* JADX INFO: compiled from: Taobao */
    class a implements Interceptor.Chain {
        private int b;
        private Request c;
        private Callback d;

        a(int i, Request request, Callback callback) {
            this.b = 0;
            this.c = null;
            this.d = null;
            this.b = i;
            this.c = request;
            this.d = callback;
        }

        @Override // anetwork.channel.interceptor.Interceptor.Chain
        public Request request() {
            return this.c;
        }

        @Override // anetwork.channel.interceptor.Interceptor.Chain
        public Callback callback() {
            return this.d;
        }

        @Override // anetwork.channel.interceptor.Interceptor.Chain
        public Future proceed(Request request, Callback callback) {
            if (k.this.a.d.get()) {
                ALog.i("anet.UnifiedRequestTask", "request canneled or timeout in processing interceptor", request.getSeq(), new Object[0]);
                return null;
            }
            if (this.b < InterceptorManager.getSize()) {
                return InterceptorManager.getInterceptor(this.b).intercept(k.this.new a(this.b + 1, request, callback));
            }
            k.this.a.a.a(request);
            k.this.a.b = callback;
            Cache cache = NetworkConfigCenter.isHttpCacheEnable() ? CacheManager.getCache(k.this.a.a.g(), k.this.a.a.h()) : null;
            k.this.a.e = cache != null ? new anetwork.channel.unified.a(k.this.a, cache) : new e(k.this.a, null, null);
            k.this.a.e.run();
            k.this.c();
            return null;
        }
    }

    public Future a() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        this.a.a.b.reqServiceTransmissionEnd = jCurrentTimeMillis;
        this.a.a.b.start = jCurrentTimeMillis;
        this.a.a.b.isReqSync = this.a.a.c();
        this.a.a.b.isReqMain = Looper.myLooper() == Looper.getMainLooper();
        try {
            this.a.a.b.netReqStart = Long.valueOf(this.a.a.a(RequestConstant.KEY_REQ_START)).longValue();
        } catch (Exception unused) {
        }
        String strA = this.a.a.a(RequestConstant.KEY_TRACE_ID);
        if (!TextUtils.isEmpty(strA)) {
            this.a.a.b.traceId = strA;
        }
        String strA2 = this.a.a.a(RequestConstant.KEY_REQ_PROCESS);
        this.a.a.b.process = strA2;
        this.a.a.b.pTraceId = this.a.a.a(RequestConstant.KEY_PARENT_TRACE_ID);
        ALog.e("anet.UnifiedRequestTask", "[traceId:" + strA + "]start", this.a.c, "bizId", this.a.a.a().getBizId(), "processFrom", strA2, "url", this.a.a.g());
        if (NetworkConfigCenter.isUrlInDegradeList(this.a.a.f())) {
            b bVar = new b(this.a);
            this.a.e = bVar;
            bVar.a = new anet.channel.request.b(ThreadPoolExecutorFactory.submitBackupTask(new l(this)), this.a.a.a().getSeq());
            c();
            return new d(this);
        }
        ThreadPoolExecutorFactory.submitPriorityTask(new m(this), ThreadPoolExecutorFactory.Priority.HIGH);
        return new d(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        this.a.f = ThreadPoolExecutorFactory.submitScheduledTask(new n(this), this.a.a.b(), TimeUnit.MILLISECONDS);
    }

    void b() {
        if (this.a.d.compareAndSet(false, true)) {
            ALog.e("anet.UnifiedRequestTask", "task cancelled", this.a.c, "URL", this.a.a.f().simpleUrlString());
            RequestStatistic requestStatistic = this.a.a.b;
            if (requestStatistic.isDone.compareAndSet(false, true)) {
                requestStatistic.ret = 2;
                requestStatistic.statusCode = ErrorConstant.ERROR_REQUEST_CANCEL;
                requestStatistic.msg = ErrorConstant.getErrMsg(ErrorConstant.ERROR_REQUEST_CANCEL);
                requestStatistic.rspEnd = System.currentTimeMillis();
                AppMonitor.getInstance().commitStat(new ExceptionStatistic(ErrorConstant.ERROR_REQUEST_CANCEL, null, requestStatistic, null));
                if (requestStatistic.recDataSize > OSSConstants.MIN_PART_SIZE_LIMIT) {
                    anet.channel.monitor.b.a().a(requestStatistic.sendStart, requestStatistic.rspEnd, requestStatistic.recDataSize);
                }
            }
            this.a.b();
            this.a.a();
            this.a.b.onFinish(new DefaultFinishEvent(ErrorConstant.ERROR_REQUEST_CANCEL, (String) null, this.a.a.a()));
        }
    }
}
