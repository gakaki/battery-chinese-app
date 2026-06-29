package com.ali.telescope.internal.plugins.h;

import android.app.Activity;
import android.app.Application;
import android.os.Bundle;
import android.os.SystemClock;
import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.event.StartUpEvent;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.data.AppConfig;
import com.ali.telescope.util.TelescopeLog;
import com.ali.telescope.util.m;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.ArrayList;
import org.json.JSONObject;

/* JADX INFO: compiled from: StartPrefPlugin.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends Plugin {
    public static boolean G = true;
    private long B;
    private a a;
    Application application;
    ITelescopeContext e;
    private ArrayList<String> bootActivityNameList = new ArrayList<>();
    private boolean[] b = null;
    private short H = 0;
    private boolean P = false;
    private boolean Q = false;
    private boolean R = true;
    private boolean S = true;
    private long L = -1;
    private long M = -1;
    private short I = 0;

    private void v() {
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onDestroy() {
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onEvent(int i, Event event) {
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    static /* synthetic */ short m30b(b bVar) {
        short s = bVar.H;
        bVar.H = (short) (s + 1);
        return s;
    }

    static /* synthetic */ short c(b bVar) {
        short s = bVar.I;
        bVar.I = (short) (s + 1);
        return s;
    }

    static /* synthetic */ short d(b bVar) {
        short s = bVar.I;
        bVar.I = (short) (s - 1);
        return s;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean c() {
        boolean[] zArr = this.b;
        if (zArr == null) {
            return false;
        }
        for (boolean z : zArr) {
            if (!z) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(Activity activity) {
        boolean z = false;
        if (this.H >= this.bootActivityNameList.size()) {
            return false;
        }
        if (activity != null && activity.getClass().getName().endsWith(this.bootActivityNameList.get(this.H))) {
            z = true;
        }
        boolean[] zArr = this.b;
        if (zArr != null) {
            zArr[this.H] = z;
        }
        return z;
    }

    @Override // com.ali.telescope.base.plugin.Plugin
    public void onCreate(Application application, ITelescopeContext iTelescopeContext, JSONObject jSONObject) throws Throwable {
        this.e = iTelescopeContext;
        this.application = application;
        ArrayList<String> arrayList = AppConfig.bootActivityNameList;
        this.bootActivityNameList = arrayList;
        if (arrayList != null && arrayList.size() > 0) {
            this.b = new boolean[this.bootActivityNameList.size()];
        }
        this.B = System.currentTimeMillis();
        a aVar = new a();
        this.a = aVar;
        aVar.s();
        this.e.getBeanReport().send(new d(m.getTime()));
        application.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() { // from class: com.ali.telescope.internal.plugins.h.b.1
            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityDestroyed(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPaused(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityResumed(Activity activity) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityCreated(Activity activity, Bundle bundle) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (b.this.I == 0) {
                    b.this.M = jCurrentTimeMillis;
                }
                if (b.this.L < 0 || b.this.I == 0) {
                    b.this.Q = false;
                    if (b.this.a != null) {
                        b.this.a.t();
                        b.this.a = null;
                    }
                    if (b.this.L > 0) {
                        b.G = false;
                    }
                    if (!b.G && jCurrentTimeMillis - b.this.B <= 1000) {
                        b.G = true;
                    }
                    b.this.L = jCurrentTimeMillis;
                }
                if (b.this.a(activity)) {
                    b.m30b(b.this);
                    if (activity.getClass().getName().endsWith((String) b.this.bootActivityNameList.get(b.this.bootActivityNameList.size() - 1)) && b.this.c()) {
                        b.this.P = true;
                        b.this.w();
                    }
                }
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStarted(Activity activity) {
                b.c(b.this);
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityStopped(Activity activity) {
                b.d(b.this);
                if (b.this.I < 0) {
                    b.this.I = (short) 0;
                }
                if (b.this.P) {
                    return;
                }
                b.this.Q = true;
            }
        });
        v();
        u();
    }

    private void u() throws Throwable {
        String strB = com.ali.telescope.util.a.b(this.application);
        String str = com.ali.telescope.util.c.c(this.application, "") + "/cacheappversion";
        if (str == null) {
            return;
        }
        File file = new File(str);
        if (file.exists()) {
            BufferedReader bufferedReader = null;
            try {
                try {
                    BufferedReader bufferedReader2 = new BufferedReader(new FileReader(file));
                    try {
                        String line = bufferedReader2.readLine();
                        if (strB != null) {
                            if (strB.equals(line)) {
                                this.S = false;
                            } else {
                                this.S = true;
                                file.delete();
                                a(file, strB);
                            }
                        }
                        TelescopeLog.d(PluginIDContant.KEY_STARTPREF, "Saved Version= " + line + ", version=" + strB);
                        bufferedReader2.close();
                    } catch (Throwable th) {
                        th = th;
                        bufferedReader = bufferedReader2;
                        try {
                            th.printStackTrace();
                            if (bufferedReader == null) {
                                return;
                            } else {
                                bufferedReader.close();
                            }
                        } catch (Throwable th2) {
                            if (bufferedReader != null) {
                                try {
                                    bufferedReader.close();
                                } catch (IOException e) {
                                    e.printStackTrace();
                                }
                            }
                            throw th2;
                        }
                    }
                } catch (IOException e2) {
                    e2.printStackTrace();
                    return;
                }
            } catch (Throwable th3) {
                th = th3;
            }
            return;
        }
        this.S = true;
        a(file, strB);
    }

    private void a(File file, String str) throws Throwable {
        BufferedWriter bufferedWriter;
        BufferedWriter bufferedWriter2 = null;
        try {
            try {
                try {
                    bufferedWriter = new BufferedWriter(new FileWriter(file));
                } catch (IOException e) {
                    e.printStackTrace();
                    return;
                }
            } catch (Exception e2) {
                e = e2;
            }
        } catch (Throwable th) {
            th = th;
        }
        try {
            bufferedWriter.write(str);
            bufferedWriter.flush();
            bufferedWriter.close();
        } catch (Exception e3) {
            e = e3;
            bufferedWriter2 = bufferedWriter;
            e.printStackTrace();
            if (bufferedWriter2 == null) {
                return;
            }
            bufferedWriter2.flush();
            bufferedWriter2.close();
        } catch (Throwable th2) {
            th = th2;
            bufferedWriter2 = bufferedWriter;
            if (bufferedWriter2 != null) {
                try {
                    bufferedWriter2.flush();
                    bufferedWriter2.close();
                } catch (IOException e4) {
                    e4.printStackTrace();
                }
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void w() {
        long jElapsedRealtime;
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j = this.B;
        if (!G) {
            j = this.M;
        }
        e.O = j;
        if (G) {
            if (com.ali.telescope.util.a.a.aj == 0) {
                com.ali.telescope.util.a.a.a();
            }
            jElapsedRealtime = SystemClock.elapsedRealtime() - com.ali.telescope.util.a.a.aj;
        } else {
            jElapsedRealtime = 0;
        }
        long j2 = jCurrentTimeMillis - j;
        if (G) {
            e.N = (int) (jElapsedRealtime - j2);
        }
        if (jElapsedRealtime > 0 && jElapsedRealtime > j2 && jElapsedRealtime - j2 <= com.heytap.mcssdk.constant.a.r) {
            jCurrentTimeMillis += e.N / 2;
            e.P = jCurrentTimeMillis;
            e.Q = j2;
        } else {
            e.P = jCurrentTimeMillis;
            e.Q = j2;
        }
        TelescopeLog.i(PluginIDContant.KEY_STARTPREF, "StartTimeS :" + this.B + ", EndTimeS : " + jCurrentTimeMillis + ", Duration :" + j2);
        e.U = G;
        if (this.S) {
            e.a = (byte) 0;
        } else if (G) {
            e.a = (byte) 1;
        } else {
            e.a = (byte) 2;
        }
        if (!this.Q) {
            this.e.getBeanReport().send(new e(System.currentTimeMillis()));
        }
        this.e.broadcastEvent(new StartUpEvent());
    }
}
