package io.dcloud.common.util;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import androidx.core.content.ContextCompat;
import com.hjq.permissions.Permission;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.p044f.C2084a;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class TelephonyUtil {
    private static String AIDKEY = "aid";
    private static String AId = "";
    private static String IMEI1_KEY = "II1";
    private static String IMEI2_KEY = "II2";
    private static String[] MultiIMEITemp = null;
    private static String MultiIMEI_KEY = "mmikey";
    private static final String OLD_UUID_FILE_NAME = ".imei.txt";
    public static final String TAG = "TelephonyUtil";
    private static final String UUID_FILE_NAME = ".DC4278477faeb9.txt";
    private static boolean isGetAId = false;
    private static boolean isGetMultiIMEI = false;
    private static String randomId = null;
    private static String sImei = "";
    private static String sOriginalImeiAndBakInfo;
    private static Boolean isGetRdId = Boolean.FALSE;
    private static String sIMSI = null;
    private static boolean isGetIMSI = false;
    private static String IMSI_KEY = "isi";
    private static String sMac = null;
    private static boolean isGetMac = false;
    private static String MAC_KEY = "mc";
    private static String mImei = "";

    private static boolean checkPseudoData(String str) {
        if (PdrUtil.isEmpty(str) || str.contains("000000")) {
            return true;
        }
        str.hashCode();
        switch (str) {
        }
        return true;
    }

    private static String createRandomBSFile(Context context, File file, File file2, String str) throws IOException {
        if (!file.getParentFile().exists()) {
            file.getParentFile().mkdirs();
            file.createNewFile();
        }
        String strReplaceAll = UUID.randomUUID().toString().replaceAll(Operators.SUB, "").replaceAll("\n", "");
        byte[] bytes = strReplaceAll.getBytes();
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            fileOutputStream.write(bytes);
            fileOutputStream.flush();
            fileOutputStream.close();
            if (!FileUtil.needMediaStoreOpenFile(context) && file2 != null) {
                DHFile.copyFile(file.getPath(), file2.getPath());
            }
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        } catch (IOException e2) {
            e2.printStackTrace();
        }
        return strReplaceAll;
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x002d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String getDCloudDeviceID(Context context) {
        String strJoin;
        String bundleData = C1955SP.getBundleData(context, BaseInfo.PDR, "android_device_dcloud_id");
        if (!checkPseudoData(bundleData)) {
            return bundleData;
        }
        if (Build.VERSION.SDK_INT <= 28 || PdrUtil.isEmpty(DeviceInfo.oaids)) {
            strJoin = "";
        } else {
            String[] strArrSplit = DeviceInfo.oaids.split("\\|");
            if (strArrSplit.length > 0) {
                strJoin = strArrSplit[0];
            }
        }
        if (checkPseudoData(strJoin)) {
            String[] strArr = MultiIMEITemp;
            strJoin = strArr != null ? TextUtils.join(",", strArr) : "";
            if (checkPseudoData(strJoin)) {
                strJoin = getRandomId(context);
                if (checkPseudoData(strJoin)) {
                    strJoin = "";
                }
            }
        }
        if (PdrUtil.isEmpty(strJoin)) {
            return "";
        }
        String strMd5LowerCase32Bit = Md5Utils.md5LowerCase32Bit(strJoin);
        C1955SP.setBundleData(context, BaseInfo.PDR, "android_device_dcloud_id", strMd5LowerCase32Bit);
        return strMd5LowerCase32Bit;
    }

    public static String getIMEI(Context context) {
        return getIMEI(context, true);
    }

    public static String getIMEIS(Context context) {
        try {
            String[] multiIMEI = getMultiIMEI(context);
            if (multiIMEI != null) {
                return TextUtils.join(",", multiIMEI);
            }
        } catch (Exception unused) {
        }
        return "";
    }

    public static String getIMSI(Context context) {
        if (context == null) {
            return "";
        }
        if (ContextCompat.checkSelfPermission(context, Permission.READ_PHONE_STATE) != 0) {
            return "";
        }
        boolean zHasPrivacyForNotShown = AppRuntime.hasPrivacyForNotShown(context);
        if (!isGetIMSI && !zHasPrivacyForNotShown) {
            String str = sIMSI;
            if (str != null) {
                return str;
            }
            SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(context, C1955SP.N_DEVICE_INFO);
            if (orCreateBundle.contains(IMSI_KEY)) {
                String string = orCreateBundle.getString(IMSI_KEY, null);
                if (!PdrUtil.isEmpty(string)) {
                    sIMSI = Base64.decodeString(string, true, 10);
                }
            } else {
                int subId = getSubId(0, context);
                int subId2 = getSubId(1, context);
                if (subId == -1 && subId2 == -1) {
                    sIMSI = getAPSubId(context);
                } else {
                    String str2 = (String) getPhoneInfo(subId, context);
                    String str3 = (String) getPhoneInfo(subId2, context);
                    if (!PdrUtil.isEmpty(str2)) {
                        sIMSI = str2;
                        if (!PdrUtil.isEmpty(str3) && !str2.equals(str3)) {
                            sIMSI += "," + str3;
                        }
                    } else if (PdrUtil.isEmpty(str3)) {
                        sIMSI = getAPSubId(context);
                    } else {
                        sIMSI = str3;
                    }
                }
                C1955SP.setBundleData(orCreateBundle, IMSI_KEY, PdrUtil.isEmpty(sIMSI) ? sIMSI : Base64.encodeString(sIMSI, true, 10));
            }
            isGetIMSI = true;
            return sIMSI;
        }
        return sIMSI;
    }

    public static String[] getMultiIMEI(Context context) {
        String strOptString;
        String strOptString2;
        JSONObject jSONObject;
        if (ContextCompat.checkSelfPermission(context, Permission.READ_PHONE_STATE) != 0) {
            return null;
        }
        if (!AppRuntime.hasPrivacyForNotShown(context) && !isGetMultiIMEI) {
            SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(context, C1955SP.N_DEVICE_INFO);
            if (orCreateBundle.contains(MultiIMEI_KEY)) {
                String string = orCreateBundle.getString(MultiIMEI_KEY, null);
                if (PdrUtil.isEmpty(string)) {
                    strOptString = null;
                    strOptString2 = null;
                } else {
                    try {
                        jSONObject = new JSONObject(Base64.decodeString(string, true, 10));
                        strOptString = jSONObject.optString(IMEI1_KEY);
                    } catch (JSONException unused) {
                        strOptString = null;
                    }
                    try {
                        strOptString2 = jSONObject.optString(IMEI2_KEY);
                    } catch (JSONException unused2) {
                        strOptString2 = null;
                    }
                }
                isGetMultiIMEI = true;
            } else {
                TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
                try {
                    String str = (String) PlatformUtil.invokeMethod(telephonyManager.getClass().getName(), "getDeviceId", telephonyManager);
                    String str2 = (String) PlatformUtil.invokeMethod(telephonyManager.getClass().getName(), "getDeviceId", telephonyManager, new Class[]{Integer.TYPE}, new Object[]{1});
                    if (isUnValid(str)) {
                        str = null;
                    }
                    try {
                        strOptString2 = !isUnValid(str2) ? str2 : null;
                        try {
                            JSONObject jSONObject2 = new JSONObject();
                            jSONObject2.put(IMEI1_KEY, str);
                            jSONObject2.put(IMEI2_KEY, strOptString2);
                            C1955SP.setBundleData(orCreateBundle, MultiIMEI_KEY, Base64.encodeString(jSONObject2.toString(), true, 10));
                        } catch (Exception unused3) {
                        }
                    } catch (Exception unused4) {
                        strOptString2 = null;
                    }
                    strOptString = str;
                } catch (Exception unused5) {
                    strOptString = null;
                    strOptString2 = null;
                }
            }
            if (!isUnValid(strOptString) && !isUnValid(strOptString2)) {
                MultiIMEITemp = new String[]{strOptString, strOptString2};
            } else if (!isUnValid(strOptString)) {
                MultiIMEITemp = new String[]{strOptString};
            } else if (isUnValid(strOptString2)) {
                MultiIMEITemp = null;
            } else {
                MultiIMEITemp = new String[]{strOptString2};
            }
            isGetMultiIMEI = true;
            return MultiIMEITemp;
        }
        return MultiIMEITemp;
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x003d, code lost:
    
        r5 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static Object getPhoneInfo(int i, Context context) {
        Object systemService;
        String strM5877a;
        int i2;
        try {
            systemService = context.getSystemService("phone");
            strM5877a = C2084a.m5877a("b218W31qe2t6YWptekFs");
            i2 = Build.VERSION.SDK_INT;
        } catch (Exception unused) {
        }
        Object objInvokeMethod = i2 > 21 ? ReflectUtils.invokeMethod(systemService, strM5877a, new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)}) : i2 == 21 ? ReflectUtils.invokeMethod(systemService, strM5877a, new Class[]{Long.TYPE}, new Object[]{Integer.valueOf(i)}) : null;
        return objInvokeMethod;
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x00cb A[Catch: Exception -> 0x010e, all -> 0x011f, TryCatch #0 {Exception -> 0x010e, blocks: (B:31:0x00c4, B:37:0x00e2, B:39:0x00e8, B:41:0x00f2, B:42:0x00fc, B:34:0x00cb, B:36:0x00da), top: B:55:0x00c4 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String getRandomId(Context context) {
        boolean zNeedMediaStoreOpenFile;
        String string;
        File file;
        String str;
        File file2;
        String strSavePublicFile;
        if (isGetRdId.booleanValue()) {
            return randomId;
        }
        String string2 = null;
        try {
            zNeedMediaStoreOpenFile = FileUtil.needMediaStoreOpenFile(context);
            StringBuilder sb = new StringBuilder();
            sb.append(context.getFilesDir());
            String str2 = File.separator;
            sb.append(str2);
            sb.append(OLD_UUID_FILE_NAME);
            string = sb.toString();
            file = new File(string);
            if (!file.exists()) {
                string = context.getFilesDir() + str2 + UUID_FILE_NAME;
                file = new File(string);
            }
            if ("mounted".equalsIgnoreCase(Environment.getExternalStorageState()) && !zNeedMediaStoreOpenFile && ContextCompat.checkSelfPermission(context, Permission.WRITE_EXTERNAL_STORAGE) == 0) {
                str = Environment.getExternalStorageDirectory() + str2 + OLD_UUID_FILE_NAME;
                file2 = new File(str);
                if (!file2.exists()) {
                    str = Environment.getExternalStorageDirectory() + str2 + UUID_FILE_NAME;
                    file2 = new File(str);
                }
            } else {
                str = null;
                file2 = null;
            }
            if (file.isDirectory()) {
                file.delete();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        if (file2 != null && file2.exists() && file2.length() > 0) {
            if (zNeedMediaStoreOpenFile) {
                try {
                    if (Build.VERSION.SDK_INT < 29) {
                        string2 = IOUtil.toString(new FileInputStream(file2));
                        if (!PdrUtil.isEmpty(string2)) {
                            string2 = string2.replace("\n", "");
                        }
                    }
                    if (!TextUtils.isEmpty(string2)) {
                        if (!file.getParentFile().exists()) {
                            file.getParentFile().mkdirs();
                            file.createNewFile();
                        }
                        FileOutputStream fileOutputStream = new FileOutputStream(file);
                        fileOutputStream.write(string2.getBytes());
                        fileOutputStream.flush();
                        fileOutputStream.close();
                    }
                } catch (Exception unused) {
                }
                if (TextUtils.isEmpty(string2)) {
                    strSavePublicFile = savePublicFile(file, file2, string, str, context);
                }
            }
            randomId = string2;
            isGetRdId = Boolean.TRUE;
            return string2;
        }
        strSavePublicFile = savePublicFile(file, file2, string, str, context);
        string2 = strSavePublicFile;
        randomId = string2;
        isGetRdId = Boolean.TRUE;
        return string2;
    }

    public static String getSBBS(Context context, boolean z, boolean z2) {
        return getSBBS(context, z, z2, true);
    }

    public static String getSimOperator(Context context) {
        if (!AppRuntime.hasPrivacyForNotShown(context)) {
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager.getSimState() == 5) {
                return telephonyManager.getSimOperator();
            }
        }
        return "";
    }

    private static int getSubId(int i, Context context) {
        Uri uri = Uri.parse("content://telephony/siminfo");
        Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(uri, new String[]{"_id", "sim_id"}, "sim_id = ?", new String[]{String.valueOf(i)}, null);
            if (cursorQuery != null && cursorQuery.moveToFirst()) {
                int i2 = cursorQuery.getInt(cursorQuery.getColumnIndex("_id"));
                cursorQuery.close();
                return i2;
            }
            if (cursorQuery == null) {
                return -1;
            }
        } catch (Exception unused) {
            if (cursorQuery == null) {
                return -1;
            }
        } catch (Throwable th) {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            throw th;
        }
        cursorQuery.close();
        return -1;
    }

    @Deprecated
    public static String getWifiData(Context context) {
        Object objInvokeMethod;
        String strReplace = null;
        if (AppRuntime.hasPrivacyForNotShown(context)) {
            return null;
        }
        if (isGetMac) {
            return sMac;
        }
        SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(context, C1955SP.N_DEVICE_INFO);
        if (orCreateBundle.contains(MAC_KEY)) {
            String string = orCreateBundle.getString(MAC_KEY, null);
            if (!PdrUtil.isEmpty(string)) {
                sMac = Base64.decodeString(string, true, 10);
            }
        } else {
            Object systemService = context.getSystemService(C2084a.m5877a("f2FuYQ=="));
            if (systemService != null && (objInvokeMethod = ReflectUtils.invokeMethod(systemService, C2084a.m5877a("b218S2dmZm1rfGFnZkFmbmc"), new Class[0], new Object[0])) != null) {
                Object objInvokeMethod2 = ReflectUtils.invokeMethod(objInvokeMethod, C2084a.m5877a("b218RWlrSWxsem17ew"), new Class[0], new Object[0]);
                String str = objInvokeMethod2 != null ? (String) objInvokeMethod2 : null;
                if (!TextUtils.isEmpty(str)) {
                    strReplace = str.replace(":", "");
                }
            }
            sMac = strReplace;
            C1955SP.setBundleData(orCreateBundle, MAC_KEY, PdrUtil.isEmpty(strReplace) ? sMac : Base64.encodeString(sMac, true, 10));
        }
        isGetMac = true;
        return sMac;
    }

    private static boolean isUnValid(String str) {
        return TextUtils.isEmpty(str) || str.contains("Unknown") || str.contains("00000000");
    }

    private static String savePublicFile(File file, File file2, String str, String str2, Context context) throws IOException {
        String string;
        if (!file.exists() || file.length() <= 0) {
            return createRandomBSFile(context, file, file2, UUID_FILE_NAME);
        }
        try {
            string = IOUtil.toString(new FileInputStream(file));
        } catch (Exception unused) {
            string = null;
        }
        try {
            if (!PdrUtil.isEmpty(string)) {
                string = string.replaceAll("\n", "");
            }
            if (file2 != null && !FileUtil.needMediaStoreOpenFile(context)) {
                if (!file2.getParentFile().exists()) {
                    file2.getParentFile().mkdirs();
                    file2.createNewFile();
                }
                DHFile.copyFile(str, str2);
                return string;
            }
            return string;
        } catch (Exception unused2) {
            return string == null ? createRandomBSFile(context, file, file2, UUID_FILE_NAME) : string;
        }
    }

    public static String updateIMEI(Context context) {
        if (!PdrUtil.isEmpty(mImei)) {
            return mImei;
        }
        String[] multiIMEI = getMultiIMEI(context);
        if (multiIMEI == null) {
            mImei = "";
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (String str : multiIMEI) {
            sb.append(str);
            sb.append(",");
        }
        if (sb.lastIndexOf(",") >= sb.length() - 1) {
            String string = sb.deleteCharAt(sb.length() - 1).toString();
            mImei = string;
            return string;
        }
        String string2 = sb.toString();
        mImei = string2;
        return string2;
    }

    public static String getAId(Context context) {
        if (!isGetAId) {
            if (ContextCompat.checkSelfPermission(context, Permission.READ_PHONE_STATE) != 0) {
                return AId;
            }
            SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(context, C1955SP.N_DEVICE_INFO);
            if (orCreateBundle.contains(AIDKEY)) {
                String string = orCreateBundle.getString(AIDKEY, null);
                if (!PdrUtil.isEmpty(string)) {
                    AId = Base64.decodeString(string, true, 10);
                }
            } else {
                String string2 = Settings.Secure.getString(context.getContentResolver(), C2084a.m5877a("aWZsemdhbFdhbA=="));
                AId = string2;
                C1955SP.setBundleData(orCreateBundle, AIDKEY, PdrUtil.isEmpty(string2) ? AId : Base64.encodeString(AId, true, 10));
            }
            isGetAId = true;
        }
        return AId;
    }

    private static String getAPSubId(Context context) {
        if (Build.VERSION.SDK_INT < 29) {
            if (!AppRuntime.hasPrivacyForNotShown(context)) {
                return "";
            }
            try {
                Object objInvokeMethod = ReflectUtils.invokeMethod(context.getSystemService("phone"), C2084a.m5877a("b218W31qe2t6YWptekFs"), new Class[0], new Object[0]);
                if (objInvokeMethod != null) {
                    return (String) objInvokeMethod;
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }

    public static String getIMEI(Context context, boolean z) {
        return getIMEI(context, z, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:109:0x012a A[PHI: r4
      0x012a: PHI (r4v16 java.lang.String) = (r4v15 java.lang.String), (r4v17 java.lang.String) binds: [B:107:0x0127, B:99:0x0118] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0094 A[PHI: r5
      0x0094: PHI (r5v3 java.lang.String) = (r5v2 java.lang.String), (r5v6 java.lang.String) binds: [B:48:0x0092, B:37:0x0071] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x00de  */
    /* JADX WARN: Type inference failed for: r12v1 */
    /* JADX WARN: Type inference failed for: r12v10 */
    /* JADX WARN: Type inference failed for: r12v11 */
    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.StringBuffer] */
    /* JADX WARN: Type inference failed for: r3v14 */
    /* JADX WARN: Type inference failed for: r3v3, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v12 */
    /* JADX WARN: Type inference failed for: r4v13, types: [java.lang.CharSequence] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String getSBBS(Context context, boolean z, boolean z2, boolean z3) throws Throwable {
        String str;
        String aId;
        String strReplace;
        ?? stringBuffer = new StringBuffer();
        if (z) {
            stringBuffer.append("|");
        }
        String str2 = "";
        if (context == null) {
            return z ? "|||||" : "";
        }
        ?? r12 = z3;
        if (AppRuntime.hasPrivacyForNotShown(context)) {
            r12 = 0;
        }
        if (z && !TextUtils.isEmpty(sOriginalImeiAndBakInfo)) {
            return sOriginalImeiAndBakInfo;
        }
        if (!isUnValid(sImei) && !z) {
            return sImei;
        }
        if (isUnValid(sImei) || z) {
            try {
                if (r12 != 0) {
                    try {
                        String[] multiIMEI = getMultiIMEI(context);
                        if (multiIMEI == null || multiIMEI.length <= 0) {
                            str = "";
                        } else {
                            str = multiIMEI[0];
                            try {
                                if (multiIMEI.length > 1) {
                                    str = str + "," + multiIMEI[1];
                                }
                            } catch (Exception e) {
                                e = e;
                                Logger.m5247e(TAG, "getsbbs exception==" + e.getMessage());
                                if (z) {
                                }
                            }
                        }
                        sImei = str;
                    } catch (Exception e2) {
                        e = e2;
                        str = "";
                    } catch (Throwable th) {
                        th = th;
                        if (z) {
                            stringBuffer.append(str2).append("|");
                        }
                        throw th;
                    }
                    if (z) {
                        stringBuffer.append(str).append("|");
                    }
                } else if (z) {
                    stringBuffer.append("|");
                }
            } catch (Throwable th2) {
                th = th2;
                str2 = null;
            }
        }
        if (z) {
            stringBuffer.append("|");
        }
        boolean zIsUnValid = isUnValid(sImei);
        ?? r4 = 0;
        randomId = null;
        String randomId2 = null;
        if (z) {
            try {
                if (r12 != 0) {
                    try {
                        aId = getAId(context);
                        if (zIsUnValid) {
                            try {
                                sImei = aId;
                            } catch (Exception e3) {
                                e = e3;
                                e.printStackTrace();
                                if (z) {
                                    if (TextUtils.isEmpty(aId)) {
                                    }
                                    stringBuffer.append(aId).append("|");
                                }
                            }
                        }
                    } catch (Exception e4) {
                        e = e4;
                        aId = null;
                    } catch (Throwable th3) {
                        th = th3;
                        if (z) {
                            ?? r3 = str2;
                            if (!TextUtils.isEmpty(r4)) {
                                r3 = r4;
                            }
                            stringBuffer.append(r3).append("|");
                        }
                        throw th;
                    }
                    if (z) {
                        if (TextUtils.isEmpty(aId)) {
                            aId = "";
                        }
                        stringBuffer.append(aId).append("|");
                    }
                } else if (z) {
                    stringBuffer.append("|");
                }
            } catch (Throwable th4) {
                th = th4;
                r4 = r12;
            }
        }
        boolean zIsUnValid2 = isUnValid(sImei);
        if (zIsUnValid2 || z) {
            try {
                try {
                    randomId2 = getRandomId(context);
                    if (zIsUnValid2) {
                        sImei = randomId2;
                    }
                } catch (Exception e5) {
                    e5.printStackTrace();
                    if (z) {
                        strReplace = str2;
                        if (!TextUtils.isEmpty(randomId2)) {
                        }
                        stringBuffer.append(strReplace).append("|");
                    }
                }
                if (z) {
                    strReplace = str2;
                    if (!TextUtils.isEmpty(randomId2)) {
                        strReplace = randomId2.replace("\n", "");
                    }
                    stringBuffer.append(strReplace).append("|");
                }
            } catch (Throwable th5) {
                if (z) {
                    String strReplace2 = str2;
                    if (!TextUtils.isEmpty(randomId2)) {
                        strReplace2 = randomId2.replace("\n", "");
                    }
                    stringBuffer.append(strReplace2).append("|");
                }
                throw th5;
            }
        }
        if (!z) {
            return sImei;
        }
        String string = stringBuffer.toString();
        sOriginalImeiAndBakInfo = string;
        return string;
    }

    public static String getIMEI(Context context, boolean z, boolean z2) {
        return getSBBS(context, z, z2);
    }
}
