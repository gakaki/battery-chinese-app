package com.xiaomi.push;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class dw {

    public static final class a extends e {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private boolean f697a;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        private boolean f698b;
        private boolean d;
        private boolean e;
        private int a = 0;

        /* JADX INFO: renamed from: c, reason: collision with other field name */
        private boolean f699c = false;
        private int b = 0;
        private boolean f = false;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private List<String> f696a = Collections.emptyList();
        private int c = -1;

        public static a a(byte[] bArr) {
            return (a) new a().a(bArr);
        }

        public static a b(b bVar) {
            return new a().a(bVar);
        }

        @Override // com.xiaomi.push.e
        public int a() {
            if (this.c < 0) {
                b();
            }
            return this.c;
        }

        public a a(int i) {
            this.f697a = true;
            this.a = i;
            return this;
        }

        @Override // com.xiaomi.push.e
        public a a(b bVar) throws d {
            while (true) {
                int iM322a = bVar.m322a();
                if (iM322a == 0) {
                    return this;
                }
                if (iM322a == 8) {
                    a(bVar.c());
                } else if (iM322a == 16) {
                    a(bVar.m328a());
                } else if (iM322a == 24) {
                    b(bVar.m331b());
                } else if (iM322a == 32) {
                    b(bVar.m328a());
                } else if (iM322a == 42) {
                    a(bVar.m325a());
                } else if (!a(bVar, iM322a)) {
                    return this;
                }
            }
        }

        public a a(String str) {
            if (str == null) {
                throw null;
            }
            if (this.f696a.isEmpty()) {
                this.f696a = new ArrayList();
            }
            this.f696a.add(str);
            return this;
        }

        public a a(boolean z) {
            this.f698b = true;
            this.f699c = z;
            return this;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public List<String> m424a() {
            return this.f696a;
        }

        @Override // com.xiaomi.push.e
        public void a(c cVar) {
            if (m425a()) {
                cVar.m379b(1, c());
            }
            if (m427c()) {
                cVar.m371a(2, m426b());
            }
            if (m428d()) {
                cVar.m366a(3, d());
            }
            if (f()) {
                cVar.m371a(4, m429e());
            }
            Iterator<String> it = m424a().iterator();
            while (it.hasNext()) {
                cVar.m370a(5, it.next());
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m425a() {
            return this.f697a;
        }

        @Override // com.xiaomi.push.e
        public int b() {
            int iA = 0;
            int iB = m425a() ? c.b(1, c()) + 0 : 0;
            if (m427c()) {
                iB += c.a(2, m426b());
            }
            if (m428d()) {
                iB += c.a(3, d());
            }
            if (f()) {
                iB += c.a(4, m429e());
            }
            Iterator<String> it = m424a().iterator();
            while (it.hasNext()) {
                iA += c.a(it.next());
            }
            int size = iB + iA + (m424a().size() * 1);
            this.c = size;
            return size;
        }

        public a b(int i) {
            this.d = true;
            this.b = i;
            return this;
        }

        public a b(boolean z) {
            this.e = true;
            this.f = z;
            return this;
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        public boolean m426b() {
            return this.f699c;
        }

        public int c() {
            return this.a;
        }

        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public boolean m427c() {
            return this.f698b;
        }

        public int d() {
            return this.b;
        }

        /* JADX INFO: renamed from: d, reason: collision with other method in class */
        public boolean m428d() {
            return this.d;
        }

        public int e() {
            return this.f696a.size();
        }

        /* JADX INFO: renamed from: e, reason: collision with other method in class */
        public boolean m429e() {
            return this.f;
        }

        public boolean f() {
            return this.e;
        }
    }
}
