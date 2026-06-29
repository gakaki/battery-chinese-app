package io.dcloud.common.adapter.util;

import android.content.Context;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.emulator.EmulatorCheckUtil;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class SecuritySupport {
    public static String getAppId() {
        return BaseInfo.sDefaultBootApp;
    }

    public static String getDeviceId(Context context) {
        return AppRuntime.getDCloudDeviceID(context);
    }

    public static boolean isRoot() {
        return DeviceInfo.hasRootPrivilege();
    }

    public static boolean isSimulator(Context context) {
        return EmulatorCheckUtil.getSingleInstance().emulatorCheck(context);
    }
}
