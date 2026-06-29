package io.dcloud.common.core.p030a;

import android.content.SharedPreferences;
import android.os.Build;
import android.text.TextUtils;
import android.webkit.URLUtil;
import com.taobao.weex.p024ui.module.WXModalUIModule;
import io.dcloud.EntryProxy;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MobilePhoneModel;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.NetTool;
import io.dcloud.common.util.TestUtil;
import java.util.HashMap;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.common.core.a.a */
/* JADX INFO: loaded from: classes2.dex */
public class C1960a {
    /* JADX INFO: renamed from: a */
    private static IApp m5256a() {
        return (IApp) EntryProxy.getInstnace().getCoreHandler().dispatchEvent(IMgr.MgrType.AppMgr, 28, BaseInfo.sDefaultBootApp);
    }

    /* JADX INFO: renamed from: bc */
    public static void m5257bc(String str) {
        C1955SP.setBundleData("pdr", C1955SP.REPORT_UNI_VERIFY_GYUID, "");
        SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(AbsoluteConst.START_STATISTICS_DATA);
        if ((System.currentTimeMillis() - orCreateBundle.getLong(AbsoluteConst.COMMIT_APP_LIST_TIME, 0L)) / 100000 >= 26000 && !BaseInfo.isChannelGooglePlay() && ((!Build.MANUFACTURER.equalsIgnoreCase(MobilePhoneModel.HUAWEI) || Build.VERSION.SDK_INT < 23 || PlatformUtil.checkGTAndYoumeng()) && (TextUtils.isEmpty(BaseInfo.sChannel) || !BaseInfo.sChannel.endsWith("|xiaomi")))) {
            orCreateBundle.edit().putLong(AbsoluteConst.COMMIT_APP_LIST_TIME, System.currentTimeMillis()).commit();
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.isNull("ret") && jSONObject.optInt("ret") == 0 && WXModalUIModule.f4664OK.equals(jSONObject.opt("desc")) && !jSONObject.isNull("did")) {
                C1955SP.setBundleData(C1955SP.getOrCreateBundle("pdr"), C1955SP.STARTUP_DEVICE_ID, jSONObject.optString("did"));
            }
            if (BaseInfo.ISDEBUG || !jSONObject.has("urd")) {
                return;
            }
            String strOptString = jSONObject.optString("urd");
            if (URLUtil.isNetworkUrl(strOptString)) {
                DHFile.writeFile(NetTool.httpGet(strOptString, false), 0, BaseInfo.sURDFilePath);
            }
        } catch (JSONException e) {
            Logger.m5253p("IDBridge", e.getMessage());
        }
    }

    /* JADX INFO: renamed from: gd */
    public static String m5258gd() {
        IApp iAppM5256a = m5256a();
        if (iAppM5256a == null) {
            return "";
        }
        HashMap map = new HashMap(TestUtil.PointTime.gsd(iAppM5256a, C1955SP.getOrCreateBundle(iAppM5256a.getActivity(), AbsoluteConst.START_STATISTICS_DATA)));
        try {
            map.put("ps", Integer.valueOf(BaseInfo.existsStreamEnv() ? 1 : 0));
            map.put("psd", Integer.valueOf(BaseInfo.ISDEBUG ? 1 : 0));
            map.put("paid", iAppM5256a.obtainConfigProperty("adid"));
            JSONObject jSONObjectObtainThridInfo = iAppM5256a.obtainThridInfo(IApp.ConfigProperty.ThridInfo.URDJsonData);
            map.put("urv", jSONObjectObtainThridInfo != null ? jSONObjectObtainThridInfo.optString("version") : "0.1");
            if (!TextUtils.isEmpty(AppRuntime.getUniStatistics())) {
                map.put("us", AppRuntime.getUniStatistics());
            }
        } catch (Exception unused) {
        }
        while (map.values().remove(null)) {
        }
        while (map.values().remove("null")) {
        }
        return new JSONObject(map).toString();
    }
}
