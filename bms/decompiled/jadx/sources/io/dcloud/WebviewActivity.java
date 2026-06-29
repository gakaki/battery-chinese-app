package io.dcloud;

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
import android.os.Environment;
import android.text.ClipboardManager;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.webkit.DownloadListener;
import android.webkit.GeolocationPermissions;
import android.webkit.SslErrorHandler;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.webkit.internal.AssetHelper;
import com.alibaba.fastjson.asm.Opcodes;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.dcloud.android.widget.toast.ToastCompat;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.ILoadCallBack;
import io.dcloud.common.adapter.p029ui.webview.WebViewFactory;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.DownloadUtil;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.DialogUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.LoadAppUtils;
import io.dcloud.common.util.NotificationUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a;
import io.dcloud.p044f.C2084a;
import io.src.dcloud.adapter.DCloudBaseActivity;
import java.io.File;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class WebviewActivity extends DCloudBaseActivity implements View.OnClickListener {
    public static final String isLocalHtmlParam = "isLocalHtml";
    public static final String noPermissionAllowParam = "isNoPermissionAllowParam";

    /* JADX INFO: renamed from: a */
    private TextView f4727a;

    /* JADX INFO: renamed from: b */
    private TextView f4728b;

    /* JADX INFO: renamed from: c */
    private TextView f4729c;

    /* JADX INFO: renamed from: d */
    private TextView f4730d;

    /* JADX INFO: renamed from: e */
    private TextView f4731e;

    /* JADX INFO: renamed from: f */
    private C1848e f4732f;

    /* JADX INFO: renamed from: g */
    private FrameLayout f4733g;

    /* JADX INFO: renamed from: h */
    private WebView f4734h;

    /* JADX INFO: renamed from: i */
    private boolean f4735i;

    /* JADX INFO: renamed from: j */
    private String f4736j = null;
    public ArrayList<String> mAppStreamSchemeWhiteDefaultList = new ArrayList<>();

    /* JADX INFO: renamed from: k */
    private boolean f4737k = false;

    /* JADX INFO: renamed from: l */
    private boolean f4738l = false;

    /* JADX INFO: renamed from: io.dcloud.WebviewActivity$a */
    class C1844a extends WebChromeClient {
        C1844a() {
        }

        @Override // android.webkit.WebChromeClient
        public void onGeolocationPermissionsShowPrompt(String str, GeolocationPermissions.Callback callback) {
            super.onGeolocationPermissionsShowPrompt(str, callback);
            if (WebviewActivity.this.f4738l) {
                callback.invoke(str, false, false);
            } else {
                callback.invoke(str, true, false);
            }
        }

        @Override // android.webkit.WebChromeClient
        public void onProgressChanged(WebView webView, int i) {
            super.onProgressChanged(webView, i);
            if (WebviewActivity.this.f4737k) {
                return;
            }
            if (WebviewActivity.this.f4732f.getParent() == null) {
                WebviewActivity.this.f4733g.addView(WebviewActivity.this.f4732f);
                WebviewActivity.this.f4732f.m5115c();
            } else if (WebviewActivity.this.f4735i) {
                WebviewActivity.this.f4735i = false;
                WebviewActivity.this.f4732f.m5115c();
            }
            WebviewActivity.this.f4732f.setVisibility(0);
            if (WebviewActivity.this.f4732f.m5114b() <= i) {
                WebviewActivity.this.f4732f.m5113a(i);
            }
        }

        @Override // android.webkit.WebChromeClient
        public void onReceivedTitle(WebView webView, String str) {
            super.onReceivedTitle(webView, str);
            if (WebviewActivity.this.f4729c == null || TextUtils.isEmpty(str) || str.startsWith("http") || str.startsWith("https")) {
                return;
            }
            WebviewActivity.this.f4729c.setText(str);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebviewActivity$b */
    class C1845b extends WebViewClient {

        /* JADX INFO: renamed from: io.dcloud.WebviewActivity$b$a */
        class a implements View.OnClickListener {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ Intent f4741a;

            a(Intent intent) {
                this.f4741a = intent;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                WebviewActivity.this.startActivity(this.f4741a);
            }
        }

        /* JADX INFO: renamed from: io.dcloud.WebviewActivity$b$b */
        class b implements DialogInterface.OnClickListener {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ AlertDialog f4743a;

            /* JADX INFO: renamed from: b */
            final /* synthetic */ SslError f4744b;

            /* JADX INFO: renamed from: c */
            final /* synthetic */ SslErrorHandler f4745c;

            b(AlertDialog alertDialog, SslError sslError, SslErrorHandler sslErrorHandler) {
                this.f4743a = alertDialog;
                this.f4744b = sslError;
                this.f4745c = sslErrorHandler;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i == -2) {
                    this.f4743a.cancel();
                    this.f4743a.dismiss();
                } else if (i == -3) {
                    this.f4744b.getCertificate().getIssuedBy();
                } else if (i == -1) {
                    WebViewFactory.setSslHandlerState(this.f4745c, 1);
                    this.f4743a.dismiss();
                }
            }
        }

        C1845b() {
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            super.onPageFinished(webView, str);
            WebviewActivity.this.f4728b.setVisibility(webView.canGoBack() ? 0 : 4);
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
            if (sslErrorHandler != null) {
                String str = BaseInfo.untrustedca;
                if (PdrUtil.isEquals(str, "refuse")) {
                    sslErrorHandler.cancel();
                    return;
                }
                if (!PdrUtil.isEquals(str, "warning")) {
                    WebViewFactory.setSslHandlerState(sslErrorHandler, 1);
                    return;
                }
                AlertDialog alertDialogCreate = new AlertDialog.Builder(webView.getContext()).create();
                alertDialogCreate.setIcon(R.drawable.ic_secure);
                alertDialogCreate.setTitle(WebviewActivity.this.getString(C1853R.string.dcloud_common_safety_warning));
                alertDialogCreate.setCanceledOnTouchOutside(false);
                String url = sslError.getUrl();
                String string = WebviewActivity.this.getString(C1853R.string.dcloud_common_certificate_continue);
                if (!TextUtils.isEmpty(url)) {
                    string = url + "\n" + string;
                }
                alertDialogCreate.setMessage(string);
                b bVar = new b(alertDialogCreate, sslError, sslErrorHandler);
                alertDialogCreate.setButton(-2, WebviewActivity.this.getString(R.string.cancel), bVar);
                alertDialogCreate.setButton(-1, WebviewActivity.this.getString(R.string.ok), bVar);
                alertDialogCreate.show();
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            Intent intent;
            String lowerCase = !TextUtils.isEmpty(str) ? str.toLowerCase(Locale.ENGLISH) : "";
            if (TextUtils.isEmpty(lowerCase) || str.startsWith("streamapp://") || lowerCase.startsWith(DeviceInfo.HTTP_PROTOCOL) || lowerCase.startsWith(DeviceInfo.HTTPS_PROTOCOL) || lowerCase.contains("streamapp://")) {
                webView.loadUrl(str);
                WebviewActivity.this.f4735i = true;
                return true;
            }
            if (!TextUtils.isEmpty(lowerCase)) {
                Iterator<String> it = WebviewActivity.this.mAppStreamSchemeWhiteDefaultList.iterator();
                while (it.hasNext()) {
                    if (lowerCase.startsWith(it.next() + ":")) {
                        try {
                            Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse(str));
                            if (BaseInfo.isDefense) {
                                intent2.setSelector(null);
                                intent2.setComponent(null);
                                intent2.addCategory("android.intent.category.BROWSABLE");
                            }
                            WebviewActivity.this.startActivity(intent2);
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
                PackageManager packageManager = WebviewActivity.this.getPackageManager();
                List<ResolveInfo> listQueryIntentActivities = packageManager.queryIntentActivities(intent, 0);
                if (listQueryIntentActivities != null && listQueryIntentActivities.size() > 0) {
                    String str2 = WebviewActivity.this.getString(C1853R.string.dcloud_common_soon_open) + "\"Android system\"" + WebviewActivity.this.getString(C1853R.string.dcloud_common_app_open_now);
                    CharSequence charSequenceLoadLabel = 1 == listQueryIntentActivities.size() ? listQueryIntentActivities.get(0).loadLabel(packageManager) : "";
                    if (!TextUtils.isEmpty(charSequenceLoadLabel)) {
                        str2 = WebviewActivity.this.getString(C1853R.string.dcloud_common_soon_open) + JSUtil.QUOTE + ((Object) charSequenceLoadLabel) + JSUtil.QUOTE + WebviewActivity.this.getString(C1853R.string.dcloud_common_app_open_now);
                    }
                    String str3 = str2;
                    WebviewActivity webviewActivity = WebviewActivity.this;
                    Activity activity = webviewActivity.that;
                    String string = webviewActivity.getString(C1853R.string.dcloud_common_open);
                    String string2 = WebviewActivity.this.getString(C1853R.string.dcloud_common_cancel);
                    a aVar = new a(intent);
                    double d = WebviewActivity.this.getResources().getDisplayMetrics().widthPixels;
                    Double.isNaN(d);
                    DialogUtil.showAlertDialog(activity, str3, string, string2, aVar, null, null, null, false, 1, 0, (int) (d * 0.9d));
                }
            } catch (Exception unused2) {
            }
            return true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebviewActivity$c */
    class C1846c implements DownloadListener {

        /* JADX INFO: renamed from: io.dcloud.WebviewActivity$c$a */
        class a implements View.OnClickListener {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ String f4748a;

            /* JADX INFO: renamed from: b */
            final /* synthetic */ String f4749b;

            /* JADX INFO: renamed from: c */
            final /* synthetic */ String f4750c;

            /* JADX INFO: renamed from: d */
            final /* synthetic */ String f4751d;

            /* JADX INFO: renamed from: io.dcloud.WebviewActivity$c$a$a, reason: collision with other inner class name */
            class C3464a implements ILoadCallBack {
                C3464a() {
                }

                @Override // io.dcloud.common.DHInterface.ILoadCallBack
                public Object onCallBack(int i, Context context, Object obj) {
                    if (obj == null && i == -1 && context == null) {
                        Intent intent = new Intent();
                        a aVar = a.this;
                        WebviewActivity webviewActivity = WebviewActivity.this;
                        NotificationUtil.showNotification(webviewActivity.that, aVar.f4751d, webviewActivity.getString(C1853R.string.dcloud_common_download_failed), intent, -1, -1, intent.hashCode(), true);
                        return null;
                    }
                    String strValueOf = String.valueOf(obj);
                    String mimeType = PdrUtil.getMimeType(strValueOf);
                    if (strValueOf.startsWith(DeviceInfo.FILE_PROTOCOL)) {
                        strValueOf = strValueOf.substring(7);
                    }
                    if (strValueOf.startsWith("content://")) {
                        strValueOf = PlatformUtil.getFilePathFromContentUri(Uri.parse(strValueOf), WebviewActivity.this.that.getContentResolver());
                        mimeType = PdrUtil.getMimeType(strValueOf);
                    }
                    Intent dataAndTypeIntent = LoadAppUtils.getDataAndTypeIntent(context, strValueOf, mimeType);
                    a aVar2 = a.this;
                    WebviewActivity webviewActivity2 = WebviewActivity.this;
                    NotificationUtil.showNotification(webviewActivity2.that, aVar2.f4751d, webviewActivity2.getString(C1853R.string.dcloud_common_download_complete), dataAndTypeIntent, PdrR.DRAWABLE_DCLOUD_WEBVIEW_DOWNLOAD_PIN_AROUND, PdrR.DRAWABLE_DCLOUD_WEBVIEW_DOWNLOAD_PIN, 1, true);
                    return null;
                }
            }

            a(String str, String str2, String str3, String str4) {
                this.f4748a = str;
                this.f4749b = str2;
                this.f4750c = str3;
                this.f4751d = str4;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                DownloadUtil.getInstance(WebviewActivity.this.that).startRequest(WebviewActivity.this.that, this.f4748a, this.f4749b, this.f4750c, this.f4751d, new C3464a());
            }
        }

        C1846c() {
        }

        @Override // android.webkit.DownloadListener
        public void onDownloadStart(String str, String str2, String str3, String str4, long j) {
            try {
                try {
                    if (DeviceInfo.sDeviceSdkVer <= 8) {
                        Intent intent = new Intent("android.intent.action.VIEW");
                        intent.setData(Uri.parse(str));
                        WebviewActivity.this.startActivity(intent);
                        return;
                    }
                    String str5 = Environment.getExternalStorageDirectory().getPath() + File.separator + Environment.DIRECTORY_DOWNLOADS;
                    String downloadFilename = PdrUtil.getDownloadFilename(str3, str4, str);
                    String str6 = WebviewActivity.this.getString(C1853R.string.dcloud_common_download_do_file) + downloadFilename;
                    if (0 < j) {
                        str6 = str6 + "【" + new BigDecimal(j).divide(new BigDecimal(1048576L), 2, 4).floatValue() + "MB】";
                    }
                    String str7 = str6;
                    WebviewActivity webviewActivity = WebviewActivity.this;
                    Activity activity = webviewActivity.that;
                    String string = webviewActivity.getString(C1853R.string.dcloud_common_download);
                    String string2 = WebviewActivity.this.getString(C1853R.string.dcloud_common_cancel);
                    a aVar = new a(str, str4, str5, downloadFilename);
                    double d = WebviewActivity.this.getResources().getDisplayMetrics().widthPixels;
                    Double.isNaN(d);
                    DialogUtil.showAlertDialog(activity, str7, string, string2, aVar, null, null, null, false, 0, 80, (int) (d * 0.9d));
                    return;
                } catch (Exception unused) {
                }
            } catch (Exception unused2) {
            }
            try {
                Intent intent2 = new Intent("android.intent.action.VIEW");
                intent2.setData(Uri.parse(str));
                WebviewActivity.this.startActivity(intent2);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.WebviewActivity$d */
    class C1847d implements AlertDialogC2284a.b {
        C1847d() {
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public void initCancelText(TextView textView) {
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public void initTextItem(int i, TextView textView, String str) {
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public boolean onDismiss(int i) {
            return false;
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public void onItemClick(int i) {
            if (i == 1) {
                if (WebviewActivity.this.f4734h != null) {
                    WebviewActivity.this.f4735i = true;
                    WebviewActivity.this.f4734h.reload();
                    return;
                }
                return;
            }
            if (i == 2) {
                WebviewActivity.this.m5096c();
            } else if (i == 3) {
                WebviewActivity.this.m5101e();
            } else {
                if (i != 4) {
                    return;
                }
                WebviewActivity.this.m5103f();
            }
        }
    }

    /* JADX INFO: renamed from: i */
    private void m5109i() {
    }

    @Override // android.app.Activity
    public void finish() {
        super.finish();
        Intent intent = getIntent();
        if (intent == null || !"POP".equals(intent.getStringExtra("ANIM"))) {
            overridePendingTransition(0, PdrR.ANIM_DCLOUD_SLIDE_OUT_TO_RIGHT);
        } else {
            overridePendingTransition(0, C1853R.anim.dcloud_pop_out);
        }
    }

    @Override // io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        setImmersive(this);
        super.onCreate(bundle);
        setContentView(PdrR.WEBVIEW_ACTIVITY_LAYOUT);
        m5104g();
        m5107h();
        if (TextUtils.isEmpty(this.f4736j)) {
            return;
        }
        this.f4734h.loadUrl(this.f4736j);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (4 != i) {
            return super.onKeyDown(i, keyEvent);
        }
        boolean zM5095b = m5095b();
        return !zM5095b ? super.onKeyDown(i, keyEvent) : zM5095b;
    }

    /* JADX INFO: renamed from: io.dcloud.WebviewActivity$e */
    static class C1848e extends View {

        /* JADX INFO: renamed from: a */
        int f4755a;

        /* JADX INFO: renamed from: b */
        float f4756b;

        /* JADX INFO: renamed from: c */
        int f4757c;

        /* JADX INFO: renamed from: d */
        Paint f4758d;

        /* JADX INFO: renamed from: e */
        int f4759e;

        /* JADX INFO: renamed from: f */
        int f4760f;

        /* JADX INFO: renamed from: g */
        int f4761g;

        /* JADX INFO: renamed from: h */
        int f4762h;

        /* JADX INFO: renamed from: io.dcloud.WebviewActivity$e$a */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                C1848e c1848e = C1848e.this;
                int i = c1848e.f4761g - 5;
                c1848e.f4761g = i;
                if (i > 0) {
                    c1848e.postDelayed(this, 5L);
                } else {
                    ViewGroup viewGroup = (ViewGroup) c1848e.getParent();
                    if (viewGroup != null) {
                        viewGroup.removeView(C1848e.this);
                    }
                }
                C1848e.this.invalidate();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.WebviewActivity$e$b */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                C1848e c1848e = C1848e.this;
                int i = c1848e.f4760f;
                int i2 = c1848e.f4759e;
                int i3 = 10;
                int i4 = (i - i2) / 10;
                if (i4 <= 10) {
                    i3 = 1;
                    if (i4 >= 1) {
                        i3 = i4;
                    }
                }
                int i5 = i2 + i3;
                c1848e.f4759e = i5;
                if (i > i5) {
                    c1848e.postDelayed(this, 5L);
                } else if (i >= c1848e.f4755a) {
                    c1848e.m5112a();
                }
                C1848e.this.invalidate();
            }
        }

        C1848e(Context context) {
            super(context);
            this.f4757c = 0;
            this.f4758d = new Paint();
            this.f4759e = 0;
            this.f4760f = 0;
            this.f4761g = 255;
            this.f4755a = context.getResources().getDisplayMetrics().widthPixels;
            this.f4756b = PdrUtil.pxFromDp(2.0f, getResources().getDisplayMetrics());
        }

        /* JADX INFO: renamed from: a */
        void m5112a() {
            postDelayed(new a(), 50L);
        }

        /* JADX INFO: renamed from: b */
        public int m5114b() {
            return this.f4762h;
        }

        /* JADX INFO: renamed from: c */
        public void m5115c() {
            this.f4761g = 255;
            this.f4759e = 0;
            this.f4760f = 0;
            this.f4762h = 0;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            this.f4758d.setColor(Color.argb(this.f4761g, 0, Opcodes.IFEQ, 68));
            float f = this.f4757c;
            canvas.drawRect(0.0f, f, this.f4759e, f + this.f4756b, this.f4758d);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            super.onMeasure(i, i2);
            setMeasuredDimension(this.f4755a, this.f4757c + ((int) this.f4756b));
        }

        /* JADX INFO: renamed from: a */
        void m5113a(int i) {
            this.f4762h = i;
            int i2 = (this.f4755a * i) / 100;
            if (this.f4759e >= this.f4760f) {
                postDelayed(new b(), 5L);
            }
            this.f4760f = i2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m5096c() {
        ((ClipboardManager) getSystemService("clipboard")).setText(this.f4734h.getUrl());
        ToastCompat.makeText((Context) this.that, (CharSequence) (getString(C1853R.string.dcloud_common_copy_clipboard) + this.f4734h.getUrl()), 1).show();
    }

    /* JADX INFO: renamed from: d */
    private void m5098d() {
        setTheme(PdrR.WEBVIEW_ACTIVITY_LAYOUT_ACTS_STYLE_ActionSheetStyleIOS7);
        AlertDialogC2284a alertDialogC2284a = Build.VERSION.SDK_INT >= 21 ? new AlertDialogC2284a(this.that) : new AlertDialogC2284a(this.that, R.style.Theme.Light.NoTitleBar);
        JSONArray jSONArray = new JSONArray();
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("title", getString(C1853R.string.dcloud_common_refresh));
            jSONArray.put(jSONObject);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("title", getString(C1853R.string.dcloud_common_copy_link));
            jSONArray.put(jSONObject2);
            JSONObject jSONObject3 = new JSONObject();
            jSONObject3.put("title", getString(C1853R.string.dcloud_common_open_browser));
            jSONArray.put(jSONObject3);
            JSONObject jSONObject4 = new JSONObject();
            jSONObject4.put("title", getString(C1853R.string.dcloud_common_share_page));
            jSONArray.put(jSONObject4);
        } catch (JSONException e) {
            e.printStackTrace();
        }
        alertDialogC2284a.m6345b(getString(C1853R.string.dcloud_common_cancel));
        alertDialogC2284a.m6341a(jSONArray);
        alertDialogC2284a.m6339a(new C1847d());
        alertDialogC2284a.m6342a(true);
        alertDialogC2284a.m6351j();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: e */
    public void m5101e() {
        try {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse(this.f4734h.getUrl()));
            startActivity(Intent.createChooser(intent, getString(C1853R.string.dcloud_common_open_web)));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: f */
    public void m5103f() {
        try {
            Intent intent = new Intent("android.intent.action.SEND");
            intent.setType(AssetHelper.DEFAULT_MIME_TYPE);
            intent.putExtra("android.intent.extra.SUBJECT", this.f4734h.getTitle());
            intent.putExtra("android.intent.extra.TEXT", this.f4734h.getUrl());
            intent.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
            startActivity(Intent.createChooser(intent, getString(C1853R.string.dcloud_common_share)));
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: g */
    private void m5104g() {
        if (getIntent() != null) {
            if (getIntent().hasExtra("url")) {
                this.f4736j = getIntent().getStringExtra("url");
            }
            if (getIntent().hasExtra(isLocalHtmlParam)) {
                this.f4737k = getIntent().getBooleanExtra(isLocalHtmlParam, false);
            }
            if (getIntent().hasExtra(noPermissionAllowParam)) {
                this.f4738l = getIntent().getBooleanExtra(noPermissionAllowParam, false);
            }
        }
        this.mAppStreamSchemeWhiteDefaultList.add("weixin");
        this.mAppStreamSchemeWhiteDefaultList.add("alipay");
        this.mAppStreamSchemeWhiteDefaultList.add("alipays");
        this.mAppStreamSchemeWhiteDefaultList.add("alipayqr");
    }

    /* JADX INFO: renamed from: h */
    private void m5107h() {
        findViewById(C1853R.id.status_bar_view).setLayoutParams(new LinearLayout.LayoutParams(-1, DeviceInfo.getStatusHeight(this)));
        this.f4727a = (TextView) findViewById(PdrR.WEBVIEW_ACTIVITY_LAYOUT_BACK);
        this.f4728b = (TextView) findViewById(PdrR.WEBVIEW_ACTIVITY_LAYOUT_CLOSE);
        this.f4729c = (TextView) findViewById(PdrR.WEBVIEW_ACTIVITY_LAYOUT_TITLE);
        this.f4731e = (TextView) findViewById(PdrR.WEBVIEW_ACTIVITY_LAYOUT_REFRESH);
        this.f4730d = (TextView) findViewById(PdrR.WEBVIEW_ACTIVITY_LAYOUT_MENU);
        this.f4733g = (FrameLayout) findViewById(PdrR.WEBVIEW_ACTIVITY_LAYOUT_CONTENT);
        C1848e c1848e = new C1848e(this.that);
        this.f4732f = c1848e;
        if (this.f4737k) {
            c1848e.setVisibility(8);
            this.f4730d.setVisibility(4);
        }
        WebView webView = (WebView) findViewById(PdrR.WEBVIEW_ACTIVITY_LAYOUT_WEBVIEW);
        this.f4734h = webView;
        m5091a(webView);
        int iPxFromDp = PdrUtil.pxFromDp(23.0f, getResources().getDisplayMetrics());
        Typeface typefaceCreateFromAsset = Typeface.createFromAsset(getAssets(), "fonts/dcloud_iconfont.ttf");
        this.f4727a.setText("\ue601");
        this.f4727a.setTypeface(typefaceCreateFromAsset);
        float f = iPxFromDp;
        this.f4727a.getPaint().setTextSize(f);
        this.f4728b.setText("\ue650");
        this.f4728b.setTypeface(typefaceCreateFromAsset);
        this.f4728b.getPaint().setTextSize(f);
        this.f4728b.setVisibility(4);
        this.f4731e.setText("\ue606");
        this.f4731e.setTypeface(typefaceCreateFromAsset);
        this.f4731e.getPaint().setTextSize(f);
        this.f4730d.setText("\ue606");
        this.f4730d.setTypeface(typefaceCreateFromAsset);
        this.f4730d.getPaint().setTextSize(f);
        this.f4727a.setOnClickListener(this);
        this.f4728b.setOnClickListener(this);
        this.f4730d.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.f4727a) {
            if (m5095b()) {
                return;
            }
            finish();
        } else if (view == this.f4728b) {
            finish();
        } else if (view == this.f4730d) {
            m5098d();
        }
    }

    @Override // io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        try {
            WebView webView = this.f4734h;
            if (webView != null) {
                if (webView.getParent() != null) {
                    ((ViewGroup) this.f4734h.getParent()).removeView(this.f4734h);
                }
                this.f4734h.clearHistory();
                this.f4734h.clearCache(true);
                this.f4734h.destroy();
            }
            this.f4734h = null;
        } catch (Exception e) {
            e.printStackTrace();
        }
        super.onDestroy();
    }

    public void setImmersive(Activity activity) {
        int i;
        int i2;
        if (activity == null || (i = Build.VERSION.SDK_INT) < 21) {
            return;
        }
        Window window = activity.getWindow();
        int systemUiVisibility = window.getDecorView().getSystemUiVisibility() | 1280;
        window.setStatusBarColor(0);
        if (i >= 23) {
            try {
                Class<?> cls = Class.forName("android.view.View");
                i2 = cls.getField("SYSTEM_UI_FLAG_LIGHT_STATUS_BAR").getInt(cls);
            } catch (Exception e) {
                e.printStackTrace();
                i2 = 8192;
            }
            systemUiVisibility |= i2;
        }
        window.getDecorView().setSystemUiVisibility(systemUiVisibility);
    }

    /* JADX INFO: renamed from: a */
    private void m5091a(WebView webView) {
        if (webView != null) {
            WebSettings settings = webView.getSettings();
            settings.setDomStorageEnabled(true);
            Class[] clsArr = {Boolean.TYPE};
            Object[] objArr = {Boolean.TRUE};
            settings.setAllowFileAccess(false);
            PlatformUtil.invokeMethod(settings, C2084a.m5878a("f2l4TWBgY3tKZWBpTW9vaX9/KjZhM2Q4OGZhLTRiYTAtNDc5Zi05NDIyLWU1YWFiZTE1ODk3Yjc2", true, 12), clsArr, objArr);
            settings.setSavePassword(false);
            WebViewFactory.openJSEnabled(settings, null);
            webView.setFocusable(true);
            webView.removeJavascriptInterface("searchBoxJavaBridge_");
            webView.removeJavascriptInterface("accessibilityTraversal");
            webView.removeJavascriptInterface("accessibility");
            webView.setWebChromeClient(new C1844a());
            webView.setWebViewClient(new C1845b());
        }
        m5109i();
        if (webView == null) {
            return;
        }
        webView.setDownloadListener(new C1846c());
    }

    /* JADX INFO: renamed from: b */
    private boolean m5095b() {
        WebView webView = this.f4734h;
        if (webView == null) {
            return false;
        }
        if (webView.canGoBack()) {
            this.f4735i = true;
            this.f4734h.goBack();
            this.f4729c.setText(this.f4734h.getTitle());
            return true;
        }
        if (this.f4734h.canGoBack()) {
            return false;
        }
        finish();
        return true;
    }
}
