package com.taobao.tao.log;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.text.TextUtils;
import com.xiaomi.mipush.sdk.Constants;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class TLogUtils {
    public static boolean checkNetworkIsWifi(Context context) {
        return ((ConnectivityManager) context.getSystemService("connectivity")).getNetworkInfo(1).getState() == NetworkInfo.State.CONNECTED;
    }

    public static String getNetWorkType(Context context) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) context.getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo == null || !activeNetworkInfo.isConnected()) {
            return "NOT_NETWORK";
        }
        int type = activeNetworkInfo.getType();
        if (type == 1) {
            return "WIFI";
        }
        if (type != 0) {
            return null;
        }
        switch (activeNetworkInfo.getSubtype()) {
            case 1:
            case 2:
            case 4:
            case 7:
            case 11:
                return "2G";
            case 3:
            case 5:
            case 6:
            case 8:
            case 9:
            case 10:
            case 12:
            case 14:
            case 15:
                return "3G";
            case 13:
                return "4G";
            default:
                return null;
        }
    }

    public static boolean cleanDir(File file) {
        if (!file.exists()) {
            return false;
        }
        if (file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            boolean zCleanDir = true;
            if (fileArrListFiles != null && fileArrListFiles.length > 0) {
                for (File file2 : fileArrListFiles) {
                    zCleanDir &= cleanDir(file2);
                }
            }
            return zCleanDir;
        }
        return file.delete();
    }

    public static List<String> getFilePath(String str, Integer num) {
        ArrayList arrayList = null;
        if (TextUtils.isEmpty(str) || TLogInitializer.getInstance().getFileDir() == null) {
            return null;
        }
        File file = new File(TLogInitializer.getInstance().getFileDir());
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                return null;
            }
            arrayList = new ArrayList();
            for (int i = 0; i < fileArrListFiles.length; i++) {
                String name = fileArrListFiles[i].getName();
                if (!name.endsWith("mmap2")) {
                    if (name.equals(str)) {
                        arrayList.add(fileArrListFiles[i].getAbsolutePath());
                    } else if (name.endsWith(str)) {
                        String dataInName = parseDataInName(name);
                        if (dataInName != null && arrayList.size() > 0) {
                            int size = arrayList.size();
                            int i2 = 0;
                            while (true) {
                                if (i2 >= size) {
                                    break;
                                }
                                String dataInName2 = parseDataInName(new File((String) arrayList.get(i2)).getName());
                                if (dataInName2 != null) {
                                    if (dataInName.compareTo(dataInName2) <= 0) {
                                        arrayList.add(i2, fileArrListFiles[i].getAbsolutePath());
                                        break;
                                    }
                                    if (i2 == size - 1) {
                                        arrayList.add(fileArrListFiles[i].getAbsolutePath());
                                        break;
                                    }
                                }
                                i2++;
                            }
                        } else {
                            arrayList.add(fileArrListFiles[i].getAbsolutePath());
                        }
                    }
                }
            }
        }
        if (num.intValue() > 0 && arrayList != null && arrayList.size() > num.intValue()) {
            int size2 = arrayList.size() - num.intValue();
            for (int i3 = 0; i3 < size2; i3++) {
                arrayList.remove(0);
            }
        }
        return arrayList;
    }

    public static List<String> getFilePath(String str, int i, String[] strArr) {
        ArrayList arrayList = null;
        if (TextUtils.isEmpty(str) || TLogInitializer.getInstance().getFileDir() == null) {
            return null;
        }
        File file = new File(TLogInitializer.getInstance().getFileDir());
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                return null;
            }
            arrayList = new ArrayList();
            for (int i2 = 0; i2 < fileArrListFiles.length; i2++) {
                String name = fileArrListFiles[i2].getName();
                if (!name.endsWith("mmap2")) {
                    if (name.equals(str)) {
                        arrayList.add(fileArrListFiles[i2].getAbsolutePath());
                    } else if (name.startsWith(str)) {
                        if (strArr != null) {
                            for (String str2 : strArr) {
                                if (name.contains(str2)) {
                                    arrayList.add(fileArrListFiles[i2].getAbsolutePath());
                                }
                            }
                        } else {
                            String dataInName = parseDataInName(name);
                            if (dataInName != null && arrayList.size() > 0) {
                                int size = arrayList.size();
                                int i3 = 0;
                                while (true) {
                                    if (i3 >= size) {
                                        break;
                                    }
                                    String dataInName2 = parseDataInName(new File((String) arrayList.get(i3)).getName());
                                    if (dataInName2 != null) {
                                        if (dataInName.compareTo(dataInName2) <= 0) {
                                            arrayList.add(i3, fileArrListFiles[i2].getAbsolutePath());
                                            break;
                                        }
                                        if (i3 == size - 1) {
                                            arrayList.add(fileArrListFiles[i2].getAbsolutePath());
                                            break;
                                        }
                                    }
                                    i3++;
                                }
                            } else {
                                arrayList.add(fileArrListFiles[i2].getAbsolutePath());
                            }
                        }
                    }
                }
            }
        }
        if (i > 0 && arrayList != null && arrayList.size() > i) {
            int size2 = arrayList.size() - i;
            for (int i4 = 0; i4 < size2; i4++) {
                arrayList.remove(0);
            }
        }
        return arrayList;
    }

    public static String parseDataInName(String str) {
        String str2;
        int iIndexOf;
        String[] strArrSplit = str.split("_");
        if (strArrSplit != null && strArrSplit.length == 3) {
            return strArrSplit[1];
        }
        if (strArrSplit == null || strArrSplit.length != 2 || (iIndexOf = (str2 = strArrSplit[1]).indexOf(".")) == -1) {
            return null;
        }
        return str2.substring(0, iIndexOf);
    }

    public static Map<String, LogLevel> makeModule(String str) {
        HashMap map = null;
        if (TextUtils.isEmpty(str) || str.equalsIgnoreCase(TLogConstant.TLOG_MODULE_OFF)) {
            return null;
        }
        String[] strArrSplit = str.split(Constants.ACCEPT_TIME_SEPARATOR_SP);
        if (strArrSplit != null) {
            map = new HashMap();
            for (String str2 : strArrSplit) {
                String[] strArrSplit2 = str2.split("@");
                if (strArrSplit2 != null && strArrSplit2.length > 0) {
                    if (strArrSplit2.length == 1) {
                        map.put(strArrSplit2[0].toLowerCase(), LogLevel.E);
                    } else if (strArrSplit2.length == 2) {
                        map.put(strArrSplit2[0].toLowerCase(), convertLogLevel(strArrSplit2[1]));
                    }
                }
            }
        }
        return map;
    }

    public static LogLevel convertLogLevel(String str) {
        LogLevel logLevel = LogLevel.L;
        if ("ERROR".equalsIgnoreCase(str)) {
            return LogLevel.E;
        }
        if ("WARN".equalsIgnoreCase(str)) {
            return LogLevel.W;
        }
        if ("INFO".equalsIgnoreCase(str)) {
            return LogLevel.I;
        }
        if ("DEBUG".equalsIgnoreCase(str)) {
            return LogLevel.D;
        }
        return "VERBOSE".equalsIgnoreCase(str) ? LogLevel.V : logLevel;
    }
}
