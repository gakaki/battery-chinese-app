package io.dcloud.sdk.base.dcloud;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import io.dcloud.WebAppActivity;
import io.dcloud.base.C1853R;
import io.dcloud.p058h.p059a.C2457a;
import io.dcloud.sdk.base.dcloud.ADHandler;
import io.dcloud.sdk.core.util.ReflectUtil;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.j */
/* JADX INFO: loaded from: classes.dex */
public class C2632j {

    /* JADX INFO: renamed from: a */
    InterfaceC2628f f7012a;

    /* JADX INFO: renamed from: b */
    ADHandler.C2619e f7013b;

    /* JADX INFO: renamed from: c */
    View f7014c;

    /* JADX INFO: renamed from: d */
    View f7015d;

    /* JADX INFO: renamed from: h */
    Context f7019h;

    /* JADX INFO: renamed from: e */
    boolean f7016e = false;

    /* JADX INFO: renamed from: f */
    boolean f7017f = false;

    /* JADX INFO: renamed from: g */
    boolean f7018g = false;

    /* JADX INFO: renamed from: i */
    BroadcastReceiver f7020i = new b();

    /* JADX INFO: renamed from: j */
    private final Runnable f7021j = new Runnable() { // from class: io.dcloud.sdk.base.dcloud.j$$ExternalSyntheticLambda0
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.m7331a();
        }
    };

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.j$a */
    class a implements InterfaceC2631i {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Context f7022a;

        a(Context context) {
            this.f7022a = context;
        }

        @Override // io.dcloud.sdk.base.dcloud.InterfaceC2631i
        public void onReceiver(JSONObject jSONObject) {
            ADHandler.m7262a("adh", "listenADReceive----------------onReceiver-");
            C2632j c2632j = C2632j.this;
            if (c2632j.f7017f) {
                return;
            }
            Context context = c2632j.f7019h;
            ADHandler.C2619e c2619e = c2632j.f7013b;
            ADHandler.m7248a(context, c2619e.f6948h, c2619e);
            if (C2632j.this.f7013b.m7274a()) {
                C2632j.this.m7336c();
            } else {
                C2632j.this.m7337a(this.f7022a);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.j$b */
    class b extends BroadcastReceiver {
        b() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (C2632j.this.f7017f) {
                return;
            }
            String stringExtra = intent.getStringExtra("src");
            if (TextUtils.isEmpty(stringExtra) || C2632j.this.f7013b.m7276c() == null || !C2632j.this.f7013b.m7275b().optString("src").equalsIgnoreCase(stringExtra)) {
                return;
            }
            if (!intent.getBooleanExtra("downloadImage", false)) {
                C2632j.this.m7331a();
                return;
            }
            ADHandler.C2619e c2619e = C2632j.this.f7013b;
            ADHandler.m7248a(context, c2619e.f6948h, c2619e);
            if (C2632j.this.f7013b.m7274a()) {
                C2632j.this.m7336c();
            } else {
                C2632j.this.m7331a();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.j$c */
    class c implements View.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Context f7025a;

        c(Context context) {
            this.f7025a = context;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            try {
                C2632j.this.f7013b.m7276c().put("down_x", Math.round(C2632j.this.f7013b.f6941a.getX()));
                C2632j.this.f7013b.m7276c().put("down_y", Math.round(C2632j.this.f7013b.f6941a.getY()));
                C2632j.this.f7013b.m7276c().put("up_x", Math.round(C2632j.this.f7013b.f6942b.getX()));
                C2632j.this.f7013b.m7276c().put("up_y", C2632j.this.f7013b.f6942b.getY());
                C2632j.this.f7013b.m7276c().put("relative_down_x", Math.round(C2632j.this.f7013b.f6941a.getX() - view.getX()));
                C2632j.this.f7013b.m7276c().put("relative_down_y", Math.round(C2632j.this.f7013b.f6941a.getY() - view.getY()));
                C2632j.this.f7013b.m7276c().put("relative_up_x", Math.round(C2632j.this.f7013b.f6942b.getX() - view.getX()));
                C2632j.this.f7013b.m7276c().put("relative_up_y", Math.round(C2632j.this.f7013b.f6942b.getY() - view.getY()));
                C2632j.this.f7013b.m7276c().put("dw", C2457a.m6419b(this.f7025a));
                C2632j.this.f7013b.m7276c().put("dh", C2457a.m6417a(this.f7025a));
            } catch (Exception e) {
                e.printStackTrace();
            }
            Context context = this.f7025a;
            ADHandler.m7255a(context, C2632j.this.f7013b, ADHandler.m7250a(context, "adid"));
            view.setOnClickListener(null);
            C2632j c2632j = C2632j.this;
            ADHandler.C2619e c2619e = c2632j.f7013b;
            c2619e.f6941a = null;
            c2619e.f6942b = null;
            c2632j.f7012a.onClicked();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.j$d */
    class d implements View.OnTouchListener {
        d() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                C2632j.this.f7013b.f6941a = motionEvent;
                return false;
            }
            if (motionEvent.getAction() != 1) {
                return false;
            }
            C2632j.this.f7013b.f6942b = motionEvent;
            return false;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.dcloud.j$e */
    class e implements View.OnClickListener {
        e() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            C2632j c2632j = C2632j.this;
            c2632j.f7015d.removeCallbacks(c2632j.f7021j);
            C2632j.this.m7331a();
        }
    }

    public C2632j(Context context, ADHandler.C2619e c2619e, ViewGroup viewGroup, InterfaceC2628f interfaceC2628f) {
        this.f7012a = null;
        this.f7014c = null;
        this.f7015d = null;
        this.f7012a = interfaceC2628f;
        this.f7013b = c2619e;
        this.f7019h = context;
        View viewInflate = LayoutInflater.from(context).inflate(C1853R.layout.dcloud_ad_main_container, (ViewGroup) null);
        this.f7015d = viewInflate;
        viewGroup.addView(viewInflate);
        this.f7014c = (TextView) this.f7015d.findViewById(C1853R.id.ad_dcloud_main_skip);
        if (this.f7013b.m7274a()) {
            ADHandler.m7262a("SplashADViewWrapper", "use cache AdData");
            m7332a(context, this.f7015d);
        } else {
            ADHandler.m7262a("adh", "listenADReceive-----------------");
            this.f7013b.m7271a(context, new a(context));
        }
    }

    /* JADX INFO: renamed from: a */
    public void m7337a(Context context) {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("ad_img_downlaod_receive");
        LocalBroadcastManager.getInstance(context).registerReceiver(this.f7020i, intentFilter);
        this.f7018g = true;
    }

    /* JADX INFO: renamed from: b */
    public void m7338b() {
        ADHandler.m7262a("ADReceive", "onWillCloseSplash ");
        this.f7016e = true;
        if (this.f7014c != null && this.f7013b.m7274a()) {
            this.f7014c.setVisibility(0);
        }
        this.f7015d.postDelayed(this.f7021j, WebAppActivity.SPLASH_SECOND);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: c */
    public void m7336c() {
        if (this.f7016e) {
            this.f7015d.removeCallbacks(this.f7021j);
            this.f7015d.postDelayed(this.f7021j, 2000L);
        }
        m7332a(this.f7019h, this.f7015d);
    }

    /* JADX INFO: renamed from: a */
    private void m7332a(Context context, View view) {
        ADHandler.m7262a("ADReceive", "initAdMainView ");
        FrameLayout frameLayout = (FrameLayout) view.findViewById(C1853R.id.ad_dcloud_main_img);
        frameLayout.setOnClickListener(new c(context));
        frameLayout.setOnTouchListener(new d());
        Object obj = this.f7013b.f6945e;
        if (obj instanceof Bitmap) {
            ADHandler.C2619e c2619e = this.f7013b;
            frameLayout.addView(new C2629g(context, (Bitmap) c2619e.f6945e, c2619e), -1, -1);
        } else if (obj instanceof Drawable) {
            ImageView imageView = (ImageView) ReflectUtil.newInstance("pl.droidsonroids.gif.GifImageView", new Class[]{Context.class}, new Object[]{context});
            imageView.setScaleType(ImageView.ScaleType.FIT_XY);
            imageView.setImageDrawable((Drawable) this.f7013b.f6945e);
            frameLayout.addView(imageView, -1, -1);
        }
        if (this.f7016e) {
            this.f7014c.setVisibility(0);
        }
        this.f7014c.setOnClickListener(new e());
        ADHandler.m7269c(context, this.f7013b, ADHandler.m7250a(context, "adid"));
        this.f7012a.onShow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7331a() {
        this.f7012a.onFinishShow();
        View view = this.f7015d;
        if (view != null && view.getParent() != null) {
            ((ViewGroup) this.f7015d.getParent()).removeView(this.f7015d);
        }
        this.f7017f = true;
        Object obj = this.f7013b.f6945e;
        if (obj instanceof Bitmap) {
            Bitmap bitmap = (Bitmap) obj;
            if (!bitmap.isRecycled()) {
                bitmap.recycle();
            }
        }
        this.f7016e = false;
        if (this.f7018g) {
            LocalBroadcastManager.getInstance(this.f7019h).unregisterReceiver(this.f7020i);
        }
    }
}
