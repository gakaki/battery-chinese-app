package io.dcloud;

import android.R;
import android.app.Activity;
import android.app.ActivityManager;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.core.app.ActivityCompat;
import com.amap.api.maps.AMap;
import com.hjq.permissions.Permission;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.ICore;
import io.dcloud.common.DHInterface.IKeyHandler;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IOnCreateSplashView;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebViewFactory;
import io.dcloud.common.DHInterface.IWebViewInstallListener;
import io.dcloud.common.adapter.p029ui.webview.WebViewFactory;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.adapter.util.UEH;
import io.dcloud.common.constant.IntentConst;
import io.dcloud.common.core.permission.PermissionControler;
import io.dcloud.common.p033ui.Info.AndroidPrivacyResponse;
import io.dcloud.common.p033ui.PrivacyManager;
import io.dcloud.common.p033ui.p034d.DialogC2005a;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.DensityUtils;
import io.dcloud.common.util.ErrorDialogUtil;
import io.dcloud.common.util.ImageLoaderUtil;
import io.dcloud.common.util.NativeCrashManager;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.TestUtil;
import io.dcloud.common.util.net.http.CookieManager;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.feature.internal.splash.C2190a;
import io.dcloud.p036e.p038c.C2066e;
import io.dcloud.p036e.p038c.C2067f;
import io.dcloud.p036e.p040d.C2074a;
import java.util.HashMap;

/* JADX INFO: renamed from: io.dcloud.b */
/* JADX INFO: loaded from: classes.dex */
abstract class AbstractActivityC1852b extends AbstractActivityC1854c implements IOnCreateSplashView, IKeyHandler {

    /* JADX INFO: renamed from: g */
    private String f4780g;

    /* JADX INFO: renamed from: h */
    private String f4781h;

    /* JADX INFO: renamed from: i */
    AlertDialog f4782i;

    /* JADX INFO: renamed from: m */
    Runnable f4786m;

    /* JADX INFO: renamed from: d */
    String f4777d = null;

    /* JADX INFO: renamed from: e */
    String f4778e = "Main_App";

    /* JADX INFO: renamed from: f */
    EntryProxy f4779f = null;

    /* JADX INFO: renamed from: j */
    int f4783j = 20;

    /* JADX INFO: renamed from: k */
    private int f4784k = 9101;

    /* JADX INFO: renamed from: l */
    private int f4785l = 9102;

    /* JADX INFO: renamed from: io.dcloud.b$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Bundle f4787a;

        /* JADX INFO: renamed from: io.dcloud.b$a$a, reason: collision with other inner class name */
        class RunnableC3465a implements Runnable {
            RunnableC3465a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                a aVar = a.this;
                AbstractActivityC1852b.this.onRuntimeCreate(aVar.f4787a);
            }
        }

        a(Bundle bundle) {
            this.f4787a = bundle;
        }

        @Override // java.lang.Runnable
        public void run() {
            DeviceInfo.initPath(AbstractActivityC1852b.this.that);
            ImageLoaderUtil.initImageLoader(AbstractActivityC1852b.this.that);
            ImageLoaderUtil.initImageLoaderL(AbstractActivityC1852b.this.that);
            C1849a.m5117a(AbstractActivityC1852b.this, null, "ba_pull", null);
            AbstractActivityC1852b abstractActivityC1852b = AbstractActivityC1852b.this;
            abstractActivityC1852b.m5129a(abstractActivityC1852b.getIntent());
            AbstractActivityC1852b.this.f4777d = "Main_Path_" + AbstractActivityC1852b.this.f4778e;
            C2190a.m6118a("Main_App");
            Logger.m5244d(AbstractActivityC1852b.this.f4777d, "onCreate appid=" + AbstractActivityC1852b.this.f4778e);
            AbstractActivityC1852b.this.m5135a(new RunnableC3465a());
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$b */
    /* JADX INFO: loaded from: classes2.dex */
    class b implements ICallBack {

        /* JADX INFO: renamed from: io.dcloud.b$b$a */
        class a implements View.OnClickListener {
            a() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Process.killProcess(Process.myPid());
            }
        }

        b() {
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            DialogC2005a dialogC2005a = new DialogC2005a(AbstractActivityC1852b.this.that);
            dialogC2005a.m5599b(AbstractActivityC1852b.this.getContext().getString(C1853R.string.dcloud_common_tips));
            dialogC2005a.m5596a(AbstractActivityC1852b.this.getContext().getString(C1853R.string.dcloud_ua_version_verify_fail_tips));
            dialogC2005a.m5600b(AbstractActivityC1852b.this.that.getString(R.string.ok), new a());
            dialogC2005a.show();
            double d = AbstractActivityC1852b.this.getResources().getDisplayMetrics().widthPixels;
            Double.isNaN(d);
            dialogC2005a.m5598b((int) (d * 0.9d));
            dialogC2005a.m5595a(17);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$c */
    /* JADX INFO: loaded from: classes2.dex */
    class c implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ICallBack f4792a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ ICallBack f4793b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ Runnable f4794c;

        c(ICallBack iCallBack, ICallBack iCallBack2, Runnable runnable) {
            this.f4792a = iCallBack;
            this.f4793b = iCallBack2;
            this.f4794c = runnable;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            int iIntValue = ((Integer) this.f4792a.onCallBack(i, obj)).intValue();
            if (iIntValue == 1) {
                this.f4793b.onCallBack(i, null);
                return Boolean.FALSE;
            }
            if (iIntValue == 2) {
                Runnable runnable = this.f4794c;
                if (runnable != null) {
                    runnable.run();
                }
                return Boolean.FALSE;
            }
            if (iIntValue != 3) {
                return Boolean.FALSE;
            }
            Runnable runnable2 = this.f4794c;
            if (runnable2 != null) {
                runnable2.run();
            }
            return Boolean.TRUE;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$d */
    /* JADX INFO: loaded from: classes2.dex */
    class d implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ICallBack f4796a;

        /* JADX INFO: renamed from: io.dcloud.b$d$a */
        class a implements ICallBack {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ TextView[] f4798a;

            a(TextView[] textViewArr) {
                this.f4798a = textViewArr;
            }

            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                if (obj == null) {
                    return null;
                }
                this.f4798a[0] = (TextView) obj;
                return null;
            }
        }

        /* JADX INFO: renamed from: io.dcloud.b$d$b */
        class b implements ICallBack {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ Dialog f4800a;

            b(Dialog dialog) {
                this.f4800a = dialog;
            }

            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                this.f4800a.dismiss();
                return d.this.f4796a.onCallBack(i, obj);
            }
        }

        /* JADX INFO: renamed from: io.dcloud.b$d$c */
        class c implements IWebViewInstallListener {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ TextView[] f4802a;

            /* JADX INFO: renamed from: io.dcloud.b$d$c$a */
            class a implements Runnable {

                /* JADX INFO: renamed from: a */
                final /* synthetic */ int f4804a;

                a(int i) {
                    this.f4804a = i;
                }

                @Override // java.lang.Runnable
                public void run() {
                    c cVar = c.this;
                    cVar.f4802a[0].setText(String.format(AbstractActivityC1852b.this.getContext().getString(C1853R.string.dcloud_x5_download_progress), Integer.valueOf(this.f4804a)));
                }
            }

            c(TextView[] textViewArr) {
                this.f4802a = textViewArr;
            }

            @Override // io.dcloud.common.DHInterface.IWebViewInstallListener
            public void onDownloadFinish(int i) {
            }

            @Override // io.dcloud.common.DHInterface.IWebViewInstallListener
            public void onDownloadProgress(int i) {
                if (this.f4802a[0] != null) {
                    new Handler(Looper.getMainLooper()).post(new a(i));
                }
            }

            @Override // io.dcloud.common.DHInterface.IWebViewInstallListener
            public void onInstallFinish(int i) {
            }
        }

        d(ICallBack iCallBack) {
            this.f4796a = iCallBack;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            TextView[] textViewArr = {null};
            AbstractActivityC1852b abstractActivityC1852b = AbstractActivityC1852b.this;
            Dialog dialogM5127a = abstractActivityC1852b.m5127a(abstractActivityC1852b, new a(textViewArr));
            dialogM5127a.show();
            WebViewFactory.setOtherCallBack(new b(dialogM5127a));
            WebViewFactory.setWebViewInstallListener(new c(textViewArr));
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$e */
    /* JADX INFO: loaded from: classes2.dex */
    class e implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ICallBack f4806a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ boolean f4807b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ ICallBack f4808c;

        /* JADX INFO: renamed from: io.dcloud.b$e$a */
        class a implements View.OnClickListener {
            a() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AppRuntime.initX5(AbstractActivityC1852b.this.getApplication(), true, null);
                e.this.f4806a.onCallBack(1, null);
            }
        }

        /* JADX INFO: renamed from: io.dcloud.b$e$b */
        class b implements View.OnClickListener {
            b() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                e.this.f4808c.onCallBack(-1, null);
            }
        }

        e(ICallBack iCallBack, boolean z, ICallBack iCallBack2) {
            this.f4806a = iCallBack;
            this.f4807b = z;
            this.f4808c = iCallBack2;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            if (i == 0) {
                this.f4806a.onCallBack(0, null);
            } else if (i == 1) {
                if (this.f4807b) {
                    DialogC2005a dialogC2005a = new DialogC2005a(AbstractActivityC1852b.this.that);
                    dialogC2005a.m5599b(AbstractActivityC1852b.this.getContext().getString(C1853R.string.dcloud_common_tips));
                    dialogC2005a.m5596a(AbstractActivityC1852b.this.getContext().getString(C1853R.string.dcloud_x5_download_without_wifi));
                    dialogC2005a.m5600b(AbstractActivityC1852b.this.that.getString(C1853R.string.dcloud_common_allow), new a());
                    dialogC2005a.m5597a(AbstractActivityC1852b.this.that.getString(C1853R.string.dcloud_common_no_allow), new b());
                    dialogC2005a.show();
                } else {
                    this.f4808c.onCallBack(-1, null);
                }
            }
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$f */
    /* JADX INFO: loaded from: classes2.dex */
    class f implements DialogInterface.OnClickListener {
        f() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            Process.killProcess(Process.myPid());
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$h */
    /* JADX INFO: loaded from: classes2.dex */
    class h implements C2074a.b {
        h() {
        }

        @Override // io.dcloud.p036e.p040d.C2074a.b
        /* JADX INFO: renamed from: a */
        public void mo5236a(String str, boolean z) {
            DeviceInfo.oaids = str;
            C1955SP.setBundleData(AbstractActivityC1852b.this.getContext(), BaseInfo.PDR, "android_ten_ids", str);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$j */
    /* JADX INFO: loaded from: classes2.dex */
    class j extends PermissionUtil.Request {
        j() {
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            if (str.equals(Permission.READ_PHONE_STATE) && AbstractActivityC1852b.this.f4780g != null && AbstractActivityC1852b.this.f4780g.equalsIgnoreCase("ALWAYS")) {
                int i = PdrR.getInt(AbstractActivityC1852b.this, "string", "dcloud_permission_read_phone_state_message");
                AlertDialog alertDialog = AbstractActivityC1852b.this.f4782i;
                if (alertDialog == null || !alertDialog.isShowing()) {
                    AbstractActivityC1852b.this.m5136a(str, i);
                    return;
                }
                return;
            }
            if (str.equals(PermissionUtil.PMS_STORAGE)) {
                if (AbstractActivityC1852b.this.f4781h != null && AbstractActivityC1852b.this.f4781h.equals("once")) {
                    AbstractActivityC1852b.this.checkAndRequestPhoneState();
                    new Handler().postDelayed(AbstractActivityC1852b.this.f4786m, r0.f4783j);
                    return;
                }
                int i2 = PdrR.getInt(AbstractActivityC1852b.this, "string", "dcloud_permission_write_external_storage_message");
                AlertDialog alertDialog2 = AbstractActivityC1852b.this.f4782i;
                if (alertDialog2 == null || !alertDialog2.isShowing()) {
                    AbstractActivityC1852b.this.m5136a(PermissionUtil.convert2SystemPermission(str), i2);
                }
            }
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            if (str.equals(PermissionUtil.PMS_STORAGE)) {
                DeviceInfo.initPath(AbstractActivityC1852b.this.that);
                AbstractActivityC1852b.this.checkAndRequestPhoneState();
                new Handler().postDelayed(AbstractActivityC1852b.this.f4786m, r0.f4783j);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$k */
    /* JADX INFO: loaded from: classes2.dex */
    class k implements DialogInterface.OnClickListener {
        k() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            AbstractActivityC1852b.this.finish();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$l */
    /* JADX INFO: loaded from: classes2.dex */
    class l implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f4818a;

        l(String str) {
            this.f4818a = str;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            if (ActivityCompat.shouldShowRequestPermissionRationale(AbstractActivityC1852b.this, PermissionUtil.convert2SystemPermission(this.f4818a))) {
                AbstractActivityC1852b.this.m5137a(new String[]{this.f4818a});
                return;
            }
            try {
                Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
                intent.setData(Uri.fromParts("package", AbstractActivityC1852b.this.getPackageName(), null));
                int i2 = AbstractActivityC1852b.this.f4784k;
                if (!this.f4818a.equalsIgnoreCase(Permission.READ_PHONE_STATE)) {
                    i2 = AbstractActivityC1852b.this.f4785l;
                }
                AbstractActivityC1852b.this.startActivityForResult(intent, i2);
            } catch (Exception unused) {
                AbstractActivityC1852b.this.finish();
                Process.killProcess(Process.myPid());
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$m */
    /* JADX INFO: loaded from: classes2.dex */
    class m implements ICallBack {
        m() {
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            String str = BaseInfo.minUserAgentVersion;
            if (PdrUtil.isEmpty(str)) {
                str = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
            }
            WebViewFactory.resetSysWebViewState();
            WebViewFactory.resetUA();
            int i2 = WebViewFactory.verifyVersion(WebViewFactory.getWebViewUserAgentVersion(AbstractActivityC1852b.this.getContext()), str) ? 2 : 1;
            if (i == 1 && obj != null && WebViewFactory.verifyVersion(WebViewFactory.getWebViewUserAgentVersion(AbstractActivityC1852b.this.getApplication(), ((IWebViewFactory) obj).getDefWebViewUA(AbstractActivityC1852b.this.getApplication())), str)) {
                i2 = 3;
            }
            return Integer.valueOf(i2);
        }
    }

    AbstractActivityC1852b() {
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0051  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void checkAndRequestStoragePermission() {
        String[] strArr;
        if (SDK.isUniMPSDK()) {
            new Handler().postDelayed(this.f4786m, this.f4783j);
            return;
        }
        String str = this.f4781h;
        if (str == null) {
            strArr = new String[]{Permission.WRITE_EXTERNAL_STORAGE};
        } else if (str.equalsIgnoreCase("once")) {
            if (C1955SP.getBundleData(getContext(), "dcloud_phone_read_state", "isStorageRequest").equals("1")) {
                strArr = null;
            } else {
                strArr = new String[]{Permission.WRITE_EXTERNAL_STORAGE};
                C1955SP.setBundleData(getContext(), "dcloud_phone_read_state", "isStorageRequest", "1");
            }
        } else if (this.f4781h.equalsIgnoreCase("always")) {
            strArr = new String[]{Permission.WRITE_EXTERNAL_STORAGE};
        }
        if (strArr != null) {
            m5137a(strArr);
        } else {
            checkAndRequestPhoneState();
            new Handler().postDelayed(this.f4786m, this.f4783j);
        }
    }

    protected void displayBriefMemory() {
        ((ActivityManager) getSystemService("activity")).getMemoryInfo(new ActivityManager.MemoryInfo());
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.view.ContextThemeWrapper, android.content.ContextWrapper, android.content.Context
    public Resources getResources() {
        Resources resources = super.getResources();
        Configuration configuration = resources.getConfiguration();
        try {
            if (!"none".equals(BaseInfo.sFontScale)) {
                float f2 = configuration.fontScale;
                float f3 = BaseInfo.sFontScaleFloat;
                if (f2 != f3) {
                    configuration.fontScale = f3;
                }
            } else if (configuration.fontScale != 1.0f) {
                configuration.fontScale = 1.0f;
            }
        } catch (Exception unused) {
        }
        return resources;
    }

    protected void handleNewIntent(Intent intent) {
        EntryProxy entryProxy;
        setIntent(intent);
        m5129a(intent);
        StringBuilder sb = new StringBuilder("BaseActivity handleNewIntent =");
        sb.append(this.f4778e);
        sb.append(";");
        sb.append(intent.getFlags() != 274726912);
        Logger.m5244d("syncStartApp", sb.toString());
        if (intent.getFlags() != 274726912 && (entryProxy = this.f4779f) != null) {
            entryProxy.onNewIntent(this.that, intent);
        }
        if (BaseInfo.SyncDebug && Build.VERSION.SDK_INT >= 21 && intent.getBooleanExtra("debug_restart", false)) {
            EntryProxy entryProxy2 = this.f4779f;
            if (entryProxy2 == null || entryProxy2.getCoreHandler() == null) {
                intent.setFlags(335544320);
                startActivity(intent);
                Runtime.getRuntime().exit(0);
            } else {
                String stringExtra = intent.getStringExtra("appid");
                ICore coreHandler = this.f4779f.getCoreHandler();
                IMgr.MgrType mgrType = IMgr.MgrType.AppMgr;
                if (PdrUtil.isEmpty(stringExtra)) {
                    stringExtra = "snc:CID";
                }
                coreHandler.dispatchEvent(mgrType, 3, stringExtra);
            }
        }
    }

    public boolean hasAdService() {
        return true;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onActivityResult(int i2, int i3, Intent intent) {
        String str;
        AlertDialog alertDialog;
        Logger.m5244d(this.f4777d, "onActivityResult");
        PermissionUtil.onActivityResult(this.that, i2, i3, intent);
        EntryProxy entryProxy = this.f4779f;
        if (entryProxy != null) {
            entryProxy.onActivityExecute(this.that, ISysEventListener.SysEventType.onActivityResult, new Object[]{Integer.valueOf(i2), Integer.valueOf(i3), intent});
        }
        if (i2 == this.f4784k && (str = this.f4780g) != null && str.equalsIgnoreCase("always") && (alertDialog = this.f4782i) != null && !alertDialog.isShowing()) {
            m5137a(new String[]{Permission.READ_PHONE_STATE});
        }
        if (i2 == this.f4785l) {
            String str2 = this.f4781h;
            if (str2 == null || !(str2.equalsIgnoreCase("once") || this.f4781h.equalsIgnoreCase("none"))) {
                m5137a(new String[]{Permission.WRITE_EXTERNAL_STORAGE});
            }
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        EntryProxy entryProxy;
        if (!BaseInfo.USE_ACTIVITY_HANDLE_KEYEVENT) {
            super.onBackPressed();
        } else {
            if (onKeyEventExecute(ISysEventListener.SysEventType.onKeyUp, 4, null) || (entryProxy = this.f4779f) == null) {
                return;
            }
            entryProxy.destroy(this.that);
            super.onBackPressed();
        }
    }

    public void onCloseSplash() {
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        try {
            Logger.m5244d(this.f4777d, "onConfigurationChanged");
            int i2 = getResources().getConfiguration().orientation;
            EntryProxy entryProxy = this.f4779f;
            if (entryProxy != null) {
                entryProxy.onConfigurationChanged(this.that, i2);
            }
            super.onConfigurationChanged(configuration);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        PrivacyManager.getInstance().restartPrivacyDialogIfNeed(this);
    }

    @Override // io.dcloud.AbstractActivityC1854c, io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (PrivacyManager.isDebugMode()) {
            PrivacyManager.getInstance().reInit(getContext(), null);
        }
        m5144e();
        m5140c();
        String metaValue = AndroidResources.getMetaValue("DCLOUD_READ_PHONE_STATE");
        this.f4780g = metaValue;
        if (metaValue == null) {
            this.f4780g = "none";
        }
        this.f4786m = new a(bundle);
        String metaValue2 = AndroidResources.getMetaValue("DCLOUD_UNISTATISTICS");
        BaseInfo.isUniStatistics = false;
        if (!TextUtils.isEmpty(metaValue2) && Boolean.parseBoolean(metaValue2)) {
            BaseInfo.isUniStatistics = true;
        }
        if (!DCLoudApplicationImpl.self().isInit()) {
            String string = getString(C1853R.string.dcloud_Init_fail_tips);
            BaseInfo.USE_ACTIVITY_HANDLE_KEYEVENT = true;
            ErrorDialogUtil.showErrorTipsAlert(this, string, new f());
            return;
        }
        String metaValue3 = AndroidResources.getMetaValue("DCLOUD_WRITE_EXTERNAL_STORAGE");
        this.f4781h = metaValue3;
        if (metaValue3 == null) {
            this.f4781h = "none";
        }
        PrivacyManager.getInstance().showPrivacyDialog(this, new g(), false, false);
        UEH.catchUncaughtException(this.that);
        Log.d("download_manager", "BaseActivity onCreate");
        TestUtil.print(TestUtil.START_STREAM_APP, "BaseActivity onCreate");
        onRuntimePreCreate(bundle);
        onCreateSplash(this.that);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        Logger.m5244d(this.f4777d, "onCreateOptionsMenu appid=" + this.f4778e);
        EntryProxy entryProxy = this.f4779f;
        return entryProxy != null ? entryProxy.onActivityExecute(this.that, ISysEventListener.SysEventType.onCreateOptionMenu, menu) : super.onCreateOptionsMenu(menu);
    }

    public abstract Object onCreateSplash(Context context);

    @Override // io.dcloud.AbstractActivityC1854c, io.src.dcloud.adapter.DCloudBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        C2190a.m6119b("Main_App");
        Logger.m5244d(this.f4777d, "onDestroy appid=" + this.f4778e);
        EntryProxy entryProxy = this.f4779f;
        if (entryProxy != null) {
            entryProxy.onStop(this.that);
        }
        HashMap<String, BaseInfo.CmtInfo> map = BaseInfo.mLaunchers;
        if (map != null) {
            map.clear();
        }
        MessageHandler.removeCallbacksAndMessages();
        PermissionControler.clearCRequestPermissionsCache();
        C2066e.m5761a().m5765b();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i2, KeyEvent keyEvent) {
        Logger.m5247e("back", "BaseActivity onKeyDown");
        if (!BaseInfo.USE_ACTIVITY_HANDLE_KEYEVENT) {
            return super.onKeyDown(i2, keyEvent);
        }
        boolean zOnKeyEventExecute = keyEvent.getRepeatCount() == 0 ? onKeyEventExecute(ISysEventListener.SysEventType.onKeyDown, i2, keyEvent) : onKeyEventExecute(ISysEventListener.SysEventType.onKeyLongPress, i2, keyEvent);
        if (zOnKeyEventExecute && i2 == 4) {
            onBackPressed();
        }
        return zOnKeyEventExecute ? zOnKeyEventExecute : super.onKeyDown(i2, keyEvent);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public boolean onKeyEventExecute(ISysEventListener.SysEventType sysEventType, int i2, KeyEvent keyEvent) {
        EntryProxy entryProxy = this.f4779f;
        if (entryProxy != null) {
            return entryProxy.onActivityExecute(this.that, sysEventType, new Object[]{Integer.valueOf(i2), keyEvent});
        }
        return false;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyLongPress(int i2, KeyEvent keyEvent) {
        if (!BaseInfo.USE_ACTIVITY_HANDLE_KEYEVENT) {
            return super.onKeyLongPress(i2, keyEvent);
        }
        EntryProxy entryProxy = this.f4779f;
        boolean zOnActivityExecute = entryProxy != null ? entryProxy.onActivityExecute(this.that, ISysEventListener.SysEventType.onKeyLongPress, new Object[]{Integer.valueOf(i2), keyEvent}) : false;
        return zOnActivityExecute ? zOnActivityExecute : super.onKeyLongPress(i2, keyEvent);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i2, KeyEvent keyEvent) {
        EntryProxy entryProxy;
        if (!BaseInfo.USE_ACTIVITY_HANDLE_KEYEVENT) {
            return super.onKeyUp(i2, keyEvent);
        }
        Logger.m5244d(this.f4777d, "onKeyUp");
        boolean zOnActivityExecute = false;
        if (i2 != 4 && (entryProxy = this.f4779f) != null) {
            zOnActivityExecute = entryProxy.onActivityExecute(this.that, ISysEventListener.SysEventType.onKeyUp, new Object[]{Integer.valueOf(i2), keyEvent});
        }
        return zOnActivityExecute ? zOnActivityExecute : super.onKeyUp(i2, keyEvent);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onLowMemory() {
        super.onLowMemory();
        Logger.m5244d(this.f4777d, "onLowMemory");
        displayBriefMemory();
    }

    @Override // io.src.dcloud.adapter.DCloudBaseActivity
    public void onNewIntentImpl(Intent intent) {
        super.onNewIntentImpl(intent);
        Logger.m5244d("syncStartApp", "BaseActivity onNewIntent appid=" + this.f4778e);
        handleNewIntent(intent);
    }

    @Override // io.dcloud.AbstractActivityC1854c, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        Logger.m5244d(this.f4777d, "onPause appid=" + this.f4778e);
        EntryProxy entryProxy = this.f4779f;
        if (entryProxy != null) {
            entryProxy.onPause(this.that);
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i2, String[] strArr, int[] iArr) {
        PermissionUtil.onSystemPermissionsResult(this.that, i2, strArr, iArr);
        EntryProxy entryProxy = this.f4779f;
        if (entryProxy != null) {
            entryProxy.onActivityExecute(this.that, ISysEventListener.SysEventType.onRequestPermissionsResult, new Object[]{Integer.valueOf(i2), strArr, iArr});
        }
        PermissionControler.runNextRequestPermission(this, i2);
    }

    @Override // io.dcloud.AbstractActivityC1854c, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        m5129a(getIntent());
        PermissionUtil.onRequestSysPermissionResume(this.that);
        Logger.m5244d(this.f4777d, "onResume appid=" + this.f4778e);
        EntryProxy entryProxy = this.f4779f;
        if (entryProxy != null) {
            entryProxy.onResume(this.that);
        }
        if (Build.VERSION.SDK_INT < 21 || BaseInfo.mDeStatusBarBackground != -111111) {
            return;
        }
        BaseInfo.mDeStatusBarBackground = getWindow().getStatusBarColor();
    }

    protected void onRuntimeCreate(Bundle bundle) {
        Logger.m5244d(this.f4777d, "onRuntimeCreate appid=" + this.f4778e);
        EntryProxy entryProxyInit = EntryProxy.init(this.that);
        this.f4779f = entryProxyInit;
        entryProxyInit.onCreate(this.that, bundle, BaseInfo.sRuntimeMode, (IOnCreateSplashView) null);
    }

    protected void onRuntimePreCreate(Bundle bundle) {
        Log.d(this.f4777d, "onRuntimePreCreate appid=" + this.f4778e);
        this.that.getWindow().setFormat(-3);
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        if (bundle != null && getIntent() != null && getIntent().getExtras() != null) {
            bundle.putAll(getIntent().getExtras());
        }
        Logger.m5244d(this.f4777d, "onSaveInstanceState");
        EntryProxy entryProxy = this.f4779f;
        if (entryProxy != null) {
            entryProxy.onActivityExecute(this.that, ISysEventListener.SysEventType.onSaveInstanceState, new Object[]{bundle});
        }
        super.onSaveInstanceState(bundle);
    }

    public void setSecondPrivacyAlert() {
        PrivacyManager.getInstance().showPrivacyDialog(this, new i(), true, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void updateParam(String str, Object obj) {
        if ("tab_change".equals(str)) {
            Logger.m5243d("BaseActivity updateParam newintent value(appid)=" + obj);
            this.f4779f.getCoreHandler().dispatchEvent(IMgr.MgrType.AppMgr, 21, obj);
            return;
        }
        if ("closewebapp".equals(str)) {
            Logger.m5247e("IAN", "updateParam closewebapp");
            Activity activity = (Activity) obj;
            Bundle extras = activity.getIntent().getExtras();
            String string = (extras == null || !extras.containsKey("appid")) ? null : extras.getString("appid");
            if (TextUtils.isEmpty(string)) {
                string = BaseInfo.sDefaultBootApp;
            }
            if (activity instanceof IActivityHandler) {
                ((IActivityHandler) activity).closeAppStreamSplash(string);
            }
            this.f4779f.getCoreHandler().dispatchEvent(null, 0, new Object[]{activity, activity.getIntent(), string});
            Logger.m5247e("IAN", "updateParam closewebapp WEBAPP_QUIT");
        }
    }

    /* JADX INFO: renamed from: c */
    private void m5140c() {
        String metaValue = AndroidResources.getMetaValue("DClOUD_SECURITY_POLICY");
        if (TextUtils.isEmpty(metaValue) || !metaValue.equals("safe")) {
            BaseInfo.isDefense = false;
        } else {
            BaseInfo.isDefense = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public void m5142d() {
        if ((!SDK.isUniMPSDK() || TextUtils.isEmpty(SDK.customOAID)) && PdrUtil.isSupportOaid() && !AppRuntime.hasPrivacyForNotShown(this)) {
            if (PdrUtil.isEmpty(DeviceInfo.oaids) || DeviceInfo.oaids.equals(Operators.f4653OR)) {
                DeviceInfo.oaids = C1955SP.getBundleData(getContext(), BaseInfo.PDR, "android_ten_ids");
                new C2074a(new h()).m5806b(this);
            }
        }
    }

    /* JADX INFO: renamed from: e */
    private void m5144e() {
        C2066e.m5761a().m5764a(new C2067f().getPdrModuleMap());
    }

    public void checkAndRequestPhoneState() {
        String str = this.f4780g;
        if (str != null) {
            if (!str.equalsIgnoreCase("once")) {
                if (this.f4780g.equalsIgnoreCase("always")) {
                    m5137a(new String[]{Permission.READ_PHONE_STATE});
                }
            } else {
                if (C1955SP.getBundleData(getContext(), "dcloud_phone_read_state", "isshow").equals("1")) {
                    return;
                }
                C1955SP.setBundleData(getContext(), "dcloud_phone_read_state", "isshow", "1");
                m5137a(new String[]{Permission.READ_PHONE_STATE});
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.b$i */
    /* JADX INFO: loaded from: classes2.dex */
    class i implements PrivacyManager.InterfaceC1993b {
        i() {
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5234a(String str) {
            AbstractActivityC1852b.this.m5142d();
            AppRuntime.initUTS();
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
            NativeCrashManager.initNativeCrash(AbstractActivityC1852b.this);
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: b */
        public void mo5235b(AndroidPrivacyResponse androidPrivacyResponse) {
            if (!androidPrivacyResponse.disagreeMode.support) {
                AbstractActivityC1852b.this.finish();
                Process.killProcess(Process.myPid());
                return;
            }
            new Handler().postDelayed(AbstractActivityC1852b.this.f4786m, r1.f4783j);
            if (androidPrivacyResponse.disagreeMode.loadNativePlugins) {
                AppRuntime.initUniappPlugin(AbstractActivityC1852b.this.getApplication());
            }
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5232a() {
            AbstractActivityC1852b.this.m5142d();
            AbstractActivityC1852b.this.checkAndRequestStoragePermission();
            AppRuntime.initUniappPlugin(AbstractActivityC1852b.this.getApplication());
            AppRuntime.initUTS();
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
            NativeCrashManager.initNativeCrash(AbstractActivityC1852b.this);
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5233a(AndroidPrivacyResponse androidPrivacyResponse) {
            new Handler().postDelayed(AbstractActivityC1852b.this.f4786m, r1.f4783j);
            if (androidPrivacyResponse.disagreeMode.loadNativePlugins) {
                AppRuntime.initUniappPlugin(AbstractActivityC1852b.this.getApplication());
            }
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5137a(String[] strArr) {
        PermissionUtil.useSystemPermissions(this.that, strArr, new j());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5136a(String str, int i2) {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.that);
        if (i2 == 0) {
            i2 = PdrR.getInt(this, "string", IntentConst.WEBAPP_ACTIVITY_APPNAME);
        }
        AlertDialog alertDialogCreate = builder.setMessage(i2).setPositiveButton(R.string.ok, new l(str)).setNegativeButton(R.string.cancel, new k()).create();
        this.f4782i = alertDialogCreate;
        alertDialogCreate.setCanceledOnTouchOutside(false);
        this.f4782i.setCancelable(false);
        this.f4782i.show();
    }

    /* JADX INFO: renamed from: io.dcloud.b$g */
    /* JADX INFO: loaded from: classes2.dex */
    class g implements PrivacyManager.InterfaceC1993b {
        g() {
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5234a(String str) {
            AbstractActivityC1852b.this.m5142d();
            if (str.equalsIgnoreCase(AMap.CUSTOM)) {
                new Handler().postDelayed(AbstractActivityC1852b.this.f4786m, r0.f4783j);
            } else {
                AbstractActivityC1852b.this.checkAndRequestStoragePermission();
            }
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
            AppRuntime.initUTS();
            NativeCrashManager.initNativeCrash(AbstractActivityC1852b.this);
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: b */
        public void mo5235b(AndroidPrivacyResponse androidPrivacyResponse) {
            if (!TextUtils.isEmpty(androidPrivacyResponse.second.message)) {
                AbstractActivityC1852b.this.setSecondPrivacyAlert();
                return;
            }
            if (!androidPrivacyResponse.disagreeMode.support) {
                AbstractActivityC1852b.this.finish();
                Process.killProcess(Process.myPid());
                return;
            }
            new Handler().postDelayed(AbstractActivityC1852b.this.f4786m, r1.f4783j);
            if (androidPrivacyResponse.disagreeMode.loadNativePlugins) {
                AppRuntime.initUniappPlugin(AbstractActivityC1852b.this.getApplication());
            }
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5232a() {
            AbstractActivityC1852b.this.m5142d();
            AbstractActivityC1852b.this.checkAndRequestStoragePermission();
            AppRuntime.initUniappPlugin(AbstractActivityC1852b.this.getApplication());
            AppRuntime.initUTS();
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
            NativeCrashManager.initNativeCrash(AbstractActivityC1852b.this);
        }

        @Override // io.dcloud.common.p033ui.PrivacyManager.InterfaceC1993b
        /* JADX INFO: renamed from: a */
        public void mo5233a(AndroidPrivacyResponse androidPrivacyResponse) {
            new Handler().postDelayed(AbstractActivityC1852b.this.f4786m, r1.f4783j);
            if (androidPrivacyResponse.disagreeMode.loadNativePlugins) {
                AppRuntime.initUniappPlugin(AbstractActivityC1852b.this.getApplication());
            }
            CookieManager.initCookieConfig(AbstractActivityC1852b.this.getApplication());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5129a(Intent intent) {
        Bundle extras = intent.getExtras();
        if (extras == null || !extras.containsKey("appid")) {
            return;
        }
        this.f4778e = extras.getString("appid");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5135a(Runnable runnable) {
        if (PdrUtil.isEquals(BaseInfo.renderer.toLowerCase(), "native")) {
            if (runnable != null) {
                runnable.run();
                return;
            }
            return;
        }
        m mVar = new m();
        c cVar = new c(mVar, new b(), runnable);
        d dVar = new d(cVar);
        try {
            Class.forName("io.dcloud.feature.x5.X5InitImpl");
            AppRuntime.preInitX5(getApplication());
            if (!WebViewFactory.isOtherInitialised() && !WebViewFactory.isIsLoadOtherTimeOut()) {
                int iIntValue = ((Integer) mVar.onCallBack(-1, null)).intValue();
                if (iIntValue == 1) {
                    boolean z = BaseInfo.showTipsWithoutWifi;
                    boolean z2 = BaseInfo.allowDownloadWithoutWiFi;
                    if (!WebViewFactory.isOther()) {
                        AppRuntime.initX5(getApplication(), z2, new e(dVar, z, cVar));
                        return;
                    } else {
                        dVar.onCallBack(z ? 1 : 0, null);
                        return;
                    }
                }
                if (iIntValue == 2) {
                    AppRuntime.initX5(getApplication(), BaseInfo.allowDownloadWithoutWiFi, null);
                    if (runnable != null) {
                        runnable.run();
                        return;
                    }
                    return;
                }
                return;
            }
            cVar.onCallBack(-1, null);
        } catch (ClassNotFoundException unused) {
            cVar.onCallBack(-1, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public Dialog m5127a(Context context, ICallBack iCallBack) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context, C1853R.style.dialog_transparent);
        ViewGroup viewGroup = (ViewGroup) LayoutInflater.from(context).inflate(C1853R.layout.dcloud_dialog_loading, (ViewGroup) null);
        viewGroup.findViewById(C1853R.id.loading_background).setBackgroundColor(0);
        viewGroup.findViewById(C1853R.id.f4823bg).setLayoutParams(new LinearLayout.LayoutParams(DensityUtils.dp2px(context, 150.0f), -2));
        float fDp2px = DensityUtils.dp2px(context, 8.0f);
        ShapeDrawable shapeDrawable = new ShapeDrawable(new RoundRectShape(new float[]{fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px, fDp2px}, null, null));
        shapeDrawable.getPaint().setColor(-16777216);
        viewGroup.findViewById(C1853R.id.f4823bg).setBackground(shapeDrawable);
        iCallBack.onCallBack(0, (TextView) viewGroup.findViewById(C1853R.id.title));
        AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.setCanceledOnTouchOutside(false);
        alertDialogCreate.setView(viewGroup, 0, 0, 0, 0);
        return alertDialogCreate;
    }
}
