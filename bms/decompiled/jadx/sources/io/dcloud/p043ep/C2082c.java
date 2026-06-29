package io.dcloud.p043ep;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import android.webkit.URLUtil;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.adapter.p029ui.webview.WebResUtil;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.util.Base64;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.FileUtil;
import io.dcloud.common.util.IOUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.PdrUtil;
import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.ep.c */
/* JADX INFO: loaded from: classes2.dex */
public class C2082c {

    /* JADX INFO: renamed from: a */
    private HashMap<String, Map<String, String>> f5582a;

    /* JADX INFO: renamed from: io.dcloud.ep.c$b */
    private static class b {

        /* JADX INFO: renamed from: a */
        public static final C2082c f5583a = new C2082c();
    }

    /* JADX INFO: renamed from: a */
    public static C2082c m5866a() {
        return b.f5583a;
    }

    /* JADX INFO: renamed from: b */
    public void m5872b(String key) {
        this.f5582a.remove(key);
    }

    private C2082c() {
        this.f5582a = new HashMap<>();
    }

    /* JADX INFO: renamed from: a */
    public void m5871a(String appid, Map<String, String> data) {
        this.f5582a.put(appid, data);
    }

    /* JADX INFO: renamed from: a */
    public Map<String, String> m5870a(String appid) {
        return this.f5582a.get(appid);
    }

    /* JADX INFO: renamed from: a */
    public static void m5869a(String key, JSONObject confusionData) {
        JSONObject jSONObject;
        if (confusionData == null || !confusionData.has(IApp.ConfigProperty.CONFIG_RESOURCES) || (jSONObject = JSONUtil.getJSONObject(confusionData, IApp.ConfigProperty.CONFIG_RESOURCES)) == null) {
            return;
        }
        HashMap map = new HashMap();
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            if (jSONObject.has(next)) {
                try {
                    JSONObject jSONObject2 = jSONObject.getJSONObject(next);
                    if (jSONObject2 != null && jSONObject2.has(IApp.ConfigProperty.CONFIG_ALGORITHM) && jSONObject2.has(IApp.ConfigProperty.CONFIG_KEY)) {
                        jSONObject2.getString(IApp.ConfigProperty.CONFIG_ALGORITHM);
                        map.put(next, jSONObject2.getString(IApp.ConfigProperty.CONFIG_KEY));
                    }
                } catch (JSONException e) {
                    e.printStackTrace();
                }
            }
        }
        if (map.size() > 0) {
            m5866a().m5872b(key);
            m5866a().m5871a(key, map);
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m5868a(Context context, byte[] bytes) {
        if (bytes != null && bytes.length > 8) {
            if (bytes[0] == 5 && bytes[1] == 15 && bytes[2] == 53 && bytes[3] == 43) {
                byte b2 = bytes[7];
                String hexString = Integer.toHexString(bytes[5] & 255);
                String hexString2 = Integer.toHexString(bytes[6] & 255);
                int i = (Integer.parseInt(hexString, 16) << 8) + Integer.parseInt(hexString2, 16);
                byte[] bArr = new byte[i];
                for (int i2 = 0; i2 < i; i2++) {
                    bArr[i2] = bytes[i2 + 8];
                }
                try {
                    String str = new String(C2083d.m5874a(bArr, C2083d.m5873a(C2081b.m5862a(context, b2))));
                    byte[] bArr2 = new byte[(bytes.length - i) - 8];
                    for (int i3 = 0; i3 < (bytes.length - i) - 8; i3++) {
                        bArr2[i3] = bytes[i3 + i + 8];
                    }
                    return C2080a.m5856a(C2080a.m5857a(bArr2), str, Base64.decodeString(C2081b.m5861a(), true, 64));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
        return null;
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x005d  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x005f  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0062  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x00a9  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00ba  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x00c3  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static InputStream m5867a(String url, IApp app) {
        String str;
        File file;
        boolean z;
        boolean z2;
        InputStream fileInputStream;
        if (TextUtils.isEmpty(url) || app == null || URLUtil.isNetworkUrl(url)) {
            return null;
        }
        String strStripQuery = PdrUtil.stripQuery(PdrUtil.stripAnchor(url));
        String relPath = WebResUtil.getRelPath(strStripQuery, app);
        try {
            if (WebResUtil.isWap2appTemplateFile(app, relPath) && BaseInfo.isWap2AppAppid(app.obtainAppId())) {
                Map<String, String> mapM5870a = m5866a().m5870a("__w2a__template__");
                file = new File(WebResUtil.handleWap2appTemplateFilePath(relPath));
                if (mapM5870a != null && mapM5870a.containsKey(relPath)) {
                    str = mapM5870a.get(relPath);
                    z = true;
                    z2 = app.obtainRunningAppMode() != 1;
                    if (file == null) {
                        Map<String, String> mapM5870a2 = m5866a().m5870a(app.obtainAppId());
                        if (mapM5870a2 != null && mapM5870a2.containsKey(relPath)) {
                            str = mapM5870a2.get(relPath);
                        }
                        if (strStripQuery.startsWith(DeviceInfo.FILE_PROTOCOL)) {
                            try {
                                Uri uri = Uri.parse(strStripQuery);
                                if (uri != null) {
                                    file = new File(uri.getPath());
                                }
                            } catch (Exception unused) {
                            }
                        } else {
                            file = new File(strStripQuery);
                        }
                    }
                    if (file != null && !z2) {
                        return null;
                    }
                    if (!z2 && !z) {
                        fileInputStream = PlatformUtil.getInputStream(url, 0);
                    } else {
                        fileInputStream = (file == null && file.exists()) ? FileUtil.getFileInputStream(app.getActivity(), file) : null;
                    }
                    if (!TextUtils.isEmpty(str)) {
                        byte[] bArrM5859a = z ? BaseInfo.mW2AE.get(relPath) : null;
                        if (bArrM5859a == null) {
                            DataInputStream dataInputStream = new DataInputStream(fileInputStream);
                            byte[] bytes = IOUtil.getBytes(dataInputStream);
                            IOUtil.close(dataInputStream);
                            bArrM5859a = C2080a.m5859a(bytes, str, Base64.decodeString(C2081b.m5861a(), true, 64));
                            if (bArrM5859a == null) {
                                bArrM5859a = C2080a.m5859a(bytes, str, Base64.decodeString(C2081b.m5861a(), true, 64));
                            }
                            if (z && bArrM5859a != null) {
                                BaseInfo.mW2AE.put(relPath, bArrM5859a);
                            }
                        }
                        if (bArrM5859a == null) {
                            return null;
                        }
                        fileInputStream = new ByteArrayInputStream(bArrM5859a);
                    }
                    return fileInputStream;
                }
                str = null;
            } else {
                str = null;
                file = null;
            }
            if (!z2) {
                if (file == null) {
                }
            }
            if (!TextUtils.isEmpty(str)) {
            }
            return fileInputStream;
        } catch (FileNotFoundException e) {
            e.printStackTrace();
            return null;
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
        z = false;
        if (app.obtainRunningAppMode() != 1) {
        }
        if (file == null) {
        }
        if (file != null) {
        }
    }
}
