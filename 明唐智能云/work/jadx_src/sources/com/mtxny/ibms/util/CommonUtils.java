package com.mtxny.ibms.util;

import android.app.Activity;
import android.app.ActivityManager;
import android.bluetooth.BluetoothAdapter;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.hardware.Camera;
import android.location.LocationManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Environment;
import android.os.Process;
import android.telephony.TelephonyManager;
import android.text.SpannableString;
import android.text.method.NumberKeyListener;
import android.text.style.ForegroundColorSpan;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.View;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import anet.channel.strategy.dispatch.DispatchConstants;
import anetwork.channel.util.RequestConstant;
import com.alibaba.sdk.android.oss.common.RequestParameters;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.huawei.hms.framework.common.ContainerUtils;
import com.mtxny.ibms.BaseApplication;
import com.mtxny.ibms.Login_Activity;
import com.mtxny.ibms.constant.OtherConstant;
import com.mtxny.ibms.constant.SPConstant;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.constant.URLConstant;
import com.mtxny.ibms.okhttp.CallBackUtil;
import com.mtxny.ibms.okhttp.OkhttpUtil;
import com.taobao.accs.common.Constants;
import com.taobao.tao.log.TLogConstant;
import com.umeng.analytics.pro.ak;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.text.DecimalFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.UUID;
import java.util.regex.Pattern;
import kotlin.UByte;
import okhttp3.Call;
import org.android.agoo.common.AgooConstants;
import org.android.agoo.message.MessageService;
import org.apache.commons.codec.digest.MessageDigestAlgorithms;

/* JADX INFO: loaded from: classes2.dex */
public class CommonUtils {
    public static void hideSoftKeyboard(Activity activity) {
        View currentFocus = activity.getCurrentFocus();
        if (currentFocus != null) {
            ((InputMethodManager) activity.getSystemService("input_method")).hideSoftInputFromWindow(currentFocus.getWindowToken(), 2);
        }
    }

    public static void hideSoftKeyboard(Context context, List<View> list) {
        if (list == null) {
            return;
        }
        InputMethodManager inputMethodManager = (InputMethodManager) context.getSystemService("input_method");
        Iterator<View> it = list.iterator();
        while (it.hasNext()) {
            inputMethodManager.hideSoftInputFromWindow(it.next().getWindowToken(), 2);
        }
    }

    public static SpannableString getSpannableString(String str, String str2, int i, int i2) {
        SpannableString spannableString = new SpannableString(str2);
        spannableString.setSpan(new ForegroundColorSpan(Color.parseColor(str)), i, i2, 33);
        return spannableString;
    }

    public static SpannableString getSpannableString(String str, String str2, List<Integer> list, List<Integer> list2) throws IndexOutOfBoundsException {
        SpannableString spannableString = new SpannableString(str2);
        for (int i = 0; i < list.size(); i++) {
            spannableString.setSpan(new ForegroundColorSpan(Color.parseColor(str)), list.get(i).intValue(), list2.get(i).intValue(), 33);
        }
        return spannableString;
    }

    public static String md5(String str) {
        try {
            byte[] bArrDigest = MessageDigest.getInstance(MessageDigestAlgorithms.MD5).digest(str.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder(bArrDigest.length * 2);
            for (byte b : bArrDigest) {
                int i = b & UByte.MAX_VALUE;
                if (i < 16) {
                    sb.append(MessageService.MSG_DB_READY_REPORT);
                }
                sb.append(Integer.toHexString(i));
            }
            return sb.toString();
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("Huh, UTF-8 should be supported?", e);
        } catch (NoSuchAlgorithmException e2) {
            throw new RuntimeException("Huh, MD5 should be supported?", e2);
        }
    }

    public static boolean isNetWorkConnected(Context context) {
        NetworkInfo activeNetworkInfo;
        if (context == null || (activeNetworkInfo = ((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo()) == null) {
            return false;
        }
        return activeNetworkInfo.isAvailable();
    }

    public static boolean isExitsSdcard() {
        return Environment.getExternalStorageState().equals("mounted");
    }

    public static String getTopActivity(Context context) {
        List<ActivityManager.RunningTaskInfo> runningTasks = ((ActivityManager) context.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME)).getRunningTasks(1);
        return runningTasks != null ? runningTasks.get(0).topActivity.getClassName() : "";
    }

    public static boolean isMobile(String str) {
        if (str == null || str.length() != 11) {
            return false;
        }
        return Pattern.compile("^[1][0-9]{10}$").matcher(str).matches();
    }

    public static boolean isEmail(String str) {
        if (str == null) {
            return false;
        }
        return Pattern.compile("^[a-zA-Z0-9._%+-]+@(?!.*\\.\\..*)[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,4}$").matcher(str).matches();
    }

    public static boolean isIDCard(String str) {
        if (str.length() == 15) {
            return Pattern.compile("^[1-9]\\d{7}((0\\d)|(1[0-2]))(([0|1|2]\\d)|3[0-1])\\d{3}$").matcher(str).matches();
        }
        if (str.length() == 18) {
            return Pattern.compile("^[1-9]\\d{5}[1-9]\\d{3}((0\\d)|(1[0-2]))(([0|1|2]\\d)|3[0-1])\\d{4}$").matcher(str).matches();
        }
        return false;
    }

    public static int getVersionCode(Context context) {
        PackageInfo packageInfo;
        try {
            packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            packageInfo = null;
        }
        return packageInfo.versionCode;
    }

    public static String getVersionName(Context context) {
        PackageInfo packageInfo;
        try {
            packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            packageInfo = null;
        }
        return packageInfo.versionName;
    }

    public static String getPackageName(Context context) {
        PackageInfo packageInfo;
        try {
            packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            packageInfo = null;
        }
        return packageInfo.packageName;
    }

    public static String getSortUrlParameter(Map<String, String> map) {
        ArrayList<Map.Entry> arrayList = new ArrayList(map.entrySet());
        Collections.sort(arrayList, new Comparator<Map.Entry<String, String>>() { // from class: com.mtxny.ibms.util.CommonUtils.1
            @Override // java.util.Comparator
            public int compare(Map.Entry<String, String> entry, Map.Entry<String, String> entry2) {
                return entry.getKey().compareTo(entry2.getKey());
            }
        });
        String str = "";
        for (Map.Entry entry : arrayList) {
            str = str + ((String) entry.getKey()) + ContainerUtils.KEY_VALUE_DELIMITER + ((String) entry.getValue()) + "&";
        }
        return str.substring(str.length() + (-1), str.length()).equals("&") ? str.substring(0, str.length() - 1) : str;
    }

    public static String getCurrentTime() {
        return (new Date().getTime() + "").substring(0, r0.length() - 3);
    }

    public static String getToken(Map<String, String> map) {
        ArrayList<Map.Entry> arrayList = new ArrayList(map.entrySet());
        Collections.sort(arrayList, new Comparator<Map.Entry<String, String>>() { // from class: com.mtxny.ibms.util.CommonUtils.2
            @Override // java.util.Comparator
            public int compare(Map.Entry<String, String> entry, Map.Entry<String, String> entry2) {
                return entry.getKey().compareTo(entry2.getKey());
            }
        });
        String strSubstring = "";
        for (Map.Entry entry : arrayList) {
            if (entry.getValue() != null && !((String) entry.getValue()).equals("")) {
                strSubstring = strSubstring + ((String) entry.getKey()) + ContainerUtils.KEY_VALUE_DELIMITER + ((String) entry.getValue()) + "&";
            }
        }
        if (strSubstring.substring(strSubstring.length() - 1, strSubstring.length()).equals("&")) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
        }
        return MD5Tool.md5(strSubstring + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, ""));
    }

    public static void setEditTextInputType(EditText editText) {
        editText.setKeyListener(new NumberKeyListener() { // from class: com.mtxny.ibms.util.CommonUtils.3
            @Override // android.text.method.KeyListener
            public int getInputType() {
                return 1;
            }

            @Override // android.text.method.NumberKeyListener
            protected char[] getAcceptedChars() {
                return new char[]{'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '_', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9'};
            }
        });
    }

    public static String getCellphoneKey() {
        String string = PreferenceUtil.getString(SPKeyGlobal.KEY_ALIYUN_DEVICE_UUID, "");
        return StringUtil.isEmpty(string) ? getDeviceId() : string;
    }

    public static String getDeviceId() {
        String deviceId;
        String string = "id";
        Context context = BaseApplication.instance.getContext();
        StringBuilder sb = new StringBuilder();
        sb.append(ak.av);
        try {
            try {
                deviceId = ((TelephonyManager) context.getSystemService("phone")).getDeviceId();
            } catch (Exception e) {
                e.printStackTrace();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
            sb.append(string);
            sb.append(getUUID(context));
        }
        if (!StringUtil.isEmpty(deviceId)) {
            sb.append(Constants.KEY_IMEI);
            sb.append(deviceId);
            string = sb.toString();
            return string;
        }
        try {
            String simSerialNumber = ((TelephonyManager) context.getSystemService("phone")).getSimSerialNumber();
            if (!StringUtil.isEmpty(simSerialNumber)) {
                sb.append("sn");
                sb.append(simSerialNumber);
                string = sb.toString();
                return string;
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        String uuid = getUUID(context);
        if (!StringUtil.isEmpty(uuid)) {
            sb.append("id");
            sb.append(uuid);
            return sb.toString();
        }
        return sb.toString();
        e2.printStackTrace();
        sb.append(string);
        sb.append(getUUID(context));
        return sb.toString();
    }

    public static String getUUID(Context context) {
        String string = PreferenceUtil.getString(SPKeyGlobal.USER_DEVICE_UUID, "");
        if (!StringUtil.isEmpty(string)) {
            return string;
        }
        String string2 = UUID.randomUUID().toString();
        PreferenceUtil.commitString(SPKeyGlobal.USER_DEVICE_UUID, string2);
        return string2;
    }

    public static Map<String, String> getCommonParams() {
        HashMap map = new HashMap();
        if (StringUtil.isNotEmpty(PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, ""))) {
            map.put("sid", PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, ""));
        }
        map.put("key", getCellphoneKey() + "");
        map.put("temptime", getCurrentTime());
        map.put("apiversions", URLConstant.VERSION_API);
        map.put("lang", getLanguage());
        return map;
    }

    public static boolean isLogined() {
        return !StringUtil.isEmpty(PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, ""));
    }

    public static int getScreenWidth(Context context) {
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        DisplayMetrics displayMetrics = new DisplayMetrics();
        windowManager.getDefaultDisplay().getMetrics(displayMetrics);
        return displayMetrics.widthPixels;
    }

    public static int getScreenHeight(Context context) {
        WindowManager windowManager = (WindowManager) context.getSystemService("window");
        DisplayMetrics displayMetrics = new DisplayMetrics();
        windowManager.getDefaultDisplay().getMetrics(displayMetrics);
        return displayMetrics.heightPixels;
    }

    public static int getStatusBarHeight(Context context) {
        int identifier = context.getResources().getIdentifier("status_bar_height", "dimen", DispatchConstants.ANDROID);
        if (identifier > 0) {
            return context.getResources().getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static String getLanguage() {
        return PreferenceUtil.getString(SPConstant.KEY_APP_LANGUAGE, OtherConstant.ZH_CN);
    }

    public static boolean isZH_CN() {
        return PreferenceUtil.getString(SPConstant.KEY_APP_LANGUAGE, OtherConstant.ZH_CN).equals(OtherConstant.ZH_CN);
    }

    public static void saveLanguage(String str) {
        PreferenceUtil.commitString(SPConstant.KEY_APP_LANGUAGE, str);
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x003a  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void switchLanguage(android.content.Context r6) {
        /*
            java.lang.String r0 = getLanguage()
            java.util.Locale r1 = java.util.Locale.ENGLISH
            int r2 = r0.hashCode()
            r3 = 96646644(0x5c2b5f4, float:1.8310511E-35)
            r4 = 2
            r5 = 1
            if (r2 == r3) goto L30
            r3 = 115861276(0x6e7e71c, float:8.7232127E-35)
            if (r2 == r3) goto L26
            r3 = 115861428(0x6e7e7b4, float:8.7233E-35)
            if (r2 == r3) goto L1c
            goto L3a
        L1c:
            java.lang.String r2 = "zh_HK"
            boolean r0 = r0.equals(r2)
            if (r0 == 0) goto L3a
            r0 = 1
            goto L3b
        L26:
            java.lang.String r2 = "zh_CN"
            boolean r0 = r0.equals(r2)
            if (r0 == 0) goto L3a
            r0 = 0
            goto L3b
        L30:
            java.lang.String r2 = "en_US"
            boolean r0 = r0.equals(r2)
            if (r0 == 0) goto L3a
            r0 = 2
            goto L3b
        L3a:
            r0 = -1
        L3b:
            if (r0 == 0) goto L48
            if (r0 == r5) goto L45
            if (r0 == r4) goto L42
            goto L4a
        L42:
            java.util.Locale r1 = java.util.Locale.ENGLISH
            goto L4a
        L45:
            java.util.Locale r1 = java.util.Locale.TRADITIONAL_CHINESE
            goto L4a
        L48:
            java.util.Locale r1 = java.util.Locale.SIMPLIFIED_CHINESE
        L4a:
            android.content.res.Resources r6 = r6.getResources()
            android.content.res.Configuration r0 = r6.getConfiguration()
            android.util.DisplayMetrics r2 = r6.getDisplayMetrics()
            r0.locale = r1
            r6.updateConfiguration(r0, r2)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.mtxny.ibms.util.CommonUtils.switchLanguage(android.content.Context):void");
    }

    public static int dp2px(int i, Context context) {
        return (int) TypedValue.applyDimension(1, i, context.getResources().getDisplayMetrics());
    }

    public static void saveCallbackResponse(String str) {
        String str2 = getInnerSDCardPath() + "/Food";
        File file = new File(str2);
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(str2 + "/log.txt");
        if (!file2.exists()) {
            try {
                file2.createNewFile();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
        try {
            writeSDFile(file2.getAbsolutePath(), str, false);
        } catch (IOException e2) {
            e2.printStackTrace();
        }
    }

    public static void saveCustomException(String str) {
        String str2 = getInnerSDCardPath() + "/Food";
        File file = new File(str2);
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(str2 + "/exceptionlog.txt");
        if (!file2.exists()) {
            try {
                file2.createNewFile();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
        try {
            writeSDFile(file2.getAbsolutePath(), str, true);
        } catch (IOException e2) {
            e2.printStackTrace();
        }
    }

    public static void writeSDFile(String str, String str2, boolean z) throws IOException {
        FileOutputStream fileOutputStream = new FileOutputStream(new File(str), z);
        fileOutputStream.write(str2.getBytes());
        fileOutputStream.close();
    }

    public static String getInnerSDCardPath() {
        return Environment.getExternalStorageDirectory().getPath();
    }

    public static String getFloatToString_2(float f) {
        return new DecimalFormat("##0.00").format(f);
    }

    public static double getDouble(String str) {
        try {
            return Double.parseDouble(str);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            return 0.0d;
        }
    }

    public static long getLong(String str) {
        try {
            return Long.parseLong(str);
        } catch (NumberFormatException unused) {
            return 0L;
        }
    }

    public static float getFloat(String str) {
        try {
            return Float.parseFloat(str);
        } catch (NumberFormatException unused) {
            return 0.0f;
        }
    }

    public static int getInt(String str) {
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    public static List<Integer> getSortList(Iterator<String> it, final int i) {
        ArrayList arrayList = new ArrayList();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(Integer.parseInt(it.next())));
        }
        Collections.sort(arrayList, new Comparator<Integer>() { // from class: com.mtxny.ibms.util.CommonUtils.4
            @Override // java.util.Comparator
            public int compare(Integer num, Integer num2) {
                return i == 1 ? num2.compareTo(num) : num.compareTo(num2);
            }
        });
        return arrayList;
    }

    public static void setNoTitleBar(Activity activity) {
        activity.requestWindowFeature(1);
    }

    public static void setTranslucentStatus(Activity activity) {
        activity.getWindow().addFlags(67108864);
    }

    public static void setFullScreen(Activity activity) {
        activity.getWindow().setFlags(1024, 1024);
    }

    public static void cancelFullScreen(Activity activity) {
        activity.getWindow().clearFlags(1024);
    }

    public static void openFlashlight(Camera camera) {
        try {
            Camera cameraOpen = Camera.open();
            Camera.Parameters parameters = cameraOpen.getParameters();
            parameters.setFlashMode("torch");
            cameraOpen.setParameters(parameters);
        } catch (Exception unused) {
        }
    }

    public static void closeFlashlight(Camera camera) {
        try {
            Camera.Parameters parameters = camera.getParameters();
            parameters.setFlashMode(TLogConstant.TLOG_MODULE_OFF);
            camera.setParameters(parameters);
            camera.release();
        } catch (Exception unused) {
        }
    }

    public static boolean checkBluetooth() {
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        if (defaultAdapter == null) {
            ToastUtil.showMsg("本机没有找到蓝牙硬件或驱动!");
            return false;
        }
        boolean zIsEnabled = defaultAdapter.isEnabled();
        if (!zIsEnabled) {
            defaultAdapter.enable();
        }
        return zIsEnabled;
    }

    public static String get2DecimalPointData(String str) {
        if (str.contains(".")) {
            int length = (str.length() - str.indexOf(".")) - 1;
            if (length == 0) {
                return str + "00";
            }
            if (length == 1) {
                return str + MessageService.MSG_DB_READY_REPORT;
            }
            return str.substring(0, str.indexOf(".") + 3);
        }
        return str + ".00";
    }

    public static String getBankCardNo(String str) {
        if (str.length() < 4) {
            return str;
        }
        return "**** **** **** " + str.substring(str.length() - 4, str.length());
    }

    public static Map<String, String> getURLParams(String str) throws Exception {
        HashMap map = new HashMap();
        for (String str2 : str.substring(str.indexOf("?") + 1, str.length()).split("&")) {
            String[] strArrSplit = str2.split(ContainerUtils.KEY_VALUE_DELIMITER);
            map.put(strArrSplit[0], strArrSplit[1]);
        }
        return map;
    }

    public static void checkSidEmptyToLogin(Context context) {
        try {
            if (isLogined()) {
                return;
            }
            logoutToLogin(context);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void logoutToLogin(Context context) {
        try {
            PreferenceUtil.commitString(SPKeyGlobal.KEY_USER_SID, "");
            BaseApplication.instance.removeAllActivity();
            context.startActivity(new Intent(context, (Class<?>) Login_Activity.class));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static void postPushUnbind() {
        HashMap map = new HashMap();
        map.putAll(getCommonParams());
        map.put("token", getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.PUSH_UNBIND, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.util.CommonUtils.5
            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onFailure(Call call, Exception exc) {
                LogUtil.e(RequestConstant.ENV_TEST, "---111--");
            }

            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onResponse(String str) {
                LogUtil.e(RequestConstant.ENV_TEST, "---2222--" + str);
            }
        });
    }

    public static String getTime(String str) {
        try {
            return String.valueOf(new SimpleDateFormat("yyyy年MM月dd日 hh:mm").parse(str).getTime());
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static long getTimeStamp(String str, String str2) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(str2);
        Date date = new Date();
        try {
            date = simpleDateFormat.parse(str);
        } catch (ParseException e) {
            e.printStackTrace();
        }
        return date.getTime();
    }

    public static String getCurDate(String str) {
        return new SimpleDateFormat(str).format(new Date());
    }

    public static String getProcessName(Context context) {
        if (context == null) {
            return null;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : ((ActivityManager) context.getSystemService(AgooConstants.OPEN_ACTIIVTY_NAME)).getRunningAppProcesses()) {
            if (runningAppProcessInfo.pid == Process.myPid()) {
                return runningAppProcessInfo.processName;
            }
        }
        return null;
    }

    public static String getYearWeek(Date date) {
        Calendar calendar = Calendar.getInstance();
        calendar.set(calendar.get(1), 0, 1);
        calendar.setTime(date);
        return calendar.get(3) + "";
    }

    public static String getSHA1(Context context) {
        try {
            byte[] bArrDigest = MessageDigest.getInstance("SHA1").digest(context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures[0].toByteArray());
            StringBuffer stringBuffer = new StringBuffer();
            for (byte b : bArrDigest) {
                String upperCase = Integer.toHexString(b & UByte.MAX_VALUE).toUpperCase(Locale.US);
                if (upperCase.length() == 1) {
                    stringBuffer.append(MessageService.MSG_DB_READY_REPORT);
                }
                stringBuffer.append(upperCase);
            }
            return stringBuffer.toString();
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return null;
        } catch (NoSuchAlgorithmException e2) {
            e2.printStackTrace();
            return null;
        } catch (Exception e3) {
            e3.printStackTrace();
            return null;
        }
    }

    public static boolean isLocationEnabled(Context context) {
        LocationManager locationManager = (LocationManager) context.getSystemService(RequestParameters.SUBRESOURCE_LOCATION);
        return locationManager.isProviderEnabled(GeocodeSearch.GPS) || locationManager.isProviderEnabled("network");
    }

    public static int compareDates(String str, String str2) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd");
        try {
            Date date = simpleDateFormat.parse(str);
            Date date2 = simpleDateFormat.parse(str2);
            if (date.before(date2)) {
                return -1;
            }
            return date.after(date2) ? 1 : 0;
        } catch (Exception unused) {
            throw new IllegalArgumentException("Invalid date format. Please use yyyy-MM-dd.");
        }
    }

    public static String getCurrDay() {
        try {
            return new SimpleDateFormat("yyyy-MM-dd").format(Calendar.getInstance().getTime());
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String getPreviousDayThree(String str) {
        try {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
            Date date = simpleDateFormat.parse(str);
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(date);
            calendar.add(5, -2);
            return simpleDateFormat.format(calendar.getTime());
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String getPreviousDay(String str) {
        try {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
            Date date = simpleDateFormat.parse(str);
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(date);
            calendar.add(5, -1);
            return simpleDateFormat.format(calendar.getTime());
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String getNextDay(String str) {
        try {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd", Locale.getDefault());
            Date date = simpleDateFormat.parse(str);
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(date);
            calendar.add(5, 1);
            return simpleDateFormat.format(calendar.getTime());
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String getTimeZone() {
        return (TimeZone.getDefault().getRawOffset() / 3600000) + "";
    }
}
