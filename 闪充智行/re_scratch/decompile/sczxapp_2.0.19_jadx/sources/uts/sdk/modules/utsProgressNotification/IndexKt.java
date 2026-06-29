package uts.sdk.modules.utsProgressNotification;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import com.facebook.common.util.UriUtil;
import io.dcloud.uts.NumberKt;
import io.dcloud.uts.UTSAndroid;
import io.dcloud.uts.UTSCallback;
import io.dcloud.uts.UTSTimerKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000j\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0004\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0016\u0010\n\u001a\u00020\b2\u000e\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007\u001a\u000e\u0010\f\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007\u001a\u0016\u0010\r\u001a\u00020\b2\u000e\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007\u001a\u000e\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007\u001a\u000e\u0010+\u001a\u00020\b2\u0006\u0010,\u001a\u00020-\u001a\u0006\u0010.\u001a\u00020\b\u001a.\u0010/\u001a\u00020\b2\u0006\u00100\u001a\u00020\u00012\u0006\u00101\u001a\u00020\u00012\u0006\u00102\u001a\u00020\u001e2\u000e\u00103\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007\u001a\u000e\u00104\u001a\u00020\b2\u0006\u0010,\u001a\u000205\u001a\u0006\u00106\u001a\u00020\b\u001a\u0016\u00107\u001a\u0002082\u0006\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020\u0001\u001a\u000e\u0010<\u001a\u00020\b2\u0006\u0010=\u001a\u00020>\u001a\u000e\u0010?\u001a\u00020\u00182\u0006\u00109\u001a\u00020:\u001a\u000e\u0010@\u001a\u00020\u00012\u0006\u00109\u001a\u00020:\u001a\u000e\u0010A\u001a\u00020\b2\u0006\u0010,\u001a\u00020B\u001a\u0006\u0010C\u001a\u00020\b\u001a\u000e\u0010D\u001a\u00020\b2\u0006\u0010,\u001a\u00020E\"\u0014\u0010\u0000\u001a\u00020\u0001X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\u0003\"\u0014\u0010\u0004\u001a\u00020\u0001X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0003\"\u001a\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u00078\u0006@\u0006X\u0087\u000e¢\u0006\u0002\n\u0000\"\u001a\u0010\t\u001a\n\u0012\u0004\u0012\u00020\b\u0018\u00010\u00078\u0006@\u0006X\u0087\u000e¢\u0006\u0002\n\u0000\"\u0014\u0010\u000f\u001a\u00020\u0010X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012\"\u0014\u0010\u0013\u001a\u00020\u0001X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0003\"\u0014\u0010\u0015\u001a\u00020\u0001X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0003\"\u001c\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010\u001a\"\u0004\b\u001b\u0010\u001c\"\u001a\u0010\u001d\u001a\u00020\u001eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001f\u0010 \"\u0004\b!\u0010\"\"\u001a\u0010#\u001a\u00020\u001eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b$\u0010 \"\u0004\b%\u0010\"\"\u001a\u0010&\u001a\u00020'X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b&\u0010(\"\u0004\b)\u0010*¨\u0006F"}, d2 = {"ACTION_DOWNLOAD_FINISH", "", "getACTION_DOWNLOAD_FINISH", "()Ljava/lang/String;", "ACTION_DOWNLOAD_PROGRESS", "getACTION_DOWNLOAD_PROGRESS", "globalNotificationProgressCallBack", "Lkotlin/Function0;", "", "globalNotificationProgressFinishCallBack", "setGlobalNotificationProgressCallBack", "callBack", "getGlobalNotificationProgressCallBack", "setGlobalNotificationProgressFinishCallBack", "getGlobalNotificationProgressFinishCallBack", "DOWNLOAD_PROGRESS_NOTIFICATION_ID", "", "getDOWNLOAD_PROGRESS_NOTIFICATION_ID", "()I", "DC_DOWNLOAD_CHANNEL_ID", "getDC_DOWNLOAD_CHANNEL_ID", "DC_DOWNLOAD_CHANNEL_NAME", "getDC_DOWNLOAD_CHANNEL_NAME", "notificationBuilder", "Landroid/app/Notification$Builder;", "getNotificationBuilder", "()Landroid/app/Notification$Builder;", "setNotificationBuilder", "(Landroid/app/Notification$Builder;)V", "timeId", "", "getTimeId", "()Ljava/lang/Number;", "setTimeId", "(Ljava/lang/Number;)V", "histroyProgress", "getHistroyProgress", "setHistroyProgress", "isProgress", "", "()Z", "setProgress", "(Z)V", "createNotificationProgress", "options", "Luts/sdk/modules/utsProgressNotification/CreateNotificationProgressOptions;", "cancelNotificationProgress", "realCreateNotificationProgress", "title", UriUtil.LOCAL_CONTENT_SCHEME, "progress", "cb", "finishNotificationProgress", "Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptions;", "reset", "createPendingIntent", "Landroid/app/PendingIntent;", "context", "Landroid/content/Context;", "action", "createDownloadChannel", "notificationManager", "Landroid/app/NotificationManager;", "createNotificationBuilder", "getAppName", "createNotificationProgressByJs", "Luts/sdk/modules/utsProgressNotification/CreateNotificationProgressOptionsJSONObject;", "cancelNotificationProgressByJs", "finishNotificationProgressByJs", "Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;", "uts-progressNotification_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IndexKt {
    private static final String ACTION_DOWNLOAD_FINISH = "ACTION_DOWNLOAD_FINISH";
    private static final String ACTION_DOWNLOAD_PROGRESS = "ACTION_DOWNLOAD_PROGRESS";
    private static boolean isProgress;
    private static Notification.Builder notificationBuilder;
    public static Function0<Unit> globalNotificationProgressCallBack = new Function0() { // from class: uts.sdk.modules.utsProgressNotification.IndexKt$$ExternalSyntheticLambda7
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return Unit.INSTANCE;
        }
    };
    public static Function0<Unit> globalNotificationProgressFinishCallBack = new Function0() { // from class: uts.sdk.modules.utsProgressNotification.IndexKt$$ExternalSyntheticLambda8
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return Unit.INSTANCE;
        }
    };
    private static final int DOWNLOAD_PROGRESS_NOTIFICATION_ID = 7890;
    private static final String DC_DOWNLOAD_CHANNEL_ID = "下载文件";
    private static final String DC_DOWNLOAD_CHANNEL_NAME = "用于显示现在进度的渠道";
    private static Number timeId = (Number) (-1);
    private static Number histroyProgress = (Number) 0;

    public static final String getACTION_DOWNLOAD_FINISH() {
        return ACTION_DOWNLOAD_FINISH;
    }

    public static final String getACTION_DOWNLOAD_PROGRESS() {
        return ACTION_DOWNLOAD_PROGRESS;
    }

    public static final void setGlobalNotificationProgressCallBack(Function0<Unit> function0) {
        globalNotificationProgressCallBack = function0;
    }

    public static final Function0<Unit> getGlobalNotificationProgressCallBack() {
        return globalNotificationProgressCallBack;
    }

    public static final void setGlobalNotificationProgressFinishCallBack(Function0<Unit> function0) {
        globalNotificationProgressFinishCallBack = function0;
    }

    public static final Function0<Unit> getGlobalNotificationProgressFinishCallBack() {
        return globalNotificationProgressFinishCallBack;
    }

    public static final int getDOWNLOAD_PROGRESS_NOTIFICATION_ID() {
        return DOWNLOAD_PROGRESS_NOTIFICATION_ID;
    }

    public static final String getDC_DOWNLOAD_CHANNEL_ID() {
        return DC_DOWNLOAD_CHANNEL_ID;
    }

    public static final String getDC_DOWNLOAD_CHANNEL_NAME() {
        return DC_DOWNLOAD_CHANNEL_NAME;
    }

    public static final Notification.Builder getNotificationBuilder() {
        return notificationBuilder;
    }

    public static final void setNotificationBuilder(Notification.Builder builder) {
        notificationBuilder = builder;
    }

    public static final Number getTimeId() {
        return timeId;
    }

    public static final void setTimeId(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        timeId = number;
    }

    public static final Number getHistroyProgress() {
        return histroyProgress;
    }

    public static final void setHistroyProgress(Number number) {
        Intrinsics.checkNotNullParameter(number, "<set-?>");
        histroyProgress = number;
    }

    public static final boolean isProgress() {
        return isProgress;
    }

    public static final void setProgress(boolean z) {
        isProgress = z;
    }

    public static final void createNotificationProgress(final CreateNotificationProgressOptions options) {
        Intrinsics.checkNotNullParameter(options, "options");
        final String content = options.getContent();
        Number progress = options.getProgress();
        final Function0<Unit> onClick = options.getOnClick();
        if (NumberKt.numberEquals(progress, 100)) {
            UTSTimerKt.clearTimeout(timeId);
            Context appContext = UTSAndroid.INSTANCE.getAppContext();
            Intrinsics.checkNotNull(appContext, "null cannot be cast to non-null type android.content.Context");
            String title = options.getTitle();
            if (title == null) {
                title = getAppName(appContext);
            }
            realCreateNotificationProgress(title, content, progress, onClick);
            reset();
            return;
        }
        histroyProgress = progress;
        if (NumberKt.numberEquals(timeId, -1)) {
            final Context appContext2 = UTSAndroid.INSTANCE.getAppContext();
            Intrinsics.checkNotNull(appContext2, "null cannot be cast to non-null type android.content.Context");
            if (!isProgress) {
                String title2 = options.getTitle();
                if (title2 == null) {
                    title2 = getAppName(appContext2);
                }
                realCreateNotificationProgress(title2, content, histroyProgress, onClick);
                isProgress = true;
                return;
            }
            timeId = UTSTimerKt.setTimeout(new Function0() { // from class: uts.sdk.modules.utsProgressNotification.IndexKt$$ExternalSyntheticLambda9
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return IndexKt.createNotificationProgress$lambda$2(options, appContext2, content, onClick);
                }
            }, (Number) 1000);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit createNotificationProgress$lambda$2(CreateNotificationProgressOptions createNotificationProgressOptions, Context context, String str, Function0<Unit> function0) {
        String title = createNotificationProgressOptions.getTitle();
        if (title == null) {
            title = getAppName(context);
        }
        realCreateNotificationProgress(title, str, histroyProgress, function0);
        timeId = (Number) (-1);
        return Unit.INSTANCE;
    }

    public static final void cancelNotificationProgress() {
        Context appContext = UTSAndroid.INSTANCE.getAppContext();
        Intrinsics.checkNotNull(appContext, "null cannot be cast to non-null type android.content.Context");
        Object systemService = appContext.getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        ((NotificationManager) systemService).cancel(DOWNLOAD_PROGRESS_NOTIFICATION_ID);
        reset();
    }

    public static final void realCreateNotificationProgress(String title, String content, Number progress, Function0<Unit> function0) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(content, "content");
        Intrinsics.checkNotNullParameter(progress, "progress");
        setGlobalNotificationProgressCallBack(function0);
        Context appContext = UTSAndroid.INSTANCE.getAppContext();
        Intrinsics.checkNotNull(appContext, "null cannot be cast to non-null type android.content.Context");
        Object systemService = appContext.getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        createDownloadChannel(notificationManager);
        Notification.Builder builderCreateNotificationBuilder = createNotificationBuilder(appContext);
        builderCreateNotificationBuilder.setProgress(100, progress.intValue(), false);
        builderCreateNotificationBuilder.setContentTitle(title);
        builderCreateNotificationBuilder.setContentText(content);
        builderCreateNotificationBuilder.setContentIntent(createPendingIntent(appContext, ACTION_DOWNLOAD_PROGRESS));
        notificationManager.notify(DOWNLOAD_PROGRESS_NOTIFICATION_ID, builderCreateNotificationBuilder.build());
    }

    public static final void finishNotificationProgress(FinishNotificationProgressOptions options) {
        Intrinsics.checkNotNullParameter(options, "options");
        setGlobalNotificationProgressFinishCallBack(options.getOnClick());
        Context appContext = UTSAndroid.INSTANCE.getAppContext();
        Intrinsics.checkNotNull(appContext, "null cannot be cast to non-null type android.content.Context");
        Object systemService = appContext.getSystemService("notification");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.NotificationManager");
        NotificationManager notificationManager = (NotificationManager) systemService;
        createDownloadChannel(notificationManager);
        Notification.Builder builderCreateNotificationBuilder = createNotificationBuilder(appContext);
        builderCreateNotificationBuilder.setProgress(0, 0, false);
        String title = options.getTitle();
        if (title == null) {
            title = getAppName(appContext);
        }
        builderCreateNotificationBuilder.setContentTitle(title);
        builderCreateNotificationBuilder.setContentText(options.getContent());
        builderCreateNotificationBuilder.setAutoCancel(true);
        builderCreateNotificationBuilder.setContentIntent(createPendingIntent(appContext, ACTION_DOWNLOAD_FINISH));
        notificationManager.notify(DOWNLOAD_PROGRESS_NOTIFICATION_ID, builderCreateNotificationBuilder.build());
        reset();
    }

    public static final void reset() {
        isProgress = false;
        notificationBuilder = null;
        histroyProgress = (Number) 0;
        if (NumberKt.numberEquals(timeId, -1)) {
            return;
        }
        UTSTimerKt.clearTimeout(timeId);
        timeId = (Number) (-1);
    }

    public static final PendingIntent createPendingIntent(Context context, String action) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(action, "action");
        Intent intent = new Intent(action);
        intent.setComponent(new ComponentName(context.getPackageName(), "uts.sdk.modules.utsProgressNotification.TransparentActivity"));
        PendingIntent activity = PendingIntent.getActivity(context, DOWNLOAD_PROGRESS_NOTIFICATION_ID, intent, Build.VERSION.SDK_INT >= 23 ? 201326592 : 134217728);
        Intrinsics.checkNotNullExpressionValue(activity, "getActivity(...)");
        return activity;
    }

    public static final void createDownloadChannel(NotificationManager notificationManager) {
        Intrinsics.checkNotNullParameter(notificationManager, "notificationManager");
        if (Build.VERSION.SDK_INT >= 26) {
            IndexKt$$ExternalSyntheticApiModelOutline0.m();
            notificationManager.createNotificationChannel(IndexKt$$ExternalSyntheticApiModelOutline0.m(DC_DOWNLOAD_CHANNEL_ID, DC_DOWNLOAD_CHANNEL_NAME, 2));
        }
    }

    public static final Notification.Builder createNotificationBuilder(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        if (notificationBuilder == null) {
            if (Build.VERSION.SDK_INT >= 26) {
                IndexKt$$ExternalSyntheticApiModelOutline0.m$1();
                notificationBuilder = IndexKt$$ExternalSyntheticApiModelOutline0.m(context, DC_DOWNLOAD_CHANNEL_ID);
            } else {
                notificationBuilder = new Notification.Builder(context);
            }
            Notification.Builder builder = notificationBuilder;
            Intrinsics.checkNotNull(builder);
            builder.setSmallIcon(context.getApplicationInfo().icon);
            Notification.Builder builder2 = notificationBuilder;
            Intrinsics.checkNotNull(builder2);
            builder2.setOngoing(true);
            Notification.Builder builder3 = notificationBuilder;
            Intrinsics.checkNotNull(builder3);
            builder3.setSound(null);
        }
        Notification.Builder builder4 = notificationBuilder;
        Intrinsics.checkNotNull(builder4);
        return builder4;
    }

    public static final String getAppName(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            PackageManager packageManager = context.getPackageManager();
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(context.getPackageName(), 0);
            Intrinsics.checkNotNullExpressionValue(applicationInfo, "getApplicationInfo(...)");
            CharSequence applicationLabel = packageManager.getApplicationLabel(applicationInfo);
            Intrinsics.checkNotNull(applicationLabel, "null cannot be cast to non-null type kotlin.String");
            return (String) applicationLabel;
        } catch (Exception e) {
            e.printStackTrace();
            return "";
        }
    }

    public static final void createNotificationProgressByJs(final CreateNotificationProgressOptionsJSONObject options) {
        Intrinsics.checkNotNullParameter(options, "options");
        createNotificationProgress(new CreateNotificationProgressOptions(options.getTitle(), options.getContent(), options.getProgress(), new Function0() { // from class: uts.sdk.modules.utsProgressNotification.IndexKt$$ExternalSyntheticLambda6
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return IndexKt.createNotificationProgressByJs$lambda$3(options);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit createNotificationProgressByJs$lambda$3(CreateNotificationProgressOptionsJSONObject createNotificationProgressOptionsJSONObject) {
        UTSCallback onClick = createNotificationProgressOptionsJSONObject.getOnClick();
        if (onClick != null) {
            onClick.invoke(new Object[0]);
        }
        return Unit.INSTANCE;
    }

    public static final void cancelNotificationProgressByJs() {
        cancelNotificationProgress();
    }

    public static final void finishNotificationProgressByJs(final FinishNotificationProgressOptionsJSONObject options) {
        Intrinsics.checkNotNullParameter(options, "options");
        finishNotificationProgress(new FinishNotificationProgressOptions(options.getTitle(), options.getContent(), new Function0() { // from class: uts.sdk.modules.utsProgressNotification.IndexKt$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return IndexKt.finishNotificationProgressByJs$lambda$4(options);
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit finishNotificationProgressByJs$lambda$4(FinishNotificationProgressOptionsJSONObject finishNotificationProgressOptionsJSONObject) {
        finishNotificationProgressOptionsJSONObject.getOnClick().invoke(new Object[0]);
        return Unit.INSTANCE;
    }
}
