package com.taobao.weex.bridge;

import com.taobao.weex.WXSDKInstance;

/* JADX INFO: loaded from: classes2.dex */
public interface IDCVueBridgeAdapter {
    void exec(WXSDKInstance wXSDKInstance, String str, String str2);

    String execSync(WXSDKInstance wXSDKInstance, String str, String str2);
}
