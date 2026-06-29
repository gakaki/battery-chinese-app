package io.dcloud.feature.p054ui.nativeui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.TranslateAnimation;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import io.dcloud.base.C1853R;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.p093js.map.amap.util.AMapUtil;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.a */
/* JADX INFO: loaded from: classes2.dex */
public class AlertDialogC2284a extends AlertDialog implements View.OnClickListener {

    /* JADX INFO: renamed from: a */
    private Context f6158a;

    /* JADX INFO: renamed from: b */
    public b f6159b;

    /* JADX INFO: renamed from: c */
    private View f6160c;

    /* JADX INFO: renamed from: d */
    private ViewGroup f6161d;

    /* JADX INFO: renamed from: e */
    private View f6162e;

    /* JADX INFO: renamed from: f */
    private List<c> f6163f;

    /* JADX INFO: renamed from: g */
    private String f6164g;

    /* JADX INFO: renamed from: h */
    private String f6165h;

    /* JADX INFO: renamed from: i */
    private int f6166i;

    /* JADX INFO: renamed from: j */
    private boolean f6167j;

    /* JADX INFO: renamed from: k */
    private boolean f6168k;

    /* JADX INFO: renamed from: l */
    private boolean f6169l;

    /* JADX INFO: renamed from: m */
    private float f6170m;

    /* JADX INFO: renamed from: n */
    private int f6171n;

    /* JADX INFO: renamed from: o */
    private boolean f6172o;

    /* JADX INFO: renamed from: p */
    private boolean f6173p;

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.a$a */
    class a implements DialogInterface.OnCancelListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            AlertDialogC2284a.this.m6343a(-1);
            b bVar = AlertDialogC2284a.this.f6159b;
            if (bVar != null) {
                bVar.onItemClick(-1);
            }
            AlertDialogC2284a.this.f6169l = false;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.a$b */
    public interface b {
        void initCancelText(TextView textView);

        void initTextItem(int i, TextView textView, String str);

        boolean onDismiss(int i);

        void onItemClick(int i);
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.a$c */
    public class c {

        /* JADX INFO: renamed from: a */
        public String f6175a;

        /* JADX INFO: renamed from: b */
        public String f6176b;

        /* JADX INFO: renamed from: c */
        public String f6177c;

        public c(String str, String str2, String str3) {
            if (str2 == null) {
                this.f6176b = "normal";
            } else {
                this.f6176b = str2;
            }
            this.f6175a = str;
            this.f6177c = str3;
        }
    }

    public AlertDialogC2284a(Context context) {
        super(context);
        this.f6164g = "";
        this.f6165h = "";
        this.f6166i = -16777216;
        this.f6168k = true;
        this.f6169l = true;
        this.f6170m = 16.0f;
        this.f6171n = 0;
        this.f6172o = true;
        this.f6173p = false;
        m6344a(context);
    }

    /* JADX INFO: renamed from: b */
    private Animation m6331b() {
        AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.0f);
        alphaAnimation.setDuration(300L);
        alphaAnimation.setFillAfter(true);
        return alphaAnimation;
    }

    /* JADX INFO: renamed from: d */
    private void m6333d() {
        int intrinsicHeight = m6337h().getIntrinsicHeight();
        boolean z = !TextUtils.isEmpty(this.f6164g);
        boolean z2 = !TextUtils.isEmpty(this.f6165h);
        String str = this.f6165h;
        if (str != null && TextUtils.isEmpty(str)) {
            this.f6165h = getContext().getResources().getString(C1853R.string.dcloud_common_cancel);
            z2 = true;
        }
        if (z2) {
            TextView textView = new TextView(this.f6158a);
            textView.setGravity(17);
            textView.getPaint().setFakeBoldText(true);
            textView.setTextSize(2, this.f6170m);
            textView.setId(100);
            Drawable drawable = this.f6172o ? this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_CANCEL_BT) : this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_MIDDLE);
            if (AppRuntime.getAppDarkMode(this.f6158a)) {
                drawable.setColorFilter(this.f6158a.getResources().getColor(C1853R.color.nightBG), PorterDuff.Mode.SRC_IN);
            }
            textView.setBackgroundDrawable(drawable);
            textView.setText(this.f6165h);
            if (AppRuntime.getAppDarkMode(this.f6158a)) {
                textView.setTextColor(this.f6158a.getResources().getColor(C1853R.color.nightBlueBtnTitle));
            } else {
                textView.setTextColor(this.f6166i);
            }
            textView.setOnClickListener(this);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
            layoutParams.addRule(12);
            layoutParams.topMargin = m6330b(this.f6171n);
            this.f6161d.addView(textView, layoutParams);
            b bVar = this.f6159b;
            if (bVar != null) {
                bVar.initCancelText(textView);
            }
        }
        LinearLayout linearLayout = new LinearLayout(this.f6158a);
        ScrollView scrollView = new ScrollView(this.f6158a);
        linearLayout.setOrientation(1);
        scrollView.setId(300);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -2);
        if (!z) {
            intrinsicHeight = 0;
        }
        linearLayout.setPadding(0, intrinsicHeight, 0, 0);
        scrollView.addView(linearLayout, layoutParams2);
        RelativeLayout.LayoutParams layoutParams3 = new RelativeLayout.LayoutParams(-1, -2);
        if (z2) {
            layoutParams3.addRule(2, 100);
        } else {
            layoutParams3.addRule(12);
        }
        this.f6161d.addView(scrollView, layoutParams3);
        if (z) {
            TextView textView2 = new TextView(this.f6158a);
            textView2.setGravity(17);
            textView2.setId(200);
            textView2.setOnClickListener(this);
            textView2.setBackgroundDrawable(m6337h());
            textView2.setText(this.f6164g);
            if (AppRuntime.getAppDarkMode(this.f6158a)) {
                textView2.setTextColor(this.f6158a.getResources().getColor(C1853R.color.nightLightBtnTitle));
            } else {
                textView2.setTextColor(Color.parseColor("#8C8C8C"));
            }
            textView2.setTextSize(2, this.f6170m);
            RelativeLayout.LayoutParams layoutParams4 = new RelativeLayout.LayoutParams(-1, -2);
            layoutParams4.topMargin = 0;
            layoutParams4.addRule(6, 300);
            this.f6161d.addView(textView2, layoutParams4);
        }
        List<c> list = this.f6163f;
        if (list != null && list.size() > 0) {
            int i = 0;
            while (i < this.f6163f.size()) {
                TextView textView3 = new TextView(this.f6158a);
                textView3.setGravity(17);
                textView3.setId(i + 101);
                textView3.setOnClickListener(this);
                textView3.setBackgroundDrawable(m6327a(this.f6163f.size(), i, z));
                textView3.setText(this.f6163f.get(i).f6175a);
                if (this.f6163f.get(i).f6176b.equals("destructive")) {
                    textView3.setTextColor(Color.parseColor("#E8484A"));
                } else {
                    int iStringToColor = PdrUtil.stringToColor(this.f6163f.get(i).f6177c);
                    if (-1 != iStringToColor) {
                        textView3.setTextColor(iStringToColor);
                    } else if (AppRuntime.getAppDarkMode(this.f6158a)) {
                        textView3.setTextColor(this.f6158a.getResources().getColor(C1853R.color.nightText));
                    } else {
                        textView3.setTextColor(Color.parseColor(AMapUtil.HtmlBlack));
                    }
                }
                textView3.setTextSize(2, this.f6170m);
                FrameLayout frameLayout = new FrameLayout(this.f6158a);
                frameLayout.addView(textView3, m6347c());
                boolean z3 = z || i != 0;
                if (AppRuntime.getAppDarkMode(this.f6158a) && z3) {
                    View view = new View(this.f6158a);
                    view.setBackgroundColor(this.f6158a.getResources().getColor(C1853R.color.nightLine));
                    frameLayout.addView(view, new FrameLayout.LayoutParams(-1, m6330b(1)));
                }
                if (i > 0) {
                    LinearLayout.LayoutParams layoutParamsM6347c = m6347c();
                    layoutParamsM6347c.topMargin = 0;
                    linearLayout.addView(frameLayout, layoutParamsM6347c);
                } else {
                    linearLayout.addView(frameLayout);
                }
                b bVar2 = this.f6159b;
                if (bVar2 != null) {
                    bVar2.initTextItem(i, textView3, this.f6163f.get(i).f6175a);
                }
                i++;
            }
        }
        int iM6330b = m6330b(this.f6171n);
        this.f6161d.setBackgroundDrawable(new ColorDrawable(0));
        if (this.f6173p) {
            this.f6161d.setPadding(iM6330b, iM6330b, iM6330b, iM6330b);
        } else {
            this.f6161d.setPadding(0, iM6330b, 0, iM6330b);
        }
    }

    /* JADX INFO: renamed from: e */
    private Animation m6334e() {
        TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0f, 1, 0.0f, 1, 1.0f, 1, 0.0f);
        translateAnimation.setDuration(300L);
        return translateAnimation;
    }

    /* JADX INFO: renamed from: f */
    private Animation m6335f() {
        TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0f, 1, 0.0f, 1, 0.0f, 1, 1.0f);
        translateAnimation.setDuration(300L);
        translateAnimation.setFillAfter(true);
        return translateAnimation;
    }

    /* JADX INFO: renamed from: g */
    private View m6336g() {
        FrameLayout frameLayout = new FrameLayout(this.f6158a);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.gravity = 80;
        frameLayout.setLayoutParams(layoutParams);
        View view = new View(this.f6158a);
        this.f6162e = view;
        view.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        if (this.f6173p) {
            this.f6162e.setBackgroundColor(Color.argb(136, 0, 0, 0));
        }
        this.f6162e.setId(10);
        this.f6162e.setOnClickListener(this);
        this.f6161d = new RelativeLayout(this.f6158a);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -2);
        layoutParams2.gravity = 80;
        this.f6161d.setLayoutParams(layoutParams2);
        frameLayout.addView(this.f6162e);
        frameLayout.addView(this.f6161d);
        return frameLayout;
    }

    /* JADX INFO: renamed from: h */
    private Drawable m6337h() {
        int i = NativeUIR.SLT_AS_IOS7_TITLE;
        if (!this.f6172o) {
            i = NativeUIR.SLT_AS_IOS7_OTHER_BT_MIDDLE;
        }
        Drawable drawable = this.f6158a.getResources().getDrawable(i);
        if (AppRuntime.getAppDarkMode(this.f6158a)) {
            drawable.setColorFilter(this.f6158a.getResources().getColor(C1853R.color.nightBG), PorterDuff.Mode.SRC_IN);
        }
        return drawable;
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2284a m6338a(float f) {
        this.f6170m = f;
        return this;
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2284a m6339a(b bVar) {
        this.f6159b = bVar;
        return this;
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2284a m6340a(String str) {
        this.f6164g = str;
        return this;
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2284a m6342a(boolean z) {
        this.f6167j = z;
        return this;
    }

    /* JADX INFO: renamed from: b */
    public AlertDialogC2284a m6345b(String str) {
        this.f6165h = str;
        return this;
    }

    /* JADX INFO: renamed from: b */
    public AlertDialogC2284a m6346b(boolean z) {
        this.f6172o = z;
        return this;
    }

    /* JADX INFO: renamed from: c */
    public LinearLayout.LayoutParams m6347c() {
        return new LinearLayout.LayoutParams(-1, -2);
    }

    /* JADX INFO: renamed from: d */
    public AlertDialogC2284a m6348d(int i) {
        this.f6166i = i;
        return this;
    }

    /* JADX INFO: renamed from: i */
    public void m6350i() {
        View currentFocus;
        InputMethodManager inputMethodManager = (InputMethodManager) this.f6158a.getSystemService("input_method");
        if (inputMethodManager.isActive() && (currentFocus = ((Activity) this.f6158a).getCurrentFocus()) != null) {
            inputMethodManager.hideSoftInputFromWindow(currentFocus.getWindowToken(), 0);
        }
        this.f6160c = m6336g();
        this.f6162e.startAnimation(m6328a());
        this.f6161d.startAnimation(m6334e());
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if ((view.getId() != 10 || this.f6167j) && view.getId() != 200) {
            if (view.getId() == 10) {
                m6343a(-1);
                b bVar = this.f6159b;
                if (bVar != null) {
                    bVar.onItemClick(-1);
                }
                this.f6169l = false;
                return;
            }
            int id = view.getId() - 100;
            m6343a(id);
            b bVar2 = this.f6159b;
            if (bVar2 != null) {
                bVar2.onItemClick(id);
            }
            this.f6169l = false;
        }
    }

    @Override // android.app.Dialog
    public void show() {
        super.show();
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        attributes.gravity = 80;
        attributes.width = -1;
        attributes.height = -2;
        View decorView = getWindow().getDecorView();
        int i = this.f6171n;
        decorView.setPadding(i, 0, i, 0);
        getWindow().setAttributes(attributes);
    }

    /* JADX INFO: renamed from: c */
    private boolean m6332c(int i) {
        b bVar = this.f6159b;
        if (bVar == null) {
            return false;
        }
        boolean zOnDismiss = bVar.onDismiss(i);
        if (zOnDismiss) {
            return zOnDismiss;
        }
        this.f6161d.startAnimation(m6335f());
        this.f6162e.startAnimation(m6331b());
        return zOnDismiss;
    }

    /* JADX INFO: renamed from: e */
    public AlertDialogC2284a m6349e(int i) {
        this.f6171n = m6330b(i);
        return this;
    }

    /* JADX INFO: renamed from: j */
    public void m6351j() {
        if (this.f6168k) {
            m6333d();
            show();
            getWindow().setContentView(this.f6160c);
            this.f6168k = false;
        }
    }

    /* JADX INFO: renamed from: b */
    private int m6330b(int i) {
        return (int) TypedValue.applyDimension(1, i, this.f6158a.getResources().getDisplayMetrics());
    }

    /* JADX INFO: renamed from: a */
    public void m6344a(Context context) {
        this.f6158a = context;
        this.f6171n = 10;
        m6350i();
        getWindow().setGravity(80);
        ColorDrawable colorDrawable = new ColorDrawable(0);
        colorDrawable.setAlpha(0);
        getWindow().setBackgroundDrawable(colorDrawable);
        setOnCancelListener(new a());
    }

    /* JADX INFO: renamed from: a */
    private Animation m6328a() {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration(300L);
        return alphaAnimation;
    }

    /* JADX WARN: Removed duplicated region for block: B:28:0x00a1  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private Drawable m6327a(int i, int i2, boolean z) {
        Drawable drawable;
        if (!this.f6172o) {
            drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_MIDDLE);
        } else if (i == 1) {
            if (z) {
                drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_BOTTOM);
            } else {
                drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_SINGLE);
            }
        } else if (i == 2) {
            if (i2 != 0) {
                drawable = i2 != 1 ? null : this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_BOTTOM);
            } else if (z) {
                drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_MIDDLE);
            } else {
                drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_TOP);
            }
        } else if (i > 2) {
            if (i2 == 0) {
                if (z) {
                    drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_MIDDLE);
                } else {
                    drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_TOP);
                }
            } else if (i2 == i - 1) {
                drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_BOTTOM);
            } else {
                drawable = this.f6158a.getResources().getDrawable(NativeUIR.SLT_AS_IOS7_OTHER_BT_MIDDLE);
            }
        }
        if (AppRuntime.getAppDarkMode(this.f6158a) && drawable != null) {
            drawable.setColorFilter(this.f6158a.getResources().getColor(C1853R.color.nightBG), PorterDuff.Mode.SRC_IN);
        }
        return drawable;
    }

    public AlertDialogC2284a(Context context, int i) {
        super(context, i);
        this.f6164g = "";
        this.f6165h = "";
        this.f6166i = -16777216;
        this.f6168k = true;
        this.f6169l = true;
        this.f6170m = 16.0f;
        this.f6171n = 0;
        this.f6172o = true;
        this.f6173p = true;
        m6344a(context);
    }

    /* JADX INFO: renamed from: a */
    public void m6343a(int i) {
        if (this.f6168k || m6332c(i)) {
            return;
        }
        dismiss();
        this.f6168k = true;
        List<c> list = this.f6163f;
        if (list != null) {
            list.clear();
        }
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2284a m6341a(JSONArray jSONArray) {
        this.f6163f = new ArrayList();
        int length = jSONArray.length();
        for (int i = 0; i < length; i++) {
            try {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                if (jSONObject != null) {
                    this.f6163f.add(new c(jSONObject.optString("title"), jSONObject.optString("style"), jSONObject.optString("color")));
                }
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        return this;
    }
}
