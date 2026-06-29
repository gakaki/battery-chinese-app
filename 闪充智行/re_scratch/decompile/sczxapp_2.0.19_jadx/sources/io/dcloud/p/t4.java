package io.dcloud.p;

import com.taobao.weex.el.parse.Operators;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class t4 {
    private int a;
    private int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f797c;
    private String d;
    private int e;
    private int f;
    private int g;
    private boolean h;
    private int i;
    private int j;
    private boolean k;
    private int l;
    private String m;
    private String n;
    private int o;
    private boolean p;
    private JSONObject q;
    private int r;
    private boolean s;
    private int t;

    /* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
    public static final class b {
        private int a;
        private int b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f798c;
        private String d;
        private int e;
        private int f;
        private int g;
        private boolean h;
        private int i;
        private int j;
        private int k;
        private String l;
        private String m;
        private int n;
        private boolean o;
        private JSONObject p;
        private int q;
        private int r;
        private boolean s = true;

        public b a(String str) {
            this.l = str;
            return this;
        }

        public b b(int i) {
            this.j = i;
            return this;
        }

        public b c(String str) {
            this.d = str;
            return this;
        }

        public b d(String str) {
            this.f798c = str;
            return this;
        }

        public b e(int i) {
            this.r = i;
            return this;
        }

        public b f(int i) {
            this.a = i;
            return this;
        }

        public b g(int i) {
            this.f = i;
            return this;
        }

        public b h(int i) {
            this.n = i;
            return this;
        }

        public b i(int i) {
            this.b = i;
            return this;
        }

        public b j(int i) {
            this.i = i;
            return this;
        }

        public b k(int i) {
            this.e = i;
            return this;
        }

        public b a(boolean z) {
            this.o = z;
            return this;
        }

        public b b(String str) {
            this.m = str;
            return this;
        }

        public b c(int i) {
            this.g = i;
            return this;
        }

        public b d(int i) {
            this.k = i;
            return this;
        }

        public b a(JSONObject jSONObject) {
            this.p = jSONObject;
            return this;
        }

        public b b(boolean z) {
            this.s = z;
            return this;
        }

        public b c(boolean z) {
            this.h = z;
            return this;
        }

        public b a(int i) {
            this.q = i;
            return this;
        }

        public t4 a() {
            return new t4(this);
        }
    }

    public void a(int i) {
        this.b = i;
    }

    public int b() {
        return this.j;
    }

    public int c() {
        return this.g;
    }

    public int d() {
        return this.l;
    }

    public int e() {
        return this.t;
    }

    public int f() {
        return this.a;
    }

    public int g() {
        return this.f;
    }

    public String h() {
        return this.m;
    }

    public int i() {
        return this.o;
    }

    public JSONObject j() {
        return this.q;
    }

    public String k() {
        return this.n;
    }

    public String l() {
        return this.d;
    }

    public int m() {
        return this.b;
    }

    public String n() {
        return this.f797c;
    }

    public int o() {
        return this.i;
    }

    public int p() {
        return this.e;
    }

    public boolean q() {
        return this.p;
    }

    public boolean r() {
        return this.s;
    }

    public boolean s() {
        return this.k;
    }

    public boolean t() {
        return this.h;
    }

    public String toString() {
        return "cfg{level=" + this.a + ", ss=" + this.b + ", sid='" + this.f797c + "', p='" + this.d + "', w=" + this.e + ", m=" + this.f + ", cpm=" + this.g + ", bdt=" + this.h + ", sto=" + this.i + ", type=" + this.j + Operators.BLOCK_END;
    }

    private t4(b bVar) {
        this.k = false;
        this.o = -1;
        this.p = false;
        this.s = true;
        this.t = 1;
        this.a = bVar.a;
        this.b = bVar.b;
        this.f797c = bVar.f798c;
        this.d = bVar.d;
        this.e = bVar.e;
        this.f = bVar.f;
        this.g = bVar.g;
        this.h = bVar.h;
        this.i = bVar.i;
        this.j = bVar.j;
        this.k = this.e > 0 || this.f > 0;
        this.l = bVar.k;
        this.m = bVar.l;
        this.n = bVar.m;
        this.o = bVar.n;
        this.p = bVar.o;
        this.q = bVar.p;
        this.r = bVar.q;
        this.t = bVar.r;
        this.s = bVar.s;
    }

    public int a() {
        return this.r;
    }
}
