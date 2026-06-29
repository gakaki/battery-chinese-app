package com.alibaba.ha.adapter.service.watch;

import com.alibaba.motu.watch.MotuWatch;

/* JADX INFO: loaded from: classes.dex */
public class WatchService {
    public static boolean isValid = false;

    static {
        try {
            Class.forName("com.alibaba.motu.watch.MotuWatch");
            isValid = true;
        } catch (ClassNotFoundException unused) {
            isValid = false;
        }
    }

    public static void addWatchListener(WatchListener watchListener) {
        if (isValid) {
            MotuWatch.getInstance().setMyWatchListenerList(new WatchListenerAdapter(watchListener));
        }
    }
}
