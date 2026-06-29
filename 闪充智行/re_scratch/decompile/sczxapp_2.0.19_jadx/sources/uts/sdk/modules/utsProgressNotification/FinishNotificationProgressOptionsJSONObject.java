package uts.sdk.modules.utsProgressNotification;

import com.alipay.sdk.m.b0.d;
import com.facebook.common.util.UriUtil;
import io.dcloud.uts.UTSCallback;
import io.dcloud.uts.UTSJSONObject;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: index.kt */
/* JADX INFO: loaded from: classes3.dex */
@Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0016\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0096.¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\u0007\"\u0004\b\f\u0010\tR\u001a\u0010\r\u001a\u00020\u000eX\u0096.¢\u0006\u000e\n\u0000\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012¨\u0006\u0013"}, d2 = {"Luts/sdk/modules/utsProgressNotification/FinishNotificationProgressOptionsJSONObject;", "Lio/dcloud/uts/UTSJSONObject;", "<init>", "()V", "title", "", "getTitle", "()Ljava/lang/String;", d.p, "(Ljava/lang/String;)V", UriUtil.LOCAL_CONTENT_SCHEME, "getContent", "setContent", "onClick", "Lio/dcloud/uts/UTSCallback;", "getOnClick", "()Lio/dcloud/uts/UTSCallback;", "setOnClick", "(Lio/dcloud/uts/UTSCallback;)V", "uts-progressNotification_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public class FinishNotificationProgressOptionsJSONObject extends UTSJSONObject {
    public String content;
    public UTSCallback onClick;
    private String title;

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String getContent() {
        String str = this.content;
        if (str != null) {
            return str;
        }
        Intrinsics.throwUninitializedPropertyAccessException(UriUtil.LOCAL_CONTENT_SCHEME);
        return null;
    }

    public void setContent(String str) {
        Intrinsics.checkNotNullParameter(str, "<set-?>");
        this.content = str;
    }

    public UTSCallback getOnClick() {
        UTSCallback uTSCallback = this.onClick;
        if (uTSCallback != null) {
            return uTSCallback;
        }
        Intrinsics.throwUninitializedPropertyAccessException("onClick");
        return null;
    }

    public void setOnClick(UTSCallback uTSCallback) {
        Intrinsics.checkNotNullParameter(uTSCallback, "<set-?>");
        this.onClick = uTSCallback;
    }
}
