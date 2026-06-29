package com.ali.telescope.internal.c;

import com.ali.telescope.base.event.Event;
import com.ali.telescope.base.plugin.INameConverter;
import com.ali.telescope.base.plugin.ITelescopeContext;
import com.ali.telescope.base.plugin.Plugin;
import com.ali.telescope.base.report.IBeanReport;
import com.ali.telescope.data.AppConfig;
import com.ali.telescope.data.DeviceInfoManager;
import com.ali.telescope.interfaces.OnAccurateBootListener;
import com.ali.telescope.internal.report.BeanReportImpl;
import com.ali.telescope.util.TelescopeLog;
import com.taobao.accs.common.Constants;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: compiled from: TelescopeContextImpl.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements ITelescopeContext {
    private INameConverter a;
    private boolean c;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private HashMap<Integer, Set<String>> f8a = new HashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private BeanReportImpl f7a = new BeanReportImpl();
    public ArrayList<OnAccurateBootListener> b = new ArrayList<>();

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public void broadcastEvent(final Event event) {
        if (a()) {
            a(event);
            b(event);
        } else {
            com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.c.c.1
                @Override // java.lang.Runnable
                public void run() {
                    c.this.a(event);
                    c.this.b(event);
                }
            });
        }
    }

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public void registerBroadcast(final int i, final String str) {
        if (a()) {
            b(i, str);
        } else {
            com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.c.c.2
                @Override // java.lang.Runnable
                public void run() {
                    c.this.b(i, str);
                }
            });
        }
    }

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public void unregisterBroadcast(final int i, final String str) {
        if (a()) {
            a(i, str);
        } else {
            com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.c.c.3
                @Override // java.lang.Runnable
                public void run() {
                    c.this.a(i, str);
                }
            });
        }
    }

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public boolean requestPause(final int i, final String str, final int i2) {
        boolean z;
        if (a()) {
            return a(i, str, i2);
        }
        final boolean[] zArr = new boolean[2];
        com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.c.c.4
            @Override // java.lang.Runnable
            public void run() {
                boolean zA = c.this.a(i, str, i2);
                synchronized (c.this) {
                    zArr[0] = zA;
                    zArr[1] = true;
                    c.this.notifyAll();
                }
            }
        });
        synchronized (this) {
            while (!zArr[1]) {
                try {
                    wait();
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            }
            z = zArr[0];
        }
        return z;
    }

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public boolean requestResume(final int i, final String str, final int i2) {
        boolean z;
        if (a()) {
            return b(i, str, i2);
        }
        final boolean[] zArr = new boolean[2];
        com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.c.c.5
            @Override // java.lang.Runnable
            public void run() {
                boolean zB = c.this.b(i, str, i2);
                synchronized (c.this) {
                    zArr[0] = zB;
                    zArr[1] = true;
                    c.this.notifyAll();
                }
            }
        });
        synchronized (this) {
            while (!zArr[1]) {
                try {
                    wait();
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            }
            z = zArr[0];
        }
        return z;
    }

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public boolean isMatchedPluginOnPauseState(final int i, final String str) {
        boolean z;
        if (a()) {
            return m14a(i, str);
        }
        final boolean[] zArr = new boolean[2];
        com.ali.telescope.internal.b.a.a().post(new Runnable() { // from class: com.ali.telescope.internal.c.c.6
            @Override // java.lang.Runnable
            public void run() {
                boolean zM14a = c.this.m14a(i, str);
                synchronized (c.this) {
                    zArr[0] = zM14a;
                    zArr[1] = true;
                    c.this.notifyAll();
                }
            }
        });
        synchronized (this) {
            while (!zArr[1]) {
                try {
                    wait();
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            }
            z = zArr[0];
        }
        return z;
    }

    public void a(INameConverter iNameConverter) {
        this.a = iNameConverter;
    }

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public INameConverter getNameConverter() {
        return this.a;
    }

    @Override // com.ali.telescope.base.plugin.ITelescopeContext
    public IBeanReport getBeanReport() {
        return this.f7a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m14a(int i, String str) {
        if (!this.c) {
            return false;
        }
        for (Plugin plugin : b.m12a()) {
            if (plugin != null && !plugin.pluginID.equals(str) && plugin.isMatchBoundType(i) && !plugin.isPaused()) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(int i, String str, int i2) {
        if (!this.c) {
            this.c = true;
            for (Plugin plugin : b.m12a()) {
                if (plugin != null && !plugin.pluginID.equals(str) && plugin.isMatchBoundType(i)) {
                    plugin.onPause(i, i2);
                }
            }
            return true;
        }
        TelescopeLog.w("TelescopeContextImpl", "one pause request is already exist, may forget call resume....");
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean b(int i, String str, int i2) {
        if (this.c) {
            this.c = false;
            for (Plugin plugin : b.m12a()) {
                if (plugin != null && !plugin.pluginID.equals(str) && plugin.isMatchBoundType(i)) {
                    plugin.onResume(i, i2);
                }
            }
            return true;
        }
        TelescopeLog.w("TelescopeContextImpl", "none pause is exist...");
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Event event) {
        Set<String> set = this.f8a.get(Integer.valueOf(event.eventType));
        if (set != null) {
            Iterator<String> it = set.iterator();
            while (it.hasNext()) {
                Plugin pluginA = b.a(it.next());
                if (pluginA != null) {
                    pluginA.onEvent(event.eventType, event);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(Event event) {
        HashMap<String, String> map = new HashMap<>();
        map.put("appKey", AppConfig.appKey);
        map.put("versionName", AppConfig.versionName);
        map.put(Constants.KEY_PACKAGE_NAME, AppConfig.packageName);
        map.put("utdid", AppConfig.utdid);
        map.put("isRooted", String.valueOf(DeviceInfoManager.instance().getIsRooted()));
        map.put("isEmulator", String.valueOf(DeviceInfoManager.instance().isEmulator()));
        map.put("mobileBrand", String.valueOf(DeviceInfoManager.instance().getMobileBrand()));
        map.put("mobileModel", String.valueOf(DeviceInfoManager.instance().getMobileModel()));
        map.put("apiLevel", String.valueOf(DeviceInfoManager.instance().getApiLevel()));
        map.put("storeTotalSize", String.valueOf(DeviceInfoManager.instance().getStoreTotalSize()));
        map.put("deviceTotalMemory", String.valueOf(DeviceInfoManager.instance().getDeviceTotalMemory()));
        map.put("memoryThreshold", String.valueOf(DeviceInfoManager.instance().getMemoryThreshold()));
        map.put("cpuModel", String.valueOf(DeviceInfoManager.instance().getCpuModel()));
        map.put("cpuBrand", String.valueOf(DeviceInfoManager.instance().getCpuBrand()));
        map.put("cpuArch", String.valueOf(DeviceInfoManager.instance().getCpuArch()));
        map.put("cpuProcessCount", String.valueOf(DeviceInfoManager.instance().getCpuProcessCount()));
        map.put("cpuFreqArray", Arrays.toString(DeviceInfoManager.instance().getCpuFreqArray()));
        map.put("cpuMaxFreq", String.valueOf(DeviceInfoManager.instance().getCpuMaxFreq()));
        map.put("cpuMinFreq", String.valueOf(DeviceInfoManager.instance().getCpuMinFreq()));
        map.put("gpuMaxFreq", String.valueOf(DeviceInfoManager.instance().getGpuMaxFreq()));
        map.put("screenWidth", String.valueOf(DeviceInfoManager.instance().getScreenWidth()));
        map.put("screenHeight", String.valueOf(DeviceInfoManager.instance().getScreenHeight()));
        map.put("screenDensity", String.valueOf(DeviceInfoManager.instance().getScreenDensity()));
        if (event.eventType == 3 && this.b.size() != 0) {
            Iterator<OnAccurateBootListener> it = this.b.iterator();
            while (it.hasNext()) {
                it.next().OnAccurateBootFinished(map);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i, String str) {
        Set<String> set = this.f8a.get(Integer.valueOf(i));
        if (set != null) {
            set.remove(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(int i, String str) {
        Set<String> hashSet = this.f8a.get(Integer.valueOf(i));
        if (hashSet == null) {
            hashSet = new HashSet<>();
            this.f8a.put(Integer.valueOf(i), hashSet);
        }
        hashSet.add(str);
    }

    private boolean a() {
        return Thread.currentThread() == com.ali.telescope.internal.b.a.m6a().getThread();
    }

    public void addOnAccurateBootListener(OnAccurateBootListener onAccurateBootListener) {
        this.b.add(onAccurateBootListener);
    }
}
