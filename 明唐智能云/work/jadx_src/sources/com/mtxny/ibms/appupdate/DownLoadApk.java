package com.mtxny.ibms.appupdate;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.preference.PreferenceManager;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.mtxny.ibms.R;
import com.mtxny.ibms.util.LogUtil;

/* JADX INFO: loaded from: classes2.dex */
public class DownLoadApk {
    public static final String TAG = DownLoadApk.class.getSimpleName();

    public static void download(Context context, String str, String str2, String str3) {
        long j = PreferenceManager.getDefaultSharedPreferences(context).getLong("extra_download_id", -1L);
        if (j != -1) {
            FileDownloadManager fileDownloadManager = FileDownloadManager.getInstance(context);
            int downloadStatus = fileDownloadManager.getDownloadStatus(j);
            if (downloadStatus != 8) {
                if (downloadStatus == 16) {
                    start(context, str, str2, str3);
                    return;
                } else {
                    LogUtil.d(TAG, "apk is already downloading");
                    return;
                }
            }
            Uri downloadUri = fileDownloadManager.getDownloadUri(j);
            if (downloadUri != null) {
                if (compare(getApkInfo(context, downloadUri.getPath()), context)) {
                    startInstall(context, downloadUri);
                    return;
                }
                fileDownloadManager.getDownloadManager().remove(j);
            }
            start(context, str, str2, str3);
            return;
        }
        start(context, str, str2, str3);
    }

    private static void start(Context context, String str, String str2, String str3) {
        long jStartDownload = FileDownloadManager.getInstance(context).startDownload(str, str2, context.getString(R.string.base_click_open_download_complete), str3);
        PreferenceManager.getDefaultSharedPreferences(context).edit().putLong("extra_download_id", jStartDownload).commit();
        LogUtil.d(TAG, "apk start download " + jStartDownload);
    }

    public static void startInstall(Context context, Uri uri) {
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setDataAndType(uri, "application/vnd.android.package-archive");
        intent.addFlags(AMapEngineUtils.MAX_P20_WIDTH);
        context.startActivity(intent);
    }

    private static PackageInfo getApkInfo(Context context, String str) {
        PackageInfo packageArchiveInfo = context.getPackageManager().getPackageArchiveInfo(str, 1);
        if (packageArchiveInfo != null) {
            return packageArchiveInfo;
        }
        return null;
    }

    private static boolean compare(PackageInfo packageInfo, Context context) {
        if (packageInfo == null) {
            return false;
        }
        String packageName = context.getPackageName();
        if (packageInfo.packageName.equals(packageName)) {
            try {
                if (packageInfo.versionCode > context.getPackageManager().getPackageInfo(packageName, 0).versionCode) {
                    return true;
                }
            } catch (PackageManager.NameNotFoundException e) {
                e.printStackTrace();
            }
        }
        return false;
    }
}
