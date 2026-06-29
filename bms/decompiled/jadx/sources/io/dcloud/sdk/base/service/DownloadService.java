package io.dcloud.sdk.base.service;

import android.app.Application;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import androidx.core.app.JobIntentService;
import io.dcloud.p058h.p059a.p061d.p062b.C2462b;
import io.dcloud.p058h.p059a.p064e.C2475c;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2498a;
import io.dcloud.sdk.base.entry.AdData;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import p025dc.squareup.okhttp3.Call;
import p025dc.squareup.okhttp3.Callback;
import p025dc.squareup.okhttp3.OkHttpClient;
import p025dc.squareup.okhttp3.Request;
import p025dc.squareup.okhttp3.Response;
import p025dc.squareup.okhttp3.ResponseBody;

/* JADX INFO: loaded from: classes2.dex */
public class DownloadService extends JobIntentService {

    /* JADX INFO: renamed from: a */
    private OkHttpClient f7067a = new OkHttpClient.Builder().build();

    /* JADX INFO: renamed from: b */
    private List<C2646b> f7068b = new ArrayList();

    /* JADX INFO: renamed from: c */
    private final Object f7069c = new Object();

    /* JADX INFO: renamed from: io.dcloud.sdk.base.service.DownloadService$a */
    class RunnableC2645a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Context f7070a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ AdData f7071b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ int f7072c;

        RunnableC2645a(Context context, AdData adData, int i) {
            this.f7070a = context;
            this.f7071b = adData;
            this.f7072c = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            C2462b.m6453a(this.f7070a, this.f7071b.m7374e(), this.f7071b.m7379j(), "", this.f7072c, this.f7071b.m7371c(), this.f7071b.m7368b(), this.f7071b.m7373d(), null);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.service.DownloadService$b */
    private class C2646b implements Callback {

        /* JADX INFO: renamed from: a */
        private AdData f7073a;

        /* JADX INFO: renamed from: b */
        private boolean f7074b = false;

        public C2646b(AdData adData) {
            this.f7073a = adData;
        }

        /* JADX INFO: renamed from: b */
        public Request m7401b() {
            return new Request.Builder().url(this.f7073a.m7381l()).build();
        }

        /* JADX INFO: renamed from: c */
        public boolean m7402c() {
            return this.f7074b;
        }

        /* JADX INFO: renamed from: a */
        public String m7400a() {
            AdData adData = this.f7073a;
            return adData != null ? adData.m7380k() : "";
        }

        @Override // p025dc.squareup.okhttp3.Callback
        public void onFailure(Call call, IOException iOException) {
            this.f7074b = true;
            DownloadService.m7397a(DownloadService.this.getApplicationContext(), this.f7073a, 32);
        }

        @Override // p025dc.squareup.okhttp3.Callback
        public void onResponse(Call call, Response response) throws IOException {
            this.f7074b = true;
            String str = DownloadService.this.getApplication().getExternalCacheDir() + C2498a.f6524b + System.currentTimeMillis() + C2498a.f6523a;
            ResponseBody responseBodyBody = response.body();
            if (responseBodyBody != null) {
                C2475c.m6543a(responseBodyBody.bytes(), 0, str);
                DownloadService.this.m7399a(str, this.f7073a);
            }
            DownloadService.m7397a(DownloadService.this.getApplicationContext(), this.f7073a, 30);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.service.DownloadService$c */
    private class C2647c extends BroadcastReceiver {

        /* JADX INFO: renamed from: a */
        private AdData f7076a;

        /* JADX INFO: renamed from: b */
        private Application f7077b;

        /* JADX INFO: renamed from: c */
        private long f7078c = System.currentTimeMillis();

        public C2647c(AdData adData, Application application) {
            this.f7076a = adData;
            this.f7077b = application;
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (TextUtils.equals(intent.getAction(), "android.intent.action.PACKAGE_ADDED")) {
                if (System.currentTimeMillis() - this.f7078c < 60000) {
                    DownloadService.m7397a(DownloadService.this.getApplicationContext(), this.f7076a, 31);
                }
                this.f7077b.unregisterReceiver(this);
            }
        }
    }

    @Override // androidx.core.app.JobIntentService, android.app.Service
    public void onCreate() {
        super.onCreate();
    }

    @Override // androidx.core.app.JobIntentService
    protected void onHandleWork(Intent intent) {
        synchronized (this.f7069c) {
            AdData adData = (AdData) intent.getParcelableExtra("data");
            for (C2646b c2646b : this.f7068b) {
                if (c2646b.m7400a().equals(adData.m7380k()) && !c2646b.m7402c()) {
                    return;
                }
            }
            C2646b c2646b2 = new C2646b(adData);
            this.f7068b.add(c2646b2);
            m7397a(getApplicationContext(), adData, 29);
            this.f7067a.newCall(c2646b2.m7401b()).enqueue(c2646b2);
            m7396a();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m7396a() {
        File[] fileArrListFiles;
        try {
            long jCurrentTimeMillis = System.currentTimeMillis() - 604800000;
            File file = new File(getApplication().getExternalCacheDir() + C2498a.f6524b);
            if (!file.isDirectory() || (fileArrListFiles = file.listFiles()) == null || fileArrListFiles.length <= 0) {
                return;
            }
            for (File file2 : fileArrListFiles) {
                if (file2.lastModified() < jCurrentTimeMillis) {
                    file2.delete();
                }
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7399a(String str, AdData adData) {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.PACKAGE_ADDED");
        intentFilter.addAction("android.intent.action.PACKAGE_REPLACED");
        intentFilter.addAction("android.intent.action.PACKAGE_REMOVED");
        intentFilter.addDataScheme("package");
        getApplication().registerReceiver(new C2647c(adData, getApplication()), intentFilter);
        try {
            Class.forName("io.dcloud.feature.pack.FileUtils").getDeclaredMethod("addFileToSystem", Context.class, String.class, String.class).invoke(null, getApplication(), getApplication().getPackageName() + ".dc.fileprovider", str);
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public static void m7397a(Context context, AdData adData, int i) {
        C2478f.m6557a().m6558a(new RunnableC2645a(context, adData, i));
    }
}
