package io.dcloud.sdk.base.dcloud;

import android.app.Activity;
import android.content.Context;
import android.net.http.SslError;
import android.text.TextUtils;
import android.view.ViewGroup;
import android.webkit.DownloadListener;
import android.webkit.SslErrorHandler;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import com.nostra13.dcloudimageloader.core.download.BaseImageDownloader;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2504g;
import io.dcloud.sdk.core.util.ReflectUtil;
import java.util.Locale;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.d */
/* JADX INFO: loaded from: classes.dex */
public class C2626d {

    /* JADX INFO: renamed from: a */
    WebView f6995a;

    /* JADX INFO: renamed from: b */
    ViewGroup f6996b;

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.d$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a extends WebViewClient {

        /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.d$a$a, reason: collision with other inner class name */
        class RunnableC3478a implements Runnable {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ String f6998a;

            RunnableC3478a(String str) {
                this.f6998a = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (C2626d.this.f6995a == null) {
                    return;
                }
                ADHandler.m7262a("adh", "onPageFinished-remove--url=" + this.f6998a);
                C2626d c2626d = C2626d.this;
                ViewGroup viewGroup = c2626d.f6996b;
                if (viewGroup != null) {
                    viewGroup.removeView(c2626d.f6995a);
                    C2626d.this.f6995a = null;
                }
            }
        }

        a() {
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            super.onPageFinished(webView, str);
            ADHandler.m7262a("adh", "onPageFinished---url=" + str);
            C2626d.this.f6996b.postDelayed(new RunnableC3478a(str), (long) C2625c.m7296a(5000, BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT));
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
            if (sslErrorHandler != null) {
                ReflectUtil.invokeMethod(sslErrorHandler, "proceed", new Class[0], new Object[0]);
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            return TextUtils.isEmpty(str) || !str.toLowerCase(Locale.ENGLISH).startsWith("http");
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.d$b */
    /* JADX INFO: loaded from: classes2.dex */
    class b implements DownloadListener {
        b() {
        }

        @Override // android.webkit.DownloadListener
        public void onDownloadStart(String str, String str2, String str3, String str4, long j) {
        }
    }

    public C2626d(Context context) {
        if (context instanceof Activity) {
            this.f6996b = (ViewGroup) ((Activity) context).getWindow().getDecorView();
        }
        WebView webView = new WebView(context);
        this.f6995a = webView;
        webView.setVisibility(4);
        this.f6996b.addView(this.f6995a, new FrameLayout.LayoutParams(-1, -1));
        WebSettings settings = this.f6995a.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        context.getApplicationContext().getCacheDir().getAbsolutePath();
        settings.setAllowFileAccess(false);
        ReflectUtil.invokeMethod(settings, C2504g.m6817c("e218SWRkZ39OYWRtSWtrbXt7"), new Class[]{Boolean.TYPE}, Boolean.TRUE);
        settings.setSavePassword(false);
        this.f6995a.removeJavascriptInterface("searchBoxJavaBridge_");
        this.f6995a.removeJavascriptInterface("accessibilityTraversal");
        this.f6995a.removeJavascriptInterface("accessibility");
        this.f6995a.setWebViewClient(new a());
        m7312a();
        this.f6995a.setDownloadListener(new b());
    }

    /* JADX INFO: renamed from: a */
    private void m7312a() {
    }

    /* JADX INFO: renamed from: a */
    public void m7313a(String str) {
        WebView webView = this.f6995a;
        if (webView != null) {
            webView.loadUrl(str);
        }
    }
}
