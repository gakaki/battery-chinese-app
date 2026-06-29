package com.mtxny.ibms;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.webkit.SslErrorHandler;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import androidx.core.view.ViewCompat;
import anetwork.channel.util.RequestConstant;
import butterknife.BindView;
import butterknife.ButterKnife;
import com.alibaba.motu.tbrest.utils.StringUtils;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClient;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.AMapLocationListener;
import com.mtxny.ibms.base.BaseAct;
import com.mtxny.ibms.bean.ApplistBean;
import com.mtxny.ibms.bean.BmsInfo;
import com.mtxny.ibms.bean.RecvMsgEventBean;
import com.mtxny.ibms.bean.UpdateBtStateEventBean;
import com.mtxny.ibms.bluetooth.BleUtil;
import com.mtxny.ibms.bluetooth.ChatClient;
import com.mtxny.ibms.constant.SPConstant;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.constant.URLConstant;
import com.mtxny.ibms.fastsocketclient.FastSocketClient;
import com.mtxny.ibms.fastsocketclient.OnSocketClientCallListener;
import com.mtxny.ibms.jt808.bean.JTT808Bean;
import com.mtxny.ibms.jt808.coding.JT808Directive;
import com.mtxny.ibms.jt808.coding.JTT808Coding;
import com.mtxny.ibms.jt808.coding.SocketConfig;
import com.mtxny.ibms.okhttp.CallBackUtil;
import com.mtxny.ibms.okhttp.OkhttpUtil;
import com.mtxny.ibms.util.BlueBaseCommandUtil;
import com.mtxny.ibms.util.ByteUtil;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.GPSTransformer;
import com.mtxny.ibms.util.GsonUtil;
import com.mtxny.ibms.util.HexUtil;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.StatusBarUtil;
import com.mtxny.ibms.util.StringUtil;
import com.mtxny.ibms.util.ToastUtil;
import com.mtxny.ibms.widget.IosDialog;
import com.mtxny.ibms.widget.QSTitleNavigationView;
import com.uc.crashsdk.export.LogType;
import com.umeng.commonsdk.internal.a;
import com.zyao89.view.zloading.ZLoadingDialog;
import com.zyao89.view.zloading.Z_TYPE;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.Timer;
import java.util.TimerTask;
import okhttp3.Call;
import org.android.agoo.common.AgooConstants;
import org.android.agoo.message.MessageService;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import ren.yale.android.cachewebviewlib.WebViewCacheInterceptorInst;

/* JADX INFO: loaded from: classes2.dex */
public class Web extends BaseAct {
    private static final String CMD_READ_PARA = "PARAREAD";
    private static final String CMD_READ_STATE = "STATEREAD";
    public static final String METHOD_PROFIX = "javascript:";
    public FastSocketClient fastSocketClient;
    private boolean hasLoadDevicePermission;
    private String html;
    private AMapLocationClient mlocationClient;

    @BindView(R.id.progressBar)
    ProgressBar progressBar;

    @BindView(R.id.qsTitleNavi)
    QSTitleNavigationView qsTitleNavi;
    private String ruleUrl;
    private String title;
    private String url;

    @BindView(R.id.web_view)
    WebView webview;
    private String rightTitle = "";
    private boolean bleFlag = false;
    private ZLoadingDialog zDialog = null;
    private IosDialog mIosDialog = null;
    private Map<String, String> h5MethodNameCache = new HashMap();
    public BleUtil mBleUtil = BleUtil.getInstance();
    public BmsInfo mBmsInfo = BmsInfo.getInstance();
    private Timer uploadTimer = null;
    private TimerTask uploadTimerTask = null;
    private int timerCount = 0;
    private Timer pluseTimer = null;
    private TimerTask pluseTask = null;
    private ArrayList<byte[]> locations = new ArrayList<>();

    public interface CallBack {
        void result(String str);
    }

    static /* synthetic */ int access$808(Web web) {
        int i = web.timerCount;
        web.timerCount = i + 1;
        return i;
    }

    @Override // com.mtxny.ibms.base.BaseAct, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.web);
        ButterKnife.bind(this);
        EventBus.getDefault().register(this);
        this.hasLoadDevicePermission = false;
        this.url = getIntent().getStringExtra("url");
        this.html = getIntent().getStringExtra("html");
        this.title = getIntent().getStringExtra("title");
        this.ruleUrl = getIntent().getStringExtra("ruleUrl");
        String stringExtra = getIntent().getStringExtra("righttitle");
        this.rightTitle = stringExtra;
        if (stringExtra == null) {
            this.rightTitle = "";
        }
        addActivity(this);
        StatusBarUtil.darkMode(this, true);
        initData();
        this.fastSocketClient = FastSocketClient.getInstance();
        initFastSocketClient();
        boolean booleanExtra = getIntent().getBooleanExtra("bleFlag", false);
        this.bleFlag = booleanExtra;
        if (booleanExtra) {
            bleInitDeviceListener();
        } else if (BlueBaseCommandUtil.getInstance() != null) {
            initDeviceListener();
        }
    }

    private void bleInitDeviceListener() {
        BleUtil bleUtil = this.mBleUtil;
        if (bleUtil != null) {
            bleUtil.setListener(new BleUtil.GetMase() { // from class: com.mtxny.ibms.-$$Lambda$Web$PQ-0KBRZQKlQFnDWLgpTb_GEyB4
                @Override // com.mtxny.ibms.bluetooth.BleUtil.GetMase
                public final void getMase(String str, String str2) {
                    this.f$0.lambda$bleInitDeviceListener$1$Web(str, str2);
                }
            });
        }
    }

    public /* synthetic */ void lambda$bleInitDeviceListener$1$Web(final String str, String str2) {
        final String str3 = this.h5MethodNameCache.get(str2);
        final String deviceId = getDeviceId(str);
        parseRecvMsg(str);
        runOnUiThread(new Runnable() { // from class: com.mtxny.ibms.-$$Lambda$Web$yhHXUrhg1s13Z3xGUDjWqkljyac
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$bleInitDeviceListener$0$Web(deviceId, str3, str);
            }
        });
    }

    public /* synthetic */ void lambda$bleInitDeviceListener$0$Web(String str, String str2, String str3) {
        if (!this.hasLoadDevicePermission && !TextUtils.isEmpty(str)) {
            loadDEviceList(str);
        }
        callJs(str2, str3.toUpperCase(), null);
    }

    public void parseRecvMsg(String str) {
        LogUtil.e("nettest", "------bleUtil parseRecvMsg=" + str);
        String upperCase = str.toUpperCase();
        byte[] bArrHexStringToByte = HexUtil.hexStringToByte(upperCase);
        if (upperCase.indexOf("E1") == 0) {
            LogUtil.e("nettest", "---parseRecvMsg   E1");
            this.mBmsInfo.setBmsStateInfo(bArrHexStringToByte, bArrHexStringToByte.length);
            SocketConfig.setmPhone(new String(this.mBmsInfo.deviceId));
            sendBmsStateData();
            return;
        }
        if (upperCase.indexOf("E2") == 0) {
            LogUtil.e("nettest", "---parseRecvMsg   E2");
            this.mBmsInfo.setBmsSettingInfo(bArrHexStringToByte, bArrHexStringToByte.length);
            sendBmsSettingData();
        }
    }

    private void initDeviceListener() {
        BlueBaseCommandUtil.getInstance().setListener(new ChatClient.GetMase() { // from class: com.mtxny.ibms.-$$Lambda$Web$FUY-5ln4Hdxghcq3ddXIHm3hepM
            @Override // com.mtxny.ibms.bluetooth.ChatClient.GetMase
            public final void getMase(String str, String str2) {
                this.f$0.lambda$initDeviceListener$3$Web(str, str2);
            }
        });
    }

    public /* synthetic */ void lambda$initDeviceListener$3$Web(String str, String str2) {
        final BlueBaseCommandUtil.BaseResp str3 = BlueBaseCommandUtil.parseStr(str);
        if (str3 != null) {
            final String strGsonString = GsonUtil.GsonString(str3);
            final String str4 = this.h5MethodNameCache.get(str2);
            parseRecvMsg(str);
            runOnUiThread(new Runnable() { // from class: com.mtxny.ibms.-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$initDeviceListener$2$Web(str3, str4, strGsonString);
                }
            });
        }
    }

    public /* synthetic */ void lambda$initDeviceListener$2$Web(BlueBaseCommandUtil.BaseResp baseResp, String str, String str2) {
        if (!this.hasLoadDevicePermission) {
            for (int i = 0; i < baseResp.getCommands().size(); i++) {
                BlueBaseCommandUtil.ItemCommand itemCommand = baseResp.getCommands().get(i);
                if ("003A".equals(itemCommand.getCommand().toUpperCase())) {
                    loadDEviceList(itemCommand.getContentDesc());
                }
            }
        }
        callJs(str, str2, null);
    }

    private String getDeviceId(String str) {
        if (str.indexOf("E1") != 0 && str.indexOf("D1") != 0) {
            return "";
        }
        String strSubstring = str.substring(2);
        while (strSubstring.length() > 0) {
            String strSubstring2 = strSubstring.substring(0, 4);
            int i = (Integer.parseInt(strSubstring.substring(4, 6), 16) * 2) + 6;
            String strSubstring3 = strSubstring.substring(6, i);
            if (strSubstring2.equals("003A")) {
                return StringUtil.hexStr2Str(strSubstring3);
            }
            strSubstring = strSubstring.substring(i);
        }
        return "";
    }

    private void loadDEviceList(String str) {
        HashMap map = new HashMap();
        map.put(NotificationCompat.CATEGORY_STATUS, MessageService.MSG_DB_READY_REPORT);
        map.put("device_ion", str);
        map.put("page", MessageService.MSG_DB_READY_REPORT);
        map.put("limit", AgooConstants.ACK_REMOVE_PACKAGE);
        map.putAll(CommonUtils.getCommonParams());
        map.put("token", CommonUtils.getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.APP_LIST, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.Web.1
            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onFailure(Call call, Exception exc) {
            }

            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onResponse(String str2) {
                if (Integer.parseInt(((ApplistBean) GsonUtil.GsonToBean(str2, ApplistBean.class)).getData().getTotal()) <= 0) {
                    Web.this.noPermissionDialog();
                }
                Web.this.hasLoadDevicePermission = true;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void noPermissionDialog() {
        if (this.hasLoadDevicePermission) {
            return;
        }
        Dialog dialog = new Dialog(this);
        dialog.setCanceledOnTouchOutside(false);
        dialog.setContentView(View.inflate(this, R.layout.message_tip, null));
        dialog.setCancelable(false);
        dialog.show();
        ((TextView) dialog.findViewById(R.id.message)).setText(getString(R.string.no_permission_for_device));
        dialog.findViewById(R.id.submit).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.-$$Lambda$Web$_ejicJE_X0TKtADX2JqTMSilPh8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$noPermissionDialog$4$Web(view);
            }
        });
    }

    public /* synthetic */ void lambda$noPermissionDialog$4$Web(View view) {
        finish();
    }

    public void callJs(String str, final CallBack callBack) {
        LogUtil.d("btlog_web_param", "--------callJs----------------" + str);
        if (this.webview != null) {
            if (Build.VERSION.SDK_INT >= 19) {
                this.webview.evaluateJavascript(METHOD_PROFIX + str, new ValueCallback() { // from class: com.mtxny.ibms.-$$Lambda$Web$BgZGqDfDth6HBZBwB7LmjA8u51M
                    @Override // android.webkit.ValueCallback
                    public final void onReceiveValue(Object obj) {
                        Web.lambda$callJs$5(callBack, (String) obj);
                    }
                });
                return;
            }
            WebViewCacheInterceptorInst.getInstance().loadUrl(this.webview, METHOD_PROFIX + str);
        }
    }

    static /* synthetic */ void lambda$callJs$5(CallBack callBack, String str) {
        LogUtil.d("btlog_param", "callJs: 回调结果" + str);
        if (callBack != null) {
            callBack.result(str);
        }
    }

    public void callJs(String str, String str2, CallBack callBack) {
        LogUtil.d("btlog_web_calljs", "-----------");
        LogUtil.d("btlog_web_calljs", "----callmenthod=-------" + str);
        callJs(str + "('" + str2 + "')", callBack);
    }

    public void initData() {
        this.title = StringUtils.isEmpty(this.title) ? "" : this.title;
        String str = this.ruleUrl;
        if (str != null && !str.isEmpty()) {
            this.rightTitle = getString(R.string.str_history_list);
        }
        if (this.rightTitle.equals(getString(R.string.bluetooth))) {
            this.qsTitleNavi.getInstance().setAutoFinish(this).setTitleRightTextVisible(4).setTitleRightImage(R.drawable.title_bt).setTitleCenterText(this.title);
        } else if (!TextUtils.isEmpty(this.rightTitle)) {
            this.qsTitleNavi.getInstance().setAutoFinish(this).setTitleRightText(this.rightTitle + "").setTitleCenterText(this.title).setOnTitleClickListener(new QSTitleNavigationView.OnTitleClickListener() { // from class: com.mtxny.ibms.-$$Lambda$Web$9zMtx6OvxwW_Qjop_UkwYbfRnVM
                @Override // com.mtxny.ibms.widget.QSTitleNavigationView.OnTitleClickListener
                public final void onTitleClick(int i) {
                    this.f$0.lambda$initData$6$Web(i);
                }
            });
        } else {
            this.qsTitleNavi.getInstance().setAutoFinish(this).setTitleRightText(this.rightTitle + "").setTitleCenterText(this.title);
        }
        findViewById(R.id.iv_back).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.-$$Lambda$Web$-DYdwB2y_TugNml1JBmDPgGzwoo
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$initData$7$Web(view);
            }
        });
        if (this.title.equals(getString(R.string.str_diagram)) || this.title.equals(getString(R.string.str_bt_diagram))) {
            this.qsTitleNavi.getInstance().setVisibility(8);
            setRequestedOrientation(0);
            getWindow().setFlags(1024, 1024);
            if (this.zDialog != null) {
                this.zDialog = null;
            }
            ZLoadingDialog zLoadingDialog = new ZLoadingDialog(this);
            this.zDialog = zLoadingDialog;
            zLoadingDialog.setLoadingBuilder(Z_TYPE.DOUBLE_CIRCLE).setLoadingColor(getResources().getColor(R.color.colorAccent)).setHintText(getResources().getString(R.string.str_loading_data)).setHintTextColor(ViewCompat.MEASURED_STATE_MASK).setHintTextSize(14.0f).setCanceledOnTouchOutside(false).show();
        } else if (this.title.equals(getString(R.string.str_normal_question))) {
            this.qsTitleNavi.getInstance().setVisibility(8);
        }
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
        settings.setCacheMode(-1);
        if (Build.VERSION.SDK_INT >= 28) {
            String processName = CommonUtils.getProcessName(this);
            if (!getPackageName().equals(processName)) {
                WebView.setDataDirectorySuffix(processName);
            }
        }
        if (StringUtil.isNotEmpty(this.url)) {
            if (!this.url.contains("?")) {
                this.url += "?lang=" + CommonUtils.getLanguage() + "&userkey=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, "") + "&key=" + CommonUtils.getCellphoneKey() + "";
            } else if (this.url.endsWith("?")) {
                this.url += "lang=" + CommonUtils.getLanguage() + "&userkey=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, "") + "&key=" + CommonUtils.getCellphoneKey() + "";
            } else {
                this.url += "&lang=" + CommonUtils.getLanguage() + "&userkey=" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_USERKEY, "") + "&key=" + CommonUtils.getCellphoneKey() + "";
            }
        }
        LogUtil.e("网页请求url : ", this.url);
        if (StringUtil.isNotEmpty(this.html)) {
            setContent(this.html);
        } else if (StringUtil.isNotEmpty(this.url)) {
            this.webview.setWebViewClient(new WebViewClient() { // from class: com.mtxny.ibms.Web.2
                @Override // android.webkit.WebViewClient
                public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
                    if (Build.VERSION.SDK_INT >= 21) {
                        Uri url = webResourceRequest.getUrl();
                        LogUtil.e(RequestConstant.ENV_TEST, "----uri----" + url);
                        if (!Web.this.bleFlag) {
                            if (!Web.this.parseParm(url)) {
                                String string = webResourceRequest.getUrl().toString();
                                try {
                                    if (string.startsWith("weixin://")) {
                                        Intent intent = new Intent();
                                        intent.setAction("android.intent.action.VIEW");
                                        intent.setData(Uri.parse(string));
                                        Web.this.startActivity(intent);
                                        return true;
                                    }
                                    if (string.contains("https://wx.tenpay.com")) {
                                        HashMap map = new HashMap();
                                        map.put("Referer", URLConstant.H5_REFERER);
                                        webView.loadUrl(string, map);
                                        return true;
                                    }
                                    WebViewCacheInterceptorInst.getInstance().loadUrl(webView, webResourceRequest.getUrl().toString());
                                } catch (Exception unused) {
                                    return false;
                                }
                            }
                        } else if (!Web.this.bleParseParams(url)) {
                            WebViewCacheInterceptorInst.getInstance().loadUrl(webView, webResourceRequest.getUrl().toString());
                        }
                    }
                    return true;
                }

                @Override // android.webkit.WebViewClient
                public WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
                    return WebViewCacheInterceptorInst.getInstance().interceptRequest(webResourceRequest);
                }

                @Override // android.webkit.WebViewClient
                public void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
                    sslErrorHandler.proceed();
                }
            });
            this.webview.setWebChromeClient(new WebChromeClient() { // from class: com.mtxny.ibms.Web.3
                @Override // android.webkit.WebChromeClient
                public void onProgressChanged(WebView webView, int i) {
                    if (i >= 100) {
                        Web.this.progressBar.setProgress(100);
                        Web.this.progressBar.setVisibility(8);
                        if (Web.this.zDialog != null) {
                            Web.this.zDialog.dismiss();
                            return;
                        }
                        return;
                    }
                    Web.this.progressBar.setProgress(i);
                }
            });
            LogUtil.e("webtest-----url=", this.url);
            WebViewCacheInterceptorInst.getInstance().loadUrl(this.webview, this.url);
        }
    }

    public /* synthetic */ void lambda$initData$6$Web(int i) {
        if (i == 2) {
            Intent intent = new Intent(this, (Class<?>) Web.class);
            intent.putExtra("title", getString(R.string.str_history_list));
            intent.putExtra("url", this.ruleUrl);
            startActivity(intent);
        }
    }

    public /* synthetic */ void lambda$initData$7$Web(View view) {
        LogUtil.w("webtest", "----iv_back----");
        finish();
        PreferenceUtil.commitBoolean(SPConstant.KEY_BLUE_FLUSH, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean parseParm(Uri uri) {
        if (!uri.getScheme().equals("js")) {
            return false;
        }
        String authority = uri.getAuthority();
        Set<String> queryParameterNames = uri.getQueryParameterNames();
        HashMap<String, String> map = new HashMap<>();
        for (String str : queryParameterNames) {
            map.put(str, uri.getQueryParameter(str));
            LogUtil.d("btlog_parseParm", "key= " + str + " : value= " + uri.getQueryParameter(str));
        }
        LogUtil.d("btlog_parseParm", "=======================================");
        if (authority.equals("btConnectNet")) {
            connectNet();
            return true;
        }
        try {
            callNative(authority, map);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return true;
    }

    private void setContent(String str) {
        try {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("<html><head><meta http-equiv='content-type' content='text/html; charset=utf-8'>");
            stringBuffer.append("<meta charset='utf-8'  content='1'></head><body style='color: black'><p></p>");
            stringBuffer.append(str);
            stringBuffer.append("</body></html>");
            this.webview.getSettings().setDefaultTextEncodingName("utf-8");
            this.webview.loadDataWithBaseURL(null, stringBuffer.toString(), "text/html", "utf-8", null);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void callNative(String str, HashMap<String, String> map) throws IllegalAccessException, NoSuchMethodException, InstantiationException, InvocationTargetException {
        map.remove("");
        String str2 = map.get("method");
        this.h5MethodNameCache.put(str, str2);
        if (str.equals("goback") && str2.equals("goback")) {
            finish();
            if (Build.VERSION.SDK_INT >= 26) {
                setRequestedOrientation(1);
                return;
            }
            return;
        }
        if (str.equals("bindPhoneCallbk")) {
            if (PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, -1) == 4) {
                bindPhone(map);
            }
        } else {
            if (map.size() > 0 && str2 == null) {
                Method method = BlueBaseCommandUtil.class.getMethod(str, String.class);
                method.setAccessible(true);
                method.invoke(BlueBaseCommandUtil.getInstance(), GsonUtil.GsonString(map));
                return;
            }
            BlueBaseCommandUtil.class.getMethod(str, new Class[0]).invoke(BlueBaseCommandUtil.getInstance(), new Object[0]);
        }
    }

    public void bindPhone(HashMap<String, String> map) {
        PreferenceUtil.commitString(SPKeyGlobal.KEY_LOGIN_BIND_PHONE, map.get("value"));
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        PreferenceUtil.commitBoolean(SPConstant.KEY_BLUE_FLUSH, true);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        EventBus.getDefault().unregister(this);
        WebView webView = this.webview;
        if (webView != null) {
            webView.destroy();
        }
        BleUtil bleUtil = this.mBleUtil;
        if (bleUtil != null) {
            bleUtil.bleDestory();
        }
        BmsInfo bmsInfo = this.mBmsInfo;
        if (bmsInfo != null) {
            bmsInfo.isBtConnect = false;
            this.mBmsInfo.isBleConnect = false;
        }
        ZLoadingDialog zLoadingDialog = this.zDialog;
        if (zLoadingDialog != null) {
            zLoadingDialog.dismiss();
            this.zDialog = null;
        }
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient != null) {
            fastSocketClient.close();
        }
        startAutoUpload(false);
        pluseTimerStop();
    }

    public boolean bleParseParams(Uri uri) {
        if (!uri.getScheme().equals("js")) {
            return false;
        }
        String authority = uri.getAuthority();
        Set<String> queryParameterNames = uri.getQueryParameterNames();
        HashMap<String, String> map = new HashMap<>();
        for (String str : queryParameterNames) {
            map.put(str, uri.getQueryParameter(str));
            Log.d("bletest", "key= " + str + " : value= " + uri.getQueryParameter(str));
        }
        if (authority.equals("btConnectNet")) {
            connectNet();
            return true;
        }
        try {
            bleCallNative(authority, map);
        } catch (Exception e) {
            LogUtil.e("webtest", "------err goback-----");
            finish();
            e.printStackTrace();
        }
        return true;
    }

    public void bleCallNative(String str, HashMap<String, String> map) throws IllegalAccessException, NoSuchMethodException, InstantiationException, InvocationTargetException {
        map.remove("");
        String str2 = map.get("method");
        this.h5MethodNameCache.put(str, str2);
        if (str.equals("goback") && str2.equals("goback")) {
            finish();
            return;
        }
        if (map.size() > 0 && str2 == null) {
            Method method = BleUtil.class.getMethod(str, String.class);
            method.setAccessible(true);
            method.invoke(this.mBleUtil, GsonUtil.GsonString(map));
            return;
        }
        BleUtil.class.getMethod(str, new Class[0]).invoke(this.mBleUtil, new Object[0]);
    }

    public void connectNet() {
        LogUtil.e("nettest", "----web connectNet---");
        if (this.fastSocketClient.isConnected()) {
            this.fastSocketClient.close();
            startAutoUpload(false);
            pluseTimerStop();
            return;
        }
        SocketConfig.setIP(SocketConfig.IP2);
        SocketConfig.setPORT(SocketConfig.PORT2);
        if (new String(this.mBmsInfo.deviceId).contains("\u0000")) {
            ToastUtil.showMsg(this, getString(R.string.str_get_device_id));
            sendMsg("stateread");
            webCallH5("updateH5NetState", "unknowDevice", null);
            return;
        }
        this.fastSocketClient.connect();
    }

    private void initFastSocketClient() {
        this.fastSocketClient.setOnSocketClientCallBackList(new OnSocketClientCallListener() { // from class: com.mtxny.ibms.Web.4
            @Override // com.mtxny.ibms.fastsocketclient.OnSocketClientCallListener, com.mtxny.ibms.fastsocketclient.OnSocketClientCallBackList
            public void onSocketConnectionFailed(String str, Exception exc) {
                super.onSocketConnectionFailed(str, exc);
                LogUtil.e("nettest", "----failed---");
                LogUtil.e("nettest", exc.toString());
            }

            @Override // com.mtxny.ibms.fastsocketclient.OnSocketClientCallListener, com.mtxny.ibms.fastsocketclient.OnSocketClientCallBackList
            public void onSocketConnectionSuccess(String str) {
                super.onSocketConnectionSuccess(str);
                LogUtil.e("nettest", "----success---");
                Web.this.sendRegister();
            }

            @Override // com.mtxny.ibms.fastsocketclient.OnSocketClientCallListener, com.mtxny.ibms.fastsocketclient.OnSocketClientCallBackList
            public void onSocketDisconnection(String str, Exception exc) {
                super.onSocketDisconnection(str, exc);
                LogUtil.e("nettest", "----disconnect---");
                Web.this.fastSocketClient.close();
                Web.this.startAutoUpload(false);
                Web.this.pluseTimerStop();
                Web.this.webCallH5("updateH5NetState", "close", null);
            }

            @Override // com.mtxny.ibms.fastsocketclient.OnSocketClientCallListener, com.mtxny.ibms.fastsocketclient.OnSocketClientCallBackList
            public void onSocketReadResponse(byte[] bArr) {
                super.onSocketReadResponse(bArr);
                Web.this.onReadResponse(bArr);
            }

            @Override // com.mtxny.ibms.fastsocketclient.OnSocketClientCallListener, com.mtxny.ibms.fastsocketclient.OnSocketClientCallBackList
            public void onSocketWriteResponse(byte[] bArr) {
                super.onSocketWriteResponse(bArr);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onReadResponse(byte[] bArr) {
        byte[] bArrSubBytes;
        byte[] bArrSubBytes2;
        LogUtil.e("nettest", "----onReadResponse---");
        byte[] bArrCheck808Data = JTT808Coding.check808Data(bArr);
        if (bArrCheck808Data != null) {
            JTT808Bean jTT808BeanResolve808 = JTT808Coding.resolve808(bArrCheck808Data);
            int msgBodyAttributes = jTT808BeanResolve808.getMsgBodyAttributes();
            switch (jTT808BeanResolve808.getMsgId()) {
                case a.f /* 32769 */:
                    LogUtil.e("nettest", "----8001---");
                    if (jTT808BeanResolve808.getReplyResult() == 0) {
                        jTT808BeanResolve808.getReturnMsgId();
                        break;
                    } else if (jTT808BeanResolve808.getReplyResult() != 1) {
                        jTT808BeanResolve808.getReplyResult();
                        break;
                    }
                    break;
                case 33024:
                    LogUtil.e("nettest", "----8100---");
                    if (jTT808BeanResolve808.getReplyResult() == 0) {
                        SocketConfig.setJT808AuthCode(HexUtil.byte2HexStrNoSpace(jTT808BeanResolve808.getAuthenticationCode()));
                        sendAuthCode();
                        startAutoUpload(true);
                        pluseTimerStart();
                        webCallH5("updateH5NetState", "connected", null);
                    } else {
                        sendRegister();
                    }
                    break;
                case 33536:
                    LogUtil.e("nettest", "----8300---");
                    if ((msgBodyAttributes & 8192) > 0) {
                        bArrSubBytes = ByteUtil.subBytes(bArrCheck808Data, SocketConfig.getSocketHeadLength(), msgBodyAttributes & 63);
                    } else {
                        bArrSubBytes = ByteUtil.subBytes(bArrCheck808Data, SocketConfig.getSocketHeadLength() - 4, msgBodyAttributes & 63);
                    }
                    webCallH5("updateNetLog", "recvTextCmd", null);
                    sendTextCmd(bArrSubBytes);
                    sendCommonRsp(jTT808BeanResolve808);
                    break;
                case 35072:
                    LogUtil.e("nettest", "----8900---");
                    if ((msgBodyAttributes & 8192) > 0) {
                        bArrSubBytes2 = ByteUtil.subBytes(bArrCheck808Data, SocketConfig.getSocketHeadLength(), msgBodyAttributes & 63);
                    } else {
                        bArrSubBytes2 = ByteUtil.subBytes(bArrCheck808Data, SocketConfig.getSocketHeadLength() - 4, msgBodyAttributes & 63);
                    }
                    parseResponseData(bArrSubBytes2);
                    sendCommonRsp(jTT808BeanResolve808);
                    break;
            }
        }
    }

    public void startAutoUpload(boolean z) {
        LogUtil.e("nettest", "----startAutoUpload---" + z);
        if (z) {
            uploadTimerStart();
        } else {
            uploadTimerStop();
        }
    }

    public void uploadTimerStart() {
        if (this.uploadTimer == null) {
            this.uploadTimer = new Timer();
        }
        if (this.uploadTimerTask == null) {
            this.uploadTimerTask = new TimerTask() { // from class: com.mtxny.ibms.Web.5
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    if (Web.this.timerCount >= 11) {
                        Web.this.timerCount = 0;
                    } else {
                        Web.access$808(Web.this);
                    }
                    if (Web.this.timerCount == 1) {
                        LogUtil.e("nettest", "--uploadTimerTask  state---");
                        Web.this.sendMsg("stateread");
                    }
                    if (Web.this.timerCount == 2) {
                        LogUtil.e("nettest", "--uploadTimerTask  setting---");
                        Web.this.sendMsg("settingread");
                    }
                    if (Web.this.timerCount == 3) {
                        Web.this.sendBmsVerno();
                    }
                    if (Web.this.timerCount == 4) {
                        Web.this.sendBmsAddinfo();
                    }
                    if (Web.this.timerCount == 5) {
                        Web.this.sendBmsLocate();
                    }
                    if (Web.this.timerCount == 6) {
                        Web.this.sendBmsInfoE9();
                    }
                    if (Web.this.timerCount == 7) {
                        Web.this.sendBmsInfoEE();
                    }
                }
            };
        }
        this.uploadTimer.schedule(this.uploadTimerTask, 1000L, com.heytap.mcssdk.constant.a.r);
    }

    public void uploadTimerStop() {
        Timer timer = this.uploadTimer;
        if (timer != null) {
            timer.cancel();
            this.uploadTimer = null;
        }
        TimerTask timerTask = this.uploadTimerTask;
        if (timerTask != null) {
            timerTask.cancel();
            this.uploadTimerTask = null;
        }
        this.timerCount = 0;
    }

    private void pluseTimerStart() {
        if (this.pluseTimer == null) {
            this.pluseTimer = new Timer();
        }
        if (this.pluseTask == null) {
            this.pluseTask = new TimerTask() { // from class: com.mtxny.ibms.Web.6
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    if (Web.this.fastSocketClient.isConnected()) {
                        Web.this.sendPulse();
                    }
                }
            };
        }
        this.pluseTimer.schedule(this.pluseTask, 3000L, 120000L);
        LogUtil.e("nettest", "-----pluseTimerStart---");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pluseTimerStop() {
        Timer timer = this.pluseTimer;
        if (timer != null) {
            timer.cancel();
            this.pluseTimer = null;
        }
        TimerTask timerTask = this.pluseTask;
        if (timerTask != null) {
            timerTask.cancel();
            this.pluseTask = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendRegister() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        LogUtil.e("nettest", "----sendRegister---" + SocketConfig.getmPhone());
        this.fastSocketClient.send(JTT808Coding.generate808(256, SocketConfig.getmPhone(), JT808Directive.register(SocketConfig.mManufacturerId, SocketConfig.mTerminalModel, SocketConfig.getmTerminalId())));
    }

    private void sendAuthCode() {
        LogUtil.e("nettest", "----sendAuthCode---");
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        if (TextUtils.isEmpty(SocketConfig.getJT808AuthCode())) {
            sendRegister();
            return;
        }
        this.fastSocketClient.send(JTT808Coding.generate808(258, SocketConfig.getmPhone(), HexUtil.hexStringToByte(SocketConfig.getJT808AuthCode())));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendPulse() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        this.fastSocketClient.send(JTT808Coding.generate808(2, SocketConfig.getmPhone(), null, 0, 0L, 0L));
        webCallH5("updateNetLog", "updateHeart", null);
    }

    public void sendBmsStateData() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        LogUtil.e("nettest", "----sendBmsStateData---");
        this.fastSocketClient.send(JTT808Coding.generate808(LogType.UNEXP_LOW_MEMORY, SocketConfig.getmPhone(), this.mBmsInfo.getBmsStateInfo(), 0, 0L, 0L));
        webCallH5("updateNetLog", "updateState", null);
    }

    public void sendBmsSettingData() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        LogUtil.e("nettest", "----sendBmsSettingData---");
        this.fastSocketClient.send(JTT808Coding.generate808(LogType.UNEXP_LOW_MEMORY, SocketConfig.getmPhone(), this.mBmsInfo.getBmsSetingInfo(), 0, 0L, 0L));
        webCallH5("updateNetLog", "updateSetting", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendBmsVerno() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        this.fastSocketClient.send(JTT808Coding.generate808(34945, SocketConfig.getmPhone(), this.mBmsInfo.version, 0, 0L, 0L));
        webCallH5("updateNetLog", "updateVerno", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendBmsAddinfo() {
        FastSocketClient fastSocketClient;
        if (this.mBmsInfo.strBtCode == "" || (fastSocketClient = this.fastSocketClient) == null || !fastSocketClient.isConnected()) {
            return;
        }
        this.fastSocketClient.send(JTT808Coding.generate808(34947, SocketConfig.getmPhone(), (":-0-" + this.mBmsInfo.strBtCode + "-mu").getBytes(), 0, 0L, 0L));
        webCallH5("updateNetLog", "updateAddinfo", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendBmsInfoEE() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        byte[] bmsStateInfoEE = this.mBmsInfo.getBmsStateInfoEE();
        if (bmsStateInfoEE.length == 7) {
            return;
        }
        byte[] bArrGenerate808 = JTT808Coding.generate808(LogType.UNEXP_LOW_MEMORY, SocketConfig.getmPhone(), bmsStateInfoEE, 0, 0L, 0L);
        this.fastSocketClient.send(bArrGenerate808);
        LogUtil.e("nettest", "----sendBmsInfoEE---" + HexUtil.byte2HexStr(bArrGenerate808));
        webCallH5("updateNetLog", "updateState", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendBmsInfoE9() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        byte[] bmsStateInfoE9 = this.mBmsInfo.getBmsStateInfoE9();
        if (bmsStateInfoE9.length == 7) {
            return;
        }
        byte[] bArrGenerate808 = JTT808Coding.generate808(LogType.UNEXP_LOW_MEMORY, SocketConfig.getmPhone(), bmsStateInfoE9, 0, 0L, 0L);
        this.fastSocketClient.send(bArrGenerate808);
        LogUtil.e("nettest", "----sendBmsInfoE9---" + HexUtil.byte2HexStr(bArrGenerate808));
        webCallH5("updateNetLog", "updateState", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendBmsLocate() {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        this.locations.clear();
        getLocationListener(0L, this, false);
    }

    public void getLocationListener(final long j, Context context, final boolean z) {
        try {
            this.mlocationClient = new AMapLocationClient(context);
        } catch (Exception e) {
            e.printStackTrace();
        }
        AMapLocationClientOption aMapLocationClientOption = new AMapLocationClientOption();
        if (j <= 0) {
            aMapLocationClientOption.setOnceLocation(true);
        } else {
            aMapLocationClientOption.setOnceLocation(false);
            aMapLocationClientOption.setInterval(j);
        }
        aMapLocationClientOption.setOnceLocationLatest(true);
        this.mlocationClient.setLocationListener(new AMapLocationListener() { // from class: com.mtxny.ibms.Web.7
            @Override // com.amap.api.location.AMapLocationListener
            public void onLocationChanged(AMapLocation aMapLocation) {
                Web.this.reportMapLocation(aMapLocation, z);
                if (j <= 0) {
                    Web.this.mlocationClient.stopLocation();
                    Web.this.mlocationClient.onDestroy();
                }
            }
        });
        aMapLocationClientOption.setLocationMode(AMapLocationClientOption.AMapLocationMode.Hight_Accuracy);
        aMapLocationClientOption.setLocationCacheEnable(true);
        this.mlocationClient.setLocationOption(aMapLocationClientOption);
        this.mlocationClient.startLocation();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reportMapLocation(AMapLocation aMapLocation, boolean z) {
        if (aMapLocation != null) {
            if (aMapLocation.getErrorCode() == 0) {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yy-MM-dd-HH-mm-ss");
                Date date = new Date(aMapLocation.getTime());
                GPSTransformer.GPSPoint gPSPoint = new GPSTransformer.GPSPoint();
                gPSPoint.lat = aMapLocation.getLatitude();
                gPSPoint.lng = aMapLocation.getLongitude();
                GPSTransformer.GPSPoint gPSPointGcj02towgs84 = GPSTransformer.gcj02towgs84(gPSPoint);
                byte[] bArrReportLocation = JT808Directive.reportLocation(gPSPointGcj02towgs84.lat, gPSPointGcj02towgs84.lng, aMapLocation.getAltitude(), aMapLocation.getSpeed(), aMapLocation.getBearing(), aMapLocation.getAccuracy(), simpleDateFormat.format(date));
                if (z) {
                    this.locations.add(bArrReportLocation);
                    if (this.locations.size() >= 3) {
                        this.mlocationClient.stopLocation();
                        this.mlocationClient.onDestroy();
                        this.fastSocketClient.send(JTT808Coding.generate808(1796, SocketConfig.getmPhone(), JT808Directive.batchReportLocation(this.locations)));
                        webCallH5("updateNetLog", "updateLocate", null);
                        return;
                    }
                    return;
                }
                this.fastSocketClient.send(JTT808Coding.generate808(512, SocketConfig.getmPhone(), bArrReportLocation));
                webCallH5("updateNetLog", "updateLocate", null);
                return;
            }
            Log.e("AmapError", "ErrCode:" + aMapLocation.getErrorCode() + ", errInfo:" + aMapLocation.getErrorInfo());
        }
    }

    private void sendCommonRsp(JTT808Bean jTT808Bean) {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        this.fastSocketClient.send(JTT808Coding.generate808(1, SocketConfig.getmPhone(), new byte[]{(byte) ((jTT808Bean.getMsgFlowNumber() >> 8) & 255), (byte) (jTT808Bean.getMsgFlowNumber() & 255), (byte) ((jTT808Bean.getMsgId() >> 8) & 255), (byte) (jTT808Bean.getMsgId() & 255), 0}, 0, 0L, SocketConfig.getSocketMsgCount()));
    }

    private void sendTextCmd(byte[] bArr) {
        FastSocketClient fastSocketClient = this.fastSocketClient;
        if (fastSocketClient == null || !fastSocketClient.isConnected()) {
            return;
        }
        String str = new String(ByteUtil.subBytes(bArr, 1, bArr.length - 1));
        LogUtil.e("bttest", "sendTextCmd  msg=" + str);
        LogUtil.e("nettest", "sendTextCmd  msg=" + str);
        sendMsg("textcmd" + str);
    }

    private void parseResponseData(byte[] bArr) {
        String strByte2HexStr = HexUtil.byte2HexStr(bArr);
        byte[] bArrSubBytes = ByteUtil.subBytes(bArr, 7, ByteUtil.twoBytes2IntSigned(bArr[5], bArr[6]));
        if (strByte2HexStr.indexOf("D2") == 0 || strByte2HexStr.indexOf("E2") == 0) {
            sendMsg("settingset" + HexUtil.ByteToString(bArrSubBytes));
            webCallH5("updateNetLog", "recvSetSetting", null);
            try {
                Thread.sleep(300L);
                sendMsg("settingread");
                return;
            } catch (InterruptedException e) {
                e.printStackTrace();
                return;
            }
        }
        if (strByte2HexStr.indexOf("DA") == 0) {
            if (CMD_READ_STATE.equals(new String(bArrSubBytes))) {
                sendMsg("stateread");
                return;
            } else {
                if (CMD_READ_PARA.equals(new String(bArrSubBytes))) {
                    sendMsg("settingread");
                    return;
                }
                return;
            }
        }
        if (strByte2HexStr.indexOf("DB") == 0 && CMD_READ_PARA.equals(new String(bArrSubBytes))) {
            sendMsg("settingread");
        }
    }

    public void sendMsg(String str) {
        if (this.mBmsInfo.isBleConnect) {
            this.mBleUtil.sendMsg(str);
        } else if (BlueBaseCommandUtil.getInstance() != null) {
            BlueBaseCommandUtil.getInstance().sendMsg(str);
        }
    }

    public void webCallH5(final String str, final String str2, final CallBack callBack) {
        runOnUiThread(new Runnable() { // from class: com.mtxny.ibms.Web.8
            @Override // java.lang.Runnable
            public void run() {
                Web.this.callJs(str, str2, callBack);
            }
        });
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onUpdateBtStateEvent(UpdateBtStateEventBean updateBtStateEventBean) {
        LogUtil.e("bletest", "------web  onUpdateBtStateEvent----");
        if (updateBtStateEventBean.what != 1) {
            return;
        }
        ToastUtil.showMsg(this, "蓝牙连接已断开");
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onRecvMsgEvent(RecvMsgEventBean recvMsgEventBean) {
        LogUtil.e("bttest", "------web  onRecvMsgEvent----");
        if (recvMsgEventBean.what != 5) {
            return;
        }
        ToastUtil.showMsg(this, "蓝牙连接已断开");
    }
}
