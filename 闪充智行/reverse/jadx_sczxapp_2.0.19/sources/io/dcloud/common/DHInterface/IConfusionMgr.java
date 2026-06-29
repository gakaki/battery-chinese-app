package io.dcloud.common.DHInterface;

import android.content.Context;
import java.io.InputStream;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public interface IConfusionMgr {
    String decodeString(String str);

    String decodeString(String str, boolean z, int i);

    String decryptStr(String str);

    String decryptStr(String str, byte b);

    String encodeString(String str, boolean z, int i);

    String getCSJClassName();

    Map<String, String> getData(String str);

    InputStream getEncryptionInputStream(String str, IApp iApp);

    String getGDTClassName();

    String getKSClassName();

    String getODS();

    String getS5DS();

    String getSIV();

    String getSK();

    String getSPK();

    String getSQK();

    String handleEncryption(Context context, byte[] bArr);

    boolean isV3Encryption();

    void recordEncryptionResources(String str, JSONObject jSONObject);

    boolean recordEncryptionV3Resources(String str, String str2);

    void removeData(String str);
}
