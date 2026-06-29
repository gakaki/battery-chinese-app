package com.g.gysdk.a;

import android.text.TextUtils;
import com.getui.gtc.server.ServerManager;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class aj {
    static {
        a();
    }

    public static String a(String str) {
        try {
            return ServerManager.getServer(str);
        } catch (Throwable th) {
            ap.e(th);
            return "";
        }
    }

    private static void a() {
        try {
            HashMap map = new HashMap();
            String strA = av.a("GY_CS", "");
            map.put("gy.cs", Arrays.asList("https://c-gy.getui.net,https://c-gy.gepush.com".split(",")));
            if (!TextUtils.isEmpty(strA)) {
                map.put("gy.cs", Arrays.asList(strA.split(",")));
            }
            String strA2 = av.a("GY_BS", "");
            map.put("gy.bs", Arrays.asList("https://b-gy.getui.net,https://b-gy.gepush.com".split(",")));
            if (!TextUtils.isEmpty(strA2)) {
                map.put("gy.bs", Arrays.asList(strA2.split(",")));
            }
            String strA3 = av.a("GY_AS", "");
            map.put("gy.as", Arrays.asList("https://gy.getui.net,https://gy.gepush.com".split(",")));
            if (!TextUtils.isEmpty(strA3)) {
                map.put("gy.as", Arrays.asList(strA3.split(",")));
            }
            ServerManager.addBuildInServerMap(map);
            List<String> buildInServers = ServerManager.getBuildInServers("gy.cs");
            StringBuilder sb = new StringBuilder("getBuildInServers gy.cs:");
            sb.append(buildInServers != null ? buildInServers.toString() : "null");
            ap.a(sb.toString());
            List<String> buildInServers2 = ServerManager.getBuildInServers("gy.bs");
            StringBuilder sb2 = new StringBuilder("getBuildInServers gy.bs:");
            sb2.append(buildInServers2 != null ? buildInServers2.toString() : "null");
            ap.a(sb2.toString());
            List<String> buildInServers3 = ServerManager.getBuildInServers("gy.as");
            StringBuilder sb3 = new StringBuilder("getBuildInServers gy.as:");
            sb3.append(buildInServers3 != null ? buildInServers3.toString() : "null");
            ap.a(sb3.toString());
        } catch (Throwable th) {
            ap.e(th);
        }
    }

    public static boolean a(String str, String str2) {
        try {
            return ServerManager.switchServer(str, str2);
        } catch (Throwable th) {
            ap.e(th);
            return false;
        }
    }

    public static void b(String str, String str2) {
        try {
            ServerManager.confirmServer(str, str2);
        } catch (Throwable th) {
            ap.e(th);
        }
    }
}
