package cn.com.chinatelecom.account.api.c;

import android.net.Network;
import androidx.vectordrawable.graphics.drawable.PathInterpolatorCompat;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class g {
    public Network a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f234c;
    public String d;
    public boolean e;
    public boolean f;
    public String g;
    public String h;
    public Map<String, String> i;
    private int j;
    private int k;

    public static class a {
        private int a;
        private int b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private Network f235c;
        private int d;
        private String e;
        private String f;
        private boolean g;
        private boolean h;
        private String i;
        private String j;
        private Map<String, String> k;

        public a a(int i) {
            this.a = i;
            return this;
        }

        public a a(Network network) {
            this.f235c = network;
            return this;
        }

        public a a(String str) {
            this.e = str;
            return this;
        }

        public a a(boolean z) {
            this.g = z;
            return this;
        }

        public a a(boolean z, String str, String str2) {
            this.h = z;
            this.i = str;
            this.j = str2;
            return this;
        }

        public g a() {
            return new g(this);
        }

        public a b(int i) {
            this.b = i;
            return this;
        }

        public a b(String str) {
            this.f = str;
            return this;
        }
    }

    public g(a aVar) {
        this.j = aVar.a;
        this.k = aVar.b;
        this.a = aVar.f235c;
        this.b = aVar.d;
        this.f234c = aVar.e;
        this.d = aVar.f;
        this.e = aVar.g;
        this.f = aVar.h;
        this.g = aVar.i;
        this.h = aVar.j;
        this.i = aVar.k;
    }

    public int a() {
        int i = this.j;
        return i > 0 ? i : PathInterpolatorCompat.MAX_NUM_POINTS;
    }

    public int b() {
        int i = this.k;
        return i > 0 ? i : PathInterpolatorCompat.MAX_NUM_POINTS;
    }
}
