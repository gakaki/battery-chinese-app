package io.dcloud.sdk.core.util;

import android.content.Context;
import io.dcloud.base.C1853R;
import io.dcloud.p058h.p066c.C2482a;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class AOLErrorUtil {
    public static String getErrorMsg(int i) {
        if (C2482a.m6616d() == null || C2482a.m6616d().m6623c() == null) {
            return "zh".equalsIgnoreCase(Locale.getDefault().getCountry()) ? "广告未初始化或者初始化信息为空" : "Please init first";
        }
        Context contextM6623c = C2482a.m6616d().m6623c();
        if (i == -5100) {
            return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5100);
        }
        switch (i) {
            case -5022:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5022);
            case -5021:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5021);
            case -5020:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5020);
            case -5019:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5019);
            case -5018:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5018);
            case -5017:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5017);
            case -5016:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5016);
            case -5015:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5015);
            case -5014:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5014);
            case -5013:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5013);
            case -5012:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5012);
            case -5011:
                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5011);
            default:
                switch (i) {
                    case -5008:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5008);
                    case -5007:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5007);
                    case -5006:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5006);
                    case -5005:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5005);
                    case -5004:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5004);
                    case -5003:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5003);
                    case -5002:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5002);
                    case -5001:
                        return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_5001);
                    case -5000:
                        return "";
                    default:
                        if (i == -4002) {
                            return "exception when load";
                        }
                        if (i == -4001) {
                            return "init fail";
                        }
                        if (i == -603) {
                            return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_603);
                        }
                        switch (i) {
                            case 200000:
                                return contextM6623c.getString(C1853R.string.dcloud_ad_error_code_200000);
                            case 200001:
                                return "";
                            default:
                                switch (i) {
                                    case -51005:
                                        return "广告请求失败，请稍后重试";
                                    case -51004:
                                        return "未获取到广告配置数据";
                                    case -51003:
                                        return "微信当前版本不支持运行小程序";
                                    case -51002:
                                        return "未检测到手机安装微信";
                                    case -51001:
                                        return "广告初始化异常";
                                    default:
                                        return "";
                                }
                        }
                }
        }
    }
}
