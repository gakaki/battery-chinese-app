package uts.sdk.modules.utsProgressNotification;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import io.dcloud.feature.igetui.Constants;
import io.dcloud.uts.UTSTimerKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0016\u0018\u00002\u00020\u0001B\t\b\u0016¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0014J\u0010\u0010\b\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0001H\u0002¨\u0006\n"}, d2 = {"Luts/sdk/modules/utsProgressNotification/TransparentActivity;", "Landroid/app/Activity;", "<init>", "()V", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", Constants.KEY_FULLSCREEN, "activity", "uts-progressNotification_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class TransparentActivity extends Activity {
    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        fullScreen(this);
        String action = getIntent().getAction();
        if (Intrinsics.areEqual(action, IndexKt.getACTION_DOWNLOAD_FINISH())) {
            UTSTimerKt.setTimeout(new Function0() { // from class: uts.sdk.modules.utsProgressNotification.TransparentActivity$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return TransparentActivity.onCreate$lambda$1();
                }
            }, (Number) 100);
            overridePendingTransition(0, 0);
        }
        if (Intrinsics.areEqual(action, IndexKt.getACTION_DOWNLOAD_PROGRESS())) {
            UTSTimerKt.setTimeout(new Function0() { // from class: uts.sdk.modules.utsProgressNotification.TransparentActivity$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return TransparentActivity.onCreate$lambda$3();
                }
            }, (Number) 100);
            overridePendingTransition(0, 0);
        }
        UTSTimerKt.setTimeout(new Function0() { // from class: uts.sdk.modules.utsProgressNotification.TransparentActivity$$ExternalSyntheticLambda2
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return TransparentActivity.onCreate$lambda$4(this.f$0);
            }
        }, (Number) 20);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onCreate$lambda$1() {
        Function0<Unit> globalNotificationProgressFinishCallBack = IndexKt.getGlobalNotificationProgressFinishCallBack();
        if (globalNotificationProgressFinishCallBack != null) {
            globalNotificationProgressFinishCallBack.invoke();
        }
        IndexKt.setGlobalNotificationProgressFinishCallBack(new Function0() { // from class: uts.sdk.modules.utsProgressNotification.TransparentActivity$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Unit.INSTANCE;
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onCreate$lambda$3() {
        Function0<Unit> globalNotificationProgressCallBack = IndexKt.getGlobalNotificationProgressCallBack();
        if (globalNotificationProgressCallBack != null) {
            globalNotificationProgressCallBack.invoke();
        }
        IndexKt.setGlobalNotificationProgressCallBack(new Function0() { // from class: uts.sdk.modules.utsProgressNotification.TransparentActivity$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Unit.INSTANCE;
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit onCreate$lambda$4(TransparentActivity transparentActivity) {
        transparentActivity.finish();
        return Unit.INSTANCE;
    }

    private final void fullScreen(Activity activity) {
        Window window = activity.getWindow();
        View decorView = window.getDecorView();
        Intrinsics.checkNotNullExpressionValue(decorView, "getDecorView(...)");
        decorView.setSystemUiVisibility(1280);
        window.addFlags(Integer.MIN_VALUE);
        window.setStatusBarColor(0);
    }
}
