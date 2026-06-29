package io.dcloud.uts;

import kotlin.Metadata;

/* JADX INFO: compiled from: UTSAndroid.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(m7525d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0002\u0010\u0005\"\u0004\b\u0006\u0010\u0004¨\u0006\u0007"}, m7526d2 = {"Lio/dcloud/uts/PrivacyOption;", "", "isAgree", "", "(Z)V", "()Z", "setAgree", "utsplugin_release"}, m7527k = 1, m7528mv = {1, 8, 0}, m7530xi = 48)
public final class PrivacyOption {
    private boolean isAgree;

    /* JADX INFO: renamed from: isAgree, reason: from getter */
    public final boolean getIsAgree() {
        return this.isAgree;
    }

    public final void setAgree(boolean z) {
        this.isAgree = z;
    }

    public PrivacyOption(boolean z) {
        this.isAgree = z;
    }
}
