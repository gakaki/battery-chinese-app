package com.amap.api.col.p0003l;

/* JADX INFO: compiled from: AbstractCityStateImp.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class cb implements cf {
    protected int a;
    protected ax b;

    public cb(int i, ax axVar) {
        this.a = i;
        this.b = axVar;
    }

    public final int b() {
        return this.a;
    }

    public final boolean a(cb cbVar) {
        return cbVar.b() == b();
    }

    public final void b(cb cbVar) {
        StringBuilder sb = new StringBuilder();
        sb.append(b());
        sb.append(" ==> ");
        sb.append(cbVar.b());
        sb.append("   ");
        sb.append(getClass());
        sb.append("==>");
        sb.append(cbVar.getClass());
    }

    public void c() {
        StringBuilder sb = new StringBuilder("Wrong call start()  State: ");
        sb.append(b());
        sb.append("  ");
        sb.append(getClass());
    }

    public void d() {
        StringBuilder sb = new StringBuilder("Wrong call continueDownload()  State: ");
        sb.append(b());
        sb.append("  ");
        sb.append(getClass());
    }

    public void e() {
        StringBuilder sb = new StringBuilder("Wrong call pause()  State: ");
        sb.append(b());
        sb.append("  ");
        sb.append(getClass());
    }

    public void a() {
        StringBuilder sb = new StringBuilder("Wrong call delete()  State: ");
        sb.append(b());
        sb.append("  ");
        sb.append(getClass());
    }

    public void a(int i) {
        StringBuilder sb = new StringBuilder("Wrong call fail()  State: ");
        sb.append(b());
        sb.append("  ");
        sb.append(getClass());
    }

    public void f() {
        StringBuilder sb = new StringBuilder("Wrong call hasNew()  State: ");
        sb.append(b());
        sb.append("  ");
        sb.append(getClass());
    }

    public void g() {
        StringBuilder sb = new StringBuilder("Wrong call complete()  State: ");
        sb.append(b());
        sb.append("  ");
        sb.append(getClass());
    }
}
