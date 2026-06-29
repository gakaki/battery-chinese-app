package com.aliyun.ams.emas.push.notification;

import android.os.Build;
import com.taobao.accs.utl.ALog;
import java.util.ArrayList;
import java.util.Map;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class c {
    public static final String TAG = "MPS:CPushNotification";
    public static ArrayList<Integer> a = new ArrayList<>();
    private Map<String, String> b;
    private String c;
    private String d;
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private int j;
    private int k;
    private int l;
    private String m;
    private String n;
    private String o;

    public c() {
        int i = Build.VERSION.SDK_INT;
        this.l = 0;
    }

    static {
        if (Build.VERSION.SDK_INT >= 16) {
            a.add(-2);
            a.add(0);
            a.add(1);
            a.add(-1);
            a.add(2);
            return;
        }
        a.add(-2);
        a.add(0);
        a.add(1);
        a.add(-1);
        a.add(2);
    }

    public int a() {
        return this.j;
    }

    public void a(int i) {
        this.j = i;
    }

    public String b() {
        return this.e;
    }

    public void a(String str) {
        this.e = str;
    }

    public String c() {
        return this.f;
    }

    public void b(String str) {
        this.f = str;
    }

    public String d() {
        return this.g;
    }

    public void c(String str) {
        this.g = str;
    }

    public Map<String, String> e() {
        return this.b;
    }

    public void a(Map<String, String> map) {
        this.b = map;
    }

    public String f() {
        return this.c;
    }

    public void d(String str) {
        this.c = str;
    }

    public String g() {
        return this.d;
    }

    public void e(String str) {
        this.d = str;
    }

    public String h() {
        return this.h;
    }

    public void f(String str) {
        this.h = str;
    }

    public int i() {
        return this.k;
    }

    public void b(int i) {
        if (i < 0) {
            this.k = i * (-1);
        } else {
            this.k = i;
        }
    }

    public int j() {
        return this.l;
    }

    public void g(String str) {
        try {
            if (a.contains(Integer.valueOf(Integer.parseInt(str)))) {
                this.l = Integer.parseInt(str);
            }
        } catch (NumberFormatException e) {
            ALog.e(TAG, "formar error:数字格式错误", e, new Object[0]);
        }
    }

    public String k() {
        return this.m;
    }

    public void h(String str) {
        this.m = str;
    }

    public String l() {
        return this.n;
    }

    public void i(String str) {
        this.n = str;
    }

    public String m() {
        return this.i;
    }

    public void j(String str) {
        this.i = str;
    }

    public String n() {
        return this.o;
    }

    public void k(String str) {
        this.o = str;
    }
}
