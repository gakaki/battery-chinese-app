package io.dcloud.common.util;

import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import android.view.Window;
import android.view.WindowManager;
import com.dcloud.android.widget.dialog.DCloudAlertDialog;
import com.dcloud.android.widget.toast.ToastCompat;
import io.dcloud.PdrR;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.MobilePhoneModel;
import io.dcloud.common.p033ui.PermissionGuideWindow;
import java.lang.reflect.Field;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class AppPermissionUtil {
    public static final int MODE_ALLOWED = 0;
    public static final int MODE_ASK = 4;
    public static final int MODE_DEFAULT = 3;
    public static final int MODE_ERRORED = 2;
    public static final int MODE_IGNORED = 1;
    public static final int MODE_UNKNOWN = -1;
    public static HashMap<String, Integer> mXiaoMiCode19OPSIDs = new HashMap<>();
    public static HashMap<String, Integer> mXiaoMiCode21OPSIDs = new HashMap<>();
    public static HashMap<String, Integer> mXiaoMiCode23OPSIDs = new HashMap<>();
    public static String OP_INSTALL_SHORTCUT = "op_install_shortcut";

    static {
        mXiaoMiCode19OPSIDs.put("op_install_shortcut", 60);
        mXiaoMiCode21OPSIDs.put(OP_INSTALL_SHORTCUT, 63);
        mXiaoMiCode23OPSIDs.put(OP_INSTALL_SHORTCUT, 10017);
    }

    public static void againShortcutOpsDialog(final IApp iApp, final Activity activity, final String str, String str2) {
        final SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(activity, "pdr");
        DCloudAlertDialog dCloudAlertDialogInitDialogTheme = DialogUtil.initDialogTheme(activity, true);
        dCloudAlertDialogInitDialogTheme.setTitle(C1853R.string.dcloud_short_cut_set_pms);
        dCloudAlertDialogInitDialogTheme.setMessage(activity.getString(C1853R.string.dcloud_short_cut_create_error_tips));
        dCloudAlertDialogInitDialogTheme.setButton(-1, activity.getString(C1853R.string.dcloud_short_cut_goto_pms), new DialogInterface.OnClickListener() { // from class: io.dcloud.common.util.AppPermissionUtil.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + activity.getPackageName()));
                orCreateBundle.edit().putBoolean(str + C1955SP.IS_CREATE_SHORTCUT, true).commit();
                activity.startActivity(intent);
            }
        });
        dCloudAlertDialogInitDialogTheme.setButton(-2, activity.getString(C1853R.string.dcloud_short_cut_not_install), new DialogInterface.OnClickListener() { // from class: io.dcloud.common.util.AppPermissionUtil.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (Build.BRAND.equalsIgnoreCase(MobilePhoneModel.MEIZU) || Build.MANUFACTURER.equalsIgnoreCase(MobilePhoneModel.HUAWEI)) {
                    ShortCutUtil.createShortcutToDeskTop(iApp, false);
                }
            }
        });
        dCloudAlertDialogInitDialogTheme.setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: io.dcloud.common.util.AppPermissionUtil.6
            @Override // android.content.DialogInterface.OnCancelListener
            public void onCancel(DialogInterface dialogInterface) {
            }
        });
        dCloudAlertDialogInitDialogTheme.setCanceledOnTouchOutside(false);
        dCloudAlertDialogInitDialogTheme.show();
    }

    public static int checkNoShortcutPermionGuide(Context context, String str, boolean z, IApp iApp, String str2, SharedPreferences sharedPreferences, boolean z2) {
        String str3;
        int i;
        int i2;
        String str4;
        String string = context.getString(C1853R.string.dcloud_short_cut_pms_unauthorized_tips1);
        String str5 = Build.BRAND;
        if (str5.equalsIgnoreCase(MobilePhoneModel.MEIZU)) {
            if (!isFlymeShortcutallowAllow(context, ShortCutUtil.getHeadShortCutIntent(str))) {
                int i3 = PdrR.DCLOUD_GUIDE_GIF_MEIZU;
                String string2 = context.getString(C1853R.string.dcloud_short_cut_pms_unauthorized_tips2);
                str3 = C1955SP.STAREMAPP_SHORTCUT_GUIDE_IS_FIRST_FLYME;
                i = i3;
                str4 = string2;
                i2 = 1;
            }
            str3 = null;
            str4 = string;
            i = 0;
            i2 = -1;
        } else if (str5.equalsIgnoreCase(MobilePhoneModel.XIAOMI)) {
            int iCheckOp = checkOp(context);
            String string3 = context.getString(C1853R.string.dcloud_short_cut_pms_unauthorized_tips2);
            int i4 = PdrR.DCLOUD_GUIDE_GIF_XIAOMI;
            str3 = C1955SP.STAREMAPP_SHORTCUT_GUIDE_IS_FIRST_MIUI;
            str4 = string3;
            i2 = iCheckOp;
            i = i4;
        } else {
            if (Build.MANUFACTURER.equalsIgnoreCase(MobilePhoneModel.HUAWEI)) {
                if (!isEmuiShortcutallowAllow()) {
                    String string4 = context.getString(C1853R.string.dcloud_short_cut_pms_unauthorized_tips3);
                    int i5 = PdrR.DCLOUD_GUIDE_GIF_HUAWEI;
                    str3 = C1955SP.STAREMAPP_SHORTCUT_GUIDE_IS_FIRST_EMUI;
                    str4 = string4;
                    i = i5;
                    i2 = 1;
                }
            } else if (str5.equalsIgnoreCase(MobilePhoneModel.VIVO)) {
                String appVersionName = LoadAppUtils.getAppVersionName(context, "com.iqoo.secure");
                String appName = LoadAppUtils.getAppName(context);
                String strRequestShortCutPermissionVivo = ShortCutUtil.requestShortCutPermissionVivo(context, appName);
                if (!PdrUtil.isEmpty(appVersionName)) {
                    if (appVersionName.startsWith(ExifInterface.GPS_MEASUREMENT_2D) || appVersionName.startsWith("1")) {
                        return -1;
                    }
                    if (PdrUtil.isEquals("1", strRequestShortCutPermissionVivo) || PdrUtil.isEquals("17", strRequestShortCutPermissionVivo)) {
                        if (appVersionName.startsWith(ExifInterface.GPS_MEASUREMENT_3D)) {
                            string = StringUtil.format(context.getString(C1853R.string.dcloud_short_cut_pms_unauthorized_tips4), appName);
                            str3 = C1955SP.STAREMAPP_SHORTCUT_GUIDE_IS_FIRST_VIVO;
                            i = 1;
                        } else {
                            if (appVersionName.startsWith("4")) {
                                string = context.getString(C1853R.string.dcloud_short_cut_open_set_pms);
                            }
                            str3 = C1955SP.STAREMAPP_SHORTCUT_GUIDE_IS_FIRST_VIVO;
                            i = 0;
                        }
                        i2 = 1;
                        str4 = string;
                    }
                }
            }
            str3 = null;
            str4 = string;
            i = 0;
            i2 = -1;
        }
        if (i2 == 1 && z2) {
            if (PdrUtil.isEquals(iApp.forceShortCut(), "tipOnce")) {
                if (sharedPreferences.getBoolean(str2 + str3, true)) {
                    sharedPreferences.edit().putBoolean(str2 + str3, false).commit();
                    if (z) {
                        showShortCutDialog(iApp, iApp.getActivity(), str2, sharedPreferences, i, str4);
                    } else if (LoadAppUtils.startSecuritySettingPage(context)) {
                        ToastCompat.makeText(context, (CharSequence) str4, 1).show();
                        PermissionGuideWindow.getInstance(context).showWindow(str4, i);
                    }
                }
            } else if (z) {
                showShortCutDialog(iApp, iApp.getActivity(), str2, sharedPreferences, i, str4);
            } else if (LoadAppUtils.startSecuritySettingPage(context)) {
                ToastCompat.makeText(context, (CharSequence) str4, 1).show();
                PermissionGuideWindow.getInstance(context).showWindow(str4, i);
            }
        }
        return i2;
    }

    public static int checkPermission(Context context, String str) {
        String str2 = Build.BRAND;
        if (str2.equalsIgnoreCase(MobilePhoneModel.MEIZU)) {
            return !isFlymeShortcutallowAllow(context, ShortCutUtil.getHeadShortCutIntent(str)) ? 1 : 3;
        }
        if (str2.equalsIgnoreCase(MobilePhoneModel.XIAOMI)) {
            int iCheckOp = checkOp(context);
            if (iCheckOp == 0 || iCheckOp == 1) {
                return iCheckOp;
            }
            if (iCheckOp == 3 || iCheckOp == 4) {
                return 2;
            }
        } else if (Build.MANUFACTURER.equalsIgnoreCase(MobilePhoneModel.HUAWEI)) {
            return !isEmuiShortcutallowAllow() ? 1 : 3;
        }
        return 4;
    }

    public static boolean checkShortcutOps(IApp iApp, Activity activity, String str, String str2) {
        SharedPreferences orCreateBundle = C1955SP.getOrCreateBundle(activity, "pdr");
        if (getCheckShortcutOps(activity) != 1) {
            return true;
        }
        showShortCutOpsDialog(iApp, activity, str, orCreateBundle);
        return false;
    }

    public static int getCheckShortcutOps(Activity activity) {
        if (-1 != getShotCutOpId()) {
            return checkOp(activity);
        }
        return 0;
    }

    private static int getFlymePermissionGranted(Context context, int i, Intent intent) {
        try {
            Class<?> cls = Class.forName("meizu.security.IFlymePermissionService$Stub");
            Class<?> cls2 = Class.forName("android.os.ServiceManager");
            Object objInvoke = cls.getDeclaredMethod("asInterface", IBinder.class).invoke(cls, (IBinder) cls2.getDeclaredMethod("getService", String.class).invoke(cls2, "flyme_permission"));
            Class<?> cls3 = objInvoke.getClass();
            Class<?> cls4 = Integer.TYPE;
            return ((Integer) cls3.getMethod("noteIntentOperation", cls4, cls4, String.class, Intent.class).invoke(objInvoke, Integer.valueOf(i), Integer.valueOf(Binder.getCallingPid()), context.getPackageName(), intent)).intValue();
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    private static int getFlymeShortcutPid() {
        try {
            Class<?> cls = Class.forName("meizu.security.FlymePermissionManager");
            Field declaredField = cls.getDeclaredField("OP_SEND_SHORTCUT_BROADCAST");
            declaredField.setAccessible(true);
            return ((Integer) declaredField.get(cls)).intValue();
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }

    public static int getShotCutOpId() {
        int i;
        if (!Build.BRAND.equalsIgnoreCase(MobilePhoneModel.XIAOMI)) {
            return (Build.MANUFACTURER.equalsIgnoreCase(MobilePhoneModel.HUAWEI) && ((i = Build.VERSION.SDK_INT) == 23 || i == 24)) ? 16777216 : -1;
        }
        switch (Build.VERSION.SDK_INT) {
            case 19:
                return mXiaoMiCode19OPSIDs.get(OP_INSTALL_SHORTCUT).intValue();
            case 20:
            default:
                return -1;
            case 21:
            case 22:
                return mXiaoMiCode21OPSIDs.get(OP_INSTALL_SHORTCUT).intValue();
            case 23:
                return mXiaoMiCode23OPSIDs.get(OP_INSTALL_SHORTCUT).intValue();
        }
    }

    public static boolean isEmuiShortcutallowAllow() {
        try {
            int shotCutOpId = getShotCutOpId();
            if (-1 == shotCutOpId) {
                return true;
            }
            Class<?> cls = Class.forName("com.huawei.hsm.permission.StubController");
            Class<?> cls2 = Integer.TYPE;
            if (((Integer) cls.getDeclaredMethod("holdForGetPermissionSelection", cls2, cls2, cls2, String.class).invoke(cls, Integer.valueOf(shotCutOpId), Integer.valueOf(Binder.getCallingUid()), Integer.valueOf(Binder.getCallingPid()), null)).intValue() == 2) {
                return false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return true;
    }

    public static boolean isFlymeShortcutallowAllow(Context context, Intent intent) {
        int flymeShortcutPid = getFlymeShortcutPid();
        return flymeShortcutPid == -1 || getFlymePermissionGranted(context, flymeShortcutPid, intent) != 1;
    }

    public static void showShortCutDialog(IApp iApp, final Activity activity, final String str, final SharedPreferences sharedPreferences, final int i, final String str2) {
        DCloudAlertDialog dCloudAlertDialogInitDialogTheme = DialogUtil.initDialogTheme(activity, true);
        String string = activity.getString(C1853R.string.dcloud_short_cut_create_error);
        dCloudAlertDialogInitDialogTheme.setTitle(activity.getString(C1853R.string.dcloud_short_cut_set_pms));
        dCloudAlertDialogInitDialogTheme.setMessage(string);
        dCloudAlertDialogInitDialogTheme.setButton(-1, activity.getString(C1853R.string.dcloud_short_cut_set_up), new DialogInterface.OnClickListener() { // from class: io.dcloud.common.util.AppPermissionUtil.7
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                if (LoadAppUtils.startSecuritySettingPage(activity)) {
                    sharedPreferences.edit().putBoolean(str + C1955SP.IS_CREATE_SHORTCUT, true).commit();
                    ToastCompat.makeText((Context) activity, (CharSequence) str2, 1).show();
                    PermissionGuideWindow.getInstance(activity).showWindow(str2, i);
                }
            }
        });
        dCloudAlertDialogInitDialogTheme.setButton(-2, activity.getString(C1853R.string.dcloud_short_cut_abandon_install), new DialogInterface.OnClickListener() { // from class: io.dcloud.common.util.AppPermissionUtil.8
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
            }
        });
        dCloudAlertDialogInitDialogTheme.setCanceledOnTouchOutside(false);
        dCloudAlertDialogInitDialogTheme.show();
        Window window = dCloudAlertDialogInitDialogTheme.getWindow();
        if (window != null) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.x = 0;
            attributes.y = 0;
            window.setGravity(80);
            double d = activity.getResources().getDisplayMetrics().widthPixels;
            Double.isNaN(d);
            window.setLayout((int) (d * 0.9d), attributes.height);
        }
    }

    public static void showShortCutOpsDialog(final IApp iApp, final Activity activity, final String str, final SharedPreferences sharedPreferences) {
        DCloudAlertDialog dCloudAlertDialogInitDialogTheme = DialogUtil.initDialogTheme(activity, true);
        String string = activity.getString(C1853R.string.dcloud_short_cut_create_error_tips2);
        if (Build.BRAND.equalsIgnoreCase(MobilePhoneModel.MEIZU)) {
            string = activity.getString(C1853R.string.dcloud_short_cut_create_error_tips3);
        } else if (Build.MANUFACTURER.equalsIgnoreCase(MobilePhoneModel.HUAWEI)) {
            string = activity.getString(C1853R.string.dcloud_short_cut_create_error_tips4);
        }
        dCloudAlertDialogInitDialogTheme.setTitle(C1853R.string.dcloud_short_cut_set_pms);
        dCloudAlertDialogInitDialogTheme.setMessage(string);
        dCloudAlertDialogInitDialogTheme.setButton(-1, activity.getString(C1853R.string.dcloud_short_cut_goto_pms), new DialogInterface.OnClickListener() { // from class: io.dcloud.common.util.AppPermissionUtil.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + activity.getPackageName()));
                sharedPreferences.edit().putBoolean(str + C1955SP.IS_CREATE_SHORTCUT, true).commit();
                activity.startActivity(intent);
            }
        });
        dCloudAlertDialogInitDialogTheme.setButton(-2, activity.getString(C1853R.string.dcloud_short_cut_not_install), new DialogInterface.OnClickListener() { // from class: io.dcloud.common.util.AppPermissionUtil.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                IApp iApp2 = iApp;
                AppPermissionUtil.againShortcutOpsDialog(iApp2, activity, str, iApp2.obtainAppName());
            }
        });
        dCloudAlertDialogInitDialogTheme.setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: io.dcloud.common.util.AppPermissionUtil.3
            @Override // android.content.DialogInterface.OnCancelListener
            public void onCancel(DialogInterface dialogInterface) {
                IApp iApp2 = iApp;
                AppPermissionUtil.againShortcutOpsDialog(iApp2, activity, str, iApp2.obtainAppName());
            }
        });
        dCloudAlertDialogInitDialogTheme.setCanceledOnTouchOutside(false);
        dCloudAlertDialogInitDialogTheme.show();
    }

    public static int checkOp(Context context) {
        Object systemService = context.getSystemService("appops");
        Class<?> cls = systemService.getClass();
        try {
            int iIntValue = ((Integer) cls.getDeclaredField("OP_INSTALL_SHORTCUT").get(cls)).intValue();
            Class<?> cls2 = Integer.TYPE;
            return ((Integer) cls.getDeclaredMethod("checkOp", cls2, cls2, String.class).invoke(systemService, Integer.valueOf(iIntValue), Integer.valueOf(Binder.getCallingUid()), context.getPackageName())).intValue();
        } catch (Exception e) {
            e.printStackTrace();
            return -1;
        }
    }
}
