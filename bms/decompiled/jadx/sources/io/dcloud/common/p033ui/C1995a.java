package io.dcloud.common.p033ui;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Process;
import android.text.Html;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.text.style.URLSpan;
import android.view.Display;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.app.ActivityOptionsCompat;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import io.dcloud.PdrR;
import io.dcloud.WebviewActivity;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.p033ui.Info.AndroidPrivacyResponse;
import io.dcloud.common.p033ui.PrivacyManager;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import java.io.File;

/* JADX INFO: renamed from: io.dcloud.common.ui.a */
/* JADX INFO: loaded from: classes.dex */
public class C1995a {

    /* JADX INFO: renamed from: a */
    Context f5212a;

    /* JADX INFO: renamed from: b */
    c f5213b;

    /* JADX INFO: renamed from: d */
    private PrivacyManager.InterfaceC1993b f5215d;

    /* JADX INFO: renamed from: e */
    private boolean f5216e;

    /* JADX INFO: renamed from: h */
    private d f5219h;

    /* JADX INFO: renamed from: c */
    private AndroidPrivacyResponse f5214c = null;

    /* JADX INFO: renamed from: f */
    private int f5217f = PdrR.UNI_CUSTOM_PRIVACY_DIALOG_LAYOUT;

    /* JADX INFO: renamed from: g */
    private boolean f5218g = true;

    /* JADX INFO: renamed from: io.dcloud.common.ui.a$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a extends b {

        /* JADX INFO: renamed from: c */
        final /* synthetic */ URLSpan f5220c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        a(e eVar, URLSpan uRLSpan) {
            super(eVar);
            this.f5220c = uRLSpan;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            String string;
            try {
                if ("system".equalsIgnoreCase(C1995a.this.f5214c.hrefLoader)) {
                    Intent intent = new Intent();
                    intent.setAction("android.intent.action.VIEW");
                    intent.setData(Uri.parse(this.f5220c.getURL()));
                    C1995a.this.f5212a.startActivity(intent);
                    return;
                }
                Intent intent2 = new Intent();
                intent2.setClass(C1995a.this.f5212a, WebviewActivity.class);
                String url = this.f5220c.getURL();
                if (!TextUtils.isEmpty(url) && !url.startsWith(DeviceInfo.HTTP_PROTOCOL) && !url.startsWith(DeviceInfo.HTTPS_PROTOCOL) && !url.startsWith("HTTP://") && !url.startsWith("HTTPS://")) {
                    if (url.startsWith("./")) {
                        url = url.substring(2);
                    }
                    String str = BaseInfo.sDefaultBootApp + "/www/" + url;
                    if (PrivacyManager.getInstance().getIsAppAsset()) {
                        string = "file:///android_asset/apps/" + str;
                    } else {
                        File file = new File(BaseInfo.sCacheFsAppsPath + str);
                        StringBuilder sb = new StringBuilder(DeviceInfo.FILE_PROTOCOL);
                        sb.append(file.getPath());
                        string = sb.toString();
                    }
                    url = string;
                    intent2.putExtra(WebviewActivity.isLocalHtmlParam, true);
                    intent2.putExtra(WebviewActivity.noPermissionAllowParam, true);
                }
                intent2.putExtra("url", url);
                intent2.setData(Uri.parse(url));
                intent2.setAction("android.intent.action.VIEW");
                intent2.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
                intent2.putExtra("ANIM", "POP");
                C1995a.this.f5212a.startActivity(intent2, ActivityOptionsCompat.makeCustomAnimation(C1995a.this.f5212a, C1853R.anim.dcloud_pop_in, C1853R.anim.dcloud_pop_in_out).toBundle());
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.a$b */
    /* JADX INFO: loaded from: classes2.dex */
    public abstract class b extends ClickableSpan {

        /* JADX INFO: renamed from: a */
        e f5222a;

        b(e eVar) {
            this.f5222a = eVar;
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            super.updateDrawState(textPaint);
            e eVar = this.f5222a;
            if (eVar != null) {
                textPaint.setUnderlineText(eVar.f5241b);
                textPaint.setColor(this.f5222a.f5240a);
            } else {
                textPaint.setUnderlineText(false);
                textPaint.setColor(-16776961);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.a$c */
    /* JADX INFO: loaded from: classes2.dex */
    class c extends Dialog {

        /* JADX INFO: renamed from: a */
        Context f5224a;

        /* JADX INFO: renamed from: b */
        private TextView f5225b;

        /* JADX INFO: renamed from: c */
        private TextView f5226c;

        /* JADX INFO: renamed from: d */
        private Button f5227d;

        /* JADX INFO: renamed from: e */
        private Button f5228e;

        /* JADX INFO: renamed from: f */
        private Button f5229f;

        /* JADX INFO: renamed from: g */
        private LinearLayout f5230g;

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$a */
        class a implements View.OnClickListener {
            a() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.dismiss();
                C1995a.this.f5219h.mo5561a(C1995a.this.f5214c.version);
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$b */
        class b implements View.OnClickListener {
            b() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.dismiss();
                C1995a.this.f5219h.mo5560a();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$c, reason: collision with other inner class name */
        class ViewOnClickListenerC3467c implements View.OnClickListener {
            ViewOnClickListenerC3467c() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.dismiss();
                C1995a.this.f5219h.onCancel();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$d */
        class d implements View.OnClickListener {
            d() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.dismiss();
                C1995a.this.f5219h.onCancel();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$e */
        class e implements DialogInterface.OnKeyListener {
            e() {
            }

            @Override // android.content.DialogInterface.OnKeyListener
            public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                if (keyEvent.getKeyCode() != 4) {
                    return false;
                }
                c.this.dismiss();
                Context context = c.this.f5224a;
                if (context instanceof Activity) {
                    ((Activity) context).finish();
                }
                Process.killProcess(Process.myPid());
                return true;
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$f */
        class f implements View.OnClickListener {
            f() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.cancel();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$g */
        class g implements View.OnClickListener {
            g() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.cancel();
            }
        }

        /* JADX INFO: renamed from: io.dcloud.common.ui.a$c$h */
        class h implements View.OnClickListener {
            h() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                c.this.cancel();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: b */
        public void m5584b() {
            int color;
            int color2;
            int color3;
            int color4;
            int color5;
            this.f5227d.setOnClickListener(new a());
            Button button = this.f5229f;
            if (button != null) {
                button.setOnClickListener(new b());
            }
            if (C1995a.this.f5218g) {
                if (!TextUtils.isEmpty(C1995a.this.f5214c.second.title)) {
                    this.f5225b.setText(C1995a.this.f5214c.second.title);
                }
                if (!TextUtils.isEmpty(C1995a.this.f5214c.second.message)) {
                    e eVarM5587a = e.m5587a(this.f5226c.getTag() != null ? this.f5226c.getTag().toString() : "");
                    this.f5226c.setMovementMethod(LinkMovementMethod.getInstance());
                    this.f5226c.setAutoLinkMask(1);
                    TextView textView = this.f5226c;
                    C1995a c1995a = C1995a.this;
                    textView.setText(c1995a.m5572a(c1995a.f5214c.second.message, eVarM5587a));
                    this.f5226c.setGravity(C1995a.this.m5566a("left"));
                }
                if (!TextUtils.isEmpty(C1995a.this.f5214c.second.buttonAccept)) {
                    this.f5227d.setVisibility(0);
                    this.f5227d.setText(C1995a.this.f5214c.second.buttonAccept);
                }
                if (TextUtils.isEmpty(C1995a.this.f5214c.second.buttonRefuse)) {
                    this.f5228e.setVisibility(8);
                } else {
                    this.f5228e.setText(C1995a.this.f5214c.second.buttonRefuse);
                    this.f5228e.setVisibility(0);
                    this.f5228e.setOnClickListener(new ViewOnClickListenerC3467c());
                }
            } else {
                if (!TextUtils.isEmpty(C1995a.this.f5214c.title)) {
                    this.f5225b.setText(C1995a.this.f5214c.title);
                }
                if (!TextUtils.isEmpty(C1995a.this.f5214c.message)) {
                    e eVarM5587a2 = e.m5587a(this.f5226c.getTag() != null ? this.f5226c.getTag().toString() : "");
                    this.f5226c.setMovementMethod(LinkMovementMethod.getInstance());
                    this.f5226c.setAutoLinkMask(1);
                    TextView textView2 = this.f5226c;
                    C1995a c1995a2 = C1995a.this;
                    textView2.setText(c1995a2.m5572a(c1995a2.f5214c.message, eVarM5587a2));
                    this.f5226c.setGravity(C1995a.this.m5566a("left"));
                }
                if (!TextUtils.isEmpty(C1995a.this.f5214c.buttonAccept)) {
                    this.f5227d.setVisibility(0);
                    this.f5227d.setText(C1995a.this.f5214c.buttonAccept);
                }
                if (TextUtils.isEmpty(C1995a.this.f5214c.buttonRefuse)) {
                    this.f5228e.setVisibility(8);
                } else {
                    this.f5228e.setText(C1995a.this.f5214c.buttonRefuse);
                    this.f5228e.setVisibility(0);
                    this.f5228e.setOnClickListener(new d());
                }
            }
            if (C1995a.this.f5214c.styles != null) {
                if (!TextUtils.isEmpty(C1995a.this.f5214c.styles.backgroundColor)) {
                    String str = !TextUtils.isEmpty(C1995a.this.f5214c.styles.borderRadius) ? C1995a.this.f5214c.styles.borderRadius : "10px";
                    try {
                        color5 = Color.parseColor(C1995a.this.f5214c.styles.backgroundColor);
                    } catch (Exception unused) {
                        color5 = -1;
                    }
                    GradientDrawable gradientDrawable = new GradientDrawable();
                    gradientDrawable.setColor(color5);
                    gradientDrawable.setCornerRadius(C1995a.this.m5563a(this.f5224a, PdrUtil.parseInt(str, 1, 10)));
                    this.f5230g.setBackground(gradientDrawable);
                }
                int color6 = -16777216;
                if (C1995a.this.f5214c.styles.title != null) {
                    try {
                        color = Color.parseColor(C1995a.this.f5214c.styles.title.color);
                    } catch (Exception unused2) {
                        color = -16777216;
                    }
                    this.f5225b.setTextColor(color);
                }
                if (C1995a.this.f5214c.styles.content != null) {
                    try {
                        color2 = Color.parseColor(C1995a.this.f5214c.styles.content.color);
                    } catch (Exception unused3) {
                        color2 = -16777216;
                    }
                    this.f5226c.setTextColor(color2);
                }
                if (C1995a.this.f5214c.styles.buttonAccept != null && !TextUtils.isEmpty(C1995a.this.f5214c.styles.buttonAccept.color)) {
                    try {
                        color4 = Color.parseColor(C1995a.this.f5214c.styles.buttonAccept.color);
                    } catch (Exception unused4) {
                        color4 = -16777216;
                    }
                    this.f5227d.setTextColor(color4);
                }
                if (C1995a.this.f5214c.styles.buttonRefuse != null && !TextUtils.isEmpty(C1995a.this.f5214c.styles.buttonRefuse.color)) {
                    try {
                        color3 = Color.parseColor(C1995a.this.f5214c.styles.buttonRefuse.color);
                    } catch (Exception unused5) {
                        color3 = -16777216;
                    }
                    this.f5228e.setTextColor(color3);
                }
                if (C1995a.this.f5214c.styles.buttonVisitor != null && !TextUtils.isEmpty(C1995a.this.f5214c.styles.buttonVisitor.color)) {
                    try {
                        color6 = Color.parseColor(C1995a.this.f5214c.styles.buttonVisitor.color);
                    } catch (Exception unused6) {
                    }
                    this.f5229f.setTextColor(color6);
                }
            }
            if (C1995a.this.f5214c.backToExit) {
                setOnKeyListener(new e());
            }
        }

        /* JADX INFO: renamed from: c */
        private void m5585c() {
            View viewInflate = LayoutInflater.from(this.f5224a).inflate(C1995a.this.f5217f, (ViewGroup) null);
            setContentView(viewInflate);
            this.f5228e = (Button) viewInflate.findViewById(C1853R.id.btn_custom_privacy_cancel);
            this.f5227d = (Button) viewInflate.findViewById(C1853R.id.btn_custom_privacy_sure);
            this.f5229f = (Button) viewInflate.findViewById(C1853R.id.btn_custom_privacy_visitor);
            this.f5226c = (TextView) viewInflate.findViewById(C1853R.id.tv_privacy_content);
            this.f5225b = (TextView) viewInflate.findViewById(C1853R.id.tv_custom_privacy_title);
            this.f5230g = (LinearLayout) viewInflate.findViewById(C1853R.id.ll_content_layout);
            getWindow().setBackgroundDrawable(new ColorDrawable(0));
            m5586d();
            if (this.f5229f != null) {
                if (C1995a.this.f5214c.disagreeMode.visitorEntry) {
                    this.f5229f.setVisibility(0);
                } else {
                    this.f5229f.setVisibility(8);
                }
            }
        }

        /* JADX INFO: renamed from: d */
        public void m5586d() {
            Display defaultDisplay = ((Activity) this.f5224a).getWindowManager().getDefaultDisplay();
            if (this.f5224a.getResources().getConfiguration().orientation == 1) {
                TextView textView = this.f5226c;
                double height = defaultDisplay.getHeight();
                Double.isNaN(height);
                textView.setMaxHeight((int) (height * 0.6d));
                return;
            }
            TextView textView2 = this.f5226c;
            double height2 = defaultDisplay.getHeight();
            Double.isNaN(height2);
            textView2.setMaxHeight((int) (height2 * 0.2d));
        }

        public c(Context context) {
            super(context);
            requestWindowFeature(1);
            this.f5224a = context;
            m5585c();
            m5582a();
            if (f.m5588a(this.f5230g.getTag() != null ? this.f5230g.getTag().toString() : "").f5242a) {
                getWindow().setLayout(-1, -1);
            }
        }

        /* JADX INFO: renamed from: a */
        private void m5582a() {
            this.f5228e.setOnClickListener(new f());
            this.f5227d.setOnClickListener(new g());
            Button button = this.f5229f;
            if (button != null) {
                button.setOnClickListener(new h());
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.a$d */
    public interface d {
        /* JADX INFO: renamed from: a */
        void mo5560a();

        /* JADX INFO: renamed from: a */
        void mo5561a(String str);

        void onCancel();
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.a$e */
    /* JADX INFO: loaded from: classes2.dex */
    public static class e {

        /* JADX INFO: renamed from: a */
        public int f5240a;

        /* JADX INFO: renamed from: b */
        public boolean f5241b;

        /* JADX INFO: renamed from: a */
        public static e m5587a(String str) {
            e eVar = new e();
            if (TextUtils.isEmpty(str)) {
                return eVar;
            }
            JSONObject object = JSON.parseObject(str);
            eVar.f5241b = object.getBoolean("linkLine").booleanValue();
            eVar.f5240a = Color.parseColor(object.getString("linkColor"));
            return eVar;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.a$f */
    /* JADX INFO: loaded from: classes2.dex */
    public static class f {

        /* JADX INFO: renamed from: a */
        public boolean f5242a = false;

        /* JADX INFO: renamed from: a */
        public static f m5588a(String str) {
            f fVar = new f();
            if (TextUtils.isEmpty(str)) {
                return fVar;
            }
            JSONObject object = JSON.parseObject(str);
            if (object.containsKey(IApp.ConfigProperty.CONFIG_FULLSCREEN)) {
                fVar.f5242a = object.getBoolean(IApp.ConfigProperty.CONFIG_FULLSCREEN).booleanValue();
            }
            return fVar;
        }
    }

    public C1995a(Context context) {
        this.f5212a = context;
    }

    /* JADX INFO: renamed from: a */
    public void m5574a(int i) {
        if (i != 0) {
            this.f5217f = i;
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5575a(AndroidPrivacyResponse androidPrivacyResponse, boolean z, d dVar) {
        this.f5214c = androidPrivacyResponse;
        this.f5218g = z;
        this.f5219h = dVar;
    }

    /* JADX INFO: renamed from: a */
    public void m5576a(PrivacyManager.InterfaceC1993b interfaceC1993b) {
        this.f5215d = interfaceC1993b;
    }

    /* JADX INFO: renamed from: a */
    public void m5577a(boolean z) {
        this.f5216e = z;
    }

    /* JADX INFO: renamed from: b */
    public PrivacyManager.InterfaceC1993b m5578b() {
        return this.f5215d;
    }

    /* JADX INFO: renamed from: c */
    public boolean m5579c() {
        return this.f5216e;
    }

    /* JADX INFO: renamed from: e */
    public void m5581e() {
        c cVar = new c(this.f5212a);
        this.f5213b = cVar;
        cVar.setCanceledOnTouchOutside(false);
        this.f5213b.setCancelable(false);
        this.f5213b.m5584b();
        this.f5213b.show();
    }

    /* JADX INFO: renamed from: d */
    public boolean m5580d() {
        c cVar = this.f5213b;
        return cVar != null && cVar.isShowing();
    }

    /* JADX INFO: renamed from: a */
    public CharSequence m5572a(String str, e eVar) {
        Spanned spannedFromHtml = Html.fromHtml(str);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(spannedFromHtml);
        for (URLSpan uRLSpan : (URLSpan[]) spannableStringBuilder.getSpans(0, spannedFromHtml.length(), URLSpan.class)) {
            m5568a(spannableStringBuilder, uRLSpan, eVar);
        }
        return spannableStringBuilder;
    }

    /* JADX INFO: renamed from: a */
    private void m5568a(SpannableStringBuilder spannableStringBuilder, URLSpan uRLSpan, e eVar) {
        spannableStringBuilder.setSpan(new a(eVar, uRLSpan), spannableStringBuilder.getSpanStart(uRLSpan), spannableStringBuilder.getSpanEnd(uRLSpan), spannableStringBuilder.getSpanFlags(uRLSpan));
    }

    /* JADX INFO: renamed from: a */
    public void m5573a() {
        c cVar = this.f5213b;
        if (cVar != null) {
            cVar.dismiss();
            this.f5213b = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public int m5563a(Context context, float f2) {
        return (int) ((f2 * context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public int m5566a(String str) {
        if (!TextUtils.isEmpty(str)) {
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "bottom":
                    return 80;
                case "left":
                    return 3;
                case "right":
                    return 5;
            }
        }
        return 17;
    }
}
