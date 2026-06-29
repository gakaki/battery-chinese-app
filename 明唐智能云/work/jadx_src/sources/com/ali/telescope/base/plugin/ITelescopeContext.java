package com.ali.telescope.base.plugin;

import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.report.IBeanReport;

/* JADX INFO: loaded from: classes.dex */
public interface ITelescopeContext {
    void broadcastEvent(Event event);

    IBeanReport getBeanReport();

    INameConverter getNameConverter();

    boolean isMatchedPluginOnPauseState(int i, String str);

    void registerBroadcast(int i, String str);

    boolean requestPause(int i, String str, int i2);

    boolean requestResume(int i, String str, int i2);

    void unregisterBroadcast(int i, String str);
}
