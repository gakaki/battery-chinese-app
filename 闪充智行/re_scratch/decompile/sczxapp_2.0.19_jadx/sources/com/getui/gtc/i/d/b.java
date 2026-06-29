package com.getui.gtc.i.d;

import android.content.Context;
import android.provider.Settings;
import android.text.TextUtils;
import com.getui.gtc.a.a.e;
import com.getui.gtc.a.a.f;
import com.getui.gtc.api.OnDycEnableChangedListener;
import com.getui.gtc.base.GtcProvider;
import com.getui.gtc.base.util.CommonUtil;
import com.getui.gtc.base.util.ScheduleQueue;
import com.getui.gtc.dim.AllowSysCall;
import com.getui.gtc.dim.DimManager;
import com.getui.gtc.f.c;
import com.taobao.weex.ui.component.WXBasicComponentType;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class b {
    private final AtomicBoolean a;

    static class a extends f {
        a(e eVar) {
            this.e = eVar;
        }

        @Override // com.getui.gtc.a.a.f
        public final void a() {
            if (this.e != null) {
                try {
                    this.e.a(null);
                } catch (Throwable th) {
                    com.getui.gtc.i.c.a.c(th);
                }
            }
        }

        @Override // com.getui.gtc.a.a.f
        public final void a(int i) {
            if (this.e != null) {
                try {
                    this.e.a(null);
                } catch (Throwable th) {
                    com.getui.gtc.i.c.a.c(th);
                }
            }
        }

        @Override // com.getui.gtc.a.a.f
        public final void a(Map<String, List<String>> map, byte[] bArr) {
            try {
                if (this.e != null) {
                    HashMap map2 = new HashMap();
                    map2.put(WXBasicComponentType.HEADER, map);
                    map2.put("data", new String(bArr, "utf-8"));
                    this.e.a(map2);
                }
            } catch (Throwable th) {
                com.getui.gtc.i.c.a.c(th);
            }
        }
    }

    /* JADX INFO: renamed from: com.getui.gtc.i.d.b$b, reason: collision with other inner class name */
    public static class C0073b {
        private static final b a = new b(0);
    }

    private b() {
        this.a = new AtomicBoolean(false);
        final Map<String, String> mapA = c.a(43200000L, new com.getui.gtc.f.e() { // from class: com.getui.gtc.i.d.b.1
            @Override // com.getui.gtc.f.e
            public final void a(String str) {
            }

            /* JADX WARN: Failed to find 'out' block for switch in B:15:0x009a. Please report as an issue. */
            /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
            @Override // com.getui.gtc.f.e
            public final void a(Map<String, String> map, Map<String, String> map2) {
                OnDycEnableChangedListener[] onDycEnableChangedListenerArr;
                String str;
                Boolean bool;
                AllowSysCall allowSysCall;
                b.this.a(map2);
                com.getui.gtc.f.b bVarA = com.getui.gtc.f.b.a();
                if (map2 != null) {
                    if (bVarA.b.compareAndSet(false, true)) {
                        try {
                            synchronized (bVarA.b) {
                                onDycEnableChangedListenerArr = (OnDycEnableChangedListener[]) bVarA.a.toArray(new OnDycEnableChangedListener[0]);
                                bVarA.a.clear();
                            }
                            com.getui.gtc.i.c.a.a("dycEnable changed start check");
                            HashMap map3 = new HashMap();
                            String[] strArr = {"dim-2-1-1-1", "dim-2-1-1-3", "dim-2-1-1-4", "dim-2-1-2-1", "dim-2-1-2-3", "dim-2-1-2-4", "dim-2-1-3-1", "dim-2-1-3-2", "dim-2-1-4-1", "dim-2-1-5-1", "dim-2-1-5-2", "dim-2-1-6-1", "dim-2-1-6-3", "dim-2-1-6-4", "dim-2-1-7-1", "dim-2-1-8-1", "dim-2-1-9-1", "dim-2-1-10-1", "dim-2-1-11-1", "dim-2-1-12-1", "dim-2-1-13-1", "dim-2-1-14-1", "dim-2-1-15-1", "dim-2-1-16-1", "dim-2-1-16-2", "dim-2-1-17-1", "dim-2-1-17-2", "dim-2-1-17-3", "dim-2-1-17-4", "dim-2-1-18-1", "dim-2-1-18-2", "dim-2-1-18-3", "dim-2-1-18-4", "dim-2-1-19-1", "dim-2-1-19-2", "dim-2-1-21-1", "dim-2-1-21-2", "dim-2-1-21-3", "dim-2-1-21-5"};
                            for (int i = 0; i < 39; i++) {
                                String str2 = strArr[i];
                                switch (str2.hashCode()) {
                                    case 320892099:
                                        allowSysCall = str2.equals("dim-2-1-14-1") ? AllowSysCall.NOT_ALLOW : AllowSysCall.ALL_ALLOW;
                                        break;
                                    case 320894021:
                                        if (str2.equals("dim-2-1-16-1")) {
                                        }
                                        break;
                                    case 320894022:
                                        if (str2.equals("dim-2-1-16-2")) {
                                        }
                                        break;
                                    case 320894982:
                                        if (str2.equals("dim-2-1-17-1")) {
                                        }
                                        break;
                                    case 320894983:
                                        if (str2.equals("dim-2-1-17-2")) {
                                        }
                                        break;
                                    case 320894984:
                                        if (str2.equals("dim-2-1-17-3")) {
                                        }
                                        break;
                                    case 320894985:
                                        if (str2.equals("dim-2-1-17-4")) {
                                        }
                                        break;
                                    case 320895943:
                                        if (str2.equals("dim-2-1-18-1")) {
                                        }
                                        break;
                                    case 320895944:
                                        if (str2.equals("dim-2-1-18-2")) {
                                        }
                                        break;
                                    case 320895945:
                                        if (str2.equals("dim-2-1-18-3")) {
                                        }
                                        break;
                                    case 320895946:
                                        if (str2.equals("dim-2-1-18-4")) {
                                        }
                                        break;
                                    case 320896904:
                                        if (str2.equals("dim-2-1-19-1")) {
                                        }
                                        break;
                                    case 320896905:
                                        if (str2.equals("dim-2-1-19-2")) {
                                        }
                                        break;
                                    case 320919007:
                                        if (str2.equals("dim-2-1-21-1")) {
                                        }
                                        break;
                                    case 320919008:
                                        if (str2.equals("dim-2-1-21-2")) {
                                        }
                                        break;
                                    case 320919009:
                                        if (str2.equals("dim-2-1-21-3")) {
                                        }
                                        break;
                                    case 320919011:
                                        if (str2.equals("dim-2-1-21-5")) {
                                        }
                                        break;
                                    case 1672919129:
                                        if (str2.equals("dim-2-1-1-1")) {
                                        }
                                        break;
                                    case 1672919131:
                                        if (str2.equals("dim-2-1-1-3")) {
                                        }
                                        break;
                                    case 1672919132:
                                        if (str2.equals("dim-2-1-1-4")) {
                                        }
                                        break;
                                    case 1672920090:
                                        if (str2.equals("dim-2-1-2-1")) {
                                        }
                                        break;
                                    case 1672920092:
                                        if (str2.equals("dim-2-1-2-3")) {
                                        }
                                        break;
                                    case 1672920093:
                                        if (str2.equals("dim-2-1-2-4")) {
                                        }
                                        break;
                                    case 1672921051:
                                        if (str2.equals("dim-2-1-3-1")) {
                                        }
                                        break;
                                    case 1672921052:
                                        if (str2.equals("dim-2-1-3-2")) {
                                        }
                                        break;
                                    case 1672922012:
                                        if (str2.equals("dim-2-1-4-1")) {
                                        }
                                        break;
                                    case 1672923934:
                                        if (str2.equals("dim-2-1-6-1")) {
                                        }
                                        break;
                                    case 1672923936:
                                        if (str2.equals("dim-2-1-6-3")) {
                                        }
                                        break;
                                    case 1672923937:
                                        if (str2.equals("dim-2-1-6-4")) {
                                        }
                                        break;
                                    case 1672924895:
                                        if (str2.equals("dim-2-1-7-1")) {
                                        }
                                        break;
                                    case 1672925856:
                                        if (str2.equals("dim-2-1-8-1")) {
                                        }
                                        break;
                                    default:
                                        break;
                                }
                                map3.put(str2, Boolean.valueOf(allowSysCall != AllowSysCall.NOT_ALLOW));
                            }
                            HashMap map4 = new HashMap(map3);
                            if (map == null) {
                                com.getui.gtc.i.c.a.a("dycEnable this new user");
                            } else {
                                Map<String, Boolean> mapB = com.getui.gtc.f.b.b(map);
                                Boolean bool2 = mapB.get("dim-2-2-0-1");
                                for (int i2 = 0; i2 < 39; i2++) {
                                    String str3 = strArr[i2];
                                    Boolean bool3 = mapB.get(str3);
                                    if (bool3 != null) {
                                        map4.put(str3, bool3);
                                    } else if (bool2 != null) {
                                        map4.put(str3, bool2);
                                    }
                                }
                            }
                            HashMap map5 = new HashMap(map3);
                            Map<String, Boolean> mapB2 = com.getui.gtc.f.b.b(map2);
                            Boolean bool4 = mapB2.get("dim-2-2-0-1");
                            for (int i3 = 0; i3 < 39; i3++) {
                                String str4 = strArr[i3];
                                Boolean bool5 = mapB2.get(str4);
                                if (bool5 != null) {
                                    map5.put(str4, bool5);
                                } else if (bool4 != null) {
                                    map5.put(str4, bool4);
                                }
                            }
                            HashMap map6 = new HashMap();
                            for (int i4 = 0; i4 < 39; i4++) {
                                String str5 = strArr[i4];
                                Boolean bool6 = (Boolean) map4.get(str5);
                                Boolean bool7 = (Boolean) map5.get(str5);
                                if (bool6 != null && bool7 != null && !bool6.equals(bool7)) {
                                    map6.put(str5, bool7);
                                }
                            }
                            String strA = com.getui.gtc.f.b.a(map4);
                            String strA2 = com.getui.gtc.f.b.a(map5);
                            if (!strA.equals(strA2)) {
                                if (strA2.contains("1")) {
                                    str = "dim-2-1-21-4";
                                    bool = Boolean.TRUE;
                                } else {
                                    str = "dim-2-1-21-4";
                                    bool = Boolean.FALSE;
                                }
                                map6.put(str, bool);
                            }
                            if (map6.isEmpty()) {
                                com.getui.gtc.i.c.a.a("dycEnable not changed");
                            } else {
                                com.getui.gtc.i.c.a.a("dycEnable changed listener size: " + onDycEnableChangedListenerArr.length + ", result: " + map6);
                                for (OnDycEnableChangedListener onDycEnableChangedListener : onDycEnableChangedListenerArr) {
                                    onDycEnableChangedListener.onDycEnableChanged(map6);
                                }
                            }
                        } catch (Throwable th) {
                            com.getui.gtc.i.c.a.c(th);
                        }
                    } else {
                        com.getui.gtc.i.c.a.a("dycEnable listener only once");
                    }
                }
                com.getui.gtc.i.c.b.a(map2);
            }
        });
        a(mapA);
        ScheduleQueue.getInstance().addSchedule(new Runnable() { // from class: com.getui.gtc.i.d.b.2
            @Override // java.lang.Runnable
            public final void run() {
                com.getui.gtc.i.c.b.a((Map<String, String>) mapA);
            }
        });
    }

    /* synthetic */ b(byte b) {
        this();
    }

    private void a() {
        if (this.a.getAndSet(true) || a(GtcProvider.context())) {
            return;
        }
        a aVar = new a(new e() { // from class: com.getui.gtc.i.d.b.3
            @Override // com.getui.gtc.a.a.e
            public final void a(Object obj) throws Throwable {
                Map map;
                List<String> list;
                if (obj instanceof HashMap) {
                    HashMap map2 = (HashMap) obj;
                    if (map2.size() <= 0 || (map = (Map) map2.get(WXBasicComponentType.HEADER)) == null || map.size() <= 0 || (list = (List) map.get("Date")) == null) {
                        return;
                    }
                    for (String str : list) {
                        if (str.contains(":") && str.contains("GMT")) {
                            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("EEE, dd MMM yyyy hh:mm:ss z", Locale.ENGLISH);
                            simpleDateFormat.setTimeZone(TimeZone.getTimeZone("GMT"));
                            Date date = simpleDateFormat.parse(str);
                            long time = date.getTime();
                            long jCurrentTimeMillis = System.currentTimeMillis();
                            if (jCurrentTimeMillis != time) {
                                long j = time - jCurrentTimeMillis;
                                com.getui.gtc.i.c.a.a("serverDate:" + date + ", localTimeByServerTimeDiff:" + j);
                                DimManager.getInstance().set("dim-2-2-4-1", "dim-2-2-4-1", String.valueOf(j));
                            }
                        }
                    }
                }
            }
        });
        aVar.a = "https://sdk-open-phone.getui.com/";
        ScheduleQueue.getInstance().addSchedule(new com.getui.gtc.a.a.b(aVar));
    }

    private static boolean a(Context context) {
        return CommonUtil.isAppForeground() && Settings.System.getInt(context.getContentResolver(), "auto_time", 1) == 1;
    }

    final void a(Map<String, String> map) {
        if (map == null || map.isEmpty()) {
            return;
        }
        try {
            DimManager.getInstance().set("dim-2-2-1-1", "dim-2-2-1-1", new JSONObject(map).toString());
            String str = map.get("sdk.gtc.dim.halfclosed.enable");
            if (TextUtils.isEmpty(str) || "none".equals(str)) {
                return;
            }
            a();
        } catch (Throwable th) {
            com.getui.gtc.i.c.a.b(th);
        }
    }
}
