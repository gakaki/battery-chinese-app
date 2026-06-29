package io.dcloud.feature.gallery.imageedit.p046c;

import android.text.TextUtils;
import com.taobao.weex.p023el.parse.Operators;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.c.d */
/* JADX INFO: loaded from: classes2.dex */
public class C2125d {

    /* JADX INFO: renamed from: a */
    private String f5687a;

    /* JADX INFO: renamed from: b */
    private int f5688b;

    /* JADX INFO: renamed from: c */
    private int f5689c;

    public C2125d(String str, int i, int i2) {
        this.f5687a = str;
        this.f5688b = i;
        this.f5689c = i2;
    }

    /* JADX INFO: renamed from: a */
    public int m5998a() {
        return this.f5689c;
    }

    /* JADX INFO: renamed from: b */
    public int m5999b() {
        return this.f5688b;
    }

    /* JADX INFO: renamed from: c */
    public String m6000c() {
        return this.f5687a;
    }

    /* JADX INFO: renamed from: d */
    public boolean m6001d() {
        return TextUtils.isEmpty(this.f5687a);
    }

    public String toString() {
        return "IMGText{text='" + this.f5687a + "', color=" + this.f5688b + Operators.BLOCK_END;
    }
}
