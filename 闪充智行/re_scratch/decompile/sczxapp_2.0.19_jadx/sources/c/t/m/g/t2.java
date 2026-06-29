package c.t.m.g;

import android.os.Bundle;
import c.t.m.g.o4;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class t2 implements v2 {

    /* JADX INFO: compiled from: TML */
    public class a implements o4.c {
        public final /* synthetic */ Bundle a;
        public final /* synthetic */ u2 b;

        public a(t2 t2Var, Bundle bundle, u2 u2Var) {
            this.a = bundle;
            this.b = u2Var;
        }

        @Override // c.t.m.g.o4.c
        public void a(String str) {
            this.a.putString("msg_fail", str);
            u2 u2Var = this.b;
            if (u2Var != null) {
                u2Var.a(str);
            }
        }

        @Override // c.t.m.g.o4.c
        public void b(String str) {
            this.a.putString("msg_suc", str);
            u2 u2Var = this.b;
            if (u2Var != null) {
                u2Var.b(str);
            }
        }
    }

    @Override // c.t.m.g.v2
    public Bundle a(String str, byte[] bArr, u2 u2Var) {
        Bundle bundle = new Bundle();
        o4.b(str, bArr, new a(this, bundle, u2Var));
        return bundle;
    }
}
