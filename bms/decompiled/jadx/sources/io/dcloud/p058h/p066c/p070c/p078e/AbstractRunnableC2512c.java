package io.dcloud.p058h.p066c.p070c.p078e;

import android.app.Activity;
import io.dcloud.p058h.p066c.p070c.p071a.C2488b;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.e.c */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractRunnableC2512c extends AbstractC2511b implements Runnable {

    /* JADX INFO: renamed from: b */
    protected DCloudAOLSlot f6568b;

    /* JADX INFO: renamed from: c */
    protected final Activity f6569c;

    /* JADX INFO: renamed from: d */
    protected int f6570d;

    /* JADX INFO: renamed from: e */
    private C2491a.a f6571e;

    /* JADX INFO: renamed from: io.dcloud.h.c.c.e.c$a */
    class a extends C2491a.a {
        a(String str) {
            super(str);
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6626a(JSONObject jSONObject) {
            AbstractRunnableC2512c.this.m6873a(jSONObject);
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6625a(int i, String str) {
            AbstractRunnableC2512c.this.m6874b(i, str);
        }
    }

    public AbstractRunnableC2512c(Activity activity) {
        this.f6569c = activity;
    }

    /* JADX INFO: renamed from: a */
    protected abstract void mo6853a(int i, String str);

    /* JADX INFO: renamed from: a */
    protected abstract void mo6855a(C2488b c2488b);

    /* JADX INFO: renamed from: a */
    protected void m6871a(C2491a.a aVar) {
        this.f6571e = aVar;
    }

    /* JADX INFO: renamed from: b */
    protected void m6874b(int i, String str) {
        mo6853a(i, str);
    }

    /* JADX INFO: renamed from: d */
    protected int mo6875d() {
        return 2;
    }

    public void run() {
        m6870e();
    }

    /* JADX INFO: renamed from: e */
    private void m6870e() {
        if (this.f6571e == null) {
            this.f6571e = new a(this.f6568b.getAdpid());
        }
        C2491a.m6744a().m6753a(this.f6569c, mo6875d(), this.f6571e);
    }

    /* JADX INFO: renamed from: a */
    protected final void m6872a(DCloudAOLSlot dCloudAOLSlot) {
        this.f6568b = dCloudAOLSlot;
        dCloudAOLSlot.setType(this.f6570d);
    }

    /* JADX INFO: renamed from: a */
    protected void m6873a(JSONObject jSONObject) {
        if (jSONObject != null && jSONObject.length() > 0) {
            mo6855a(new C2488b().m6666a(jSONObject, mo6875d()));
        } else {
            mo6853a(-5001, AOLErrorUtil.getErrorMsg(-5001));
        }
    }
}
