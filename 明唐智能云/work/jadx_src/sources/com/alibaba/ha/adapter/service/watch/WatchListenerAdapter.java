package com.alibaba.ha.adapter.service.watch;

import com.alibaba.motu.watch.IWatchListener;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class WatchListenerAdapter implements IWatchListener {
    public WatchListener watchListener;

    public WatchListenerAdapter(WatchListener watchListener) {
        this.watchListener = null;
        this.watchListener = watchListener;
    }

    public void onWatch(Map<String, Object> map) {
        WatchListener watchListener = this.watchListener;
        if (watchListener != null) {
            watchListener.onWatch(map);
        }
    }

    public Map<String, String> onCatch() {
        WatchListener watchListener = this.watchListener;
        if (watchListener != null) {
            return watchListener.onCatch();
        }
        return null;
    }

    public Map<String, String> onListener(Map<String, Object> map) {
        WatchListener watchListener = this.watchListener;
        if (watchListener != null) {
            return watchListener.onListener(map);
        }
        return null;
    }
}
