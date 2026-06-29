package io.dcloud.p;

import android.content.Context;
import com.facebook.imagepipeline.producers.HttpUrlConnectionNetworkFetcher;
import java.io.InputStream;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class y0 implements Runnable {
    private a a;
    private Context b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f814c;
    private String d;

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    public interface a {
        void a(y0 y0Var);

        void b(y0 y0Var);
    }

    public void a(Context context, String str, String str2) {
        this.b = context;
        this.f814c = str;
        this.d = str2;
    }

    public String b() {
        return this.d;
    }

    public String c() {
        return this.f814c;
    }

    @Override // java.lang.Runnable
    public void run() {
        InputStream inputStreamA = k3.a(this.f814c, HttpUrlConnectionNetworkFetcher.HTTP_DEFAULT_TIMEOUT, true, new String[1]);
        a aVar = this.a;
        if (aVar != null) {
            if (inputStreamA == null) {
                aVar.b(this);
            } else {
                v0.a(inputStreamA, this.d);
                this.a.a(this);
            }
        }
    }

    public void a(a aVar) {
        this.a = aVar;
    }

    public Context a() {
        return this.b;
    }
}
