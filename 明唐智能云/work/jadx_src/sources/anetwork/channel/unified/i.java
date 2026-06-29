package anetwork.channel.unified;

import android.support.v4.media.session.PlaybackStateCompat;
import anet.channel.RequestCb;
import anet.channel.appmonitor.AppMonitor;
import anet.channel.bytes.ByteArray;
import anet.channel.flow.FlowStat;
import anet.channel.flow.NetworkAnalysis;
import anet.channel.request.Request;
import anet.channel.statist.ExceptionStatistic;
import anet.channel.statist.RequestStatistic;
import anet.channel.status.NetworkStatusHelper;
import anet.channel.thread.ThreadPoolExecutorFactory;
import anet.channel.util.ALog;
import anet.channel.util.ErrorConstant;
import anet.channel.util.HttpConstant;
import anet.channel.util.HttpHelper;
import anet.channel.util.HttpUrl;
import anetwork.channel.aidl.DefaultFinishEvent;
import anetwork.channel.cache.Cache;
import anetwork.channel.config.NetworkConfigCenter;
import anetwork.channel.cookie.CookieManager;
import anetwork.channel.unified.e;
import com.ali.ha.fulltrace.upload.UploadManager;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;
import java.io.ByteArrayOutputStream;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
class i implements RequestCb {
    final /* synthetic */ Request a;
    final /* synthetic */ RequestStatistic b;
    final /* synthetic */ e c;

    i(e eVar, Request request, RequestStatistic requestStatistic) {
        this.c = eVar;
        this.a = request;
        this.b = requestStatistic;
    }

    @Override // anet.channel.RequestCb
    public void onResponseCode(int i, Map<String, List<String>> map) {
        String singleHeaderFieldByKey;
        if (this.c.h.get()) {
            return;
        }
        if (ALog.isPrintLog(2)) {
            ALog.i(e.TAG, "onResponseCode", this.a.getSeq(), "code", Integer.valueOf(i));
            ALog.i(e.TAG, "onResponseCode", this.a.getSeq(), "headers", map);
        }
        if (HttpHelper.checkRedirect(this.a, i) && (singleHeaderFieldByKey = HttpHelper.getSingleHeaderFieldByKey(map, "Location")) != null) {
            HttpUrl httpUrl = HttpUrl.parse(singleHeaderFieldByKey);
            if (httpUrl != null) {
                if (this.c.h.compareAndSet(false, true)) {
                    httpUrl.lockScheme();
                    this.c.a.a.a(httpUrl);
                    this.c.a.d = new AtomicBoolean();
                    this.c.a.e = new e(this.c.a, null, null);
                    this.b.recordRedirect(i, httpUrl.simpleUrlString());
                    this.b.locationUrl = singleHeaderFieldByKey;
                    ThreadPoolExecutorFactory.submitPriorityTask(this.c.a.e, ThreadPoolExecutorFactory.Priority.HIGH);
                    return;
                }
                return;
            }
            ALog.e(e.TAG, "redirect url is invalid!", this.a.getSeq(), "redirect url", singleHeaderFieldByKey);
        }
        try {
            this.c.a.a();
            CookieManager.setCookie(this.c.a.a.g(), map);
            this.c.i = HttpHelper.parseContentLength(map);
            String strG = this.c.a.a.g();
            if (this.c.c != null && i == 304) {
                this.c.c.responseHeaders.putAll(map);
                Cache.Entry entryA = anetwork.channel.cache.a.a(map);
                if (entryA != null && entryA.ttl > this.c.c.ttl) {
                    this.c.c.ttl = entryA.ttl;
                }
                this.c.a.b.onResponseCode(200, this.c.c.responseHeaders);
                this.c.a.b.onDataReceiveSize(1, this.c.c.data.length, ByteArray.wrap(this.c.c.data));
                long jCurrentTimeMillis = System.currentTimeMillis();
                this.c.b.put(strG, this.c.c);
                ALog.i(e.TAG, "update cache", this.c.a.c, "cost", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis), "key", strG);
                return;
            }
            if (this.c.b != null) {
                if ("no-store".equals(HttpHelper.getSingleHeaderFieldByKey(map, "Cache-Control"))) {
                    this.c.b.remove(strG);
                } else {
                    e eVar = this.c;
                    Cache.Entry entryA2 = anetwork.channel.cache.a.a(map);
                    eVar.c = entryA2;
                    if (entryA2 != null) {
                        HttpHelper.removeHeaderFiledByKey(map, "Cache-Control");
                        map.put("Cache-Control", Arrays.asList("no-store"));
                        this.c.d = new ByteArrayOutputStream(this.c.i != 0 ? this.c.i : 5120);
                    }
                }
            }
            map.put(HttpConstant.X_PROTOCOL, Arrays.asList(this.b.protocolType));
            if (!"open".equalsIgnoreCase(HttpHelper.getSingleHeaderFieldByKey(map, HttpConstant.STREAMING_PARSER)) && NetworkConfigCenter.isResponseBufferEnable() && this.c.i <= 131072) {
                this.c.m = new e.a(i, map);
            } else {
                this.c.a.b.onResponseCode(i, map);
                this.c.k = true;
            }
        } catch (Exception e) {
            ALog.w(e.TAG, "[onResponseCode] error.", this.c.a.c, e, new Object[0]);
        }
    }

    @Override // anet.channel.RequestCb
    public void onDataReceive(ByteArray byteArray, boolean z) {
        if (this.c.h.get()) {
            return;
        }
        if (this.c.j == 0) {
            ALog.i(e.TAG, "[onDataReceive] receive first data chunk!", this.c.a.c, new Object[0]);
        }
        if (z) {
            ALog.i(e.TAG, "[onDataReceive] receive last data chunk!", this.c.a.c, new Object[0]);
        }
        this.c.j++;
        try {
            if (this.c.m != null) {
                this.c.m.c.add(byteArray);
                if (this.b.recDataSize > PlaybackStateCompat.ACTION_PREPARE_FROM_URI || z) {
                    this.c.j = this.c.m.a(this.c.a.b, this.c.i);
                    this.c.k = true;
                    this.c.l = this.c.j > 1;
                    this.c.m = null;
                }
            } else {
                this.c.a.b.onDataReceiveSize(this.c.j, this.c.i, byteArray);
                this.c.l = true;
            }
            if (this.c.d != null) {
                this.c.d.write(byteArray.getBuffer(), 0, byteArray.getDataLength());
                if (z) {
                    String strG = this.c.a.a.g();
                    this.c.c.data = this.c.d.toByteArray();
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    this.c.b.put(strG, this.c.c);
                    ALog.i(e.TAG, "write cache", this.c.a.c, "cost", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis), UploadManager.SP.KEY_SIZE, Integer.valueOf(this.c.c.data.length), "key", strG);
                }
            }
        } catch (Exception e) {
            ALog.w(e.TAG, "[onDataReceive] error.", this.c.a.c, e, new Object[0]);
        }
    }

    @Override // anet.channel.RequestCb
    public void onFinish(int i, String str, RequestStatistic requestStatistic) {
        String strValueOf;
        DefaultFinishEvent defaultFinishEvent;
        if (this.c.h.getAndSet(true)) {
            return;
        }
        int i2 = 3;
        if (ALog.isPrintLog(2)) {
            ALog.i(e.TAG, "[onFinish]", this.c.a.c, "code", Integer.valueOf(i), "msg", str);
        }
        if (i < 0) {
            try {
                if (this.c.a.a.d()) {
                    if (!this.c.k && !this.c.l) {
                        ALog.e(e.TAG, "clear response buffer and retry", this.c.a.c, new Object[0]);
                        if (this.c.m != null) {
                            if (!this.c.m.c.isEmpty()) {
                                i2 = 4;
                            }
                            requestStatistic.roaming = i2;
                            this.c.m.a();
                            this.c.m = null;
                        }
                        if (this.c.a.a.a == 0) {
                            requestStatistic.firstProtocol = requestStatistic.protocolType;
                            requestStatistic.firstErrorCode = requestStatistic.tnetErrorCode != 0 ? requestStatistic.tnetErrorCode : i;
                        }
                        this.c.a.a.k();
                        this.c.a.d = new AtomicBoolean();
                        this.c.a.e = new e(this.c.a, this.c.b, this.c.c);
                        if (requestStatistic.tnetErrorCode != 0) {
                            strValueOf = i + HiAnalyticsConstant.REPORT_VAL_SEPARATOR + requestStatistic.protocolType + HiAnalyticsConstant.REPORT_VAL_SEPARATOR + requestStatistic.tnetErrorCode;
                            requestStatistic.tnetErrorCode = 0;
                        } else {
                            strValueOf = String.valueOf(i);
                        }
                        requestStatistic.appendErrorTrace(strValueOf);
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        requestStatistic.retryCostTime += jCurrentTimeMillis - requestStatistic.start;
                        requestStatistic.start = jCurrentTimeMillis;
                        ThreadPoolExecutorFactory.submitPriorityTask(this.c.a.e, ThreadPoolExecutorFactory.Priority.HIGH);
                        return;
                    }
                    requestStatistic.msg += ":回调后触发重试";
                    if (this.c.l) {
                        requestStatistic.roaming = 2;
                    } else if (this.c.k) {
                        requestStatistic.roaming = 1;
                    }
                    ALog.e(e.TAG, "Cannot retry request after onHeader/onDataReceived callback!", this.c.a.c, new Object[0]);
                }
            } catch (Exception unused) {
                return;
            }
        }
        if (this.c.m != null) {
            this.c.m.a(this.c.a.b, this.c.i);
        }
        this.c.a.a();
        requestStatistic.isDone.set(true);
        if (this.c.a.a.j() && requestStatistic.contentLength != 0 && requestStatistic.contentLength != requestStatistic.rspBodyDeflateSize) {
            requestStatistic.ret = 0;
            requestStatistic.statusCode = ErrorConstant.ERROR_DATA_LENGTH_NOT_MATCH;
            str = ErrorConstant.getErrMsg(ErrorConstant.ERROR_DATA_LENGTH_NOT_MATCH);
            requestStatistic.msg = str;
            ALog.e(e.TAG, "received data length not match with content-length", this.c.a.c, "content-length", Integer.valueOf(this.c.i), "recDataLength", Long.valueOf(requestStatistic.rspBodyDeflateSize));
            ExceptionStatistic exceptionStatistic = new ExceptionStatistic(ErrorConstant.ERROR_DATA_LENGTH_NOT_MATCH, str, "rt");
            exceptionStatistic.url = this.c.a.a.g();
            AppMonitor.getInstance().commitStat(exceptionStatistic);
            i = ErrorConstant.ERROR_DATA_LENGTH_NOT_MATCH;
        }
        if (i == 304 && this.c.c != null) {
            requestStatistic.protocolType = "cache";
            defaultFinishEvent = new DefaultFinishEvent(200, str, this.a);
        } else {
            defaultFinishEvent = new DefaultFinishEvent(i, str, this.a);
        }
        this.c.a.b.onFinish(defaultFinishEvent);
        if (i >= 0) {
            anet.channel.monitor.b.a().a(requestStatistic.sendStart, requestStatistic.rspEnd, requestStatistic.rspHeadDeflateSize + requestStatistic.rspBodyDeflateSize);
        } else {
            requestStatistic.netType = NetworkStatusHelper.getNetworkSubType();
        }
        NetworkAnalysis.getInstance().commitFlow(new FlowStat(this.c.e, requestStatistic));
    }
}
