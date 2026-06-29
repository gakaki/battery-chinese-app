package io.dcloud.feature.weex.adapter.webview;

import android.view.View;
import com.taobao.weex.p024ui.view.IWebView;

/* JADX INFO: loaded from: classes2.dex */
public interface IDCWebView extends IWebView {
    View getWebView();

    void setUserAgent(String str, boolean z);
}
