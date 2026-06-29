package io.dcloud.sdk.base.dcloud.p095k;

import android.content.Context;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.sdk.base.dcloud.C2630h;
import java.io.InputStream;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.k.a */
/* JADX INFO: loaded from: classes.dex */
public class RunnableC2633a implements Runnable {

    /* JADX INFO: renamed from: a */
    private a f7029a;

    /* JADX INFO: renamed from: b */
    private Context f7030b;

    /* JADX INFO: renamed from: c */
    private String f7031c;

    /* JADX INFO: renamed from: d */
    private String f7032d;

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.k.a$a */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo7279a(RunnableC2633a runnableC2633a);

        /* JADX INFO: renamed from: b */
        void mo7280b(RunnableC2633a runnableC2633a);
    }

    /* JADX INFO: renamed from: a */
    public Context m7339a() {
        return this.f7030b;
    }

    /* JADX INFO: renamed from: a */
    public void m7340a(Context context, String str, String str2) {
        this.f7030b = context;
        this.f7031c = str;
        this.f7032d = str2;
    }

    /* JADX INFO: renamed from: a */
    public void m7341a(a aVar) {
        this.f7029a = aVar;
    }

    /* JADX INFO: renamed from: b */
    public String m7342b() {
        return this.f7032d;
    }

    /* JADX INFO: renamed from: c */
    public String m7343c() {
        return this.f7031c;
    }

    @Override // java.lang.Runnable
    public void run() {
        InputStream inputStreamM6544a = C2476d.m6544a(this.f7031c, HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT, true, new String[1]);
        a aVar = this.f7029a;
        if (aVar != null) {
            if (inputStreamM6544a == null) {
                aVar.mo7279a(this);
            } else {
                C2630h.m7320a(inputStreamM6544a, this.f7032d);
                this.f7029a.mo7280b(this);
            }
        }
    }
}
