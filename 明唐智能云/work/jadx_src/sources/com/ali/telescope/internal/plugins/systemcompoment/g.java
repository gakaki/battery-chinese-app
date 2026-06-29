package com.ali.telescope.internal.plugins.systemcompoment;

import com.ali.telescope.util.StrictRuntime;

/* JADX INFO: compiled from: MessageConstants.java */
/* JADX INFO: loaded from: classes.dex */
public class g {
    public static int aA = 0;
    public static int aB = 0;
    public static int aC = 0;
    public static int aD = 0;
    public static int aE = 0;
    public static int aF = 0;
    public static int aG = 0;
    public static int aH = 0;
    public static int aI = 17767;
    public static int aJ = 17767 + 1;
    public static int av;
    public static int aw;
    public static int ax;
    public static int ay;
    public static int az;

    static {
        try {
            Class<?> cls = Class.forName("android.app.ActivityThread$H");
            av = a(cls, "LAUNCH_ACTIVITY");
            aw = a(cls, "PAUSE_ACTIVITY");
            ax = a(cls, "PAUSE_ACTIVITY_FINISHING");
            ay = a(cls, "STOP_ACTIVITY_SHOW");
            az = a(cls, "STOP_ACTIVITY_HIDE");
            aA = a(cls, "RESUME_ACTIVITY");
            aB = a(cls, "DESTROY_ACTIVITY");
            aC = a(cls, "RECEIVER");
            aD = a(cls, "CREATE_SERVICE");
            aE = a(cls, "SERVICE_ARGS");
            aF = a(cls, "BIND_SERVICE");
            aG = a(cls, "UNBIND_SERVICE");
            aH = a(cls, "STOP_SERVICE");
        } catch (Exception e) {
            StrictRuntime.onHandle(e);
        }
    }

    private static int a(Class cls, String str) {
        try {
            return ((Integer) cls.getDeclaredField(str).get(null)).intValue();
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    public static String a(int i) {
        return i == av ? "LAUNCH_ACTIVITY" : i == aw ? "PAUSE_ACTIVITY" : i == ax ? "PAUSE_ACTIVITY_FINISHING" : i == ay ? "STOP_ACTIVITY_SHOW" : i == az ? "STOP_ACTIVITY_HIDE" : i == aA ? "RESUME_ACTIVITY" : i == aB ? "DESTROY_ACTIVITY" : i == aC ? "RECEIVER" : i == aD ? "CREATE_SERVICE" : i == aE ? "SERVICE_ARGS" : i == aF ? "BIND_SERVICE" : i == aG ? "UNBIND_SERVICE" : i == aH ? "STOP_SERVICE" : i == aI ? "DYNAMICAL_RECEIVE" : i == aJ ? "CALL_BACK_SERVICE_CONNECTION" : "OTHER";
    }
}
