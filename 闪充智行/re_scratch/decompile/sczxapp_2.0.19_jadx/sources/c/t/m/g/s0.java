package c.t.m.g;

import android.content.SharedPreferences;
import java.util.Observable;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class s0 extends Observable implements SharedPreferences.OnSharedPreferenceChangeListener {
    public static volatile String a = "cc_c_t_m_l_";
    public static volatile s0 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile SharedPreferences f177c;

    public s0() {
        f177c = f5.a(a);
    }

    public static void a(String str) {
        a = "cc_c_t_m_l_" + str;
    }

    public synchronized SharedPreferences b() {
        if (f177c == null) {
            f177c = f5.a(a);
        }
        return f177c;
    }

    public synchronized void c() {
        if (f177c != null) {
            addObserver(r0.b());
            f177c.registerOnSharedPreferenceChangeListener(this);
        }
    }

    public synchronized void d() {
        if (f177c != null) {
            f177c.unregisterOnSharedPreferenceChangeListener(this);
            deleteObserver(r0.b());
        }
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        setChanged();
        notifyObservers(str);
    }

    public static synchronized s0 a() {
        if (b == null) {
            synchronized (s0.class) {
                b = new s0();
            }
        }
        return b;
    }
}
