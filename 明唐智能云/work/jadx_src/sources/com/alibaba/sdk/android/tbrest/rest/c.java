package com.alibaba.sdk.android.tbrest.rest;

import com.alibaba.sdk.android.tbrest.utils.StringUtils;
import java.util.Arrays;
import java.util.Comparator;

/* JADX INFO: compiled from: RestKeyArraySorter.java */
/* JADX INFO: loaded from: classes.dex */
public class c {
    private static c a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final a f282a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final b f283a;

    private c() {
        this.f283a = new b();
        this.f282a = new a();
    }

    public static synchronized c a() {
        if (a == null) {
            a = new c();
        }
        return a;
    }

    public String[] a(String[] strArr, boolean z) {
        Comparator comparator;
        if (z) {
            comparator = this.f282a;
        } else {
            comparator = this.f283a;
        }
        if (strArr == null || strArr.length <= 0) {
            return null;
        }
        Arrays.sort(strArr, comparator);
        return strArr;
    }

    /* JADX INFO: compiled from: RestKeyArraySorter.java */
    private static class b implements Comparator<String> {
        private b() {
        }

        @Override // java.util.Comparator
        public int compare(String str, String str2) {
            if (StringUtils.isEmpty(str) || StringUtils.isEmpty(str2)) {
                return 0;
            }
            return str.compareTo(str2) * (-1);
        }
    }

    /* JADX INFO: compiled from: RestKeyArraySorter.java */
    private static class a implements Comparator<String> {
        private a() {
        }

        @Override // java.util.Comparator
        public int compare(String str, String str2) {
            if (StringUtils.isEmpty(str) || StringUtils.isEmpty(str2)) {
                return 0;
            }
            return str.compareTo(str2);
        }
    }
}
