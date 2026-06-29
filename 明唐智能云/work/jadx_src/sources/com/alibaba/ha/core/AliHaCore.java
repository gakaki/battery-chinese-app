package com.alibaba.ha.core;

import android.util.Log;
import com.alibaba.ha.protocol.AliHaParam;
import com.alibaba.ha.protocol.AliHaPlugin;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class AliHaCore {
    private final String TAG;
    private List<AliHaPlugin> plugins;

    private AliHaCore() {
        this.plugins = new ArrayList();
        this.TAG = "AliHaCore";
    }

    private static class a {
        private static AliHaCore a = new AliHaCore();
    }

    public static synchronized AliHaCore getInstance() {
        return a.a;
    }

    public void registPlugin(AliHaPlugin aliHaPlugin) throws Exception {
        if (aliHaPlugin != null) {
            this.plugins.add(aliHaPlugin);
        }
    }

    public void start(AliHaParam aliHaParam) throws Exception {
        Iterator<AliHaPlugin> it = this.plugins.iterator();
        while (it.hasNext()) {
            startWithPlugin(aliHaParam, it.next());
        }
    }

    public void startWithPlugin(AliHaParam aliHaParam, AliHaPlugin aliHaPlugin) {
        if (aliHaParam == null || aliHaPlugin == null) {
            return;
        }
        String name = aliHaPlugin.getName();
        Long lValueOf = Long.valueOf(System.currentTimeMillis());
        if (name == null) {
            name = "Unknown";
        }
        Log.i("AliHaCore", "start init plugin " + name);
        aliHaPlugin.start(aliHaParam);
        Log.i("AliHaCore", "end init plugin " + name + " " + (System.currentTimeMillis() - lValueOf.longValue()) + "ms");
    }
}
