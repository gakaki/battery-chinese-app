package com.alibaba.sdk.android.emas;

import android.content.Context;
import android.os.Looper;
import com.alibaba.sdk.android.tbrest.SendService;
import com.alibaba.sdk.android.tbrest.request.BizRequest;
import com.alibaba.sdk.android.tbrest.request.UrlWrapper;
import com.alibaba.sdk.android.tbrest.utils.LogUtil;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.RejectedExecutionHandler;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: SendManager.java */
/* JADX INFO: loaded from: classes.dex */
public class j {
    private static final ThreadPoolExecutor a = new ThreadPoolExecutor(3, 3, 10, TimeUnit.SECONDS, new LinkedBlockingQueue(10), new a());

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private PreSendHandler f191a;
    private final EmasSender b;
    private final e mDiskCacheManager;
    private boolean d = false;
    private int f = 0;
    private final SendService mSendService = new SendService();

    public j(EmasSender emasSender, e eVar) {
        this.b = emasSender;
        this.mDiskCacheManager = eVar;
    }

    public void init(Context context, String str, String str2, String str3, String str4, String str5) {
        this.mSendService.init(context.getApplicationContext(), str, str2, str3, str4, str5);
    }

    public void setHost(String str) {
        this.mSendService.changeHost(str);
    }

    public void a(String str) {
        this.mSendService.appSecret = str;
    }

    public void openHttp(boolean z) {
        this.mSendService.openHttp = Boolean.valueOf(z);
    }

    public void a(PreSendHandler preSendHandler) {
        this.f191a = preSendHandler;
    }

    public void setUserNick(String str) {
        this.mSendService.userNick = str;
    }

    public void a(boolean z) {
        this.d = z;
    }

    public void a(int i) {
        if (i >= 10) {
            this.f = 9;
        } else {
            this.f = i;
        }
    }

    public void b(g gVar) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(gVar);
        a(arrayList);
    }

    public void a(List<g> list) {
        c(new f(list));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(f fVar) {
        a.execute(new b(fVar, this.d, this.f));
    }

    void e() {
        if (this.mDiskCacheManager != null && a.getQueue().isEmpty()) {
            new Thread(new Runnable() { // from class: com.alibaba.sdk.android.emas.j.1
                @Override // java.lang.Runnable
                public void run() {
                    f fVar;
                    j.this.mDiskCacheManager.clear();
                    if (j.a.getQueue().size() > j.this.f || (fVar = j.this.mDiskCacheManager.get()) == null) {
                        return;
                    }
                    j.this.c(fVar);
                }
            }).start();
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public SendService m96a() {
        return this.mSendService;
    }

    /* JADX INFO: compiled from: SendManager.java */
    private class b implements Runnable {
        private final f a;
        private final boolean d;
        private final int f;

        public b(f fVar, boolean z, int i) {
            this.a = fVar;
            this.d = z;
            this.f = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            List<g> listM91a;
            if (this.a.a() == d.DISK_CACHE) {
                LogUtil.d("SendManager send disk log, location:" + this.a.getLocation());
            }
            if (j.this.f191a != null) {
                listM91a = j.this.f191a.onHandlePreSend(this.a.m91a(), this.a.a());
            } else {
                listM91a = this.a.m91a();
            }
            if (listM91a != null && !listM91a.isEmpty()) {
                byte[] packRequest = null;
                try {
                    packRequest = BizRequest.getPackRequest(j.this.mSendService.context, j.this.mSendService, a(listM91a));
                } catch (Exception e) {
                    LogUtil.w("SendManager pack request failed", e);
                    if (j.this.mDiskCacheManager != null) {
                        j.this.mDiskCacheManager.b(this.a);
                    }
                }
                if (packRequest != null) {
                    if (!UrlWrapper.sendRequest(j.this.mSendService, j.this.mSendService.host, packRequest).isSuccess()) {
                        if (j.this.mDiskCacheManager != null) {
                            LogUtil.d("SendManager request failed. put into cache.");
                            j.this.mDiskCacheManager.add(this.a);
                            return;
                        } else {
                            LogUtil.d("SendManager request failed. do nothing.");
                            return;
                        }
                    }
                    d(this.a);
                    return;
                }
                LogUtil.d("SendManager pack requst is null.");
                d(this.a);
                return;
            }
            d(this.a);
        }

        private void d(f fVar) {
            if (j.this.mDiskCacheManager == null) {
                return;
            }
            if (fVar.a() == d.DISK_CACHE) {
                j.this.mDiskCacheManager.remove(fVar);
            }
            if (a()) {
                LogUtil.d("SendManager trying send disk cache.");
                f fVar2 = j.this.mDiskCacheManager.get();
                if (fVar2 != null) {
                    LogUtil.d("SendManager sending disk cache.");
                    j.this.c(fVar2);
                    return;
                } else {
                    LogUtil.d("SendManager disk cache is empty.");
                    return;
                }
            }
            LogUtil.d("SendManager finish send. background: " + j.this.b.isBackground() + ", queue size: " + j.a.getQueue().size() + ", limit: " + this.f);
        }

        private boolean a() {
            return (this.d || !j.this.b.isBackground()) && j.a.getQueue().size() <= this.f;
        }

        private boolean b() {
            return this.a.a() == d.DISK_CACHE;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public f m97b() {
            return this.a;
        }

        public void f() {
            if (j.this.mDiskCacheManager != null) {
                if (!b()) {
                    LogUtil.d("SendManager send queue fill, write into disk cache.");
                    Runnable runnable = new Runnable() { // from class: com.alibaba.sdk.android.emas.j.b.1
                        @Override // java.lang.Runnable
                        public void run() {
                            j.this.mDiskCacheManager.add(b.this.m97b());
                        }
                    };
                    if (Looper.myLooper() == Looper.getMainLooper()) {
                        new Thread(runnable).start();
                        return;
                    } else {
                        runnable.run();
                        return;
                    }
                }
                LogUtil.d("SendManager send queue fill, already in disk cache. do nothing.");
                return;
            }
            LogUtil.d("SendManager send queue fill, disk cache not open, discard.");
        }

        private Map<String, String> a(List<g> list) {
            HashMap map = new HashMap();
            for (g gVar : list) {
                StringBuilder sb = (StringBuilder) map.get(gVar.i);
                if (sb == null) {
                    map.put(gVar.i, new StringBuilder(gVar.h));
                } else {
                    sb.append((char) 1);
                    sb.append(gVar.h);
                }
            }
            HashMap map2 = new HashMap();
            for (Map.Entry entry : map.entrySet()) {
                map2.put(entry.getKey(), ((StringBuilder) entry.getValue()).toString());
            }
            return map2;
        }
    }

    /* JADX INFO: compiled from: SendManager.java */
    private static class a implements RejectedExecutionHandler {
        private a() {
        }

        @Override // java.util.concurrent.RejectedExecutionHandler
        public void rejectedExecution(Runnable runnable, ThreadPoolExecutor threadPoolExecutor) {
            if (runnable instanceof b) {
                ((b) runnable).f();
            }
        }
    }
}
