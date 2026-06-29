package c.t.m.g;

import android.os.Bundle;
import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class x5 {
    public String a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f206c = true;

    public x5(String str, String str2) {
        this.a = str;
        this.b = str2;
    }

    public void a() {
    }

    public boolean a(Bundle bundle) {
        if (this.f206c) {
            return b(bundle);
        }
        return false;
    }

    public abstract boolean b(Bundle bundle);

    public String toString() {
        return "[name=" + this.a + ",desc=" + this.b + ",enabled=" + this.f206c + Operators.ARRAY_END_STR;
    }
}
