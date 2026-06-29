package com.cmic.gen.sdk.view;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Point;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.AnimationUtils;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import com.alipay.sdk.m.y.j;
import com.cmic.gen.sdk.auth.GenAuthnHelper;
import com.cmic.gen.sdk.auth.GenTokenListener;
import com.cmic.gen.sdk.e.h;
import com.cmic.gen.sdk.e.n;
import com.cmic.gen.sdk.e.q;
import com.cmic.gen.sdk.view.b;
import com.taobao.weex.common.WXModule;
import com.taobao.weex.performance.WXInstanceApm;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class GenLoginAuthActivity extends Activity implements View.OnClickListener {
    protected static final String a = "GenLoginAuthActivity";
    private ArrayList<String> B;
    private GenAuthThemeConfig C;
    private int D;
    private int E;
    private boolean F;
    private AlertDialog G;
    private Dialog H;
    private Handler b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f404c;
    private RelativeLayout d;
    private d e;
    private d f;
    private d g;
    private d h;
    private d i;
    private ArrayList<d> j;
    private ArrayList<String> k;
    private String[] l;
    private com.cmic.gen.sdk.a m;
    private com.cmic.gen.sdk.auth.a n;
    private CheckBox p;
    private RelativeLayout q;
    private RelativeLayout r;
    private GenTokenListener v;
    private RelativeLayout x;
    private String y;
    private String z;
    private String o = "";
    private long s = 0;
    private int t = 0;
    private a u = null;
    private boolean w = true;
    private String A = "";

    private static class a extends Handler {
        WeakReference<GenLoginAuthActivity> a;

        a(GenLoginAuthActivity genLoginAuthActivity) {
            this.a = new WeakReference<>(genLoginAuthActivity);
        }

        private void a(Message message) {
            GenLoginAuthActivity genLoginAuthActivity = this.a.get();
            if (genLoginAuthActivity == null || message.what != 1) {
                return;
            }
            genLoginAuthActivity.d();
            genLoginAuthActivity.l();
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            try {
                a(message);
            } catch (Exception e) {
                com.cmic.gen.sdk.d.c.b.add(e);
                e.printStackTrace();
            }
        }
    }

    private static class b extends n.a {
        WeakReference<GenLoginAuthActivity> a;
        WeakReference<c> b;

        protected b(GenLoginAuthActivity genLoginAuthActivity, c cVar) {
            this.a = new WeakReference<>(genLoginAuthActivity);
            this.b = new WeakReference<>(cVar);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean b() {
            c cVar = this.b.get();
            if (this.a.get() == null || cVar == null) {
                return false;
            }
            return cVar.a(false);
        }

        @Override // com.cmic.gen.sdk.e.n.a
        protected void a() {
            final GenLoginAuthActivity genLoginAuthActivity = this.a.get();
            genLoginAuthActivity.m.a("logintype", 1);
            h.a(true, false);
            genLoginAuthActivity.n.b(genLoginAuthActivity.m, new com.cmic.gen.sdk.auth.b() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.b.1
                @Override // com.cmic.gen.sdk.auth.b
                public void a(String str, String str2, com.cmic.gen.sdk.a aVar, JSONObject jSONObject) {
                    if (b.this.b()) {
                        long jB = aVar.b("loginTime", 0L);
                        String strB = aVar.b("phonescrip");
                        if (jB != 0) {
                            aVar.a("loginTime", System.currentTimeMillis() - jB);
                        }
                        if (!"103000".equals(str) || TextUtils.isEmpty(strB)) {
                            genLoginAuthActivity.w = false;
                            com.cmic.gen.sdk.d.a.a("authClickFailed");
                        } else {
                            com.cmic.gen.sdk.d.a.a("authClickSuccess");
                            genLoginAuthActivity.w = true;
                        }
                        genLoginAuthActivity.a(str, str2, aVar, jSONObject);
                        try {
                            Thread.sleep(1000L);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                        genLoginAuthActivity.u.sendEmptyMessage(1);
                    }
                }
            });
        }
    }

    private class c implements Runnable {
        private com.cmic.gen.sdk.a b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f405c;

        c(com.cmic.gen.sdk.a aVar) {
            this.b = aVar;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized boolean a(boolean z) {
            boolean z2;
            z2 = this.f405c;
            this.f405c = z;
            return !z2;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (a(true)) {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put(WXModule.RESULT_CODE, "102507");
                    jSONObject.put("resultString", "请求超时");
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                GenLoginAuthActivity.this.w = false;
                com.cmic.gen.sdk.d.a.a("authClickFailed");
                GenLoginAuthActivity.this.u.sendEmptyMessage(1);
                long jB = this.b.b("loginTime", 0L);
                if (jB != 0) {
                    this.b.a("loginTime", System.currentTimeMillis() - jB);
                }
                GenLoginAuthActivity.this.a("102507", "请求超时", this.b, jSONObject);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, String str2, com.cmic.gen.sdk.a aVar, JSONObject jSONObject) {
        try {
            if (this.b == null) {
                this.b = new Handler(getMainLooper());
                this.u = new a(this);
            }
            this.b.removeCallbacksAndMessages(null);
            if ("103000".equals(str)) {
                if (GenAuthnHelper.getInstance((Context) this) == null || com.cmic.gen.sdk.e.e.c(aVar.b("traceId")) == null) {
                    return;
                } else {
                    aVar.a("keepListener", true);
                }
            } else {
                if ("200020".equals(str)) {
                    if (GenAuthnHelper.getInstance((Context) this) != null) {
                        if (com.cmic.gen.sdk.e.e.c(aVar.b("traceId")) != null) {
                            GenAuthnHelper.getInstance((Context) this).callBackResult(str, str2, aVar, jSONObject);
                        }
                        a();
                        return;
                    }
                    return;
                }
                aVar.a("keepListener", true);
            }
            GenAuthnHelper.getInstance((Context) this).callBackResult(str, str2, aVar, jSONObject);
        } catch (Exception e) {
            com.cmic.gen.sdk.e.c.a(a, "CallbackResult:未知错误");
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z) {
        try {
            com.cmic.gen.sdk.d.a.a("authPageOut");
            a("200020", "登录页面关闭", this.m, null);
        } catch (Exception e) {
            com.cmic.gen.sdk.d.c.b.add(e);
            e.printStackTrace();
        }
    }

    private void e() {
        String str;
        String str2;
        com.cmic.gen.sdk.a aVarD = com.cmic.gen.sdk.e.e.d(getIntent().getStringExtra("traceId"));
        this.m = aVarD;
        if (aVarD == null) {
            this.m = new com.cmic.gen.sdk.a(0);
        }
        this.v = com.cmic.gen.sdk.e.e.c(this.m.b("traceId", ""));
        getWindowManager().getDefaultDisplay().getMetrics(new DisplayMetrics());
        this.b = new Handler(getMainLooper());
        this.u = new a(this);
        this.o = this.m.b("securityphone");
        String str3 = a;
        com.cmic.gen.sdk.e.c.b(str3, "mSecurityPhone value is " + this.o);
        String strB = this.m.b("operatortype", "");
        com.cmic.gen.sdk.e.c.b(str3, "operator value is " + strB);
        if (this.C.getAppLanguageType() == 1) {
            this.l = com.cmic.gen.sdk.c.b;
            str = com.cmic.gen.sdk.c.e[1];
        } else if (this.C.getAppLanguageType() == 2) {
            this.l = com.cmic.gen.sdk.c.f380c;
            str = com.cmic.gen.sdk.c.e[2];
        } else {
            this.l = com.cmic.gen.sdk.c.a;
            str = com.cmic.gen.sdk.c.e[0];
        }
        this.A = str;
        if (strB.equals("1")) {
            this.y = this.l[0];
            str2 = "https://wap.cmpassport.com/resources/html/contract.html";
        } else if (strB.equals("3")) {
            this.y = this.l[1];
            str2 = "https://e.189.cn/sdk/agreement/detail.do?hidetop=true";
        } else {
            this.y = this.l[2];
            str2 = "https://opencloud.wostore.cn/authz/resource/html/disclaimer.html?fromsdk=true";
        }
        d dVar = new d(this.f404c, R.style.Theme.Translucent.NoTitleBar, this.y, str2);
        this.e = dVar;
        dVar.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.1
            @Override // android.content.DialogInterface.OnKeyListener
            public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                if (i == 4 && keyEvent.getAction() == 1 && keyEvent.getRepeatCount() == 0) {
                    GenLoginAuthActivity.this.e.b();
                }
                return true;
            }
        });
        this.j = new ArrayList<>();
        this.k = new ArrayList<>();
        if (!TextUtils.isEmpty(this.C.getClauseUrl())) {
            d dVar2 = new d(this.f404c, R.style.Theme.Translucent.NoTitleBar, this.C.getClauseName(), this.C.getClauseUrl());
            this.f = dVar2;
            dVar2.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.4
                @Override // android.content.DialogInterface.OnKeyListener
                public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                    if (i == 4 && keyEvent.getAction() == 1 && keyEvent.getRepeatCount() == 0) {
                        GenLoginAuthActivity.this.f.b();
                    }
                    return true;
                }
            });
            this.j.add(this.f);
            this.k.add(this.C.getClauseName());
        }
        if (!TextUtils.isEmpty(this.C.getClauseUrl2())) {
            d dVar3 = new d(this.f404c, R.style.Theme.Translucent.NoTitleBar, this.C.getClauseName2(), this.C.getClauseUrl2());
            this.g = dVar3;
            dVar3.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.5
                @Override // android.content.DialogInterface.OnKeyListener
                public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                    if (i == 4 && keyEvent.getAction() == 1 && keyEvent.getRepeatCount() == 0) {
                        GenLoginAuthActivity.this.g.b();
                    }
                    return true;
                }
            });
            this.j.add(this.g);
            this.k.add(this.C.getClauseName2());
        }
        if (!TextUtils.isEmpty(this.C.getClauseUrl3())) {
            d dVar4 = new d(this.f404c, R.style.Theme.Translucent.NoTitleBar, this.C.getClauseName3(), this.C.getClauseUrl3());
            this.h = dVar4;
            dVar4.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.6
                @Override // android.content.DialogInterface.OnKeyListener
                public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                    if (i == 4 && keyEvent.getAction() == 1 && keyEvent.getRepeatCount() == 0) {
                        GenLoginAuthActivity.this.h.b();
                    }
                    return true;
                }
            });
            this.j.add(this.h);
            this.k.add(this.C.getClauseName3());
        }
        if (!TextUtils.isEmpty(this.C.getClauseUrl4())) {
            d dVar5 = new d(this.f404c, R.style.Theme.Translucent.NoTitleBar, this.C.getClauseName4(), this.C.getClauseUrl4());
            this.i = dVar5;
            dVar5.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.7
                @Override // android.content.DialogInterface.OnKeyListener
                public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                    if (i == 4 && keyEvent.getAction() == 1 && keyEvent.getRepeatCount() == 0) {
                        GenLoginAuthActivity.this.i.b();
                    }
                    return true;
                }
            });
            this.j.add(this.i);
            this.k.add(this.C.getClauseName4());
        }
        k();
        if (this.C.isPrivacyBookSymbol()) {
            for (int i = 0; i < this.k.size(); i++) {
                String str4 = String.format("《%s》", this.k.get(i));
                this.z = this.z.replaceFirst(this.k.get(i), str4);
                this.k.set(i, str4);
            }
        }
        com.cmic.gen.sdk.view.b.a().a(new b.a() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.8
            @Override // com.cmic.gen.sdk.view.b.a
            public void a() {
                GenLoginAuthActivity.this.b.removeCallbacksAndMessages(null);
                if (GenLoginAuthActivity.this.e != null && GenLoginAuthActivity.this.e.isShowing()) {
                    GenLoginAuthActivity.this.e.dismiss();
                }
                if (GenLoginAuthActivity.this.f != null && GenLoginAuthActivity.this.f.isShowing()) {
                    GenLoginAuthActivity.this.f.dismiss();
                }
                GenLoginAuthActivity.this.a(true);
            }
        });
    }

    private void f() {
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.r.getLayoutParams();
        if (this.C.getNumFieldOffsetY() > 0 || this.C.getNumFieldOffsetY_B() < 0) {
            int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
            this.r.measure(iMakeMeasureSpec, iMakeMeasureSpec);
            String str = a;
            com.cmic.gen.sdk.e.c.b(str, "mPhoneLayout.getMeasuredHeight()=" + this.r.getMeasuredHeight());
            if (this.C.getNumFieldOffsetY() <= 0 || (this.D - this.r.getMeasuredHeight()) - e.a(this.f404c, this.C.getNumFieldOffsetY()) <= 0) {
                layoutParams.addRule(12, -1);
            } else {
                com.cmic.gen.sdk.e.c.b(str, "numberField_top");
                layoutParams.addRule(10, -1);
                layoutParams.setMargins(0, e.a(this.f404c, this.C.getNumFieldOffsetY()), 0, 0);
            }
        } else if (this.C.getNumFieldOffsetY_B() <= 0 || (this.D - this.r.getMeasuredHeight()) - e.a(this.f404c, this.C.getNumFieldOffsetY_B()) <= 0) {
            layoutParams.addRule(10, -1);
        } else {
            com.cmic.gen.sdk.e.c.b(a, "numberField_bottom");
            layoutParams.addRule(12, -1);
            layoutParams.setMargins(0, 0, 0, e.a(this.f404c, this.C.getNumFieldOffsetY_B()));
        }
        this.r.setLayoutParams(layoutParams);
        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.d.getLayoutParams();
        int iMax = Math.max(this.C.getLogBtnMarginLeft(), 0);
        int iMax2 = Math.max(this.C.getLogBtnMarginRight(), 0);
        if (this.C.getLogBtnOffsetY() > 0 || this.C.getLogBtnOffsetY_B() < 0) {
            if (this.C.getLogBtnOffsetY() <= 0 || this.D - e.a(this.f404c, this.C.getLogBtnHeight() + this.C.getLogBtnOffsetY()) <= 0) {
                layoutParams2.addRule(12, -1);
                layoutParams2.setMargins(e.a(this.f404c, iMax), 0, e.a(this.f404c, iMax2), 0);
            } else {
                com.cmic.gen.sdk.e.c.b(a, "logBtn_top");
                layoutParams2.addRule(10, -1);
                layoutParams2.setMargins(e.a(this.f404c, iMax), e.a(this.f404c, this.C.getLogBtnOffsetY()), e.a(this.f404c, iMax2), 0);
            }
        } else if (this.C.getLogBtnOffsetY_B() <= 0 || this.D - e.a(this.f404c, this.C.getLogBtnHeight() + this.C.getLogBtnOffsetY_B()) <= 0) {
            layoutParams2.addRule(10, -1);
            layoutParams2.setMargins(e.a(this.f404c, iMax), 0, e.a(this.f404c, iMax2), 0);
        } else {
            com.cmic.gen.sdk.e.c.b(a, "logBtn_bottom");
            layoutParams2.addRule(12, -1);
            layoutParams2.setMargins(e.a(this.f404c, iMax), 0, e.a(this.f404c, iMax2), e.a(this.f404c, this.C.getLogBtnOffsetY_B()));
        }
        this.d.setLayoutParams(layoutParams2);
        RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) this.q.getLayoutParams();
        int privacyMarginLeft = this.C.getPrivacyMarginLeft() >= 0 ? this.C.getCheckedImgWidth() > 30 ? this.C.getPrivacyMarginLeft() : this.C.getPrivacyMarginLeft() - (30 - this.C.getCheckedImgWidth()) : this.C.getCheckedImgWidth() > 30 ? 0 : -(30 - this.C.getCheckedImgWidth());
        int iMax3 = Math.max(this.C.getPrivacyMarginRight(), 0);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(0, 0);
        this.q.measure(iMakeMeasureSpec2, iMakeMeasureSpec2);
        if (this.C.getPrivacyOffsetY() > 0 || this.C.getPrivacyOffsetY_B() < 0) {
            if (this.C.getPrivacyOffsetY() <= 0 || (this.D - this.q.getMeasuredHeight()) - e.a(this.f404c, this.C.getPrivacyOffsetY()) <= 0) {
                com.cmic.gen.sdk.e.c.b(a, "privacy_bottom=" + privacyMarginLeft);
                layoutParams3.addRule(12, -1);
                layoutParams3.setMargins(e.a(this.f404c, (float) privacyMarginLeft), 0, e.a(this.f404c, (float) iMax3), 0);
            } else {
                com.cmic.gen.sdk.e.c.b(a, "privacy_top = " + this.q.getMeasuredHeight());
                layoutParams3.addRule(10, -1);
                layoutParams3.setMargins(e.a(this.f404c, (float) privacyMarginLeft), e.a(this.f404c, (float) this.C.getPrivacyOffsetY()), e.a(this.f404c, (float) iMax3), 0);
            }
        } else if (this.C.getPrivacyOffsetY_B() <= 0 || (this.D - this.q.getMeasuredHeight()) - e.a(this.f404c, this.C.getPrivacyOffsetY_B()) <= 0) {
            layoutParams3.addRule(10, -1);
            layoutParams3.setMargins(e.a(this.f404c, privacyMarginLeft), 0, e.a(this.f404c, iMax3), 0);
            com.cmic.gen.sdk.e.c.b(a, "privacy_top");
        } else {
            com.cmic.gen.sdk.e.c.b(a, "privacy_bottom=" + this.q.getMeasuredHeight());
            layoutParams3.addRule(12, -1);
            layoutParams3.setMargins(e.a(this.f404c, (float) privacyMarginLeft), 0, e.a(this.f404c, (float) iMax3), e.a(this.f404c, (float) this.C.getPrivacyOffsetY_B()));
        }
        this.q.setLayoutParams(layoutParams3);
    }

    private void g() {
        getWindow().addFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
        getWindow().addFlags(134217728);
        if (this.C.getStatusBarColor() != 0) {
            getWindow().addFlags(Integer.MIN_VALUE);
            getWindow().clearFlags(AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL);
            getWindow().setStatusBarColor(this.C.getStatusBarColor());
            getWindow().setNavigationBarColor(this.C.getStatusBarColor());
        }
        if (Build.VERSION.SDK_INT >= 23) {
            if (this.C.isLightColor()) {
                getWindow().getDecorView().setSystemUiVisibility(8192);
            } else {
                getWindow().getDecorView().setSystemUiVisibility(0);
            }
        }
        RelativeLayout relativeLayout = new RelativeLayout(this);
        relativeLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        View contentView = this.C.getContentView();
        if (contentView != null) {
            ViewParent parent = contentView.getParent();
            if (parent != null) {
                ((ViewGroup) parent).removeView(contentView);
            }
            relativeLayout.addView(contentView);
        } else if (this.C.getLayoutResID() != -1) {
            getLayoutInflater().inflate(this.C.getLayoutResID(), relativeLayout);
        }
        setContentView(relativeLayout);
        int requestedOrientation = getRequestedOrientation();
        this.D = e.b(this.f404c);
        int iA = e.a(this.f404c);
        this.E = iA;
        boolean z = true;
        if ((requestedOrientation == 1 && iA > this.D) || (requestedOrientation == 0 && iA < this.D)) {
            this.E = this.D;
            this.D = iA;
        }
        com.cmic.gen.sdk.e.c.b(a, "orientation = " + requestedOrientation + "--screenWidth = " + this.E + "--screenHeight = " + this.D);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        if (this.C.getWindowWidth() != 0) {
            getWindow().getWindowManager().getDefaultDisplay().getMetrics(new DisplayMetrics());
            getWindowManager().getDefaultDisplay().getSize(new Point());
            attributes.width = e.a(this.f404c, this.C.getWindowWidth());
            attributes.height = e.a(this.f404c, this.C.getWindowHeight());
            this.E = attributes.width;
            this.D = attributes.height;
            attributes.x = e.a(this.f404c, this.C.getWindowX());
            if (this.C.getWindowBottom() == 1) {
                getWindow().setGravity(80);
            } else {
                attributes.y = e.a(this.f404c, this.C.getWindowY());
            }
            getWindow().setAttributes(attributes);
        }
        relativeLayout.setFitsSystemWindows(this.C.isFitsSystemWindows());
        relativeLayout.setClipToPadding(true);
        try {
            h();
            relativeLayout.addView(this.r);
            relativeLayout.addView(i());
            relativeLayout.addView(j());
            f();
            this.d.setOnClickListener(this);
            this.x.setOnClickListener(this);
            this.p.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.9
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                    CheckBox checkBox;
                    GenLoginAuthActivity genLoginAuthActivity;
                    String str;
                    if (GenLoginAuthActivity.this.C.getGenCheckedChangeListener() != null) {
                        GenLoginAuthActivity.this.C.getGenCheckedChangeListener().onCheckedChanged(z2);
                    }
                    boolean z3 = true;
                    if (z2) {
                        GenLoginAuthActivity.this.d.setEnabled(true);
                        try {
                            CheckBox checkBox2 = GenLoginAuthActivity.this.p;
                            GenLoginAuthActivity genLoginAuthActivity2 = GenLoginAuthActivity.this;
                            checkBox2.setBackgroundResource(com.cmic.gen.sdk.view.c.b(genLoginAuthActivity2, genLoginAuthActivity2.C.getCheckedImgPath()));
                            return;
                        } catch (Exception unused) {
                            checkBox = GenLoginAuthActivity.this.p;
                            genLoginAuthActivity = GenLoginAuthActivity.this;
                            str = "umcsdk_check_image";
                        }
                    } else {
                        RelativeLayout relativeLayout2 = GenLoginAuthActivity.this.d;
                        if (GenLoginAuthActivity.this.C.getGenCheckBoxListener() == null && TextUtils.isEmpty(GenLoginAuthActivity.this.C.getCheckTipText())) {
                            z3 = false;
                        }
                        relativeLayout2.setEnabled(z3);
                        try {
                            CheckBox checkBox3 = GenLoginAuthActivity.this.p;
                            GenLoginAuthActivity genLoginAuthActivity3 = GenLoginAuthActivity.this;
                            checkBox3.setBackgroundResource(com.cmic.gen.sdk.view.c.b(genLoginAuthActivity3, genLoginAuthActivity3.C.getUncheckedImgPath()));
                            return;
                        } catch (Exception unused2) {
                            checkBox = GenLoginAuthActivity.this.p;
                            genLoginAuthActivity = GenLoginAuthActivity.this;
                            str = "umcsdk_uncheck_image";
                        }
                    }
                    checkBox.setBackgroundResource(com.cmic.gen.sdk.view.c.b(genLoginAuthActivity, str));
                }
            });
            l();
            try {
                if (this.C.isPrivacyState()) {
                    this.p.setChecked(true);
                    this.p.setBackgroundResource(com.cmic.gen.sdk.view.c.b(this, this.C.getCheckedImgPath()));
                    this.d.setEnabled(true);
                    return;
                }
                this.p.setChecked(false);
                RelativeLayout relativeLayout2 = this.d;
                if (this.C.getGenCheckBoxListener() == null && TextUtils.isEmpty(this.C.getCheckTipText())) {
                    z = false;
                }
                relativeLayout2.setEnabled(z);
                this.p.setBackgroundResource(com.cmic.gen.sdk.view.c.b(this, this.C.getUncheckedImgPath()));
            } catch (Exception unused) {
                this.p.setChecked(false);
            }
        } catch (Exception e) {
            com.cmic.gen.sdk.d.c.b.add(e);
            e.printStackTrace();
            com.cmic.gen.sdk.e.c.a(a, e.toString());
            a("200040", "UI资源加载异常", this.m, null);
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(14:0|2|(1:4)(11:(2:7|(1:9)(1:10))|11|24|12|15|(1:17)|18|26|19|22|23)|5|11|24|12|15|(0)|18|26|19|22|23) */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0069, code lost:
    
        r0.setTextSize(2, 18.0f);
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0094, code lost:
    
        r0.setTextColor(-13421773);
     */
    /* JADX WARN: Removed duplicated region for block: B:17:0x007b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void h() {
        /*
            r6 = this;
            android.widget.RelativeLayout r0 = new android.widget.RelativeLayout
            r0.<init>(r6)
            r6.r = r0
            r1 = 13107(0x3333, float:1.8367E-41)
            r0.setId(r1)
            android.widget.RelativeLayout$LayoutParams r0 = new android.widget.RelativeLayout$LayoutParams
            r1 = -1
            r2 = -2
            r0.<init>(r1, r2)
            android.widget.RelativeLayout r1 = r6.r
            r1.setLayoutParams(r0)
            android.widget.TextView r0 = new android.widget.TextView
            r0.<init>(r6)
            android.widget.RelativeLayout$LayoutParams r1 = new android.widget.RelativeLayout$LayoutParams
            r1.<init>(r2, r2)
            r2 = 15
            r0.setGravity(r2)
            com.cmic.gen.sdk.view.GenAuthThemeConfig r2 = r6.C
            int r2 = r2.getNumberOffsetX()
            r3 = 0
            if (r2 != 0) goto L36
            r2 = 13
        L32:
            r1.addRule(r2)
            goto L5d
        L36:
            if (r2 <= 0) goto L5d
            int r4 = r6.E
            int r5 = r0.getWidth()
            int r4 = r4 - r5
            android.content.Context r5 = r6.f404c
            float r2 = (float) r2
            int r5 = com.cmic.gen.sdk.view.e.a(r5, r2)
            int r4 = r4 - r5
            if (r4 <= 0) goto L53
            android.content.Context r4 = r6.f404c
            int r2 = com.cmic.gen.sdk.view.e.a(r4, r2)
            r1.setMargins(r2, r3, r3, r3)
            goto L5d
        L53:
            java.lang.String r2 = com.cmic.gen.sdk.view.GenLoginAuthActivity.a
            java.lang.String r4 = "RelativeLayout.ALIGN_PARENT_RIGHT"
            com.cmic.gen.sdk.e.c.b(r2, r4)
            r2 = 11
            goto L32
        L5d:
            r2 = 2
            com.cmic.gen.sdk.view.GenAuthThemeConfig r4 = r6.C     // Catch: java.lang.Exception -> L69
            int r4 = r4.getNumberSize()     // Catch: java.lang.Exception -> L69
            float r4 = (float) r4     // Catch: java.lang.Exception -> L69
            r0.setTextSize(r2, r4)     // Catch: java.lang.Exception -> L69
            goto L6e
        L69:
            r4 = 1099956224(0x41900000, float:18.0)
            r0.setTextSize(r2, r4)
        L6e:
            java.lang.String r2 = r6.o
            r0.setText(r2)
            com.cmic.gen.sdk.view.GenAuthThemeConfig r2 = r6.C
            boolean r2 = r2.isNumberBold()
            if (r2 == 0) goto L80
            android.graphics.Typeface r2 = android.graphics.Typeface.DEFAULT_BOLD
            r0.setTypeface(r2)
        L80:
            r2 = 30583(0x7777, float:4.2856E-41)
            r0.setId(r2)
            android.widget.RelativeLayout r2 = r6.r
            r2.addView(r0, r1)
            com.cmic.gen.sdk.view.GenAuthThemeConfig r1 = r6.C     // Catch: java.lang.Exception -> L94
            int r1 = r1.getNumberColor()     // Catch: java.lang.Exception -> L94
            r0.setTextColor(r1)     // Catch: java.lang.Exception -> L94
            goto L9a
        L94:
            r1 = -13421773(0xffffffffff333333, float:-2.3819765E38)
            r0.setTextColor(r1)
        L9a:
            int r0 = android.view.View.MeasureSpec.makeMeasureSpec(r3, r3)
            android.widget.RelativeLayout r1 = r6.r
            r1.measure(r0, r0)
            java.lang.String r0 = com.cmic.gen.sdk.view.GenLoginAuthActivity.a
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            java.lang.String r2 = "mPhoneLayout.getMeasuredHeight()="
            r1.<init>(r2)
            android.widget.RelativeLayout r2 = r6.r
            int r2 = r2.getMeasuredHeight()
            r1.append(r2)
            java.lang.String r1 = r1.toString()
            com.cmic.gen.sdk.e.c.b(r0, r1)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.cmic.gen.sdk.view.GenLoginAuthActivity.h():void");
    }

    private RelativeLayout i() {
        RelativeLayout relativeLayout = new RelativeLayout(this);
        this.d = relativeLayout;
        relativeLayout.setId(17476);
        this.d.setLayoutParams(new RelativeLayout.LayoutParams(e.a(this.f404c, this.C.getLogBtnWidth()), e.a(this.f404c, this.C.getLogBtnHeight())));
        TextView textView = new TextView(this);
        textView.setTextSize(2, this.C.getLogBtnTextSize());
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(13);
        textView.setLayoutParams(layoutParams);
        if (this.C.isLogBtnTextBold()) {
            textView.setTypeface(Typeface.DEFAULT_BOLD);
        }
        this.d.addView(textView);
        textView.setText(this.C.getLogBtnText());
        try {
            textView.setTextColor(this.C.getLogBtnTextColor());
        } catch (Exception unused) {
            textView.setTextColor(-1);
        }
        try {
            this.d.setBackgroundResource(com.cmic.gen.sdk.view.c.b(this.f404c, this.C.getLogBtnBackgroundPath()));
        } catch (Exception e) {
            e.printStackTrace();
            this.d.setBackgroundResource(com.cmic.gen.sdk.view.c.b(this.f404c, "umcsdk_login_btn_bg"));
        }
        return this.d;
    }

    private RelativeLayout j() {
        RelativeLayout relativeLayout = new RelativeLayout(this);
        this.q = relativeLayout;
        relativeLayout.setHorizontalGravity(1);
        this.q.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        int checkedImgWidth = this.C.getCheckedImgWidth();
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(e.a(this.f404c, Math.max(checkedImgWidth, 30)), e.a(this.f404c, Math.max(this.C.getCheckedImgHeight(), 30)));
        if (this.C.getCheckBoxLocation() == 1) {
            layoutParams.addRule(15, -1);
        }
        RelativeLayout relativeLayout2 = new RelativeLayout(this);
        this.x = relativeLayout2;
        relativeLayout2.setId(34952);
        this.x.setLayoutParams(layoutParams);
        CheckBox checkBox = new CheckBox(this);
        this.p = checkBox;
        checkBox.setChecked(false);
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(e.a(this.f404c, this.C.getCheckedImgWidth()), e.a(this.f404c, this.C.getCheckedImgHeight()));
        layoutParams2.setMargins(e.a(this.f404c, checkedImgWidth > 30 ? 0.0f : 30 - checkedImgWidth), 0, 0, 0);
        layoutParams2.addRule(11, -1);
        if (this.C.getCheckBoxLocation() == 1) {
            layoutParams2.addRule(15, -1);
        }
        this.p.setLayoutParams(layoutParams2);
        this.x.addView(this.p);
        this.q.addView(this.x);
        TextView textView = new TextView(this);
        textView.setTextSize(2, this.C.getPrivacyTextSize());
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams3.setMargins(e.a(this.f404c, 5.0f), 0, 0, e.a(this.f404c, 5.0f));
        layoutParams3.addRule(1, 34952);
        textView.setLayoutParams(layoutParams3);
        this.q.addView(textView);
        textView.setTextColor(this.C.getClauseBaseColor());
        textView.setText(e.a(this, this.z, this.y, this.e, this.j, this.k));
        textView.setLineSpacing(8.0f, 1.0f);
        textView.setIncludeFontPadding(false);
        if (this.C.isPrivacyTextBold()) {
            textView.setTypeface(Typeface.DEFAULT_BOLD);
        }
        if (this.C.isPrivacyTextGravityCenter()) {
            textView.setGravity(17);
        }
        textView.setHighlightColor(getResources().getColor(R.color.transparent));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        this.p.setButtonDrawable(new ColorDrawable());
        try {
            this.p.setBackgroundResource(com.cmic.gen.sdk.view.c.b(this, this.C.getUncheckedImgPath()));
        } catch (Exception unused) {
            this.p.setBackgroundResource(com.cmic.gen.sdk.view.c.b(this, "umcsdk_uncheck_image"));
        }
        return this.q;
    }

    private String k() {
        this.z = this.C.getPrivacy();
        if (this.C.isPrivacyBookSymbol()) {
            this.y = String.format("《%s》", this.y);
        }
        if (this.z.contains(GenAuthThemeConfig.PLACEHOLDER)) {
            this.z = this.z.replace(GenAuthThemeConfig.PLACEHOLDER, this.y);
        }
        return this.z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l() {
        this.d.setClickable(true);
        this.p.setClickable(true);
    }

    private void m() {
        this.d.setClickable(false);
        this.p.setClickable(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void n() {
        try {
            if (this.t >= 5) {
                Toast.makeText(this.f404c, "网络不稳定,请返回重试其他登录方式", 1).show();
                this.d.setClickable(true);
                return;
            }
            StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
            StringBuilder sb = new StringBuilder();
            for (StackTraceElement stackTraceElement : stackTrace) {
                com.cmic.gen.sdk.e.c.a("stack", stackTraceElement.getClassName());
                String className = stackTraceElement.getClassName();
                if (!TextUtils.isEmpty(className) && className.contains("com.cmic.gen.sdk.activity") && !sb.toString().contains(className)) {
                    sb.append(className);
                    sb.append(j.b);
                }
            }
            this.m.a("loginTime", System.currentTimeMillis());
            String strB = this.m.b("traceId", "");
            if (!TextUtils.isEmpty(strB) && com.cmic.gen.sdk.e.e.a(strB)) {
                String strC = q.c();
                this.m.a("traceId", strC);
                com.cmic.gen.sdk.e.e.a(strC, this.v);
            }
            c();
            m();
            c cVar = new c(this.m);
            this.b.postDelayed(cVar, GenAuthnHelper.getInstance((Context) this).getOverTime());
            n.a(new b(this, cVar));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void a() {
        this.b.removeCallbacksAndMessages(null);
        d dVar = this.e;
        if (dVar != null && dVar.isShowing()) {
            this.e.dismiss();
        }
        d dVar2 = this.f;
        if (dVar2 != null && dVar2.isShowing()) {
            this.f.dismiss();
        }
        d();
        this.H = null;
        RelativeLayout relativeLayout = this.q;
        if (relativeLayout != null) {
            relativeLayout.clearAnimation();
        }
        com.cmic.gen.sdk.view.b.a().a = 0;
        finish();
        if (this.C.getAuthPageActOut() == null || this.C.getActivityIn() == null) {
            return;
        }
        overridePendingTransition(com.cmic.gen.sdk.view.c.c(this, this.C.getActivityIn()), com.cmic.gen.sdk.view.c.c(this, this.C.getAuthPageActOut()));
    }

    public void b() {
        AlertDialog alertDialog = this.G;
        if (alertDialog != null) {
            alertDialog.show();
            return;
        }
        Point pointC = e.c(this.f404c);
        boolean z = pointC.x < pointC.y;
        int iA = e.a(this.f404c, 15.0f);
        int iA2 = e.a(this.f404c, 23.0f);
        e.a(this.f404c, 20.0f);
        int iA3 = e.a(this.f404c, 30.0f);
        int iA4 = e.a(this.f404c, 38.0f);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        this.G = alertDialogCreate;
        alertDialogCreate.setCancelable(false);
        this.G.setCanceledOnTouchOutside(false);
        this.G.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.10
            @Override // android.content.DialogInterface.OnKeyListener
            public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                return i == 4;
            }
        });
        LinearLayout linearLayout = new LinearLayout(this.G.getContext());
        float[] fArr = {0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 23.0f, 23.0f};
        float[] fArr2 = {0.0f, 0.0f, 0.0f, 0.0f, 23.0f, 23.0f, 0.0f, 0.0f};
        linearLayout.setBackground(e.a(-1, -1, 0, new float[]{23.0f, 23.0f, 23.0f, 23.0f, 23.0f, 23.0f, 23.0f, 23.0f}));
        linearLayout.setOrientation(1);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        TextView textView = new TextView(this.G.getContext());
        textView.setGravity(1);
        textView.setTextSize(15.0f);
        textView.setIncludeFontPadding(false);
        textView.setTextColor(this.C.getClauseBaseColor());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        if (z) {
            iA2 = iA;
        }
        layoutParams.setMargins(iA2, iA4, iA2, iA3);
        this.B = new ArrayList<>();
        int iIndexOf = this.z.indexOf(this.y);
        int iIndexOf2 = 0;
        for (int i = 0; i < this.k.size(); i++) {
            String str = this.k.get(i);
            iIndexOf2 = this.z.indexOf(str, iIndexOf2);
            if (iIndexOf != -1 && iIndexOf < iIndexOf2) {
                if (!this.C.isPrivacyBookSymbol()) {
                    this.y = String.format("《%s》", this.y);
                }
                this.A += this.y;
                iIndexOf = -1;
            } else if (i < this.k.size() - 1) {
                iIndexOf2 += str.length();
            }
            if (!this.C.isPrivacyBookSymbol()) {
                str = String.format("《%s》", str);
            }
            this.B.add(str);
            this.A += str;
        }
        if (iIndexOf != -1) {
            if (!this.C.isPrivacyBookSymbol()) {
                this.y = String.format("《%s》", this.y);
            }
            this.A += this.y;
        }
        textView.setText(e.a(this, this.A, this.y, this.e, this.j, this.B));
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        textView.setHighlightColor(getResources().getColor(R.color.transparent));
        linearLayout.addView(textView, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(this.G.getContext());
        linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        linearLayout2.setOrientation(0);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2, 1.0f);
        Button button = new Button(this.G.getContext());
        button.setText("取消");
        button.setPadding(0, iA, 0, iA);
        button.setTextColor(-13334823);
        button.setTextSize(16.0f);
        button.setBackground(e.a(-1, -5855578, 1, fArr));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                GenLoginAuthActivity.this.G.dismiss();
            }
        });
        Button button2 = new Button(this.G.getContext());
        button2.setText("同意并继续");
        button2.setPadding(0, iA, 0, iA);
        button2.setTextColor(-13334823);
        button2.setTextSize(16.0f);
        button2.setBackground(e.a(-1, -5855578, 1, fArr2));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                GenLoginAuthActivity.this.t++;
                GenLoginAuthActivity.this.n();
                GenLoginAuthActivity.this.G.dismiss();
            }
        });
        linearLayout2.addView(button, layoutParams2);
        linearLayout2.addView(button2, layoutParams2);
        linearLayout.addView(linearLayout2);
        this.G.show();
        this.G.setContentView(linearLayout);
        Window window = this.G.getWindow();
        if (window != null) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.gravity = 17;
            attributes.width = (int) (((double) pointC.x) * 0.75d);
            this.G.getWindow().setAttributes(attributes);
        }
    }

    public void c() {
        com.cmic.gen.sdk.e.c.a(a, "loginClickStart");
        try {
            this.F = true;
            if (this.C.getGenLoginClickListener() != null) {
                this.C.getGenLoginClickListener().onLoginClickStart(this.f404c, null);
            } else {
                Dialog dialog = this.H;
                if (dialog != null) {
                    dialog.show();
                    return;
                }
                AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
                this.H = alertDialogCreate;
                alertDialogCreate.setCancelable(false);
                this.H.setCanceledOnTouchOutside(false);
                this.H.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.cmic.gen.sdk.view.GenLoginAuthActivity.3
                    @Override // android.content.DialogInterface.OnKeyListener
                    public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                        return i == 4;
                    }
                });
                RelativeLayout relativeLayout = new RelativeLayout(this.H.getContext());
                relativeLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
                ImageView imageView = new ImageView(this.H.getContext());
                imageView.setImageResource(com.cmic.gen.sdk.view.c.b(this.f404c, "dialog_loading"));
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(80, 80);
                layoutParams.addRule(13, -1);
                relativeLayout.addView(imageView, layoutParams);
                if (this.H.getWindow() != null) {
                    this.H.getWindow().setDimAmount(0.0f);
                }
                this.H.setContentView(relativeLayout);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        com.cmic.gen.sdk.e.c.a(a, "loginClickStart");
    }

    public void d() {
        try {
            com.cmic.gen.sdk.e.c.a(a, "loginClickComplete");
            if (this.C.getGenLoginClickListener() != null && this.F) {
                this.F = false;
                this.C.getGenLoginClickListener().onLoginClickComplete(this.f404c, null);
                return;
            }
            Dialog dialog = this.H;
            if (dialog == null || !dialog.isShowing()) {
                return;
            }
            this.H.dismiss();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        try {
            int id = view.getId();
            if (id != 17476) {
                if (id == 26214) {
                    a(false);
                    return;
                } else {
                    if (id != 34952) {
                        return;
                    }
                    if (this.p.isChecked()) {
                        this.p.setChecked(false);
                        return;
                    } else {
                        this.p.setChecked(true);
                        return;
                    }
                }
            }
            if (!this.p.isChecked()) {
                if (this.C.isSetPrivacyAlertView()) {
                    b();
                    return;
                }
                if (this.C.getPrivacyAnimation() != null) {
                    Context context = this.f404c;
                    this.q.startAnimation(AnimationUtils.loadAnimation(context, com.cmic.gen.sdk.view.c.c(context, this.C.getPrivacyAnimation())));
                }
                if (this.C.getGenCheckBoxListener() != null) {
                    this.C.getGenCheckBoxListener().onLoginClick(this.f404c, null);
                    return;
                } else if (!TextUtils.isEmpty(this.C.getCheckTipText())) {
                    Toast.makeText(this.f404c, this.C.getCheckTipText(), 1).show();
                    return;
                }
            }
            this.t++;
            n();
        } catch (Exception e) {
            com.cmic.gen.sdk.d.c.b.add(e);
            e.printStackTrace();
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            try {
                finish();
            } catch (Exception e) {
                if (this.m == null) {
                    this.m = new com.cmic.gen.sdk.a(0);
                }
                this.m.a().a.add(e);
                com.cmic.gen.sdk.e.c.a(a, e.toString());
                e.printStackTrace();
                a("200025", "发生未知错误", this.m, null);
                return;
            }
        }
        this.f404c = this;
        GenAuthThemeConfig authThemeConfig = GenAuthnHelper.getInstance((Context) this).getAuthThemeConfig();
        this.C = authThemeConfig;
        if (authThemeConfig != null) {
            if (authThemeConfig.getThemeId() != -1) {
                setTheme(this.C.getThemeId());
            }
            if (this.C.getAuthPageActIn() != null && this.C.getActivityOut() != null) {
                overridePendingTransition(com.cmic.gen.sdk.view.c.c(this, this.C.getAuthPageActIn()), com.cmic.gen.sdk.view.c.c(this, this.C.getActivityOut()));
            }
        }
        com.cmic.gen.sdk.d.a.a("authPageIn");
        this.s = System.currentTimeMillis();
        this.n = com.cmic.gen.sdk.auth.a.a(this);
        e();
        g();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        try {
            this.b.removeCallbacksAndMessages(null);
            com.cmic.gen.sdk.d.a.a("timeOnAuthPage", (System.currentTimeMillis() - this.s) + "");
            com.cmic.gen.sdk.d.a.a("authPrivacyState", this.p.isChecked() ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            com.cmic.gen.sdk.d.a.a(this.f404c.getApplicationContext(), this.m);
            com.cmic.gen.sdk.d.a.a();
            this.H = null;
            com.cmic.gen.sdk.view.b.a().c();
            this.u.removeCallbacksAndMessages(null);
        } catch (Exception e) {
            com.cmic.gen.sdk.e.c.a(a, "GenLoginAuthActivity clear failed");
            com.cmic.gen.sdk.d.c.b.add(e);
            e.printStackTrace();
        }
        super.onDestroy();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (i != 4 || keyEvent.isCanceled() || keyEvent.getRepeatCount() != 0) {
            return true;
        }
        if (this.C.getGenBackPressedListener() != null) {
            this.C.getGenBackPressedListener().onBackPressed();
        }
        if (this.C.getWindowWidth() != 0 && !this.C.isBackButton()) {
            return true;
        }
        a(false);
        return true;
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        try {
            com.cmic.gen.sdk.a aVar = this.m;
            if (aVar != null) {
                aVar.a("loginMethod", "loginAuth");
            }
            GenAuthnHelper.getInstance((Context) this).loginPageInCallBack("200087", null);
        } catch (Exception e) {
            e.printStackTrace();
            this.m.a().a.add(e);
            a("200025", "发生未知错误", this.m, null);
        }
    }
}
