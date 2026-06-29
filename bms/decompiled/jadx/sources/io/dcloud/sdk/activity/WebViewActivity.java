package io.dcloud.sdk.activity;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Bundle;
import android.text.ClipboardManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.GeolocationPermissions;
import android.webkit.SslErrorHandler;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.webkit.internal.AssetHelper;
import com.alibaba.fastjson.asm.Opcodes;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import io.dcloud.WebviewActivity;
import io.dcloud.base.C1853R;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2504g;
import io.dcloud.sdk.activity.p094a.AlertDialogC2614a;
import io.dcloud.sdk.core.util.ReflectUtil;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class WebViewActivity extends Activity implements View.OnClickListener {

    /* JADX INFO: renamed from: a */
    private TextView f6876a;

    /* JADX INFO: renamed from: b */
    private TextView f6877b;

    /* JADX INFO: renamed from: c */
    private TextView f6878c;

    /* JADX INFO: renamed from: d */
    private TextView f6879d;

    /* JADX INFO: renamed from: e */
    private TextView f6880e;

    /* JADX INFO: renamed from: f */
    private C2613e f6881f;

    /* JADX INFO: renamed from: g */
    private FrameLayout f6882g;

    /* JADX INFO: renamed from: h */
    private WebView f6883h;

    /* JADX INFO: renamed from: i */
    private boolean f6884i;

    /* JADX INFO: renamed from: j */
    private String f6885j = null;

    /* JADX INFO: renamed from: k */
    public ArrayList<String> f6886k = new ArrayList<>();

    /* JADX INFO: renamed from: l */
    private boolean f6887l = false;

    /* JADX INFO: renamed from: m */
    private boolean f6888m = false;

    /* JADX INFO: renamed from: n */
    public Map<String, String> f6889n = new C2609a();

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$a */
    class C2609a extends HashMap<String, String> {
        C2609a() {
            put("X-Requested-With", "");
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$b */
    class C2610b extends WebChromeClient {
        C2610b() {
        }

        @Override // android.webkit.WebChromeClient
        public void onGeolocationPermissionsShowPrompt(String str, GeolocationPermissions.Callback callback) {
            super.onGeolocationPermissionsShowPrompt(str, callback);
            if (WebViewActivity.this.f6888m) {
                callback.invoke(str, false, false);
            } else {
                callback.invoke(str, true, false);
            }
        }

        @Override // android.webkit.WebChromeClient
        public void onProgressChanged(WebView webView, int i) {
            super.onProgressChanged(webView, i);
            if (WebViewActivity.this.f6887l) {
                return;
            }
            if (WebViewActivity.this.f6881f.getParent() == null) {
                WebViewActivity.this.f6882g.addView(WebViewActivity.this.f6881f);
                WebViewActivity.this.f6881f.m7228c();
            } else if (WebViewActivity.this.f6884i) {
                WebViewActivity.this.f6884i = false;
                WebViewActivity.this.f6881f.m7228c();
            }
            WebViewActivity.this.f6881f.setVisibility(0);
            if (WebViewActivity.this.f6881f.m7227b() <= i) {
                WebViewActivity.this.f6881f.m7226a(i);
            }
        }

        @Override // android.webkit.WebChromeClient
        public void onReceivedTitle(WebView webView, String str) {
            super.onReceivedTitle(webView, str);
            if (WebViewActivity.this.f6878c == null || TextUtils.isEmpty(str) || str.startsWith("http") || str.startsWith("https")) {
                return;
            }
            WebViewActivity.this.f6878c.setText(str);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$c */
    class C2611c extends WebViewClient {

        /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$c$a */
        class a implements DialogInterface.OnClickListener {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ Intent f6893a;

            a(Intent intent) {
                this.f6893a = intent;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                WebViewActivity.this.startActivity(this.f6893a);
            }
        }

        C2611c() {
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            super.onPageFinished(webView, str);
            WebViewActivity.this.f6877b.setVisibility(webView.canGoBack() ? 0 : 4);
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
            if (sslErrorHandler != null) {
                WebViewActivity.this.m7224a(sslErrorHandler, "proceed", new Class[0], new Object[0]);
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            Intent intent;
            String str2;
            String lowerCase = !TextUtils.isEmpty(str) ? str.toLowerCase(Locale.ENGLISH) : "";
            if (TextUtils.isEmpty(lowerCase) || str.startsWith("streamapp://") || lowerCase.startsWith(DeviceInfo.HTTP_PROTOCOL) || lowerCase.startsWith(DeviceInfo.HTTPS_PROTOCOL) || lowerCase.contains("streamapp://")) {
                webView.loadUrl(str, WebViewActivity.this.f6889n);
                WebViewActivity.this.f6884i = true;
                return true;
            }
            if (!TextUtils.isEmpty(lowerCase)) {
                Iterator<String> it = WebViewActivity.this.f6886k.iterator();
                while (it.hasNext()) {
                    if (lowerCase.startsWith(it.next() + ":")) {
                        try {
                            Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse(str));
                            intent2.setSelector(null);
                            intent2.setComponent(null);
                            intent2.addCategory("android.intent.category.BROWSABLE");
                            WebViewActivity.this.startActivity(intent2);
                        } catch (Exception unused) {
                        }
                        return true;
                    }
                }
            }
            try {
                if (lowerCase.startsWith("intent://")) {
                    intent = Intent.parseUri(str, 1);
                    intent.addCategory("android.intent.category.BROWSABLE");
                    intent.setComponent(null);
                    intent.setSelector(null);
                } else {
                    intent = new Intent("android.intent.action.VIEW", Uri.parse(str));
                }
                PackageManager packageManager = WebViewActivity.this.getPackageManager();
                List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(intent, 0);
                if (listQueryIntentActivities != null && listQueryIntentActivities.size() > 0) {
                    CharSequence charSequenceLoadLabel = 1 == listQueryIntentActivities.size() ? listQueryIntentActivities.get(0).loadLabel(packageManager) : "";
                    if (TextUtils.isEmpty(charSequenceLoadLabel)) {
                        str2 = "即将打开\"Android system\"应用, \n立即打开?";
                    } else {
                        str2 = "即将打开\"" + ((Object) charSequenceLoadLabel) + "\"应用, \n立即打开?";
                    }
                    new AlertDialog.Builder(WebViewActivity.this).setMessage(str2).setPositiveButton("打开", new a(intent)).setNegativeButton("取消", (DialogInterface.OnClickListener) null).create().show();
                }
            } catch (Exception unused2) {
            }
            return true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$d */
    class C2612d implements AlertDialogC2614a.b {
        C2612d() {
        }

        @Override // io.dcloud.sdk.activity.p094a.AlertDialogC2614a.b
        public void initCancelText(TextView textView) {
        }

        @Override // io.dcloud.sdk.activity.p094a.AlertDialogC2614a.b
        public void initTextItem(int i, TextView textView, String str) {
        }

        @Override // io.dcloud.sdk.activity.p094a.AlertDialogC2614a.b
        public boolean onDismiss(int i) {
            return false;
        }

        @Override // io.dcloud.sdk.activity.p094a.AlertDialogC2614a.b
        public void onItemClick(int i) {
            if (i == 1) {
                if (WebViewActivity.this.f6883h != null) {
                    WebViewActivity.this.f6884i = true;
                    WebViewActivity.this.f6883h.reload();
                    return;
                }
                return;
            }
            if (i == 2) {
                WebViewActivity.this.m7208b();
            } else if (i == 3) {
                WebViewActivity.this.m7211d();
            } else {
                if (i != 4) {
                    return;
                }
                WebViewActivity.this.m7214e();
            }
        }
    }

    /* JADX INFO: renamed from: h */
    private void m7220h() {
    }

    public static int pxFromDp(float f, DisplayMetrics displayMetrics) {
        return Math.round(TypedValue.applyDimension(1, f, displayMetrics));
    }

    @Override // android.app.Activity
    public void finish() {
        super.finish();
        getIntent();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        requestWindowFeature(1);
        super.onCreate(bundle);
        setContentView(C1853R.layout.dcloud_ad_activity_webview);
        m7216f();
        m7217g();
        if (TextUtils.isEmpty(this.f6885j)) {
            return;
        }
        this.f6883h.loadUrl(this.f6885j, this.f6889n);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (4 != i) {
            return super.onKeyDown(i, keyEvent);
        }
        boolean zM7204a = m7204a();
        return !zM7204a ? super.onKeyDown(i, keyEvent) : zM7204a;
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$e */
    static class C2613e extends View {

        /* JADX INFO: renamed from: a */
        int f6896a;

        /* JADX INFO: renamed from: b */
        float f6897b;

        /* JADX INFO: renamed from: c */
        int f6898c;

        /* JADX INFO: renamed from: d */
        Paint f6899d;

        /* JADX INFO: renamed from: e */
        int f6900e;

        /* JADX INFO: renamed from: f */
        int f6901f;

        /* JADX INFO: renamed from: g */
        int f6902g;

        /* JADX INFO: renamed from: h */
        int f6903h;

        /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$e$a */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                C2613e c2613e = C2613e.this;
                int i = c2613e.f6902g - 5;
                c2613e.f6902g = i;
                if (i > 0) {
                    c2613e.postDelayed(this, 5L);
                } else {
                    ViewGroup viewGroup = (ViewGroup) c2613e.getParent();
                    if (viewGroup != null) {
                        viewGroup.removeView(C2613e.this);
                    }
                }
                C2613e.this.invalidate();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.sdk.activity.WebViewActivity$e$b */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                C2613e c2613e = C2613e.this;
                int i = c2613e.f6901f;
                int i2 = c2613e.f6900e;
                int i3 = 10;
                int i4 = (i - i2) / 10;
                if (i4 <= 10) {
                    i3 = 1;
                    if (i4 >= 1) {
                        i3 = i4;
                    }
                }
                int i5 = i2 + i3;
                c2613e.f6900e = i5;
                if (i > i5) {
                    c2613e.postDelayed(this, 5L);
                } else if (i >= c2613e.f6896a) {
                    c2613e.m7225a();
                }
                C2613e.this.invalidate();
            }
        }

        C2613e(Context context) {
            super(context);
            this.f6898c = 0;
            this.f6899d = new Paint();
            this.f6900e = 0;
            this.f6901f = 0;
            this.f6902g = 255;
            this.f6896a = context.getResources().getDisplayMetrics().widthPixels;
            this.f6897b = WebViewActivity.pxFromDp(2.0f, getResources().getDisplayMetrics());
        }

        /* JADX INFO: renamed from: a */
        void m7225a() {
            postDelayed(new a(), 50L);
        }

        /* JADX INFO: renamed from: b */
        public int m7227b() {
            return this.f6903h;
        }

        /* JADX INFO: renamed from: c */
        public void m7228c() {
            this.f6902g = 255;
            this.f6900e = 0;
            this.f6901f = 0;
            this.f6903h = 0;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            this.f6899d.setColor(Color.argb(this.f6902g, 0, Opcodes.IFEQ, 68));
            float f = this.f6898c;
            canvas.drawRect(0.0f, f, this.f6900e, f + this.f6897b, this.f6899d);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            super.onMeasure(i, i2);
            setMeasuredDimension(this.f6896a, this.f6898c + ((int) this.f6897b));
        }

        /* JADX INFO: renamed from: a */
        void m7226a(int i) {
            this.f6903h = i;
            int i2 = (this.f6896a * i) / 100;
            if (this.f6900e >= this.f6901f) {
                postDelayed(new b(), 5L);
            }
            this.f6901f = i2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m7208b() {
        ((ClipboardManager) getSystemService("clipboard")).setText(this.f6883h.getUrl());
        Toast.makeText(this, "拷贝到剪切板" + this.f6883h.getUrl(), 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public void m7211d() {
        try {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse(this.f6883h.getUrl()));
            startActivity(Intent.createChooser(intent, "打开网页"));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public void m7214e() {
        try {
            Intent intent = new Intent("android.intent.action.SEND");
            intent.setType(AssetHelper.DEFAULT_MIME_TYPE);
            intent.putExtra("android.intent.extra.SUBJECT", this.f6883h.getTitle());
            intent.putExtra("android.intent.extra.TEXT", this.f6883h.getUrl());
            intent.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
            startActivity(Intent.createChooser(intent, "分享"));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: f */
    private void m7216f() {
        if (getIntent() != null) {
            if (getIntent().hasExtra("url")) {
                this.f6885j = getIntent().getStringExtra("url");
            }
            if (getIntent().hasExtra(WebviewActivity.isLocalHtmlParam)) {
                this.f6887l = getIntent().getBooleanExtra(WebviewActivity.isLocalHtmlParam, false);
            }
            if (getIntent().hasExtra(WebviewActivity.noPermissionAllowParam)) {
                this.f6888m = getIntent().getBooleanExtra(WebviewActivity.noPermissionAllowParam, false);
            }
        }
        this.f6886k.add("weixin");
        this.f6886k.add("alipay");
        this.f6886k.add("alipays");
        this.f6886k.add("alipayqr");
    }

    /* JADX INFO: renamed from: g */
    private void m7217g() {
        this.f6876a = (TextView) findViewById(C1853R.id.back);
        this.f6877b = (TextView) findViewById(C1853R.id.close);
        this.f6878c = (TextView) findViewById(C1853R.id.title);
        this.f6880e = (TextView) findViewById(C1853R.id.refresh);
        this.f6879d = (TextView) findViewById(C1853R.id.menu);
        this.f6882g = (FrameLayout) findViewById(C1853R.id.content);
        C2613e c2613e = new C2613e(this);
        this.f6881f = c2613e;
        if (this.f6887l) {
            c2613e.setVisibility(8);
            this.f6879d.setVisibility(4);
        }
        WebView webView = (WebView) findViewById(C1853R.id.webview);
        this.f6883h = webView;
        m7203a(webView);
        int iPxFromDp = pxFromDp(23.0f, getResources().getDisplayMetrics());
        Typeface typefaceCreateFromAsset = Typeface.createFromAsset(getAssets(), "fonts/dcloud_iconfont.ttf");
        this.f6876a.setText("\ue601");
        this.f6876a.setTypeface(typefaceCreateFromAsset);
        float f = iPxFromDp;
        this.f6876a.getPaint().setTextSize(f);
        this.f6877b.setText("\ue650");
        this.f6877b.setTypeface(typefaceCreateFromAsset);
        this.f6877b.getPaint().setTextSize(f);
        this.f6877b.setVisibility(4);
        this.f6880e.setText("\ue606");
        this.f6880e.setTypeface(typefaceCreateFromAsset);
        this.f6880e.getPaint().setTextSize(f);
        this.f6879d.setText("\ue606");
        this.f6879d.setTypeface(typefaceCreateFromAsset);
        this.f6879d.getPaint().setTextSize(f);
        this.f6876a.setOnClickListener(this);
        this.f6877b.setOnClickListener(this);
        this.f6879d.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.f6876a) {
            if (m7204a()) {
                return;
            }
            finish();
        } else if (view == this.f6877b) {
            finish();
        } else if (view == this.f6879d) {
            m7209c();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        try {
            WebView webView = this.f6883h;
            if (webView != null) {
                if (webView.getParent() != null) {
                    ((ViewGroup) this.f6883h.getParent()).removeView(this.f6883h);
                }
                this.f6883h.clearHistory();
                this.f6883h.clearCache(true);
                this.f6883h.destroy();
            }
            this.f6883h = null;
        } catch (Exception e) {
            e.printStackTrace();
        }
        super.onDestroy();
    }

    /* JADX INFO: renamed from: a */
    private void m7203a(WebView webView) {
        if (webView != null) {
            WebSettings settings = webView.getSettings();
            settings.setDomStorageEnabled(true);
            Class[] clsArr = {Boolean.TYPE};
            Object[] objArr = {Boolean.TRUE};
            settings.setAllowFileAccess(false);
            ReflectUtil.invokeMethod(settings, C2504g.m6817c("e218SWRkZ39OYWRtSWtrbXt7"), clsArr, objArr);
            settings.setSavePassword(false);
            settings.setJavaScriptEnabled(true);
            webView.setFocusable(true);
            webView.removeJavascriptInterface("searchBoxJavaBridge_");
            webView.removeJavascriptInterface("accessibilityTraversal");
            webView.removeJavascriptInterface("accessibility");
            webView.setWebChromeClient(new C2610b());
            webView.setWebViewClient(new C2611c());
        }
        m7220h();
    }

    /* JADX INFO: renamed from: c */
    private void m7209c() {
        AlertDialogC2614a alertDialogC2614a;
        if (Build.VERSION.SDK_INT >= 21) {
            alertDialogC2614a = new AlertDialogC2614a(this);
        } else {
            alertDialogC2614a = new AlertDialogC2614a(this, R.style.Theme.Light.NoTitleBar);
        }
        JSONArray jSONArray = new JSONArray();
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("title", "刷新");
            jSONArray.put(jSONObject);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("title", "复制链接");
            jSONArray.put(jSONObject2);
            JSONObject jSONObject3 = new JSONObject();
            jSONObject3.put("title", "使用浏览器打开");
            jSONArray.put(jSONObject3);
            JSONObject jSONObject4 = new JSONObject();
            jSONObject4.put("title", "分享页面");
            jSONArray.put(jSONObject4);
        } catch (JSONException e) {
            e.printStackTrace();
        }
        alertDialogC2614a.m7241a("取消");
        alertDialogC2614a.m7242a(jSONArray);
        alertDialogC2614a.m7240a(new C2612d());
        alertDialogC2614a.m7243a(true);
        alertDialogC2614a.m7247i();
    }

    /* JADX INFO: renamed from: a */
    private boolean m7204a() {
        WebView webView = this.f6883h;
        if (webView == null) {
            return false;
        }
        if (webView.canGoBack()) {
            this.f6884i = true;
            this.f6883h.goBack();
            this.f6878c.setText(this.f6883h.getTitle());
            return true;
        }
        if (this.f6883h.canGoBack()) {
            return false;
        }
        finish();
        return true;
    }

    /* JADX INFO: renamed from: a */
    public Object m7224a(Object obj, String str, Class<?>[] clsArr, Object... objArr) {
        if (obj == null) {
            return null;
        }
        try {
            Method method = obj.getClass().getMethod(str, clsArr);
            method.setAccessible(true);
            if (objArr.length == 0) {
                objArr = null;
            }
            return method.invoke(obj, objArr);
        } catch (Throwable unused) {
            return null;
        }
    }
}
