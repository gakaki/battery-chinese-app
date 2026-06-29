package io.dcloud.p;

import android.text.TextUtils;
import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class q2 {
    private String a;
    private int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f788c;

    public q2(String str, int i, int i2) {
        this.a = str;
        this.b = i;
        this.f788c = i2;
    }

    public int a() {
        return this.f788c;
    }

    public int b() {
        return this.b;
    }

    public String c() {
        return this.a;
    }

    public boolean d() {
        return TextUtils.isEmpty(this.a);
    }

    public String toString() {
        return "IMGText{text='" + this.a + "', color=" + this.b + Operators.BLOCK_END;
    }
}
