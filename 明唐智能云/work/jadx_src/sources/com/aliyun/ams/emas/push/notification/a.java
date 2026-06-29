package com.aliyun.ams.emas.push.notification;

import android.R;
import android.app.Notification;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.media.RingtoneManager;
import android.os.Build;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;
import com.taobao.accs.utl.ALog;
import java.util.Random;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class a extends d {
    private static Random e;

    @Override // com.aliyun.ams.emas.push.notification.d
    public Notification a(Context context) {
        int i;
        try {
            i = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).applicationInfo.icon;
        } catch (PackageManager.NameNotFoundException e2) {
            ALog.e("BasicNotificationBuilder", "Get system icon error, package name not found, ", e2, new Object[0]);
            i = R.drawable.stat_notify_chat;
        }
        Bitmap bitmapA = a(context.getResources().getDrawable(i));
        if (Build.VERSION.SDK_INT >= 16) {
            Notification.Builder builder = new Notification.Builder(context);
            builder.setContentTitle(a()).setContentText(b()).setSmallIcon(i).setVibrate(new long[]{100, 250, 100, 250, 100, 250}).setSound(RingtoneManager.getDefaultUri(2)).setPriority(c()).setAutoCancel(true).setLargeIcon(bitmapA).setWhen(System.currentTimeMillis()).setTicker("");
            if (Build.VERSION.SDK_INT >= 17) {
                builder.setShowWhen(true);
            }
            if (Build.VERSION.SDK_INT >= 26 && !TextUtils.isEmpty(d())) {
                builder.setChannelId(d());
            }
            if (Build.VERSION.SDK_INT >= 20) {
                if (e()) {
                    builder.setGroupSummary(true);
                    if (e == null) {
                        e = new Random(System.currentTimeMillis());
                    }
                    builder.setGroup("group" + e.nextInt());
                } else {
                    builder.setGroupSummary(false);
                    builder.setGroup("group");
                }
            }
            return builder.build();
        }
        NotificationCompat.Builder builder2 = new NotificationCompat.Builder(context);
        builder2.setContentTitle(a()).setContentText(b()).setSmallIcon(i).setVibrate(new long[]{100, 250, 100, 250, 100, 250}).setSound(RingtoneManager.getDefaultUri(2)).setAutoCancel(true).setPriority(c()).setLargeIcon(bitmapA).setTicker("").setWhen(System.currentTimeMillis()).setShowWhen(true);
        return builder2.build();
    }

    private static boolean e() {
        try {
            String strD = d("ro.vivo.os.build.display.id");
            if (!Build.MANUFACTURER.equalsIgnoreCase(AgooConstants.MESSAGE_SYSTEM_SOURCE_VIVO) && !strD.startsWith("Funtouch")) {
                String strD2 = d("ro.iqoo.os.build.display.id");
                if (strD2 == null) {
                    return false;
                }
                if (TextUtils.isEmpty(strD2.trim())) {
                    return false;
                }
            }
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    private static String d(String str) {
        try {
            Class<?>[] clsArr = {String.class};
            Object[] objArr = {str};
            Class<?> cls = Class.forName("android.os.SystemProperties");
            return (String) cls.getDeclaredMethod("get", clsArr).invoke(cls, objArr);
        } catch (Throwable unused) {
            return "";
        }
    }

    private Bitmap a(Drawable drawable) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), drawable.getOpacity() != -1 ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
        drawable.draw(canvas);
        return bitmapCreateBitmap;
    }
}
