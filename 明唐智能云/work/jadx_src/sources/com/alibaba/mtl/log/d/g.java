package com.alibaba.mtl.log.d;

import android.text.TextUtils;
import java.util.Arrays;
import java.util.Comparator;

/* JADX INFO: compiled from: KeyArraySorter.java */
/* JADX INFO: loaded from: classes.dex */
public class g {
    private static g a = new g();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private a f165a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private b f166a;

    private g() {
        this.f166a = new b();
        this.f165a = new a();
    }

    public static g a() {
        return a;
    }

    public String[] a(String[] strArr, boolean z) {
        Comparator comparator;
        if (z) {
            comparator = this.f165a;
        } else {
            comparator = this.f166a;
        }
        if (comparator == null || strArr == null || strArr.length <= 0) {
            return null;
        }
        Arrays.sort(strArr, comparator);
        return strArr;
    }

    /* JADX INFO: compiled from: KeyArraySorter.java */
    private class b implements Comparator<String> {
        private b() {
        }

        @Override // java.util.Comparator
        public int compare(String str, String str2) {
            if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
                return 0;
            }
            return str.compareTo(str2) * (-1);
        }
    }

    /* JADX INFO: compiled from: KeyArraySorter.java */
    private class a implements Comparator<String> {
        private a() {
        }

        @Override // java.util.Comparator
        public int compare(String str, String str2) {
            if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
                return 0;
            }
            return str.compareTo(str2);
        }
    }
}
