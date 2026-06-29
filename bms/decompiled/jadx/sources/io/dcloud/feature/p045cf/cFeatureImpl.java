package io.dcloud.feature.p045cf;

import android.content.Context;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.ep.StringU;
import io.dcloud.p043ep.C2082c;
import java.io.InputStream;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class cFeatureImpl {
    public static Map<String, String> getData(String appid) {
        return C2082c.m5866a().m5870a(appid);
    }

    public static InputStream getEncryptionInputStream(String url, IApp app) {
        return C2082c.m5867a(url, app);
    }

    public static String getString(char[] args) {
        return StringU.getString(args);
    }

    public static String handleEncryption(Context context, byte[] bytes) {
        return C2082c.m5868a(context, bytes);
    }

    public static void recordEncryptionResources(String key, JSONObject confusionData) {
        C2082c.m5869a(key, confusionData);
    }

    public static void removeData(String key) {
        C2082c.m5866a().m5872b(key);
    }

    public static String getString(char[] args, int count) {
        return StringU.getString(args, count);
    }
}
