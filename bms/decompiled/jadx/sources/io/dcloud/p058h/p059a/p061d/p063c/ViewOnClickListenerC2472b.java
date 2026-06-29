package io.dcloud.p058h.p059a.p061d.p063c;

import android.content.Context;
import android.graphics.BitmapFactory;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import io.dcloud.base.C1853R;
import io.dcloud.p058h.p059a.p060c.AbstractC2459a;
import io.dcloud.p058h.p059a.p061d.p062b.C2468h;
import io.dcloud.p058h.p059a.p064e.C2473a;
import io.dcloud.sdk.base.entry.AdData;
import java.io.IOException;
import java.util.Locale;
import pl.droidsonroids.gif.GifDrawable;

/* JADX INFO: renamed from: io.dcloud.h.a.d.c.b */
/* JADX INFO: loaded from: classes.dex */
public class ViewOnClickListenerC2472b extends RelativeLayout implements View.OnClickListener {

    /* JADX INFO: renamed from: a */
    Drawable f6337a;

    /* JADX INFO: renamed from: b */
    private ViewGroup f6338b;

    /* JADX INFO: renamed from: c */
    private View f6339c;

    /* JADX INFO: renamed from: d */
    private ImageView f6340d;

    /* JADX INFO: renamed from: e */
    private TextView f6341e;

    /* JADX INFO: renamed from: f */
    private AbstractC2459a.c f6342f;

    /* JADX INFO: renamed from: g */
    private AdData f6343g;

    /* JADX INFO: renamed from: h */
    private int f6344h;

    /* JADX INFO: renamed from: io.dcloud.h.a.d.c.b$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (ViewOnClickListenerC2472b.this.f6342f != null) {
                ViewOnClickListenerC2472b.this.f6342f.mo6429i();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.h.a.d.c.b$b */
    /* JADX INFO: loaded from: classes2.dex */
    class b implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ViewGroup f6346a;

        b(ViewGroup viewGroup) {
            this.f6346a = viewGroup;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!C2473a.m6535a(this.f6346a)) {
                if (ViewOnClickListenerC2472b.this.f6342f != null) {
                    ViewOnClickListenerC2472b.this.f6342f.mo6427a(60010, "广告容器不可见");
                    return;
                }
                return;
            }
            ViewOnClickListenerC2472b viewOnClickListenerC2472b = ViewOnClickListenerC2472b.this;
            if (viewOnClickListenerC2472b.f6337a == null) {
                if (viewOnClickListenerC2472b.f6342f != null) {
                    ViewOnClickListenerC2472b.this.f6342f.mo6427a(60004, "图片资源加载失败");
                    return;
                }
                return;
            }
            this.f6346a.removeAllViews();
            this.f6346a.getGlobalVisibleRect(new Rect());
            this.f6346a.getRootView().getGlobalVisibleRect(new Rect());
            this.f6346a.addView(ViewOnClickListenerC2472b.this, new ViewGroup.LayoutParams(-1, -1));
            ViewOnClickListenerC2472b.this.f6343g.m7365a(new RectF(this.f6346a.getX(), this.f6346a.getY(), 0.0f, 0.0f));
            ViewOnClickListenerC2472b.this.f6340d.setImageDrawable(ViewOnClickListenerC2472b.this.f6337a);
            if (ViewOnClickListenerC2472b.this.f6342f != null) {
                ViewOnClickListenerC2472b.this.f6342f.mo6428b();
            }
            ViewOnClickListenerC2472b.this.f6343g.mo7363a();
            C2468h.m6515a().m6522b(ViewOnClickListenerC2472b.this.getContext(), ViewOnClickListenerC2472b.this.f6343g.m7380k());
        }
    }

    public ViewOnClickListenerC2472b(Context context, AbstractC2459a.c cVar, AdData adData) {
        super(context);
        this.f6344h = 5000;
        this.f6342f = cVar;
        this.f6343g = adData;
        this.f6344h = adData.m7378i();
        ViewGroup viewGroup = (ViewGroup) LayoutInflater.from(getContext()).inflate(C1853R.layout.dcloud_ad_splash_container, (ViewGroup) null);
        this.f6338b = viewGroup;
        this.f6339c = viewGroup.findViewById(C1853R.id.ad_dcloud_main_skip);
        this.f6340d = (ImageView) this.f6338b.findViewById(C1853R.id.ad_dcloud_main_img);
        this.f6341e = (TextView) this.f6338b.findViewById(C1853R.id.ad_dcloud_main_click);
        this.f6340d.setOnClickListener(this);
        this.f6339c.setOnClickListener(this);
        addView(this.f6338b, -1);
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        if (adData.m7376g() == null) {
            BitmapFactory.decodeFile(adData.m7375f(), options);
            String str = options.outMimeType;
            if (TextUtils.isEmpty(str) || !str.toLowerCase(Locale.ENGLISH).contains("gif")) {
                this.f6337a = new C2471a(BitmapFactory.decodeFile(adData.m7375f()), getContext());
                return;
            }
            try {
                this.f6337a = new GifDrawable(adData.m7375f());
                return;
            } catch (IOException unused) {
                this.f6337a = new C2471a(BitmapFactory.decodeFile(adData.m7375f()), getContext());
                return;
            }
        }
        BitmapFactory.decodeByteArray(adData.m7376g(), 0, adData.m7376g().length, options);
        String str2 = options.outMimeType;
        if (TextUtils.isEmpty(str2) || !str2.toLowerCase(Locale.ENGLISH).contains("gif")) {
            this.f6337a = new C2471a(BitmapFactory.decodeByteArray(adData.m7376g(), 0, adData.m7376g().length), getContext());
            return;
        }
        try {
            this.f6337a = new GifDrawable(adData.m7376g());
        } catch (IOException unused2) {
            this.f6337a = new C2471a(BitmapFactory.decodeByteArray(adData.m7376g(), 0, adData.m7376g().length), getContext());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.f6343g.m7366a(motionEvent);
        } else if (motionEvent.getAction() == 1) {
            this.f6343g.m7369b(motionEvent);
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view.getId() == C1853R.id.ad_dcloud_main_skip) {
            AbstractC2459a.c cVar = this.f6342f;
            if (cVar != null) {
                cVar.mo6430m();
                return;
            }
            return;
        }
        if (view.getId() == C1853R.id.ad_dcloud_main_img) {
            AbstractC2459a.c cVar2 = this.f6342f;
            if (cVar2 != null) {
                cVar2.mo6426a();
            }
            this.f6343g.m7364a(getContext());
        }
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
    }

    /* JADX INFO: renamed from: a */
    public void m6534a(ViewGroup viewGroup) {
        if (viewGroup == null) {
            return;
        }
        viewGroup.postDelayed(new a(), this.f6344h);
        viewGroup.postDelayed(new b(viewGroup), 50L);
    }
}
