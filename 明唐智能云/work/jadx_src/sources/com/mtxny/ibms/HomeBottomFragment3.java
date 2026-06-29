package com.mtxny.ibms;

import android.content.Intent;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import anetwork.channel.util.RequestConstant;
import butterknife.BindView;
import butterknife.ButterKnife;
import butterknife.OnClick;
import com.mtxny.ibms.base.BaseFragment;
import com.mtxny.ibms.bean.AlarmWebBackBean;
import com.mtxny.ibms.bean.ScanResultBean;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.StringUtil;
import com.mtxny.ibms.widget.DispatchLinearLayout;
import com.mtxny.ibms.zxingnew.ScanActivity;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import ren.yale.android.cachewebviewlib.WebViewCacheInterceptorInst;

/* JADX INFO: loaded from: classes2.dex */
public class HomeBottomFragment3 extends BaseFragment {

    @BindView(R.id.etSearch)
    EditText etSearch;

    @BindView(R.id.ivScan)
    ImageView ivScan;

    @BindView(R.id.progressBar)
    ProgressBar progressBar;

    @BindView(R.id.rlAlertDetail)
    RelativeLayout rlAlertDetail;

    @BindView(R.id.rl_root)
    RelativeLayout rlRoot;
    private View view;
    WebView webview;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // com.mtxny.ibms.base.BaseFragment, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        if (this.view == null) {
            View viewInflate = layoutInflater.inflate(R.layout.home_bottom_fragment3, viewGroup, false);
            this.view = viewInflate;
            ButterKnife.bind(this, viewInflate);
        }
        CommonUtils.switchLanguage(getActivity());
        this.view.findViewById(R.id.image_reseach).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment3$Q3qTMWVBHMUjqIUpxA2LUblrsns
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onCreateView$0$HomeBottomFragment3(view);
            }
        });
        this.view.findViewById(R.id.ivAlarmDel).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment3.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment3.this.etSearch.setText("");
                HomeBottomFragment3.this.toUrl();
            }
        });
        this.etSearch.addTextChangedListener(new TextWatcher() { // from class: com.mtxny.ibms.HomeBottomFragment3.3
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                LogUtil.d(RequestConstant.ENV_TEST, "onTextChanged: " + i + "  " + i2 + "  " + i3);
                if (charSequence.toString().length() == 0 && i2 > 0) {
                    HomeBottomFragment3.this.toUrl();
                    HomeBottomFragment3.this.view.findViewById(R.id.ivAlarmDel).setVisibility(8);
                }
                if (charSequence.toString().length() > 0) {
                    HomeBottomFragment3.this.view.findViewById(R.id.ivAlarmDel).setVisibility(0);
                }
            }
        });
        this.etSearch.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.mtxny.ibms.HomeBottomFragment3.4
            @Override // android.widget.TextView.OnEditorActionListener
            public boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                if (i != 3) {
                    return false;
                }
                HomeBottomFragment3.this.toUrl();
                return true;
            }
        });
        this.view.findViewById(R.id.flBack).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment3.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment3.this.back();
            }
        });
        ((DispatchLinearLayout) this.view.findViewById(R.id.mainRoot)).addDispatchTouchListener(new DispatchLinearLayout.DispatchTouchListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment3$S6uqM1-FQpBo57pUjmwYBihbRmY
            @Override // com.mtxny.ibms.widget.DispatchLinearLayout.DispatchTouchListener
            public final void call(MotionEvent motionEvent) {
                this.f$0.lambda$onCreateView$1$HomeBottomFragment3(motionEvent);
            }
        });
        return this.view;
    }

    public /* synthetic */ void lambda$onCreateView$0$HomeBottomFragment3(View view) {
        String str = ("https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/alarmList?sid=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "") + "&keyword=" + this.etSearch.getText().toString().replace(" ", "")) + "&lang=" + CommonUtils.getLanguage() + "&userkey=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, "") + "&key=" + CommonUtils.getCellphoneKey() + "";
        initData();
        WebViewCacheInterceptorInst.getInstance().loadUrl(this.webview, str);
        this.progressBar.setVisibility(0);
        this.progressBar.post(new Runnable() { // from class: com.mtxny.ibms.HomeBottomFragment3.1
            @Override // java.lang.Runnable
            public void run() {
            }
        });
    }

    public /* synthetic */ void lambda$onCreateView$1$HomeBottomFragment3(MotionEvent motionEvent) {
        int rawX = (int) motionEvent.getRawX();
        int rawY = (int) motionEvent.getRawY();
        Rect rect = new Rect();
        this.etSearch.getGlobalVisibleRect(rect);
        if (rect.contains(rawX, rawY)) {
            return;
        }
        this.etSearch.clearFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void back() {
        this.rlAlertDetail.setVisibility(8);
        if (this.webview.canGoBack()) {
            if (Build.VERSION.SDK_INT >= 19) {
                this.webview.evaluateJavascript("window.removeAllView()", null);
                this.webview.reload();
            }
            this.webview.goBack();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toUrl() {
        CommonUtils.hideSoftKeyboard(getActivity());
        String str = ("https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/alarmList?sid=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "") + "&keyword=" + this.etSearch.getText().toString().replace(" ", "")) + "&lang=" + CommonUtils.getLanguage() + "&userkey=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, "") + "&key=" + CommonUtils.getCellphoneKey() + "";
        initData();
        WebViewCacheInterceptorInst.getInstance().loadUrl(this.webview, str);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        EventBus.getDefault().register(this);
        ((ImageView) this.view.findViewById(R.id.image_reseach_setup)).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment3$XVopbeFHqH3gkTfhAqAMaF7K-Yk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$onActivityCreated$2$HomeBottomFragment3(view);
            }
        });
        init();
    }

    public /* synthetic */ void lambda$onActivityCreated$2$HomeBottomFragment3(View view) {
        String str = "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/alarmSettings?sid=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "");
        Intent intent = new Intent(getActivity(), (Class<?>) Web.class);
        intent.putExtra("title", getString(R.string.alarm_setting));
        intent.putExtra("url", str);
        startActivity(intent);
    }

    private void init() {
        String str = "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/alarmList?sid=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "");
        initData();
        loadUrl(str);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        this.webview.destroy();
        this.webview = null;
        EventBus.getDefault().unregister(this);
    }

    @OnClick({R.id.ivScan})
    public void onClick(View view) {
        if (view.getId() != R.id.ivScan) {
            return;
        }
        Intent intent = new Intent(getActivity(), (Class<?>) ScanActivity.class);
        Bundle bundle = new Bundle();
        bundle.putString("type", NotificationCompat.CATEGORY_ALARM);
        intent.putExtras(bundle);
        startActivity(intent);
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onReceiveSynStatusEvent(ScanResultBean scanResultBean) {
        if (scanResultBean.getType() == 1 && StringUtil.isNotEmpty(scanResultBean.getResult())) {
            this.etSearch.setText(scanResultBean.getResult());
            String str = ("https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/alarmList?sid=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "") + "&keyword=" + scanResultBean.getResult().replace(" ", "")) + "&lang=" + CommonUtils.getLanguage() + "&userkey=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, "") + "&key=" + CommonUtils.getCellphoneKey() + "";
            initData();
            WebViewCacheInterceptorInst.getInstance().loadUrl(this.webview, str);
        }
    }

    public void initData() {
        this.rlRoot.removeAllViews();
        WebView webView = new WebView(getContext());
        this.webview = webView;
        this.rlRoot.addView(webView, new RelativeLayout.LayoutParams(-1, -1));
        this.webview.clearHistory();
        this.webview.clearFormData();
        this.webview.clearCache(true);
        WebSettings settings = this.webview.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setJavaScriptCanOpenWindowsAutomatically(true);
        settings.setUseWideViewPort(true);
        settings.setLayoutAlgorithm(WebSettings.LayoutAlgorithm.SINGLE_COLUMN);
        settings.setDisplayZoomControls(false);
        settings.setAllowFileAccess(true);
        settings.setBuiltInZoomControls(true);
        settings.setSupportZoom(false);
        settings.setLoadWithOverviewMode(true);
        settings.setDomStorageEnabled(true);
        settings.setTextZoom(100);
        settings.setCacheMode(1);
        settings.setDatabaseEnabled(true);
        String path = getContext().getDir("database", 0).getPath();
        settings.setGeolocationEnabled(true);
        settings.setGeolocationDatabasePath(path);
        settings.setBlockNetworkImage(false);
        settings.setBlockNetworkLoads(false);
        settings.setDomStorageEnabled(true);
        if (Build.VERSION.SDK_INT >= 28) {
            String processName = CommonUtils.getProcessName(getContext());
            if (!getActivity().getPackageName().equals(processName)) {
                WebView.setDataDirectorySuffix(processName);
            }
        }
        this.webview.setWebViewClient(new WebViewClient() { // from class: com.mtxny.ibms.HomeBottomFragment3.6
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView2, WebResourceRequest webResourceRequest) {
                String string;
                if (Build.VERSION.SDK_INT >= 21) {
                    string = webResourceRequest.getUrl().toString();
                } else {
                    string = webResourceRequest.toString();
                }
                LogUtil.d(RequestConstant.ENV_TEST, "shouldOverrideUrlLoading: " + string);
                if (HomeBottomFragment3.this.toInterceptJsData(string)) {
                    return true;
                }
                WebViewCacheInterceptorInst.getInstance().loadUrl(HomeBottomFragment3.this.webview, string);
                return true;
            }

            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView2, String str) {
                LogUtil.d(RequestConstant.ENV_TEST, "shouldOverrideUrlLoading: " + str);
                if (HomeBottomFragment3.this.toInterceptJsData(str)) {
                    return true;
                }
                WebViewCacheInterceptorInst.getInstance().loadUrl(HomeBottomFragment3.this.webview, str);
                return true;
            }

            @Override // android.webkit.WebViewClient
            public WebResourceResponse shouldInterceptRequest(WebView webView2, String str) {
                return super.shouldInterceptRequest(webView2, str);
            }
        });
        this.webview.setWebChromeClient(new WebChromeClient() { // from class: com.mtxny.ibms.HomeBottomFragment3.7
            @Override // android.webkit.WebChromeClient
            public void onProgressChanged(WebView webView2, int i) {
                if (i >= 100) {
                    HomeBottomFragment3.this.progressBar.setProgress(100);
                    HomeBottomFragment3.this.progressBar.setVisibility(8);
                } else {
                    HomeBottomFragment3.this.progressBar.setProgress(i);
                }
            }
        });
    }

    private void loadUrl(String str) {
        WebViewCacheInterceptorInst.getInstance().loadUrl(this.webview, str + "&lang=" + CommonUtils.getLanguage() + "&userkey=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, "") + "&key=" + CommonUtils.getCellphoneKey() + "");
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onReceiveBackEvent(AlarmWebBackBean alarmWebBackBean) {
        back();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean toInterceptJsData(String str) {
        LogUtil.e("--toInterceptJsData ", str);
        if (!Uri.parse(str).getScheme().equals("aboutinfo")) {
            return false;
        }
        Intent intent = new Intent(getActivity(), (Class<?>) Web.class);
        intent.putExtra("title", getString(R.string.alert_detail));
        String strSubstring = str.substring(str.lastIndexOf("?") + 1);
        intent.putExtra("url", ("https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/alarmList?sid=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "")) + "&" + strSubstring);
        startActivity(intent);
        return true;
    }

    private void toCallbackJS(int i) {
        if (Build.VERSION.SDK_INT >= 19) {
            this.webview.evaluateJavascript("refresh(" + i + ")", new ValueCallback<String>() { // from class: com.mtxny.ibms.HomeBottomFragment3.8
                @Override // android.webkit.ValueCallback
                public void onReceiveValue(String str) {
                }
            });
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
    }
}
