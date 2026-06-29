package com.taobao.weex.utils;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import androidx.collection.LruCache;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.WXSDKManager;
import com.taobao.weex.adapter.IWXConfigAdapter;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.constant.AbsoluteConst;

/* JADX INFO: loaded from: classes2.dex */
public class WXUtils {
    private static final int HUNDRED = 100;
    public static final char PERCENT = '%';
    static final LruCache<String, Integer> sCache = new LruCache<>(64);
    private static final long sInterval = System.currentTimeMillis() - SystemClock.uptimeMillis();

    public static boolean checkGreyConfig(String str, String str2, String str3) {
        IWXConfigAdapter wxConfigAdapter = WXSDKManager.getInstance().getWxConfigAdapter();
        if (wxConfigAdapter == null) {
            return false;
        }
        double dDoubleValue = 100.0d;
        double dRandom = Math.random() * 100.0d;
        try {
            dDoubleValue = Double.valueOf(wxConfigAdapter.getConfig(str, str2, str3)).doubleValue();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return dRandom < dDoubleValue;
    }

    public static float fastGetFloat(String str) {
        return fastGetFloat(str, 2.1474836E9f);
    }

    public static float fastGetFloat(String str, float f) {
        int i;
        boolean z;
        char cCharAt;
        char cCharAt2;
        float f2 = 0.0f;
        if (TextUtils.isEmpty(str)) {
            return 0.0f;
        }
        if (str.charAt(0) == '-') {
            i = 1;
            z = false;
        } else {
            i = str.charAt(0) == '+' ? 1 : 0;
            z = true;
        }
        while (i < str.length() && (cCharAt2 = str.charAt(i)) >= '0' && cCharAt2 <= '9') {
            f2 = ((f2 * 10.0f) + cCharAt2) - 48.0f;
            i++;
        }
        if (i < str.length() && str.charAt(i) == '.') {
            int i2 = i + 1;
            int i3 = 10;
            for (int i4 = 0; i2 < str.length() && i4 < f && (cCharAt = str.charAt(i2)) >= '0' && cCharAt <= '9'; i4++) {
                f2 += (cCharAt - '0') / i3;
                i3 *= 10;
                i2++;
            }
        }
        return !z ? f2 * (-1.0f) : f2;
    }

    private static float floatByViewport(Object obj, float f) {
        StringBuilder sb;
        if (obj == null) {
            return Float.NaN;
        }
        String strTrim = obj.toString().trim();
        if ("auto".equals(strTrim) || Constants.Name.UNDEFINED.equals(strTrim) || TextUtils.isEmpty(strTrim)) {
            WXLogUtils.m5037e("Argument Warning ! value is " + strTrim + "And default Value:NaN");
            return Float.NaN;
        }
        if (strTrim.endsWith("wx")) {
            try {
                return transferWx(strTrim, f);
            } catch (NumberFormatException e) {
                e = e;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e2) {
                e = e2;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else if (!strTrim.endsWith("px")) {
            try {
                return Float.parseFloat(strTrim);
            } catch (NumberFormatException e3) {
                e = e3;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e4) {
                e = e4;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else if (strTrim.length() <= 3 || !(strTrim.endsWith("rpx") || strTrim.endsWith("upx"))) {
            try {
                return Float.parseFloat(strTrim.substring(0, strTrim.indexOf("px")));
            } catch (NumberFormatException e5) {
                e = e5;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e6) {
                e = e6;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else {
            try {
                return transferRpxAndUpx(strTrim.substring(0, strTrim.length() - 3), 750.0f);
            } catch (NumberFormatException e7) {
                e = e7;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e8) {
                e = e8;
                sb = new StringBuilder("Argument error! value is ");
            }
        }
        sb.append(obj);
        WXLogUtils.m5039e(sb.toString(), e);
        return Float.NaN;
    }

    public static long getAvailMemory(Context context) {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        activityManager.getMemoryInfo(memoryInfo);
        WXLogUtils.m5050w("app AvailMemory ---->>>" + (memoryInfo.availMem / 1048576));
        return memoryInfo.availMem / 1048576;
    }

    public static Boolean getBoolean(Object obj, Boolean bool) {
        return obj == null ? bool : TextUtils.equals(AbsoluteConst.FALSE, obj.toString()) ? Boolean.FALSE : TextUtils.equals(AbsoluteConst.TRUE, obj.toString()) ? Boolean.TRUE : bool;
    }

    public static String getBundleBanner(String str) {
        int i;
        int iIndexLineBreak;
        int iIndexOf = str.indexOf("/*!");
        if (iIndexOf == -1 || (iIndexLineBreak = indexLineBreak(str, (i = iIndexOf + 3))) == -1) {
            return null;
        }
        int i2 = Integer.parseInt(str.substring(i, iIndexLineBreak));
        int i3 = iIndexLineBreak + 1;
        String strSubstring = str.substring(i3, i2 + i3);
        int iLastIndexOf = strSubstring.lastIndexOf("!*/");
        if (iLastIndexOf == -1) {
            return null;
        }
        String strSubstring2 = strSubstring.substring(0, iLastIndexOf);
        StringBuilder sb = new StringBuilder();
        for (String str2 : splitLineBreak(strSubstring2)) {
            sb.append(str2.replaceFirst("\\*", ""));
        }
        return sb.toString();
    }

    public static LruCache getCache() {
        return sCache;
    }

    @Deprecated
    public static double getDouble(Object obj) {
        StringBuilder sb;
        if (obj == null) {
            return 0.0d;
        }
        String strTrim = obj.toString().trim();
        if (strTrim.endsWith("wx")) {
            if (WXEnvironment.isApkDebugable()) {
                WXLogUtils.m5050w("the value of " + obj + " use wx unit, which will be not supported soon after.");
            }
            try {
                return transferWx(strTrim, 750.0f);
            } catch (NumberFormatException e) {
                e = e;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e2) {
                e = e2;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else if (!strTrim.endsWith("px")) {
            try {
                return Double.parseDouble(strTrim);
            } catch (NumberFormatException e3) {
                e = e3;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e4) {
                e = e4;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else if (strTrim.length() <= 3 || !(strTrim.endsWith("rpx") || strTrim.endsWith("upx"))) {
            try {
                return Double.parseDouble(strTrim.substring(0, strTrim.indexOf("px")));
            } catch (NumberFormatException e5) {
                e = e5;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e6) {
                e = e6;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else {
            try {
                return transferRpxAndUpx(strTrim.substring(0, strTrim.length() - 3), 750.0f);
            } catch (NumberFormatException e7) {
                e = e7;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e8) {
                e = e8;
                sb = new StringBuilder("Argument error! value is ");
            }
        }
        sb.append(obj);
        WXLogUtils.m5039e(sb.toString(), e);
        return 0.0d;
    }

    public static long getFixUnixTime() {
        return sInterval + SystemClock.uptimeMillis();
    }

    public static float getFloat(Object obj) {
        return getFloat(obj, Float.valueOf(Float.NaN)).floatValue();
    }

    public static Float getFloat(Object obj, Float f) {
        StringBuilder sb;
        if (obj == null) {
            return f;
        }
        String strTrim = obj.toString().trim();
        if ("auto".equals(strTrim) || Constants.Name.UNDEFINED.equals(strTrim) || TextUtils.isEmpty(strTrim)) {
            WXLogUtils.m5037e("Argument Warning ! value is " + strTrim + "And default Value:NaN");
            return f;
        }
        String str = "Argument error! value is ";
        if (strTrim.endsWith("wx")) {
            try {
                return Float.valueOf(transferWx(strTrim, 750.0f));
            } catch (NumberFormatException e) {
                e = e;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                return f;
            } catch (Exception e2) {
                e = e2;
                sb = new StringBuilder();
            }
        } else if (!strTrim.endsWith("px")) {
            try {
                return Float.valueOf(Float.parseFloat(strTrim));
            } catch (NumberFormatException e3) {
                e = e3;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                return f;
            } catch (Exception e4) {
                e = e4;
                sb = new StringBuilder();
            }
        } else if (strTrim.length() <= 3 || !(strTrim.endsWith("rpx") || strTrim.endsWith("upx"))) {
            try {
                return Float.valueOf(Float.parseFloat(strTrim.substring(0, strTrim.indexOf("px"))));
            } catch (NumberFormatException e5) {
                e = e5;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                return f;
            } catch (Exception e6) {
                e = e6;
                sb = new StringBuilder();
            }
        } else {
            try {
                return Float.valueOf(transferRpxAndUpx(strTrim.substring(0, strTrim.length() - 3), 750.0f));
            } catch (NumberFormatException e7) {
                e = e7;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                return f;
            } catch (Exception e8) {
                e = e8;
                sb = new StringBuilder();
            }
        }
        sb.append(str);
        sb.append(obj);
        WXLogUtils.m5039e(sb.toString(), e);
        return f;
    }

    public static float getFloatByViewport(Object obj, float f) {
        return floatByViewport(obj, f);
    }

    public static float getFloatByViewport(Object obj, int i) {
        return floatByViewport(obj, i);
    }

    public static int getInt(Object obj) {
        return getInteger(obj, 0).intValue();
    }

    public static Integer getInteger(Object obj, Integer num) {
        StringBuilder sb;
        Integer numValueOf;
        if (obj == null) {
            return num;
        }
        String strTrim = obj.toString().trim();
        Integer num2 = sCache.get(strTrim);
        if (num2 != null) {
            return num2;
        }
        String strSubstring = strTrim.length() >= 2 ? strTrim.substring(strTrim.length() - 2, strTrim.length()) : "";
        String str = "Argument error! value is ";
        if (TextUtils.equals("wx", strSubstring)) {
            if (WXEnvironment.isApkDebugable()) {
                WXLogUtils.m5050w("the value of " + obj + " use wx unit, which will be not supported soon after.");
            }
            try {
                numValueOf = Integer.valueOf((int) transferWx(strTrim, 750.0f));
            } catch (NumberFormatException e) {
                e = e;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                numValueOf = num;
            } catch (Exception e2) {
                e = e2;
                sb = new StringBuilder();
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                numValueOf = num;
            }
        } else if (!TextUtils.equals("px", strSubstring)) {
            try {
            } catch (NumberFormatException e3) {
                e = e3;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
            } catch (Exception e4) {
                e = e4;
                sb = new StringBuilder();
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
            }
            if (TextUtils.isEmpty(strTrim)) {
                if (WXEnvironment.isApkDebugable()) {
                    WXLogUtils.m5037e("Argument value is null, df is" + num);
                }
                numValueOf = num;
            } else {
                numValueOf = Integer.valueOf(strTrim.contains(Operators.DOT_STR) ? (int) parseFloat(strTrim) : Integer.parseInt(strTrim));
            }
        } else if (strTrim.length() <= 3 || !(strTrim.endsWith("rpx") || strTrim.endsWith("upx"))) {
            try {
                String strSubstring2 = strTrim.substring(0, strTrim.length() - 2);
                numValueOf = Integer.valueOf((TextUtils.isEmpty(strSubstring2) || !strSubstring2.contains(Operators.DOT_STR)) ? Integer.parseInt(strSubstring2) : (int) parseFloat(strSubstring2));
            } catch (NumberFormatException e5) {
                e = e5;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                numValueOf = num;
            } catch (Exception e6) {
                e = e6;
                sb = new StringBuilder();
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                numValueOf = num;
            }
        } else {
            try {
                numValueOf = Integer.valueOf((int) transferRpxAndUpx(strTrim.substring(0, strTrim.length() - 3), 750.0f));
            } catch (NumberFormatException e7) {
                e = e7;
                sb = new StringBuilder();
                str = "Argument format error! value is ";
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                numValueOf = num;
            } catch (Exception e8) {
                e = e8;
                sb = new StringBuilder();
                sb.append(str);
                sb.append(obj);
                WXLogUtils.m5039e(sb.toString(), e);
                numValueOf = num;
            }
        }
        if (numValueOf != null && !numValueOf.equals(num)) {
            sCache.put(strTrim, numValueOf);
        }
        return numValueOf;
    }

    @Deprecated
    public static long getLong(Object obj) {
        StringBuilder sb;
        if (obj == null) {
            return 0L;
        }
        String strTrim = obj.toString().trim();
        if (strTrim.endsWith("wx")) {
            if (WXEnvironment.isApkDebugable()) {
                WXLogUtils.m5050w("the value of " + obj + " use wx unit, which will be not supported soon after.");
            }
            try {
                return (long) transferWx(strTrim, 750.0f);
            } catch (NumberFormatException e) {
                e = e;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e2) {
                e = e2;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else if (!strTrim.endsWith("px")) {
            try {
                return Long.parseLong(strTrim);
            } catch (NumberFormatException e3) {
                e = e3;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e4) {
                e = e4;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else if (strTrim.length() <= 3 || !(strTrim.endsWith("rpx") || strTrim.endsWith("upx"))) {
            try {
                return Long.parseLong(strTrim.substring(0, strTrim.indexOf("px")));
            } catch (NumberFormatException e5) {
                e = e5;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e6) {
                e = e6;
                sb = new StringBuilder("Argument error! value is ");
            }
        } else {
            try {
                return (long) transferRpxAndUpx(strTrim.substring(0, strTrim.length() - 3), 750.0f);
            } catch (NumberFormatException e7) {
                e = e7;
                sb = new StringBuilder("Argument format error! value is ");
            } catch (Exception e8) {
                e = e8;
                sb = new StringBuilder("Argument error! value is ");
            }
        }
        sb.append(obj);
        WXLogUtils.m5039e(sb.toString(), e);
        return 0L;
    }

    public static int getNumberInt(Object obj, int i) {
        if (obj == null) {
            return i;
        }
        if (obj instanceof Number) {
            return ((Number) obj).intValue();
        }
        try {
            String string = obj.toString();
            return string.indexOf(46) >= 0 ? (int) Float.parseFloat(obj.toString()) : Integer.parseInt(string);
        } catch (Exception unused) {
            return i;
        }
    }

    public static String getString(Object obj, String str) {
        return obj == null ? str : obj instanceof String ? (String) obj : obj.toString();
    }

    private static int indexLineBreak(String str, int i) {
        int iIndexOf = str.indexOf("\r", i);
        if (iIndexOf == -1) {
            iIndexOf = str.indexOf("\n", i);
        }
        return iIndexOf == -1 ? str.indexOf("\r\n", i) : iIndexOf;
    }

    @Deprecated
    public static boolean isTabletDevice() {
        try {
            return (WXEnvironment.getApplication().getResources().getConfiguration().screenLayout & 15) >= 3;
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean isUiThread() {
        return Thread.currentThread().getId() == Looper.getMainLooper().getThread().getId();
    }

    public static boolean isUndefined(float f) {
        return Float.isNaN(f);
    }

    public static float parseFloat(Object obj) {
        return parseFloat(String.valueOf(obj));
    }

    public static float parseFloat(String str) {
        try {
            if (!TextUtils.isEmpty(str) && !TextUtils.equals(str, "null")) {
                return Float.parseFloat(str);
            }
            if (!WXEnvironment.isApkDebugable()) {
                return 0.0f;
            }
            WXLogUtils.m5037e("WXUtils parseFloat illegal value is " + str);
            return 0.0f;
        } catch (NumberFormatException e) {
            if (!WXEnvironment.isApkDebugable()) {
                return 0.0f;
            }
            WXLogUtils.m5037e(WXLogUtils.getStackTrace(e));
            return 0.0f;
        }
    }

    public static int parseInt(Object obj) {
        return parseInt(String.valueOf(obj));
    }

    public static int parseInt(String str) {
        try {
            if (TextUtils.isEmpty(str) || str.contains(Operators.DOT_STR)) {
                return 0;
            }
            return Integer.parseInt(str);
        } catch (NumberFormatException e) {
            if (!WXEnvironment.isApkDebugable()) {
                return 0;
            }
            WXLogUtils.m5037e(WXLogUtils.getStackTrace(e));
            return 0;
        }
    }

    private static int parsePercent(String str, int i) {
        return (int) ((Float.parseFloat(str) / 100.0f) * i);
    }

    public static int parseUnitOrPercent(String str, int i) {
        int iLastIndexOf = str.lastIndexOf(37);
        return iLastIndexOf != -1 ? parsePercent(str.substring(0, iLastIndexOf), i) : parseInt(str);
    }

    private static String[] splitLineBreak(String str) {
        String[] strArrSplit = str.split("\r");
        if (strArrSplit.length == 1) {
            strArrSplit = str.split("\n");
        }
        return strArrSplit.length == 1 ? str.split("\r\n") : strArrSplit;
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x000d A[PHI: r0
      0x000d: PHI (r0v5 java.lang.String) = (r0v0 java.lang.String), (r0v1 java.lang.String) binds: [B:6:0x000b, B:9:0x001c] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static float transferRpxAndUpx(String str, float f) {
        if (str == null) {
            return 0.0f;
        }
        String str2 = "rpx";
        if (str.endsWith("rpx")) {
            str = str.substring(0, str.indexOf(str2));
        } else {
            str2 = "upx";
            if (str.endsWith("upx")) {
            }
        }
        return (WXEnvironment.getViewProt() / f) * Float.valueOf(Float.parseFloat(str)).floatValue();
    }

    private static float transferWx(String str, float f) {
        if (str == null) {
            return 0.0f;
        }
        if (str.endsWith("wx")) {
            str = str.substring(0, str.indexOf("wx"));
        }
        return ((WXEnvironment.sApplication.getResources().getDisplayMetrics().density * Float.valueOf(Float.parseFloat(str)).floatValue()) * f) / WXViewUtils.getScreenWidth();
    }
}
