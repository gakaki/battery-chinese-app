package c.t.m.g;

import java.util.Observable;
import java.util.Observer;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public abstract class k2 implements Observer {
    public abstract void a(j2 j2Var);

    @Override // java.util.Observer
    public void update(Observable observable, Object obj) {
        if (obj instanceof j2) {
            a((j2) obj);
        }
    }
}
