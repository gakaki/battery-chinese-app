package io.dcloud.share;

import android.webkit.WebView;
import io.dcloud.common.DHInterface.IReflectAble;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.util.Deprecated_JSUtil;

/* JADX INFO: loaded from: classes2.dex */
public class ShareAuthorizeView extends AdaFrameItem implements IReflectAble {

    /* JADX INFO: renamed from: a */
    private String f7217a;

    /* JADX INFO: renamed from: b */
    private WebView f7218b;

    /* JADX INFO: renamed from: c */
    private IWebview f7219c;

    public ShareAuthorizeView(IWebview iWebview, String str) {
        super(iWebview.getContext());
        this.f7219c = iWebview;
        this.f7217a = str;
        WebView webView = new WebView(iWebview.getContext());
        this.f7218b = webView;
        m7499a(webView);
        setMainView(this.f7218b);
    }

    /* JADX INFO: renamed from: a */
    private void m7499a(WebView webView) {
    }

    public void load(C2669a c2669a, String str) {
        AbsWebviewClient absWebviewClient = (AbsWebviewClient) PlatformUtil.invokeMethod(c2669a.m7504a(str), "getWebviewClient", null, new Class[]{ShareAuthorizeView.class}, new Object[]{this});
        this.f7218b.setWebViewClient(absWebviewClient);
        this.f7218b.loadUrl(absWebviewClient.getInitUrl());
    }

    public void onauthenticated(String str) {
        Deprecated_JSUtil.execCallback(this.f7219c, this.f7217a, "{type:'" + str + "'}", 1, true, true);
    }

    public void onerror(String str) {
        Deprecated_JSUtil.execCallback(this.f7219c, this.f7217a, str, 9, false, true);
    }

    public void onloaded() {
        Deprecated_JSUtil.execCallback(this.f7219c, this.f7217a, "{evt:'load'}", 1, true, true);
    }
}
