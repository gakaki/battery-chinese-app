package com.alibaba.ha.adapter.service.telescope;

import com.ali.telescope.api.Telescope;
import com.ali.telescope.data.AppConfig;
import com.ali.telescope.interfaces.OnAccurateBootListener;
import com.ali.telescope.interfaces.TelescopeErrReporter;
import com.ali.telescope.interfaces.TelescopeEventData;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class TelescopeService {
    public static boolean isValid = false;
    public static Method mAnetworkEnd;
    public static Method mAnetworkStart;
    public static boolean sIsInTaobao;
    public static boolean sSdCardEnable;

    static {
        try {
            Class.forName("com.ali.telescope.api.Telescope");
            isValid = true;
        } catch (ClassNotFoundException unused) {
            isValid = false;
        }
        mAnetworkStart = null;
        mAnetworkEnd = null;
        sIsInTaobao = true;
    }

    public static void setBootPath(String[] strArr, long j) {
        if (isValid && strArr != null) {
            for (String str : strArr) {
                String[] strArrSplit = str.split("\\.");
                int length = strArrSplit.length;
                if (length > 1) {
                    addBootActivityName(strArrSplit[length - 1]);
                }
            }
        }
    }

    public static void addBootActivityName(String str) {
        AppConfig.bootActivityNameList.add(str);
    }

    public static void addOnAccurateBootListener(OnAccurateBootListener onAccurateBootListener) {
        if (isValid) {
            Telescope.addOnAccurateBootListener(onAccurateBootListener);
        }
    }

    public static void addTelescopeErrorReporter(TelescopeErrReporter telescopeErrReporter) {
        if (isValid) {
            Telescope.addTelescopeErrorReporter(telescopeErrReporter);
        }
    }

    public static void addTelescopeDataListener(TelescopeEventData telescopeEventData) {
        if (isValid) {
            Telescope.addTelescopeEventDataListener(telescopeEventData);
        }
    }
}
