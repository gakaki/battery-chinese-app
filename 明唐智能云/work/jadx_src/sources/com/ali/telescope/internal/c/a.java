package com.ali.telescope.internal.c;

import android.content.Context;
import android.text.TextUtils;
import com.ali.telescope.base.plugin.PluginIDContant;
import com.ali.telescope.util.StrictRuntime;
import com.ali.telescope.util.TelescopeLog;
import com.ali.telescope.util.d;
import java.io.File;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import org.android.agoo.common.AgooConstants;
import org.android.agoo.message.MessageService;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: PluginDataManager.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private static String appVersion;
    public static String version;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static ArrayList<String> f2a = new ArrayList<>();

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private static Map<String, com.ali.telescope.internal.c.a.a> f3a = new HashMap();
    private static String a = "";

    public static void a(Context context, String str) throws Throwable {
        appVersion = str;
        String strM8a = m8a(context);
        if (TextUtils.isEmpty(strM8a)) {
            m9a();
        } else {
            a(strM8a);
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private static void m9a() {
        b();
        f2a.add(PluginIDContant.KEY_CRASH_REPORT_PLUGIN);
        f3a.put(PluginIDContant.KEY_CRASH_REPORT_PLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_CRASH_REPORT_PLUGIN, false));
        f3a.put(PluginIDContant.KEY_CPUPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_CPUPLUGIN, true));
        f3a.put(PluginIDContant.KEY_STARTPREF, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_STARTPREF, true));
        f3a.put(PluginIDContant.KEY_PAGE_LOAD_PLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_PAGE_LOAD_PLUGIN, true));
        f3a.put(PluginIDContant.KEY_SMOOTHPREF, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_SMOOTHPREF, true));
        f3a.put(PluginIDContant.KEY_MEMORYPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_MEMORYPLUGIN, true));
        f3a.put(PluginIDContant.KEY_MEMLEAKPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_MEMLEAKPLUGIN, true));
        f3a.put(PluginIDContant.KEY_APP_EVENT_DETECT_PLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_APP_EVENT_DETECT_PLUGIN, true));
        f3a.put(PluginIDContant.KEY_MEMBITMAPPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_MEMBITMAPPLUGIN, true));
        f3a.put(PluginIDContant.KEY_FDOVERFLOWPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_FDOVERFLOWPLUGIN, true));
        f3a.put(PluginIDContant.KEY_MAINTHREADBLOCKPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_MAINTHREADBLOCKPLUGIN, true));
        f3a.put(PluginIDContant.KEY_MAINTHREADIOPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_MAINTHREADIOPLUGIN, true));
        f3a.put(PluginIDContant.KEY_RESOURCELEAKPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_RESOURCELEAKPLUGIN, true));
        f3a.put(PluginIDContant.KEY_UPLOADPLUGIN, new com.ali.telescope.internal.c.a.a(PluginIDContant.KEY_UPLOADPLUGIN, true));
        version = AgooConstants.ACK_REMOVE_PACKAGE;
    }

    private static void a(String str) {
        String string = MessageService.MSG_DB_READY_REPORT;
        HashMap map = new HashMap();
        ArrayList<String> arrayList = new ArrayList<>();
        boolean z = false;
        try {
            JSONObject jSONObject = new JSONObject(str);
            string = jSONObject.getString("version");
            if (jSONObject.has("forceDisable")) {
                JSONArray jSONArray = jSONObject.getJSONArray("forceDisable");
                for (int i = 0; i < jSONArray.length(); i++) {
                    arrayList.add(jSONArray.getString(i));
                }
            } else {
                TelescopeLog.i("PluginDataManager", "localConfig file no 'disable' phase!");
            }
            JSONArray jSONArray2 = jSONObject.getJSONArray("plugins");
            for (int i2 = 0; i2 < jSONArray2.length(); i2++) {
                JSONObject jSONObject2 = jSONArray2.getJSONObject(i2);
                String string2 = jSONObject2.getString("name");
                map.put(string2, new com.ali.telescope.internal.c.a.a(string2, jSONObject2.getBoolean("enable"), jSONObject2.has(com.heytap.mcssdk.constant.b.D) ? jSONObject2.getJSONObject(com.heytap.mcssdk.constant.b.D) : null));
            }
            z = true;
        } catch (JSONException e) {
            StrictRuntime.onHandle("PluginDataManager", "localConfig file json error", e);
        } catch (Exception e2) {
            StrictRuntime.onHandle("PluginDataManager", "localConfig file error", e2);
        }
        if (z) {
            b();
            f3a = map;
            f2a = arrayList;
            version = string;
            a = str;
        }
    }

    public static void b() {
        f3a.clear();
        f2a.clear();
    }

    public static Map<String, com.ali.telescope.internal.c.a.a> a() {
        return f3a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static boolean m10a(String str) {
        return f2a.contains(str);
    }

    public static void a(String str, Context context) {
        if (TextUtils.isEmpty(str) || str.equals(a)) {
            return;
        }
        File fileA = a(context);
        if (!fileA.getParentFile().exists()) {
            fileA.getParentFile().mkdirs();
        }
        synchronized (a) {
            try {
                com.ali.telescope.util.c.a(fileA, str, Charset.forName("utf-8"));
                a = str;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static String m8a(Context context) throws Throwable {
        String strA;
        File fileA = a(context);
        try {
            if (fileA.exists() && fileA.length() > 0) {
                strA = com.ali.telescope.util.c.a(fileA, Charset.forName("utf-8"));
            } else {
                strA = d.a(context.getAssets().open("telescope/pluginConfig.json"), Charset.forName("utf-8"));
            }
            return strA;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    private static File a(Context context) {
        File file = new File(com.ali.telescope.util.c.a(context, "config"));
        if (!file.exists()) {
            file.mkdir();
        }
        return new File(file, String.format("plugin_config_%s.json", appVersion));
    }
}
