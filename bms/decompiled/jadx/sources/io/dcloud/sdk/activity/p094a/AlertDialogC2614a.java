package io.dcloud.sdk.activity.p094a;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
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
import io.dcloud.p093js.map.amap.util.AMapUtil;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.activity.a.a */
/* JADX INFO: loaded from: classes2.dex */
public class AlertDialogC2614a extends AlertDialog implements View.OnClickListener {

    /* JADX INFO: renamed from: a */
    private Context f6906a;

    /* JADX INFO: renamed from: b */
    public b f6907b;

    /* JADX INFO: renamed from: c */
    private View f6908c;

    /* JADX INFO: renamed from: d */
    private ViewGroup f6909d;

    /* JADX INFO: renamed from: e */
    private View f6910e;

    /* JADX INFO: renamed from: f */
    private List<c> f6911f;

    /* JADX INFO: renamed from: g */
    private String f6912g;

    /* JADX INFO: renamed from: h */
    private String f6913h;

    /* JADX INFO: renamed from: i */
    private int f6914i;

    /* JADX INFO: renamed from: j */
    private boolean f6915j;

    /* JADX INFO: renamed from: k */
    private boolean f6916k;

    /* JADX INFO: renamed from: l */
    private boolean f6917l;

    /* JADX INFO: renamed from: m */
    private float f6918m;

    /* JADX INFO: renamed from: n */
    private int f6919n;

    /* JADX INFO: renamed from: o */
    private boolean f6920o;

    /* JADX INFO: renamed from: p */
    private boolean f6921p;

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.a.a$a */
    class a implements DialogInterface.OnCancelListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            AlertDialogC2614a.this.m7244a(-1);
            b bVar = AlertDialogC2614a.this.f6907b;
            if (bVar != null) {
                bVar.onItemClick(-1);
            }
            AlertDialogC2614a.this.f6917l = false;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.a.a$b */
    public interface b {
        void initCancelText(TextView textView);

        void initTextItem(int i, TextView textView, String str);

        boolean onDismiss(int i);

        void onItemClick(int i);
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.activity.a.a$c */
    public class c {

        /* JADX INFO: renamed from: a */
        public String f6923a;

        /* JADX INFO: renamed from: b */
        public String f6924b;

        /* JADX INFO: renamed from: c */
        public String f6925c;

        public c(String str, String str2, String str3) {
            if (str2 == null) {
                this.f6924b = "normal";
            } else {
                this.f6924b = str2;
            }
            this.f6923a = str;
            this.f6925c = str3;
        }
    }

    public AlertDialogC2614a(Context context) {
        super(context);
        this.f6912g = "";
        this.f6913h = "";
        this.f6914i = -16777216;
        this.f6916k = true;
        this.f6917l = true;
        this.f6918m = 16.0f;
        this.f6919n = 0;
        this.f6920o = true;
        this.f6921p = false;
        m7245a(context);
    }

    /* JADX INFO: renamed from: b */
    private Animation m7233b() {
        AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.0f);
        alphaAnimation.setDuration(300L);
        alphaAnimation.setFillAfter(true);
        return alphaAnimation;
    }

    /* JADX INFO: renamed from: c */
    private void m7234c() {
        int intrinsicHeight = m7239g().getIntrinsicHeight();
        boolean z = !TextUtils.isEmpty(this.f6912g);
        boolean z2 = !TextUtils.isEmpty(this.f6913h);
        String str = this.f6913h;
        if (str != null && TextUtils.isEmpty(str)) {
            this.f6913h = getContext().getResources().getString(R.string.cancel);
            z2 = true;
        }
        if (z2) {
            TextView textView = new TextView(this.f6906a);
            textView.setGravity(17);
            textView.getPaint().setFakeBoldText(true);
            textView.setTextSize(2, this.f6918m);
            textView.setId(100);
            textView.setBackground(this.f6906a.getResources().getDrawable(C1853R.drawable.dcloud_ad_slt_as_ios7_other_bt_middle));
            textView.setText(this.f6913h);
            textView.setTextColor(this.f6914i);
            textView.setOnClickListener(this);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, m7232b(50));
            layoutParams.addRule(12);
            layoutParams.topMargin = m7232b(this.f6919n);
            this.f6909d.addView(textView, layoutParams);
            b bVar = this.f6907b;
            if (bVar != null) {
                bVar.initCancelText(textView);
            }
        }
        LinearLayout linearLayout = new LinearLayout(this.f6906a);
        ScrollView scrollView = new ScrollView(this.f6906a);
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
        this.f6909d.addView(scrollView, layoutParams3);
        if (z) {
            TextView textView2 = new TextView(this.f6906a);
            textView2.setGravity(17);
            textView2.setId(200);
            textView2.setOnClickListener(this);
            textView2.setBackgroundDrawable(m7239g());
            textView2.setText(this.f6912g);
            textView2.setTextColor(Color.parseColor("#8C8C8C"));
            textView2.setTextSize(2, this.f6918m);
            RelativeLayout.LayoutParams layoutParams4 = new RelativeLayout.LayoutParams(-1, -2);
            layoutParams4.topMargin = 0;
            layoutParams4.addRule(6, 300);
            this.f6909d.addView(textView2, layoutParams4);
        }
        List<c> list = this.f6911f;
        if (list != null && list.size() > 0) {
            for (int i = 0; i < this.f6911f.size(); i++) {
                TextView textView3 = new TextView(this.f6906a);
                textView3.setGravity(17);
                textView3.setId(i + 101);
                textView3.setOnClickListener(this);
                textView3.setBackgroundDrawable(m7229a(this.f6911f.size(), i, z));
                textView3.setText(this.f6911f.get(i).f6923a);
                textView3.setTextColor(Color.parseColor(AMapUtil.HtmlBlack));
                textView3.setTextSize(2, this.f6918m);
                if (i > 0) {
                    LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, m7232b(50));
                    layoutParams5.topMargin = 0;
                    linearLayout.addView(textView3, layoutParams5);
                } else {
                    linearLayout.addView(textView3, new LinearLayout.LayoutParams(-1, m7232b(50)));
                }
                b bVar2 = this.f6907b;
                if (bVar2 != null) {
                    bVar2.initTextItem(i, textView3, this.f6911f.get(i).f6923a);
                }
            }
        }
        int iM7232b = m7232b(this.f6919n);
        this.f6909d.setBackgroundDrawable(new ColorDrawable(0));
        if (this.f6921p) {
            this.f6909d.setPadding(iM7232b, iM7232b, iM7232b, iM7232b);
        } else {
            this.f6909d.setPadding(0, iM7232b, 0, iM7232b);
        }
    }

    /* JADX INFO: renamed from: d */
    private Animation m7236d() {
        TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0f, 1, 0.0f, 1, 1.0f, 1, 0.0f);
        translateAnimation.setDuration(300L);
        return translateAnimation;
    }

    /* JADX INFO: renamed from: e */
    private Animation m7237e() {
        TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.0f, 1, 0.0f, 1, 0.0f, 1, 1.0f);
        translateAnimation.setDuration(300L);
        translateAnimation.setFillAfter(true);
        return translateAnimation;
    }

    /* JADX INFO: renamed from: f */
    private View m7238f() {
        FrameLayout frameLayout = new FrameLayout(this.f6906a);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.gravity = 80;
        frameLayout.setLayoutParams(layoutParams);
        View view = new View(this.f6906a);
        this.f6910e = view;
        view.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        if (this.f6921p) {
            this.f6910e.setBackgroundColor(Color.argb(136, 0, 0, 0));
        }
        this.f6910e.setId(10);
        this.f6910e.setOnClickListener(this);
        this.f6909d = new RelativeLayout(this.f6906a);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -2);
        layoutParams2.gravity = 80;
        this.f6909d.setLayoutParams(layoutParams2);
        frameLayout.addView(this.f6910e);
        frameLayout.addView(this.f6909d);
        return frameLayout;
    }

    /* JADX INFO: renamed from: g */
    private Drawable m7239g() {
        return this.f6906a.getResources().getDrawable(C1853R.drawable.dcloud_ad_slt_as_ios7_other_bt_middle);
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2614a m7240a(b bVar) {
        this.f6907b = bVar;
        return this;
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2614a m7241a(String str) {
        this.f6913h = str;
        return this;
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2614a m7243a(boolean z) {
        this.f6915j = z;
        return this;
    }

    /* JADX INFO: renamed from: h */
    public void m7246h() {
        View currentFocus;
        InputMethodManager inputMethodManager = (InputMethodManager) this.f6906a.getSystemService("input_method");
        if (inputMethodManager.isActive() && (currentFocus = ((Activity) this.f6906a).getCurrentFocus()) != null) {
            inputMethodManager.hideSoftInputFromWindow(currentFocus.getWindowToken(), 0);
        }
        this.f6908c = m7238f();
        this.f6910e.startAnimation(m7230a());
        this.f6909d.startAnimation(m7236d());
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if ((view.getId() != 10 || this.f6915j) && view.getId() != 200) {
            if (view.getId() == 10) {
                m7244a(-1);
                b bVar = this.f6907b;
                if (bVar != null) {
                    bVar.onItemClick(-1);
                }
                this.f6917l = false;
                return;
            }
            int id = view.getId() - 100;
            m7244a(id);
            b bVar2 = this.f6907b;
            if (bVar2 != null) {
                bVar2.onItemClick(id);
            }
            this.f6917l = false;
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
        int i = this.f6919n;
        decorView.setPadding(i, 0, i, 0);
        getWindow().setAttributes(attributes);
    }

    /* JADX INFO: renamed from: i */
    public void m7247i() {
        if (this.f6916k) {
            m7234c();
            show();
            getWindow().setContentView(this.f6908c);
            this.f6916k = false;
        }
    }

    /* JADX INFO: renamed from: b */
    private int m7232b(int i) {
        return (int) TypedValue.applyDimension(1, i, this.f6906a.getResources().getDisplayMetrics());
    }

    /* JADX INFO: renamed from: a */
    public void m7245a(Context context) {
        this.f6906a = context;
        this.f6919n = 10;
        m7246h();
        getWindow().setGravity(80);
        ColorDrawable colorDrawable = new ColorDrawable(0);
        colorDrawable.setAlpha(0);
        getWindow().setBackgroundDrawable(colorDrawable);
        setOnCancelListener(new a());
    }

    /* JADX INFO: renamed from: a */
    private Animation m7230a() {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration(300L);
        return alphaAnimation;
    }

    /* JADX INFO: renamed from: a */
    private Drawable m7229a(int i, int i2, boolean z) {
        return this.f6906a.getResources().getDrawable(C1853R.drawable.dcloud_ad_slt_as_ios7_other_bt_middle);
    }

    /* JADX INFO: renamed from: a */
    public void m7244a(int i) {
        if (this.f6916k || m7235c(i)) {
            return;
        }
        dismiss();
        this.f6916k = true;
        List<c> list = this.f6911f;
        if (list != null) {
            list.clear();
        }
    }

    public AlertDialogC2614a(Context context, int i) {
        super(context, i);
        this.f6912g = "";
        this.f6913h = "";
        this.f6914i = -16777216;
        this.f6916k = true;
        this.f6917l = true;
        this.f6918m = 16.0f;
        this.f6919n = 0;
        this.f6920o = true;
        this.f6921p = true;
        m7245a(context);
    }

    /* JADX INFO: renamed from: a */
    public AlertDialogC2614a m7242a(JSONArray jSONArray) {
        this.f6911f = new ArrayList();
        int length = jSONArray.length();
        for (int i = 0; i < length; i++) {
            try {
                JSONObject jSONObject = jSONArray.getJSONObject(i);
                if (jSONObject != null) {
                    this.f6911f.add(new c(jSONObject.optString("title"), jSONObject.optString("style"), jSONObject.optString("color")));
                }
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        return this;
    }

    /* JADX INFO: renamed from: c */
    private boolean m7235c(int i) {
        b bVar = this.f6907b;
        if (bVar == null) {
            return false;
        }
        boolean zOnDismiss = bVar.onDismiss(i);
        if (zOnDismiss) {
            return zOnDismiss;
        }
        this.f6909d.startAnimation(m7237e());
        this.f6910e.startAnimation(m7233b());
        return zOnDismiss;
    }
}
