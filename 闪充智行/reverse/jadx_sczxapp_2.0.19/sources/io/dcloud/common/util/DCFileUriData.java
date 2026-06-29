package io.dcloud.common.util;

import android.net.Uri;
import android.text.TextUtils;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class DCFileUriData {
    public String filePath;
    public String fileReplacePath;
    public Uri fileUri;
    public boolean isReplace = false;

    public void clear() {
        if (this.fileUri != null) {
            this.fileUri = null;
        }
        if (!TextUtils.isEmpty(this.filePath)) {
            this.filePath = null;
        }
        if (TextUtils.isEmpty(this.fileReplacePath)) {
            return;
        }
        this.fileReplacePath = null;
    }
}
