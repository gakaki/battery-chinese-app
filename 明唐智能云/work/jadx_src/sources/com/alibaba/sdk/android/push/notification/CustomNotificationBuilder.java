package com.alibaba.sdk.android.push.notification;

import android.R;
import android.app.Notification;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.widget.RemoteViews;
import androidx.core.app.NotificationCompat;
import com.alibaba.sdk.android.ams.common.logger.AmsLogger;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.OptionalDataException;
import java.io.StreamCorruptedException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CustomNotificationBuilder {
    public static final String NOTIFICATION_ICON_RES_TYPE = "drawable";
    public static final String NOTIFICATION_LARGE_ICON_FILE = "alicloud_notification_largeicon";
    public static final String NOTIFICATION_SMALL_ICON_FILE = "alicloud_notification_smallicon";
    static AmsLogger a = AmsLogger.getLogger("MPS:CustomNotificationBuilder");
    private static CustomNotificationBuilder c = null;
    private Map<String, Object> b;

    private CustomNotificationBuilder() {
        this.b = null;
        if (0 == 0) {
            this.b = new HashMap();
        }
    }

    private int a(Context context, b bVar) {
        int iF = bVar.f();
        if (iF != 0) {
            return iF;
        }
        int iC = com.alibaba.sdk.android.push.common.a.b.c() != 0 ? com.alibaba.sdk.android.push.common.a.b.c() : context.getResources().getIdentifier(NOTIFICATION_SMALL_ICON_FILE, NOTIFICATION_ICON_RES_TYPE, context.getPackageName());
        int i = R.drawable.stat_notify_chat;
        try {
            i = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).applicationInfo.icon;
        } catch (PackageManager.NameNotFoundException e) {
            a.e("Get system icon error, package name not found, ", e);
        }
        return iC == 0 ? i : iC;
    }

    private Bitmap a(Drawable drawable) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), drawable.getOpacity() != -1 ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
        drawable.draw(canvas);
        return bitmapCreateBitmap;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:102:0x0264  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00e1  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0132  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0176  */
    /* JADX WARN: Removed duplicated region for block: B:92:0x0220  */
    /* JADX WARN: Type inference failed for: r0v18, types: [androidx.core.app.NotificationCompat$Style] */
    /* JADX WARN: Type inference failed for: r0v20, types: [androidx.core.app.NotificationCompat$BigTextStyle] */
    /* JADX WARN: Type inference failed for: r0v25, types: [android.app.Notification$BigPictureStyle] */
    /* JADX WARN: Type inference failed for: r0v46, types: [android.app.Notification$Style] */
    /* JADX WARN: Type inference failed for: r0v48, types: [android.app.Notification$BigTextStyle] */
    /* JADX WARN: Type inference failed for: r0v6, types: [androidx.core.app.NotificationCompat$BigPictureStyle] */
    /* JADX WARN: Type inference failed for: r10v1, types: [androidx.core.app.NotificationCompat$Builder] */
    /* JADX WARN: Type inference failed for: r10v2, types: [android.app.Notification$Builder] */
    /* JADX WARN: Type inference failed for: r20v0, types: [com.alibaba.sdk.android.push.notification.NotificationConfigure] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private android.app.Notification b(android.content.Context r17, com.alibaba.sdk.android.push.notification.b r18, com.alibaba.sdk.android.push.notification.PushData r19, com.alibaba.sdk.android.push.notification.NotificationConfigure r20) {
        /*
            Method dump skipped, instruction units count: 622
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.sdk.android.push.notification.CustomNotificationBuilder.b(android.content.Context, com.alibaba.sdk.android.push.notification.b, com.alibaba.sdk.android.push.notification.PushData, com.alibaba.sdk.android.push.notification.NotificationConfigure):android.app.Notification");
    }

    private Bitmap b(Context context, b bVar) {
        Bitmap bitmapA = !TextUtils.isEmpty(bVar.r()) ? com.alibaba.sdk.android.push.f.a.a(context, bVar.r()) : null;
        if (bitmapA == null) {
            if (com.alibaba.sdk.android.push.common.a.b.b() != null) {
                bitmapA = com.alibaba.sdk.android.push.common.a.b.b();
            } else {
                int identifier = context.getResources().getIdentifier(NOTIFICATION_LARGE_ICON_FILE, NOTIFICATION_ICON_RES_TYPE, context.getPackageName());
                if (identifier != 0) {
                    bitmapA = a(context.getResources().getDrawable(identifier));
                }
            }
        }
        if (bitmapA != null) {
            return bitmapA;
        }
        int i = R.drawable.stat_notify_chat;
        try {
            i = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).applicationInfo.icon;
        } catch (PackageManager.NameNotFoundException e) {
            a.e("Get system icon error, package name not found, ", e);
        }
        return a(context.getResources().getDrawable(i));
    }

    private Notification c(Context context, b bVar, PushData pushData, NotificationConfigure notificationConfigure) {
        int iK;
        int iN;
        StringBuilder sb;
        Uri uri;
        StringBuilder sb2;
        Uri uri2;
        String strA = bVar.a();
        a.d("building advanced custom notification");
        if (bVar.j() == 0) {
            return null;
        }
        RemoteViews remoteViews = new RemoteViews(context.getPackageName(), bVar.j());
        remoteViews.setTextViewText(bVar.l(), bVar.b());
        remoteViews.setTextViewText(bVar.m(), bVar.c());
        if (bVar.n() != 0) {
            iK = bVar.k();
            iN = bVar.n();
        } else {
            iK = bVar.k();
            iN = R.drawable.stat_notify_chat;
        }
        remoteViews.setImageViewResource(iK, iN);
        if (Build.VERSION.SDK_INT < 16) {
            NotificationCompat.Builder builder = new NotificationCompat.Builder(context);
            builder.setContent(remoteViews).setPriority(bVar.p()).setSmallIcon(a(context, bVar)).setTicker("").setShowWhen(true).setWhen(System.currentTimeMillis());
            if (!TextUtils.isEmpty(strA)) {
                if (strA.startsWith("android.resource://")) {
                    uri = Uri.parse(strA);
                } else {
                    if (strA.startsWith("/raw/")) {
                        sb = new StringBuilder();
                        sb.append("android.resource://");
                        sb.append(context.getPackageName());
                    } else {
                        sb = new StringBuilder();
                        sb.append("android.resource://");
                        sb.append(context.getPackageName());
                        sb.append("/raw/");
                    }
                    sb.append(strA);
                    uri = Uri.parse(sb.toString());
                }
                builder.setSound(uri);
            }
            if (notificationConfigure != null) {
                notificationConfigure.configBuilder(builder, pushData);
            }
            return builder.build();
        }
        Notification.Builder builder2 = new Notification.Builder(context);
        builder2.setContent(remoteViews).setPriority(bVar.p()).setSmallIcon(a(context, bVar)).setTicker("").setWhen(System.currentTimeMillis());
        if (Build.VERSION.SDK_INT >= 17) {
            builder2.setShowWhen(true);
        }
        if (Build.VERSION.SDK_INT >= 26 && !TextUtils.isEmpty(bVar.q())) {
            builder2.setChannelId(bVar.q());
        }
        if (Build.VERSION.SDK_INT >= 20) {
            if (e.b()) {
                builder2.setGroupSummary(true);
                builder2.setGroup("group" + e.a());
            } else {
                builder2.setGroupSummary(false);
                builder2.setGroup("group");
            }
        }
        if (!TextUtils.isEmpty(strA)) {
            if (strA.startsWith("android.resource://")) {
                uri2 = Uri.parse(strA);
            } else {
                if (strA.startsWith("/raw/")) {
                    sb2 = new StringBuilder();
                    sb2.append("android.resource://");
                    sb2.append(context.getPackageName());
                } else {
                    sb2 = new StringBuilder();
                    sb2.append("android.resource://");
                    sb2.append(context.getPackageName());
                    sb2.append("/raw/");
                }
                sb2.append(strA);
                uri2 = Uri.parse(sb2.toString());
            }
            builder2.setSound(uri2);
        }
        if (notificationConfigure != null) {
            notificationConfigure.configBuilder(builder2, pushData);
        }
        return builder2.build();
    }

    public static CustomNotificationBuilder getInstance() {
        if (c == null) {
            c = new CustomNotificationBuilder();
        }
        return c;
    }

    public Notification a(Context context, b bVar, PushData pushData, NotificationConfigure notificationConfigure) {
        if (2 == bVar.g()) {
            return b(context, bVar, pushData, notificationConfigure);
        }
        if (3 == bVar.g()) {
            return c(context, bVar, pushData, notificationConfigure);
        }
        return null;
    }

    public BasicCustomPushNotification a(int i) {
        ByteArrayInputStream byteArrayInputStream;
        ObjectInputStream objectInputStream;
        BasicCustomPushNotification basicCustomPushNotification;
        if (this.b.containsKey(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i)) {
            a.d("find custom notification from cache");
            return (BasicCustomPushNotification) this.b.get(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i);
        }
        a.d("do not find custom notification from cache, find it from SharedPreferences");
        BasicCustomPushNotification basicCustomPushNotification2 = null;
        String string = com.alibaba.sdk.android.ams.common.a.a.j().getString(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, null);
        try {
            if (string == null) {
                a.e("no corresponding custom notificaiton");
                return null;
            }
            try {
                byteArrayInputStream = new ByteArrayInputStream(URLDecoder.decode(string, "UTF-8").getBytes("ISO-8859-1"));
                objectInputStream = new ObjectInputStream(byteArrayInputStream);
                basicCustomPushNotification = (BasicCustomPushNotification) objectInputStream.readObject();
            } catch (OptionalDataException e) {
                e = e;
            } catch (StreamCorruptedException e2) {
                e = e2;
            } catch (UnsupportedEncodingException e3) {
                e = e3;
            } catch (IOException e4) {
                e = e4;
            } catch (ClassNotFoundException e5) {
                e = e5;
            }
            try {
                objectInputStream.close();
                byteArrayInputStream.close();
                a.d(basicCustomPushNotification.toString());
                if (basicCustomPushNotification != null) {
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification);
                }
                return basicCustomPushNotification;
            } catch (OptionalDataException e6) {
                e = e6;
                basicCustomPushNotification2 = basicCustomPushNotification;
                a.e("get custom notification failed", e);
                a.d(basicCustomPushNotification2.toString());
                if (basicCustomPushNotification2 != null) {
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification2);
                }
                return basicCustomPushNotification2;
            } catch (StreamCorruptedException e7) {
                e = e7;
                basicCustomPushNotification2 = basicCustomPushNotification;
                a.e("get custom notification failed", e);
                a.d(basicCustomPushNotification2.toString());
                if (basicCustomPushNotification2 != null) {
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification2);
                }
                return basicCustomPushNotification2;
            } catch (UnsupportedEncodingException e8) {
                e = e8;
                basicCustomPushNotification2 = basicCustomPushNotification;
                a.e("get custom notification failed", e);
                a.d(basicCustomPushNotification2.toString());
                if (basicCustomPushNotification2 != null) {
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification2);
                }
                return basicCustomPushNotification2;
            } catch (IOException e9) {
                e = e9;
                basicCustomPushNotification2 = basicCustomPushNotification;
                a.e("get custom notification failed", e);
                a.d(basicCustomPushNotification2.toString());
                if (basicCustomPushNotification2 != null) {
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification2);
                }
                return basicCustomPushNotification2;
            } catch (ClassNotFoundException e10) {
                e = e10;
                basicCustomPushNotification2 = basicCustomPushNotification;
                a.e("get custom notification failed", e);
                a.d(basicCustomPushNotification2.toString());
                if (basicCustomPushNotification2 != null) {
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification2);
                }
                return basicCustomPushNotification2;
            } catch (Throwable unused) {
                basicCustomPushNotification2 = basicCustomPushNotification;
                a.d(basicCustomPushNotification2.toString());
                if (basicCustomPushNotification2 != null) {
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification2);
                }
                return basicCustomPushNotification2;
            }
        } catch (Throwable unused2) {
        }
    }

    public boolean setCustomNotification(int i, BasicCustomPushNotification basicCustomPushNotification) {
        AmsLogger amsLogger;
        String str;
        boolean z = false;
        if (i <= 0) {
            amsLogger = a;
            str = "custom notification id must be an integer greater than 0";
        } else {
            if (basicCustomPushNotification != null) {
                SharedPreferences sharedPreferencesJ = com.alibaba.sdk.android.ams.common.a.a.j();
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    ObjectOutputStream objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
                    objectOutputStream.writeObject(basicCustomPushNotification);
                    String strEncode = URLEncoder.encode(byteArrayOutputStream.toString("ISO-8859-1"), "UTF-8");
                    objectOutputStream.close();
                    byteArrayOutputStream.close();
                    SharedPreferences.Editor editorEdit = sharedPreferencesJ.edit();
                    editorEdit.putString(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, strEncode);
                    editorEdit.commit();
                    z = true;
                } catch (IOException e) {
                    a.e("get custom notification failed", e);
                }
                if (z) {
                    if (this.b.containsKey(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i)) {
                        this.b.remove(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i);
                    }
                    a.d("save the notification to cache");
                    this.b.put(BasicCustomPushNotification.CUSTOM_NOTIFICATION_TAG + i, basicCustomPushNotification);
                }
                return z;
            }
            amsLogger = a;
            str = "notification cannot be null";
        }
        amsLogger.e(str);
        return false;
    }
}
