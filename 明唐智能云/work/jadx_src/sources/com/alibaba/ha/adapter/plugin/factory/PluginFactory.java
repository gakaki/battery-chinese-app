package com.alibaba.ha.adapter.plugin.factory;

import android.util.Log;
import com.alibaba.ha.adapter.AliHaAdapter;
import com.alibaba.ha.adapter.Plugin;
import com.alibaba.ha.adapter.plugin.APMPlugin;
import com.alibaba.ha.adapter.plugin.BizErrorPlugin;
import com.alibaba.ha.adapter.plugin.CrashReporterPlugin;
import com.alibaba.ha.adapter.plugin.NetworkMonitorPlugin;
import com.alibaba.ha.adapter.plugin.OnLineMonitorPlugin;
import com.alibaba.ha.adapter.plugin.TLogPlugin;
import com.alibaba.ha.adapter.plugin.TelescopePlugin;
import com.alibaba.ha.adapter.plugin.UtPlugin;
import com.alibaba.ha.adapter.plugin.WatchPlugin;
import com.alibaba.ha.protocol.AliHaPlugin;

/* JADX INFO: loaded from: classes.dex */
public class PluginFactory {

    /* JADX INFO: renamed from: com.alibaba.ha.adapter.plugin.factory.PluginFactory$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {
        public static final /* synthetic */ int[] $SwitchMap$com$alibaba$ha$adapter$Plugin;

        static {
            int[] iArr = new int[Plugin.values().length];
            $SwitchMap$com$alibaba$ha$adapter$Plugin = iArr;
            try {
                iArr[Plugin.ut.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.tlog.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.bizErrorReporter.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.watch.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.telescope.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.onlineMonitor.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.crashreporter.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.apm.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$alibaba$ha$adapter$Plugin[Plugin.networkmonitor.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    public static AliHaPlugin createPlugin(Plugin plugin) {
        switch (AnonymousClass1.$SwitchMap$com$alibaba$ha$adapter$Plugin[plugin.ordinal()]) {
            case 1:
                return new UtPlugin();
            case 2:
                return new TLogPlugin();
            case 3:
                return new BizErrorPlugin();
            case 4:
                return new WatchPlugin();
            case 5:
                return new TelescopePlugin();
            case 6:
                return new OnLineMonitorPlugin();
            case 7:
                return new CrashReporterPlugin();
            case 8:
                return new APMPlugin();
            case 9:
                return new NetworkMonitorPlugin();
            default:
                Log.w(AliHaAdapter.TAG, "plugin not exist! ");
                return null;
        }
    }
}
