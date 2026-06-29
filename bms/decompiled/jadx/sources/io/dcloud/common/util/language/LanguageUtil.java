package io.dcloud.common.util.language;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.os.LocaleList;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.util.PdrUtil;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class LanguageUtil {
    public static final String LanguageBroadCastIntent = "language_uni_broad_cast_intent";
    public static final String LanguageConfigKey = "language_uni_current_key";
    public static final String LanguageConfigSPFile = "language_uni_sp_file";
    private static String deviceDefCountry = "";
    private static String deviceDefLocalLanguage = "";
    private static String sCurrentLocalLanguage = "";

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0050  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String getCurrentLocaleLanguage(Context context) {
        String languageTag;
        if (!TextUtils.isEmpty(sCurrentLocalLanguage)) {
            return sCurrentLocalLanguage;
        }
        Locale currentLocal = getCurrentLocal(context, true);
        if (currentLocal == null) {
            return deviceDefLocalLanguage;
        }
        languageTag = currentLocal.getLanguage() + Operators.SUB + currentLocal.getCountry();
        if (Build.VERSION.SDK_INT > 21) {
            languageTag = currentLocal.toLanguageTag();
        }
        String language = currentLocal.getLanguage();
        language.hashCode();
        language.hashCode();
        switch (language) {
            case "en":
                return "en";
            case "es":
                return "es";
            case "fr":
                return "fr";
            case "zh":
                return languageTag.equalsIgnoreCase("zh-CN") ? "zh-Hans" : languageTag.equalsIgnoreCase("zh-HK") ? "zh-Hant-HK" : languageTag.equalsIgnoreCase("zh-TW") ? "zh-Hant-TW" : languageTag;
            default:
                return languageTag;
        }
    }

    public static String getDeviceDefCountry() {
        return deviceDefCountry;
    }

    public static String getDeviceDefLocalLanguage() {
        return deviceDefLocalLanguage;
    }

    /* JADX WARN: Removed duplicated region for block: B:30:0x00a8  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static String getString(JSONObject jSONObject, String str) {
        String string;
        if (jSONObject != null) {
            String currentLocaleLanguage = getCurrentLocaleLanguage(DeviceInfo.sApplicationContext);
            if (TextUtils.isEmpty(currentLocaleLanguage)) {
                string = str;
            } else {
                string = getString(currentLocaleLanguage, jSONObject);
                if (TextUtils.isEmpty(string)) {
                    if (currentLocaleLanguage.equalsIgnoreCase("zh-CN")) {
                        string = getString("zh-Hans", jSONObject);
                    } else if (currentLocaleLanguage.equalsIgnoreCase("zh-HK")) {
                        string = getString("zh-Hant-HK", jSONObject);
                    } else if (currentLocaleLanguage.equalsIgnoreCase("zh-TW")) {
                        string = getString("zh-Hant-TW", jSONObject);
                    }
                    if (TextUtils.isEmpty(string)) {
                        String[] strArrSplit = currentLocaleLanguage.split(Operators.SUB);
                        int length = strArrSplit.length;
                        if (length == 2) {
                            string = getString(strArrSplit[0], jSONObject);
                        } else if (length == 3) {
                            string = getString(strArrSplit[0] + Operators.SUB + strArrSplit[2], jSONObject);
                            if (TextUtils.isEmpty(string)) {
                                string = getString(strArrSplit[0] + Operators.SUB + strArrSplit[1], jSONObject);
                            }
                            if (TextUtils.isEmpty(string)) {
                                string = getString(strArrSplit[0], jSONObject);
                            }
                        }
                    }
                }
            }
        }
        return PdrUtil.isEmpty(string) ? str : string;
    }

    public static void initAppLanguageForAppBeforeO(Context context) {
        updateAppBootLanguage(context);
        updateSystemLanguage(context);
    }

    private static void updateAppBootLanguage(Context context) {
        String string;
        String string2 = context.getSharedPreferences(LanguageConfigSPFile, 0).getString(LanguageConfigKey, "");
        try {
            string = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData.getString("DCLOUD_APP_DEFAULT_LANGUAGE");
        } catch (Exception e) {
            e.printStackTrace();
            string = "";
        }
        if (TextUtils.isEmpty(string2) && !TextUtils.isEmpty(string)) {
            string2 = string;
        }
        sCurrentLocalLanguage = "auto".equalsIgnoreCase(string2) ? "" : string2;
        updateDeviceDefLocalLanguage(context);
    }

    public static Context updateContextLanguageAfterO(Context context, boolean z) {
        return updateContextLanguageAfterO(context, z, true);
    }

    public static void updateDeviceDefLocalLanguage(Locale locale) {
        if (locale != null) {
            deviceDefLocalLanguage = locale.getLanguage() + Operators.SUB + locale.getCountry();
            deviceDefCountry = locale.getCountry();
            DeviceInfo.sLanguage = deviceDefLocalLanguage;
        }
    }

    public static void updateLanguage(Context context, String str) {
        if (context == null) {
            return;
        }
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(LanguageConfigSPFile, 0).edit();
        editorEdit.putString(LanguageConfigKey, str);
        editorEdit.commit();
        sCurrentLocalLanguage = str;
        updateSystemLanguage(context);
    }

    public static Context wrapContextConfigurationAfterO(Context context, String str) {
        return wrapContextConfigurationAfterO(context, str, true);
    }

    public static Locale getCurrentLocal(Context context, boolean z) {
        if (context == null) {
            return null;
        }
        if (Build.VERSION.SDK_INT < 24) {
            if (!z) {
                return context.getResources().getConfiguration().locale;
            }
            context.getResources();
            return Resources.getSystem().getConfiguration().locale;
        }
        LocaleList locales = context.getResources().getConfiguration().getLocales();
        if (z) {
            context.getResources();
            locales = Resources.getSystem().getConfiguration().getLocales();
        }
        return (locales == null || locales.size() <= 0) ? context.getResources().getConfiguration().locale : locales.get(0);
    }

    public static Context updateContextLanguageAfterO(Context context, boolean z, boolean z2) {
        if (z) {
            updateAppBootLanguage(context);
        }
        return TextUtils.isEmpty(sCurrentLocalLanguage) ? context : wrapContextConfigurationAfterO(context, sCurrentLocalLanguage, z2);
    }

    public static void updateSystemLanguage(Context context) {
        if (context == null) {
            return;
        }
        String str = sCurrentLocalLanguage;
        if ("zh-Hant-TW".equals(str) || "zh-Hant".equals(str)) {
            str = "zh-TW";
        } else if ("zh-Hant-HK".equals(str)) {
            str = "zh-HK";
        }
        int i = Build.VERSION.SDK_INT;
        if (i >= 24) {
            Resources resources = context.getResources();
            DisplayMetrics displayMetrics = resources.getDisplayMetrics();
            Configuration configuration = resources.getConfiguration();
            if (TextUtils.isEmpty(str)) {
                str = deviceDefLocalLanguage;
            }
            LocaleList localeList = new LocaleList(Locale.forLanguageTag(str));
            LocaleList.setDefault(localeList);
            configuration.setLocales(localeList);
            resources.updateConfiguration(configuration, displayMetrics);
            return;
        }
        if (i >= 21) {
            Resources resources2 = context.getResources();
            if (TextUtils.isEmpty(str)) {
                str = deviceDefLocalLanguage;
            }
            Locale localeForLanguageTag = Locale.forLanguageTag(str);
            Locale.setDefault(localeForLanguageTag);
            Configuration configuration2 = resources2.getConfiguration();
            configuration2.setLocale(localeForLanguageTag);
            resources2.updateConfiguration(configuration2, resources2.getDisplayMetrics());
        }
    }

    public static void updateDeviceDefLocalLanguage(Context context) {
        updateDeviceDefLocalLanguage(getCurrentLocal(context, true));
    }

    public static Context wrapContextConfigurationAfterO(Context context, String str, boolean z) {
        if (Build.VERSION.SDK_INT < 24) {
            return context;
        }
        Resources resources = context.getResources();
        DisplayMetrics displayMetrics = resources.getDisplayMetrics();
        Configuration configuration = resources.getConfiguration();
        LocaleList localeList = new LocaleList(Locale.forLanguageTag(str));
        LocaleList.setDefault(localeList);
        configuration.setLocales(localeList);
        resources.updateConfiguration(configuration, displayMetrics);
        return z ? context.createConfigurationContext(configuration) : context;
    }

    private static String getString(String str, JSONObject jSONObject) {
        if (jSONObject == null || !jSONObject.containsKey(str)) {
            return null;
        }
        return jSONObject.getString(str);
    }
}
