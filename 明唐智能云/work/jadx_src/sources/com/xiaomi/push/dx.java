package com.xiaomi.push;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class dx {

    public static final class a extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f702a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f704b;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f706c;

        /* JADX INFO: renamed from: d, reason: collision with other field name */
        private boolean f708d;

        /* JADX INFO: renamed from: e, reason: collision with other field name */
        private boolean f710e;

        /* JADX INFO: renamed from: f, reason: collision with other field name */
        private boolean f711f;
        private boolean g;
        private boolean h;
        private boolean i;
        private boolean j;
        private boolean k;
        private int a = 0;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private long f700a = 0;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f701a = "";

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private String f703b = "";

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private String f705c = "";

        /* JADX INFO: renamed from: d, reason: collision with other field name */
        private String f707d = "";

        /* JADX INFO: renamed from: e, reason: collision with other field name */
        private String f709e = "";
        private int b = 1;
        private int c = 0;
        private int d = 0;
        private String f = "";
        private int e = -1;

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.e < 0) {
                b();
            }
            return this.e;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public long m430a() {
            return this.f700a;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public a m431a() {
            this.f711f = false;
            this.f707d = "";
            return this;
        }

        public a a(int i) {
            this.f702a = true;
            this.a = i;
            return this;
        }

        public a a(long j) {
            this.f704b = true;
            this.f700a = j;
            return this;
        }

        @Override // com.xiaomi.push.e
        public a a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                switch (iM322a) {
                    case 0:
                        return this;
                    case 8:
                        a(bVar.m331b());
                        break;
                    case 16:
                        a(bVar.m332b());
                        break;
                    case 26:
                        a(bVar.m325a());
                        break;
                    case 34:
                        b(bVar.m325a());
                        break;
                    case 42:
                        c(bVar.m325a());
                        break;
                    case 50:
                        d(bVar.m325a());
                        break;
                    case 58:
                        e(bVar.m325a());
                        break;
                    case 64:
                        b(bVar.m331b());
                        break;
                    case 72:
                        c(bVar.m331b());
                        break;
                    case 80:
                        d(bVar.m331b());
                        break;
                    case 90:
                        f(bVar.m325a());
                        break;
                    default:
                        if (!a(bVar, iM322a)) {
                            return this;
                        }
                        break;
                        break;
                }
            }
        }

        public a a(String str) {
            this.f706c = true;
            this.f701a = str;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m432a() {
            return this.f701a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m433a()) {
                cVar.m366a(1, c());
            }
            if (m435b()) {
                cVar.m380b(2, m430a());
            }
            if (m437c()) {
                cVar.m370a(3, m432a());
            }
            if (m439d()) {
                cVar.m370a(4, m434b());
            }
            if (m441e()) {
                cVar.m370a(5, m436c());
            }
            if (m443f()) {
                cVar.m370a(6, m438d());
            }
            if (g()) {
                cVar.m370a(7, m440e());
            }
            if (h()) {
                cVar.m366a(8, d());
            }
            if (i()) {
                cVar.m366a(9, e());
            }
            if (j()) {
                cVar.m366a(10, f());
            }
            if (k()) {
                cVar.m370a(11, m442f());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m433a() {
            return this.f702a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m433a() ? 0 + com.xiaomi.push.c.a(1, c()) : 0;
            if (m435b()) {
                iA += com.xiaomi.push.c.b(2, m430a());
            }
            if (m437c()) {
                iA += com.xiaomi.push.c.a(3, m432a());
            }
            if (m439d()) {
                iA += com.xiaomi.push.c.a(4, m434b());
            }
            if (m441e()) {
                iA += com.xiaomi.push.c.a(5, m436c());
            }
            if (m443f()) {
                iA += com.xiaomi.push.c.a(6, m438d());
            }
            if (g()) {
                iA += com.xiaomi.push.c.a(7, m440e());
            }
            if (h()) {
                iA += com.xiaomi.push.c.a(8, d());
            }
            if (i()) {
                iA += com.xiaomi.push.c.a(9, e());
            }
            if (j()) {
                iA += com.xiaomi.push.c.a(10, f());
            }
            if (k()) {
                iA += com.xiaomi.push.c.a(11, m442f());
            }
            this.e = iA;
            return iA;
        }

        public a b(int i) {
            this.h = true;
            this.b = i;
            return this;
        }

        public a b(String str) {
            this.f708d = true;
            this.f703b = str;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public String m434b() {
            return this.f703b;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m435b() {
            return this.f704b;
        }

        public int c() {
            return this.a;
        }

        public a c(int i) {
            this.i = true;
            this.c = i;
            return this;
        }

        public a c(String str) {
            this.f710e = true;
            this.f705c = str;
            return this;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public String m436c() {
            return this.f705c;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m437c() {
            return this.f706c;
        }

        public int d() {
            return this.b;
        }

        public a d(int i) {
            this.j = true;
            this.d = i;
            return this;
        }

        public a d(String str) {
            this.f711f = true;
            this.f707d = str;
            return this;
        }

        /* JADX INFO: renamed from: d, reason: collision with other method in class */
        public String m438d() {
            return this.f707d;
        }

        /* JADX INFO: renamed from: d, reason: collision with other method in class */
        public boolean m439d() {
            return this.f708d;
        }

        public int e() {
            return this.c;
        }

        public a e(String str) {
            this.g = true;
            this.f709e = str;
            return this;
        }

        /* JADX INFO: renamed from: e, reason: collision with other method in class */
        public String m440e() {
            return this.f709e;
        }

        /* JADX INFO: renamed from: e, reason: collision with other method in class */
        public boolean m441e() {
            return this.f710e;
        }

        public int f() {
            return this.d;
        }

        public a f(String str) {
            this.k = true;
            this.f = str;
            return this;
        }

        /* JADX INFO: renamed from: f, reason: collision with other method in class */
        public String m442f() {
            return this.f;
        }

        /* JADX INFO: renamed from: f, reason: collision with other method in class */
        public boolean m443f() {
            return this.f711f;
        }

        public boolean g() {
            return this.g;
        }

        public boolean h() {
            return this.h;
        }

        public boolean i() {
            return this.i;
        }

        public boolean j() {
            return this.j;
        }

        public boolean k() {
            return this.k;
        }
    }

    public static final class b extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f712a;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f714c;

        /* JADX INFO: renamed from: d, reason: collision with other field name */
        private boolean f715d;
        private boolean e;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f713b = false;
        private int a = 0;
        private int b = 0;
        private int c = 0;
        private int d = -1;

        public static b a(byte[] bArr) {
            return (b) new b().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.d < 0) {
                b();
            }
            return this.d;
        }

        public b a(int i) {
            this.f714c = true;
            this.a = i;
            return this;
        }

        @Override // com.xiaomi.push.e
        public b a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 8) {
                    a(bVar.m328a());
                } else if (iM322a == 24) {
                    a(bVar.m331b());
                } else if (iM322a == 32) {
                    b(bVar.m331b());
                } else if (iM322a == 40) {
                    c(bVar.m331b());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public b a(boolean z) {
            this.f712a = true;
            this.f713b = z;
            return this;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m445b()) {
                cVar.m371a(1, m444a());
            }
            if (m446c()) {
                cVar.m366a(3, c());
            }
            if (m447d()) {
                cVar.m366a(4, d());
            }
            if (m448e()) {
                cVar.m366a(5, e());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m444a() {
            return this.f713b;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m445b() ? 0 + com.xiaomi.push.c.a(1, m444a()) : 0;
            if (m446c()) {
                iA += com.xiaomi.push.c.a(3, c());
            }
            if (m447d()) {
                iA += com.xiaomi.push.c.a(4, d());
            }
            if (m448e()) {
                iA += com.xiaomi.push.c.a(5, e());
            }
            this.d = iA;
            return iA;
        }

        public b b(int i) {
            this.f715d = true;
            this.b = i;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m445b() {
            return this.f712a;
        }

        public int c() {
            return this.a;
        }

        public b c(int i) {
            this.e = true;
            this.c = i;
            return this;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m446c() {
            return this.f714c;
        }

        public int d() {
            return this.b;
        }

        /* JADX INFO: renamed from: d, reason: collision with other method in class */
        public boolean m447d() {
            return this.f715d;
        }

        public int e() {
            return this.c;
        }

        /* JADX INFO: renamed from: e, reason: collision with other method in class */
        public boolean m448e() {
            return this.e;
        }
    }

    public static final class c extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f717a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f718b;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f719c;

        /* JADX INFO: renamed from: d, reason: collision with other field name */
        private boolean f720d;

        /* JADX INFO: renamed from: e, reason: collision with other field name */
        private boolean f721e;

        /* JADX INFO: renamed from: f, reason: collision with other field name */
        private boolean f722f;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f716a = "";
        private String b = "";
        private String c = "";
        private String d = "";
        private String e = "";
        private String f = "";
        private int a = -1;

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.a < 0) {
                b();
            }
            return this.a;
        }

        @Override // com.xiaomi.push.e
        public c a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 10) {
                    a(bVar.m325a());
                } else if (iM322a == 18) {
                    b(bVar.m325a());
                } else if (iM322a == 26) {
                    c(bVar.m325a());
                } else if (iM322a == 34) {
                    d(bVar.m325a());
                } else if (iM322a == 42) {
                    e(bVar.m325a());
                } else if (iM322a == 50) {
                    f(bVar.m325a());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public c a(String str) {
            this.f717a = true;
            this.f716a = str;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m449a() {
            return this.f716a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m450a()) {
                cVar.m370a(1, m449a());
            }
            if (m452b()) {
                cVar.m370a(2, m451b());
            }
            if (m453c()) {
                cVar.m370a(3, c());
            }
            if (m454d()) {
                cVar.m370a(4, d());
            }
            if (m455e()) {
                cVar.m370a(5, e());
            }
            if (m456f()) {
                cVar.m370a(6, f());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m450a() {
            return this.f717a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m450a() ? 0 + com.xiaomi.push.c.a(1, m449a()) : 0;
            if (m452b()) {
                iA += com.xiaomi.push.c.a(2, m451b());
            }
            if (m453c()) {
                iA += com.xiaomi.push.c.a(3, c());
            }
            if (m454d()) {
                iA += com.xiaomi.push.c.a(4, d());
            }
            if (m455e()) {
                iA += com.xiaomi.push.c.a(5, e());
            }
            if (m456f()) {
                iA += com.xiaomi.push.c.a(6, f());
            }
            this.a = iA;
            return iA;
        }

        public c b(String str) {
            this.f718b = true;
            this.b = str;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public String m451b() {
            return this.b;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m452b() {
            return this.f718b;
        }

        public c c(String str) {
            this.f719c = true;
            this.c = str;
            return this;
        }

        public String c() {
            return this.c;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m453c() {
            return this.f719c;
        }

        public c d(String str) {
            this.f720d = true;
            this.d = str;
            return this;
        }

        public String d() {
            return this.d;
        }

        /* JADX INFO: renamed from: d, reason: collision with other method in class */
        public boolean m454d() {
            return this.f720d;
        }

        public c e(String str) {
            this.f721e = true;
            this.e = str;
            return this;
        }

        public String e() {
            return this.e;
        }

        /* JADX INFO: renamed from: e, reason: collision with other method in class */
        public boolean m455e() {
            return this.f721e;
        }

        public c f(String str) {
            this.f722f = true;
            this.f = str;
            return this;
        }

        public String f() {
            return this.f;
        }

        /* JADX INFO: renamed from: f, reason: collision with other method in class */
        public boolean m456f() {
            return this.f722f;
        }
    }

    public static final class d extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f724a;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f726c;
        private boolean d;
        private boolean e;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f725b = false;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f723a = "";
        private String b = "";
        private String c = "";
        private int a = -1;

        public static d a(byte[] bArr) {
            return (d) new d().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.a < 0) {
                b();
            }
            return this.a;
        }

        @Override // com.xiaomi.push.e
        public d a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 8) {
                    a(bVar.m328a());
                } else if (iM322a == 18) {
                    a(bVar.m325a());
                } else if (iM322a == 26) {
                    b(bVar.m325a());
                } else if (iM322a == 34) {
                    c(bVar.m325a());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public d a(String str) {
            this.f726c = true;
            this.f723a = str;
            return this;
        }

        public d a(boolean z) {
            this.f724a = true;
            this.f725b = z;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m457a() {
            return this.f723a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m460b()) {
                cVar.m371a(1, m458a());
            }
            if (m461c()) {
                cVar.m370a(2, m457a());
            }
            if (d()) {
                cVar.m370a(3, m459b());
            }
            if (e()) {
                cVar.m370a(4, c());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m458a() {
            return this.f725b;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m460b() ? 0 + com.xiaomi.push.c.a(1, m458a()) : 0;
            if (m461c()) {
                iA += com.xiaomi.push.c.a(2, m457a());
            }
            if (d()) {
                iA += com.xiaomi.push.c.a(3, m459b());
            }
            if (e()) {
                iA += com.xiaomi.push.c.a(4, c());
            }
            this.a = iA;
            return iA;
        }

        public d b(String str) {
            this.d = true;
            this.b = str;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public String m459b() {
            return this.b;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m460b() {
            return this.f724a;
        }

        public d c(String str) {
            this.e = true;
            this.c = str;
            return this;
        }

        public String c() {
            return this.c;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m461c() {
            return this.f726c;
        }

        public boolean d() {
            return this.d;
        }

        public boolean e() {
            return this.e;
        }
    }

    public static final class e extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f729a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f731b;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f733c;

        /* JADX INFO: renamed from: d, reason: collision with other field name */
        private boolean f735d;

        /* JADX INFO: renamed from: e, reason: collision with other field name */
        private boolean f736e;

        /* JADX INFO: renamed from: f, reason: collision with other field name */
        private boolean f737f;
        private boolean g;
        private boolean h;
        private boolean i;
        private boolean j;
        private int a = 0;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f728a = "";

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private String f730b = "";

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private String f732c = "";
        private int b = 0;

        /* JADX INFO: renamed from: d, reason: collision with other field name */
        private String f734d = "";
        private String e = "";
        private String f = "";

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private b f727a = null;
        private int c = 0;
        private int d = -1;

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.d < 0) {
                b();
            }
            return this.d;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public b m462a() {
            return this.f727a;
        }

        public e a(int i) {
            this.f729a = true;
            this.a = i;
            return this;
        }

        @Override // com.xiaomi.push.e
        public e a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                switch (iM322a) {
                    case 0:
                        return this;
                    case 8:
                        a(bVar.c());
                        break;
                    case 18:
                        a(bVar.m325a());
                        break;
                    case 26:
                        b(bVar.m325a());
                        break;
                    case 34:
                        c(bVar.m325a());
                        break;
                    case 40:
                        b(bVar.m331b());
                        break;
                    case 50:
                        d(bVar.m325a());
                        break;
                    case 58:
                        e(bVar.m325a());
                        break;
                    case 66:
                        f(bVar.m325a());
                        break;
                    case 74:
                        b bVar2 = new b();
                        bVar.a(bVar2);
                        a(bVar2);
                        break;
                    case 80:
                        c(bVar.m331b());
                        break;
                    default:
                        if (!a(bVar, iM322a)) {
                            return this;
                        }
                        break;
                        break;
                }
            }
        }

        public e a(b bVar) {
            if (bVar == null) {
                throw null;
            }
            this.i = true;
            this.f727a = bVar;
            return this;
        }

        public e a(String str) {
            this.f731b = true;
            this.f728a = str;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m463a() {
            return this.f728a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m464a()) {
                cVar.m379b(1, c());
            }
            if (m466b()) {
                cVar.m370a(2, m463a());
            }
            if (m468c()) {
                cVar.m370a(3, m465b());
            }
            if (m470d()) {
                cVar.m370a(4, m467c());
            }
            if (m472e()) {
                cVar.m366a(5, d());
            }
            if (m473f()) {
                cVar.m370a(6, m469d());
            }
            if (g()) {
                cVar.m370a(7, m471e());
            }
            if (h()) {
                cVar.m370a(8, f());
            }
            if (i()) {
                cVar.m369a(9, (com.xiaomi.push.e) m462a());
            }
            if (j()) {
                cVar.m366a(10, e());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m464a() {
            return this.f729a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iB = m464a() ? 0 + com.xiaomi.push.c.b(1, c()) : 0;
            if (m466b()) {
                iB += com.xiaomi.push.c.a(2, m463a());
            }
            if (m468c()) {
                iB += com.xiaomi.push.c.a(3, m465b());
            }
            if (m470d()) {
                iB += com.xiaomi.push.c.a(4, m467c());
            }
            if (m472e()) {
                iB += com.xiaomi.push.c.a(5, d());
            }
            if (m473f()) {
                iB += com.xiaomi.push.c.a(6, m469d());
            }
            if (g()) {
                iB += com.xiaomi.push.c.a(7, m471e());
            }
            if (h()) {
                iB += com.xiaomi.push.c.a(8, f());
            }
            if (i()) {
                iB += com.xiaomi.push.c.a(9, (com.xiaomi.push.e) m462a());
            }
            if (j()) {
                iB += com.xiaomi.push.c.a(10, e());
            }
            this.d = iB;
            return iB;
        }

        public e b(int i) {
            this.f736e = true;
            this.b = i;
            return this;
        }

        public e b(String str) {
            this.f733c = true;
            this.f730b = str;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public String m465b() {
            return this.f730b;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m466b() {
            return this.f731b;
        }

        public int c() {
            return this.a;
        }

        public e c(int i) {
            this.j = true;
            this.c = i;
            return this;
        }

        public e c(String str) {
            this.f735d = true;
            this.f732c = str;
            return this;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public String m467c() {
            return this.f732c;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m468c() {
            return this.f733c;
        }

        public int d() {
            return this.b;
        }

        public e d(String str) {
            this.f737f = true;
            this.f734d = str;
            return this;
        }

        /* JADX INFO: renamed from: d, reason: collision with other method in class */
        public String m469d() {
            return this.f734d;
        }

        /* JADX INFO: renamed from: d, reason: collision with other method in class */
        public boolean m470d() {
            return this.f735d;
        }

        public int e() {
            return this.c;
        }

        public e e(String str) {
            this.g = true;
            this.e = str;
            return this;
        }

        /* JADX INFO: renamed from: e, reason: collision with other method in class */
        public String m471e() {
            return this.e;
        }

        /* JADX INFO: renamed from: e, reason: collision with other method in class */
        public boolean m472e() {
            return this.f736e;
        }

        public e f(String str) {
            this.h = true;
            this.f = str;
            return this;
        }

        public String f() {
            return this.f;
        }

        /* JADX INFO: renamed from: f, reason: collision with other method in class */
        public boolean m473f() {
            return this.f737f;
        }

        public boolean g() {
            return this.g;
        }

        public boolean h() {
            return this.h;
        }

        public boolean i() {
            return this.i;
        }

        public boolean j() {
            return this.j;
        }
    }

    public static final class f extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f740a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f741b;
        private boolean c;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f739a = "";
        private String b = "";

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private b f738a = null;
        private int a = -1;

        public static f a(byte[] bArr) {
            return (f) new f().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.a < 0) {
                b();
            }
            return this.a;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public b m474a() {
            return this.f738a;
        }

        @Override // com.xiaomi.push.e
        public f a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 10) {
                    a(bVar.m325a());
                } else if (iM322a == 18) {
                    b(bVar.m325a());
                } else if (iM322a == 26) {
                    b bVar2 = new b();
                    bVar.a(bVar2);
                    a(bVar2);
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public f a(b bVar) {
            if (bVar == null) {
                throw null;
            }
            this.c = true;
            this.f738a = bVar;
            return this;
        }

        public f a(String str) {
            this.f740a = true;
            this.f739a = str;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m475a() {
            return this.f739a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m476a()) {
                cVar.m370a(1, m475a());
            }
            if (m478b()) {
                cVar.m370a(2, m477b());
            }
            if (c()) {
                cVar.m369a(3, (com.xiaomi.push.e) m474a());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m476a() {
            return this.f740a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m476a() ? 0 + com.xiaomi.push.c.a(1, m475a()) : 0;
            if (m478b()) {
                iA += com.xiaomi.push.c.a(2, m477b());
            }
            if (c()) {
                iA += com.xiaomi.push.c.a(3, (com.xiaomi.push.e) m474a());
            }
            this.a = iA;
            return iA;
        }

        public f b(String str) {
            this.f741b = true;
            this.b = str;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public String m477b() {
            return this.b;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m478b() {
            return this.f741b;
        }

        public boolean c() {
            return this.c;
        }
    }

    public static final class g extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f743a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f744b;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f745c;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f742a = "";
        private String b = "";
        private String c = "";
        private int a = -1;

        public static g a(byte[] bArr) {
            return (g) new g().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.a < 0) {
                b();
            }
            return this.a;
        }

        @Override // com.xiaomi.push.e
        public g a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 10) {
                    a(bVar.m325a());
                } else if (iM322a == 18) {
                    b(bVar.m325a());
                } else if (iM322a == 26) {
                    c(bVar.m325a());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public g a(String str) {
            this.f743a = true;
            this.f742a = str;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m479a() {
            return this.f742a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m480a()) {
                cVar.m370a(1, m479a());
            }
            if (m482b()) {
                cVar.m370a(2, m481b());
            }
            if (m483c()) {
                cVar.m370a(3, c());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m480a() {
            return this.f743a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m480a() ? 0 + com.xiaomi.push.c.a(1, m479a()) : 0;
            if (m482b()) {
                iA += com.xiaomi.push.c.a(2, m481b());
            }
            if (m483c()) {
                iA += com.xiaomi.push.c.a(3, c());
            }
            this.a = iA;
            return iA;
        }

        public g b(String str) {
            this.f744b = true;
            this.b = str;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public String m481b() {
            return this.b;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m482b() {
            return this.f744b;
        }

        public g c(String str) {
            this.f745c = true;
            this.c = str;
            return this;
        }

        public String c() {
            return this.c;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m483c() {
            return this.f745c;
        }
    }

    public static final class h extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f747a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f748b;
        private int a = 0;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f746a = "";
        private int b = -1;

        public static h a(byte[] bArr) {
            return (h) new h().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.b < 0) {
                b();
            }
            return this.b;
        }

        public h a(int i) {
            this.f747a = true;
            this.a = i;
            return this;
        }

        @Override // com.xiaomi.push.e
        public h a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 8) {
                    a(bVar.m331b());
                } else if (iM322a == 18) {
                    a(bVar.m325a());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public h a(String str) {
            this.f748b = true;
            this.f746a = str;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m484a() {
            return this.f746a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m485a()) {
                cVar.m366a(1, c());
            }
            if (m486b()) {
                cVar.m370a(2, m484a());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m485a() {
            return this.f747a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m485a() ? 0 + com.xiaomi.push.c.a(1, c()) : 0;
            if (m486b()) {
                iA += com.xiaomi.push.c.a(2, m484a());
            }
            this.b = iA;
            return iA;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m486b() {
            return this.f748b;
        }

        public int c() {
            return this.a;
        }
    }

    public static final class i extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f750a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private com.xiaomi.push.a f749a = com.xiaomi.push.a.a;
        private int a = -1;

        public static i a(byte[] bArr) {
            return (i) new i().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.a < 0) {
                b();
            }
            return this.a;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public com.xiaomi.push.a m487a() {
            return this.f749a;
        }

        public i a(com.xiaomi.push.a aVar) {
            this.f750a = true;
            this.f749a = aVar;
            return this;
        }

        @Override // com.xiaomi.push.e
        public i a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 10) {
                    a(bVar.m324a());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m488a()) {
                cVar.m368a(1, m487a());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m488a() {
            return this.f750a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m488a() ? 0 + com.xiaomi.push.c.a(1, m487a()) : 0;
            this.a = iA;
            return iA;
        }
    }

    public static final class j extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f753a;
        private boolean b;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private com.xiaomi.push.a f751a = com.xiaomi.push.a.a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private b f752a = null;
        private int a = -1;

        public static j a(byte[] bArr) {
            return (j) new j().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.a < 0) {
                b();
            }
            return this.a;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public com.xiaomi.push.a m489a() {
            return this.f751a;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public b m490a() {
            return this.f752a;
        }

        public j a(com.xiaomi.push.a aVar) {
            this.f753a = true;
            this.f751a = aVar;
            return this;
        }

        @Override // com.xiaomi.push.e
        public j a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 10) {
                    a(bVar.m324a());
                } else if (iM322a == 18) {
                    b bVar2 = new b();
                    bVar.a(bVar2);
                    a(bVar2);
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public j a(b bVar) {
            if (bVar == null) {
                throw null;
            }
            this.b = true;
            this.f752a = bVar;
            return this;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m491a()) {
                cVar.m368a(1, m489a());
            }
            if (m492b()) {
                cVar.m369a(2, (com.xiaomi.push.e) m490a());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m491a() {
            return this.f753a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m491a() ? 0 + com.xiaomi.push.c.a(1, m489a()) : 0;
            if (m492b()) {
                iA += com.xiaomi.push.c.a(2, (com.xiaomi.push.e) m490a());
            }
            this.a = iA;
            return iA;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m492b() {
            return this.b;
        }
    }

    public static final class k extends com.xiaomi.push.e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f756a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f759b;
        private boolean c;
        private boolean d;
        private boolean e;
        private boolean g;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private String f755a = "";

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private String f758b = "";

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private long f754a = 0;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private long f757b = 0;
        private boolean f = false;
        private int a = 0;
        private int b = -1;

        public static k a(byte[] bArr) {
            return (k) new k().a(bArr);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.b < 0) {
                b();
            }
            return this.b;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public long m493a() {
            return this.f754a;
        }

        public k a(int i) {
            this.g = true;
            this.a = i;
            return this;
        }

        public k a(long j) {
            this.c = true;
            this.f754a = j;
            return this;
        }

        @Override // com.xiaomi.push.e
        public k a(com.xiaomi.push.b bVar) throws com.xiaomi.push.d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 10) {
                    a(bVar.m325a());
                } else if (iM322a == 18) {
                    b(bVar.m325a());
                } else if (iM322a == 24) {
                    a(bVar.m323a());
                } else if (iM322a == 32) {
                    b(bVar.m323a());
                } else if (iM322a == 40) {
                    a(bVar.m328a());
                } else if (iM322a == 48) {
                    a(bVar.m331b());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public k a(String str) {
            this.f756a = true;
            this.f755a = str;
            return this;
        }

        public k a(boolean z) {
            this.e = true;
            this.f = z;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public String m494a() {
            return this.f755a;
        }

        @Override // com.xiaomi.push.e
        public void a(com.xiaomi.push.c cVar) throws IOException {
            if (m495a()) {
                cVar.m370a(1, m494a());
            }
            if (m498b()) {
                cVar.m370a(2, m497b());
            }
            if (m499c()) {
                cVar.m367a(3, m493a());
            }
            if (d()) {
                cVar.m367a(4, m496b());
            }
            if (f()) {
                cVar.m371a(5, e());
            }
            if (g()) {
                cVar.m366a(6, c());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m495a() {
            return this.f756a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = m495a() ? 0 + com.xiaomi.push.c.a(1, m494a()) : 0;
            if (m498b()) {
                iA += com.xiaomi.push.c.a(2, m497b());
            }
            if (m499c()) {
                iA += com.xiaomi.push.c.a(3, m493a());
            }
            if (d()) {
                iA += com.xiaomi.push.c.a(4, m496b());
            }
            if (f()) {
                iA += com.xiaomi.push.c.a(5, e());
            }
            if (g()) {
                iA += com.xiaomi.push.c.a(6, c());
            }
            this.b = iA;
            return iA;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public long m496b() {
            return this.f757b;
        }

        public k b(long j) {
            this.d = true;
            this.f757b = j;
            return this;
        }

        public k b(String str) {
            this.f759b = true;
            this.f758b = str;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public String m497b() {
            return this.f758b;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m498b() {
            return this.f759b;
        }

        public int c() {
            return this.a;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m499c() {
            return this.c;
        }

        public boolean d() {
            return this.d;
        }

        public boolean e() {
            return this.f;
        }

        public boolean f() {
            return this.e;
        }

        public boolean g() {
            return this.g;
        }
    }
}
