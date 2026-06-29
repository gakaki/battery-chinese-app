package com.alibaba.motu.tbrest.rest;

import com.alibaba.motu.tbrest.utils.StringUtils;
import java.util.Arrays;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public class RestKeyArraySorter {
    private static RestKeyArraySorter s_instance;
    private ResourcesASCComparator mASCComparator;
    private ResourcesDESCComparator mDESCComparator;

    private RestKeyArraySorter() {
        this.mDESCComparator = new ResourcesDESCComparator();
        this.mASCComparator = new ResourcesASCComparator();
    }

    public static synchronized RestKeyArraySorter getInstance() {
        if (s_instance == null) {
            s_instance = new RestKeyArraySorter();
        }
        return s_instance;
    }

    public String[] sortResourcesList(String[] strArr, boolean z) {
        Comparator comparator;
        if (z) {
            comparator = this.mASCComparator;
        } else {
            comparator = this.mDESCComparator;
        }
        if (comparator == null || strArr == null || strArr.length <= 0) {
            return null;
        }
        Arrays.sort(strArr, comparator);
        return strArr;
    }

    private class ResourcesDESCComparator implements Comparator<String> {
        private ResourcesDESCComparator() {
        }

        @Override // java.util.Comparator
        public int compare(String str, String str2) {
            if (StringUtils.isEmpty(str) || StringUtils.isEmpty(str2)) {
                return 0;
            }
            return str.compareTo(str2) * (-1);
        }
    }

    private class ResourcesASCComparator implements Comparator<String> {
        private ResourcesASCComparator() {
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
