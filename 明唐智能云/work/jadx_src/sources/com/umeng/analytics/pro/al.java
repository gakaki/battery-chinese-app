package com.umeng.analytics.pro;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import java.nio.ByteBuffer;
import java.util.BitSet;
import java.util.Collections;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: UMEnvelope.java */
/* JADX INFO: loaded from: classes2.dex */
public class al implements at<al, e>, Serializable, Cloneable {
    private static final int A = 2;
    private static final int B = 3;
    public static final Map<e, bf> k;
    private static final long l = 420342210744516016L;
    private static final bx m = new bx("UMEnvelope");
    private static final bn n = new bn("version", (byte) 11, 1);
    private static final bn o = new bn("address", (byte) 11, 2);
    private static final bn p = new bn("signature", (byte) 11, 3);
    private static final bn q = new bn("serial_num", (byte) 8, 4);
    private static final bn r = new bn("ts_secs", (byte) 8, 5);
    private static final bn s = new bn("length", (byte) 8, 6);
    private static final bn t = new bn("entity", (byte) 11, 7);
    private static final bn u = new bn("guid", (byte) 11, 8);
    private static final bn v = new bn("checksum", (byte) 11, 9);
    private static final bn w = new bn("codex", (byte) 8, 10);
    private static final Map<Class<? extends ca>, cb> x;
    private static final int y = 0;
    private static final int z = 1;
    private byte C;
    private e[] D;
    public String a;
    public String b;
    public String c;
    public int d;
    public int e;
    public int f;
    public ByteBuffer g;
    public String h;
    public String i;
    public int j;

    static {
        HashMap map = new HashMap();
        x = map;
        map.put(cc.class, new b());
        x.put(cd.class, new d());
        EnumMap enumMap = new EnumMap(e.class);
        enumMap.put(e.VERSION, new bf("version", (byte) 1, new bg((byte) 11)));
        enumMap.put(e.ADDRESS, new bf("address", (byte) 1, new bg((byte) 11)));
        enumMap.put(e.SIGNATURE, new bf("signature", (byte) 1, new bg((byte) 11)));
        enumMap.put(e.SERIAL_NUM, new bf("serial_num", (byte) 1, new bg((byte) 8)));
        enumMap.put(e.TS_SECS, new bf("ts_secs", (byte) 1, new bg((byte) 8)));
        enumMap.put(e.LENGTH, new bf("length", (byte) 1, new bg((byte) 8)));
        enumMap.put(e.ENTITY, new bf("entity", (byte) 1, new bg((byte) 11, true)));
        enumMap.put(e.GUID, new bf("guid", (byte) 1, new bg((byte) 11)));
        enumMap.put(e.CHECKSUM, new bf("checksum", (byte) 1, new bg((byte) 11)));
        enumMap.put(e.CODEX, new bf("codex", (byte) 2, new bg((byte) 8)));
        Map<e, bf> mapUnmodifiableMap = Collections.unmodifiableMap(enumMap);
        k = mapUnmodifiableMap;
        bf.a(al.class, mapUnmodifiableMap);
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    public enum e implements ba {
        VERSION(1, "version"),
        ADDRESS(2, "address"),
        SIGNATURE(3, "signature"),
        SERIAL_NUM(4, "serial_num"),
        TS_SECS(5, "ts_secs"),
        LENGTH(6, "length"),
        ENTITY(7, "entity"),
        GUID(8, "guid"),
        CHECKSUM(9, "checksum"),
        CODEX(10, "codex");

        private static final Map<String, e> k = new HashMap();
        private final short l;
        private final String m;

        static {
            for (e eVar : EnumSet.allOf(e.class)) {
                k.put(eVar.b(), eVar);
            }
        }

        public static e a(int i) {
            switch (i) {
                case 1:
                    return VERSION;
                case 2:
                    return ADDRESS;
                case 3:
                    return SIGNATURE;
                case 4:
                    return SERIAL_NUM;
                case 5:
                    return TS_SECS;
                case 6:
                    return LENGTH;
                case 7:
                    return ENTITY;
                case 8:
                    return GUID;
                case 9:
                    return CHECKSUM;
                case 10:
                    return CODEX;
                default:
                    return null;
            }
        }

        public static e b(int i) {
            e eVarA = a(i);
            if (eVarA != null) {
                return eVarA;
            }
            throw new IllegalArgumentException("Field " + i + " doesn't exist!");
        }

        public static e a(String str) {
            return k.get(str);
        }

        e(short s, String str) {
            this.l = s;
            this.m = str;
        }

        @Override // com.umeng.analytics.pro.ba
        public short a() {
            return this.l;
        }

        @Override // com.umeng.analytics.pro.ba
        public String b() {
            return this.m;
        }
    }

    public al() {
        this.C = (byte) 0;
        this.D = new e[]{e.CODEX};
    }

    public al(String str, String str2, String str3, int i, int i2, int i3, ByteBuffer byteBuffer, String str4, String str5) {
        this();
        this.a = str;
        this.b = str2;
        this.c = str3;
        this.d = i;
        d(true);
        this.e = i2;
        e(true);
        this.f = i3;
        f(true);
        this.g = byteBuffer;
        this.h = str4;
        this.i = str5;
    }

    public al(al alVar) {
        this.C = (byte) 0;
        this.D = new e[]{e.CODEX};
        this.C = alVar.C;
        if (alVar.d()) {
            this.a = alVar.a;
        }
        if (alVar.g()) {
            this.b = alVar.b;
        }
        if (alVar.j()) {
            this.c = alVar.c;
        }
        this.d = alVar.d;
        this.e = alVar.e;
        this.f = alVar.f;
        if (alVar.w()) {
            this.g = au.d(alVar.g);
        }
        if (alVar.z()) {
            this.h = alVar.h;
        }
        if (alVar.C()) {
            this.i = alVar.i;
        }
        this.j = alVar.j;
    }

    @Override // com.umeng.analytics.pro.at
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public al deepCopy() {
        return new al(this);
    }

    @Override // com.umeng.analytics.pro.at
    public void clear() {
        this.a = null;
        this.b = null;
        this.c = null;
        d(false);
        this.d = 0;
        e(false);
        this.e = 0;
        f(false);
        this.f = 0;
        this.g = null;
        this.h = null;
        this.i = null;
        j(false);
        this.j = 0;
    }

    public String b() {
        return this.a;
    }

    public al a(String str) {
        this.a = str;
        return this;
    }

    public void c() {
        this.a = null;
    }

    public boolean d() {
        return this.a != null;
    }

    public void a(boolean z2) {
        if (z2) {
            return;
        }
        this.a = null;
    }

    public String e() {
        return this.b;
    }

    public al b(String str) {
        this.b = str;
        return this;
    }

    public void f() {
        this.b = null;
    }

    public boolean g() {
        return this.b != null;
    }

    public void b(boolean z2) {
        if (z2) {
            return;
        }
        this.b = null;
    }

    public String h() {
        return this.c;
    }

    public al c(String str) {
        this.c = str;
        return this;
    }

    public void i() {
        this.c = null;
    }

    public boolean j() {
        return this.c != null;
    }

    public void c(boolean z2) {
        if (z2) {
            return;
        }
        this.c = null;
    }

    public int k() {
        return this.d;
    }

    public al a(int i) {
        this.d = i;
        d(true);
        return this;
    }

    public void l() {
        this.C = aq.b(this.C, 0);
    }

    public boolean m() {
        return aq.a(this.C, 0);
    }

    public void d(boolean z2) {
        this.C = aq.a(this.C, 0, z2);
    }

    public int n() {
        return this.e;
    }

    public al b(int i) {
        this.e = i;
        e(true);
        return this;
    }

    public void o() {
        this.C = aq.b(this.C, 1);
    }

    public boolean p() {
        return aq.a(this.C, 1);
    }

    public void e(boolean z2) {
        this.C = aq.a(this.C, 1, z2);
    }

    public int q() {
        return this.f;
    }

    public al c(int i) {
        this.f = i;
        f(true);
        return this;
    }

    public void r() {
        this.C = aq.b(this.C, 2);
    }

    public boolean s() {
        return aq.a(this.C, 2);
    }

    public void f(boolean z2) {
        this.C = aq.a(this.C, 2, z2);
    }

    public byte[] t() {
        a(au.c(this.g));
        ByteBuffer byteBuffer = this.g;
        if (byteBuffer == null) {
            return null;
        }
        return byteBuffer.array();
    }

    public ByteBuffer u() {
        return this.g;
    }

    public al a(byte[] bArr) {
        a(bArr == null ? (ByteBuffer) null : ByteBuffer.wrap(bArr));
        return this;
    }

    public al a(ByteBuffer byteBuffer) {
        this.g = byteBuffer;
        return this;
    }

    public void v() {
        this.g = null;
    }

    public boolean w() {
        return this.g != null;
    }

    public void g(boolean z2) {
        if (z2) {
            return;
        }
        this.g = null;
    }

    public String x() {
        return this.h;
    }

    public al d(String str) {
        this.h = str;
        return this;
    }

    public void y() {
        this.h = null;
    }

    public boolean z() {
        return this.h != null;
    }

    public void h(boolean z2) {
        if (z2) {
            return;
        }
        this.h = null;
    }

    public String A() {
        return this.i;
    }

    public al e(String str) {
        this.i = str;
        return this;
    }

    public void B() {
        this.i = null;
    }

    public boolean C() {
        return this.i != null;
    }

    public void i(boolean z2) {
        if (z2) {
            return;
        }
        this.i = null;
    }

    public int D() {
        return this.j;
    }

    public al d(int i) {
        this.j = i;
        j(true);
        return this;
    }

    public void E() {
        this.C = aq.b(this.C, 3);
    }

    public boolean F() {
        return aq.a(this.C, 3);
    }

    public void j(boolean z2) {
        this.C = aq.a(this.C, 3, z2);
    }

    @Override // com.umeng.analytics.pro.at
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public e fieldForId(int i) {
        return e.a(i);
    }

    @Override // com.umeng.analytics.pro.at
    public void read(bs bsVar) throws az {
        x.get(bsVar.D()).b().b(bsVar, this);
    }

    @Override // com.umeng.analytics.pro.at
    public void write(bs bsVar) throws az {
        x.get(bsVar.D()).b().a(bsVar, this);
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("UMEnvelope(");
        sb.append("version:");
        String str = this.a;
        if (str == null) {
            sb.append("null");
        } else {
            sb.append(str);
        }
        sb.append(", ");
        sb.append("address:");
        String str2 = this.b;
        if (str2 == null) {
            sb.append("null");
        } else {
            sb.append(str2);
        }
        sb.append(", ");
        sb.append("signature:");
        String str3 = this.c;
        if (str3 == null) {
            sb.append("null");
        } else {
            sb.append(str3);
        }
        sb.append(", ");
        sb.append("serial_num:");
        sb.append(this.d);
        sb.append(", ");
        sb.append("ts_secs:");
        sb.append(this.e);
        sb.append(", ");
        sb.append("length:");
        sb.append(this.f);
        sb.append(", ");
        sb.append("entity:");
        ByteBuffer byteBuffer = this.g;
        if (byteBuffer == null) {
            sb.append("null");
        } else {
            au.a(byteBuffer, sb);
        }
        sb.append(", ");
        sb.append("guid:");
        String str4 = this.h;
        if (str4 == null) {
            sb.append("null");
        } else {
            sb.append(str4);
        }
        sb.append(", ");
        sb.append("checksum:");
        String str5 = this.i;
        if (str5 == null) {
            sb.append("null");
        } else {
            sb.append(str5);
        }
        if (F()) {
            sb.append(", ");
            sb.append("codex:");
            sb.append(this.j);
        }
        sb.append(")");
        return sb.toString();
    }

    public void G() throws az {
        if (this.a == null) {
            throw new bt("Required field 'version' was not present! Struct: " + toString());
        }
        if (this.b == null) {
            throw new bt("Required field 'address' was not present! Struct: " + toString());
        }
        if (this.c == null) {
            throw new bt("Required field 'signature' was not present! Struct: " + toString());
        }
        if (this.g == null) {
            throw new bt("Required field 'entity' was not present! Struct: " + toString());
        }
        if (this.h == null) {
            throw new bt("Required field 'guid' was not present! Struct: " + toString());
        }
        if (this.i != null) {
            return;
        }
        throw new bt("Required field 'checksum' was not present! Struct: " + toString());
    }

    private void a(ObjectOutputStream objectOutputStream) throws IOException {
        try {
            write(new bm(new ce(objectOutputStream)));
        } catch (az e2) {
            throw new IOException(e2.getMessage());
        }
    }

    private void a(ObjectInputStream objectInputStream) throws IOException, ClassNotFoundException {
        try {
            this.C = (byte) 0;
            read(new bm(new ce(objectInputStream)));
        } catch (az e2) {
            throw new IOException(e2.getMessage());
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class b implements cb {
        private b() {
        }

        @Override // com.umeng.analytics.pro.cb
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public a b() {
            return new a();
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class a extends cc<al> {
        private a() {
        }

        @Override // com.umeng.analytics.pro.ca
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void b(bs bsVar, al alVar) throws az {
            bsVar.j();
            while (true) {
                bn bnVarL = bsVar.l();
                if (bnVarL.b != 0) {
                    switch (bnVarL.c) {
                        case 1:
                            if (bnVarL.b == 11) {
                                alVar.a = bsVar.z();
                                alVar.a(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 2:
                            if (bnVarL.b == 11) {
                                alVar.b = bsVar.z();
                                alVar.b(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 3:
                            if (bnVarL.b == 11) {
                                alVar.c = bsVar.z();
                                alVar.c(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 4:
                            if (bnVarL.b == 8) {
                                alVar.d = bsVar.w();
                                alVar.d(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 5:
                            if (bnVarL.b == 8) {
                                alVar.e = bsVar.w();
                                alVar.e(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 6:
                            if (bnVarL.b == 8) {
                                alVar.f = bsVar.w();
                                alVar.f(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 7:
                            if (bnVarL.b == 11) {
                                alVar.g = bsVar.A();
                                alVar.g(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 8:
                            if (bnVarL.b == 11) {
                                alVar.h = bsVar.z();
                                alVar.h(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 9:
                            if (bnVarL.b == 11) {
                                alVar.i = bsVar.z();
                                alVar.i(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        case 10:
                            if (bnVarL.b == 8) {
                                alVar.j = bsVar.w();
                                alVar.j(true);
                            } else {
                                bv.a(bsVar, bnVarL.b);
                            }
                            break;
                        default:
                            bv.a(bsVar, bnVarL.b);
                            break;
                    }
                    bsVar.m();
                } else {
                    bsVar.k();
                    if (!alVar.m()) {
                        throw new bt("Required field 'serial_num' was not found in serialized data! Struct: " + toString());
                    }
                    if (!alVar.p()) {
                        throw new bt("Required field 'ts_secs' was not found in serialized data! Struct: " + toString());
                    }
                    if (!alVar.s()) {
                        throw new bt("Required field 'length' was not found in serialized data! Struct: " + toString());
                    }
                    alVar.G();
                    return;
                }
            }
        }

        @Override // com.umeng.analytics.pro.ca
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(bs bsVar, al alVar) throws az {
            alVar.G();
            bsVar.a(al.m);
            if (alVar.a != null) {
                bsVar.a(al.n);
                bsVar.a(alVar.a);
                bsVar.c();
            }
            if (alVar.b != null) {
                bsVar.a(al.o);
                bsVar.a(alVar.b);
                bsVar.c();
            }
            if (alVar.c != null) {
                bsVar.a(al.p);
                bsVar.a(alVar.c);
                bsVar.c();
            }
            bsVar.a(al.q);
            bsVar.a(alVar.d);
            bsVar.c();
            bsVar.a(al.r);
            bsVar.a(alVar.e);
            bsVar.c();
            bsVar.a(al.s);
            bsVar.a(alVar.f);
            bsVar.c();
            if (alVar.g != null) {
                bsVar.a(al.t);
                bsVar.a(alVar.g);
                bsVar.c();
            }
            if (alVar.h != null) {
                bsVar.a(al.u);
                bsVar.a(alVar.h);
                bsVar.c();
            }
            if (alVar.i != null) {
                bsVar.a(al.v);
                bsVar.a(alVar.i);
                bsVar.c();
            }
            if (alVar.F()) {
                bsVar.a(al.w);
                bsVar.a(alVar.j);
                bsVar.c();
            }
            bsVar.d();
            bsVar.b();
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class d implements cb {
        private d() {
        }

        @Override // com.umeng.analytics.pro.cb
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public c b() {
            return new c();
        }
    }

    /* JADX INFO: compiled from: UMEnvelope.java */
    private static class c extends cd<al> {
        private c() {
        }

        @Override // com.umeng.analytics.pro.ca
        public void a(bs bsVar, al alVar) throws az {
            by byVar = (by) bsVar;
            byVar.a(alVar.a);
            byVar.a(alVar.b);
            byVar.a(alVar.c);
            byVar.a(alVar.d);
            byVar.a(alVar.e);
            byVar.a(alVar.f);
            byVar.a(alVar.g);
            byVar.a(alVar.h);
            byVar.a(alVar.i);
            BitSet bitSet = new BitSet();
            if (alVar.F()) {
                bitSet.set(0);
            }
            byVar.a(bitSet, 1);
            if (alVar.F()) {
                byVar.a(alVar.j);
            }
        }

        @Override // com.umeng.analytics.pro.ca
        public void b(bs bsVar, al alVar) throws az {
            by byVar = (by) bsVar;
            alVar.a = byVar.z();
            alVar.a(true);
            alVar.b = byVar.z();
            alVar.b(true);
            alVar.c = byVar.z();
            alVar.c(true);
            alVar.d = byVar.w();
            alVar.d(true);
            alVar.e = byVar.w();
            alVar.e(true);
            alVar.f = byVar.w();
            alVar.f(true);
            alVar.g = byVar.A();
            alVar.g(true);
            alVar.h = byVar.z();
            alVar.h(true);
            alVar.i = byVar.z();
            alVar.i(true);
            if (byVar.b(1).get(0)) {
                alVar.j = byVar.w();
                alVar.j(true);
            }
        }
    }
}
