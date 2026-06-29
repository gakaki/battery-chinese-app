package com.xiaomi.push;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.xiaomi.push.al;
import com.xiaomi.push.cj;

/* JADX INFO: loaded from: classes2.dex */
public class bx {
    private static volatile bx a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f610a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private cm f612a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private cn f613a;
    private String e;
    private String f;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final String f614a = "push_stat_sp";

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private final String f615b = "upload_time";

    /* JADX INFO: renamed from: c, reason: collision with other field name */
    private final String f616c = "delete_time";
    private final String d = "check_time";

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private al.a f611a = new by(this);
    private al.a b = new bz(this);
    private al.a c = new ca(this);

    private bx(Context context) {
        this.f610a = context;
    }

    public static bx a(Context context) {
        if (a == null) {
            synchronized (bx.class) {
                if (a == null) {
                    a = new bx(context);
                }
            }
        }
        return a;
    }

    private boolean a() {
        return com.xiaomi.push.service.ba.a(this.f610a).a(ho.StatDataSwitch.a(), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
        SharedPreferences.Editor editorEdit = this.f610a.getSharedPreferences("push_stat_sp", 0).edit();
        editorEdit.putLong(str, System.currentTimeMillis());
        t.a(editorEdit);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String c() {
        return this.f610a.getDatabasePath(cb.f620a).getAbsolutePath();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m363a() {
        return this.e;
    }

    public void a(cj.a aVar) {
        cj.a(this.f610a).a(aVar);
    }

    public void a(hn hnVar) {
        if (a() && com.xiaomi.push.service.bz.a(hnVar.e())) {
            a(cg.a(this.f610a, c(), hnVar));
        }
    }

    public void a(String str) {
        if (a() && !TextUtils.isEmpty(str)) {
            a(co.a(this.f610a, str));
        }
    }

    public void a(String str, String str2, Boolean bool) {
        if (this.f612a != null) {
            if (bool.booleanValue()) {
                this.f612a.a(this.f610a, str2, str);
            } else {
                this.f612a.b(this.f610a, str2, str);
            }
        }
    }

    public String b() {
        return this.f;
    }
}
