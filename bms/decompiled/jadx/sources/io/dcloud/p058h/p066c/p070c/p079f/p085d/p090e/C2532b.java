package io.dcloud.p058h.p066c.p070c.p079f.p085d.p090e;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.target.CustomTarget;
import com.bumptech.glide.request.transition.Transition;
import io.dcloud.p058h.p059a.p064e.C2474b;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p067b.p068a.C2484b;
import io.dcloud.p058h.p066c.p070c.p071a.C2488b;
import io.dcloud.p058h.p066c.p070c.p072b.C2491a;
import io.dcloud.p058h.p066c.p070c.p072b.p073b.C2493b;
import io.dcloud.p058h.p066c.p070c.p079f.p080a.InterfaceC2515c;
import io.dcloud.p058h.p066c.p070c.p079f.p085d.p091f.C2533a;
import io.dcloud.sdk.core.adapter.IAdAdapter;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.entry.SplashAOLConfig;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.module.DCBaseAOL;
import io.dcloud.sdk.core.module.DCBaseAOLLoader;
import io.dcloud.sdk.core.p097b.C2649a;
import io.dcloud.sdk.core.util.AdSizeUtil;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import java.util.Iterator;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.e.b */
/* JADX INFO: loaded from: classes.dex */
public class C2532b extends C2533a {

    /* JADX INFO: renamed from: x */
    private SplashAOLConfig f6626x;

    /* JADX INFO: renamed from: y */
    private final Queue<DCBaseAOLLoader> f6627y;

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.e.b$b */
    public class b extends C2491a.b {
        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.b
        /* JADX INFO: renamed from: a */
        public void mo6757a(JSONArray jSONArray) {
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.b
        /* JADX INFO: renamed from: a */
        public void mo6758a(JSONArray jSONArray, boolean z) {
            if (jSONArray == null || jSONArray.length() == 0) {
                Iterator it = C2532b.this.f6627y.iterator();
                while (it.hasNext()) {
                    ((C2484b) ((DCBaseAOL) it.next())).m6633a((JSONArray) null, true);
                }
                return;
            }
            int i = 0;
            if (C2532b.this.f6627y.size() <= 0) {
                while (i < jSONArray.length()) {
                    C2484b c2484b = (C2484b) C2532b.this.m6984s();
                    if (c2484b != null) {
                        JSONArray jSONArray2 = new JSONArray();
                        jSONArray2.put(jSONArray.opt(i));
                        c2484b.m6633a(jSONArray2, true);
                        C2532b.this.f6627y.add(c2484b);
                    }
                    i++;
                }
                return;
            }
            for (DCBaseAOL dCBaseAOL : C2532b.this.f6627y) {
                if (jSONArray.length() > i) {
                    JSONArray jSONArray3 = new JSONArray();
                    jSONArray3.put(jSONArray.opt(i));
                    ((C2484b) dCBaseAOL).m6633a(jSONArray3, true);
                } else {
                    ((C2484b) dCBaseAOL).m6633a((JSONArray) null, true);
                }
                i++;
            }
            if (jSONArray.length() > i) {
                for (int i2 = i; i2 < jSONArray.length(); i2++) {
                    C2484b c2484b2 = (C2484b) C2532b.this.m6984s();
                    if (c2484b2 != null) {
                        JSONArray jSONArray4 = new JSONArray();
                        jSONArray4.put(jSONArray.opt(i));
                        c2484b2.m6633a(jSONArray4, true);
                        C2532b.this.f6627y.add(c2484b2);
                    }
                }
            }
        }

        public b() {
            super("");
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.b, io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6626a(JSONObject jSONObject) {
            super.mo6626a(jSONObject);
            try {
                JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
                jSONObject2.remove("cfgs");
                ((C2533a) C2532b.this).f6632s.getClass().getDeclaredMethod("getConfig", JSONObject.class).invoke(((C2533a) C2532b.this).f6632s, jSONObject2);
            } catch (Exception unused) {
            }
            C2532b.this.m6873a(jSONObject);
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.b, io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6625a(int i, String str) {
            super.mo6625a(i, str);
            C2532b.this.m6874b(i, str);
        }
    }

    public C2532b(Activity activity, int i) {
        super(activity, i);
        this.f6627y = new ConcurrentLinkedQueue();
        m6871a(new b());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: s */
    public DCBaseAOLLoader m6984s() {
        IAdAdapter iAdAdapterM7411b = C2649a.m7407b().m7411b("dcloud");
        if (iAdAdapterM7411b == null) {
            return null;
        }
        DCBaseAOLLoader ad = iAdAdapterM7411b.getAd(mo6852a(), this.f6568b);
        this.f6627y.add(ad);
        return ad;
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c
    /* JADX INFO: renamed from: d */
    protected int mo6875d() {
        return 1;
    }

    /* JADX INFO: renamed from: t */
    public SplashAOLConfig m6989t() {
        return this.f6626x;
    }

    /* JADX INFO: renamed from: b */
    protected void m6988b(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        String strOptString = jSONObject.optString("src");
        if (TextUtils.isEmpty(strOptString)) {
            return;
        }
        Glide.with(mo6852a()).asBitmap().load(strOptString).into(new a(jSONObject));
    }

    /* JADX INFO: renamed from: a */
    public void mo6985a(ViewGroup viewGroup) {
        DCBaseAOL dCBaseAOL = this.f6633t;
        if (dCBaseAOL instanceof DCBaseAOLLoader) {
            ((DCBaseAOLLoader) dCBaseAOL).showIn(viewGroup);
        }
    }

    /* JADX INFO: renamed from: b */
    protected void mo6987b(final RelativeLayout relativeLayout, final FrameLayout.LayoutParams layoutParams) {
        MainHandlerUtil.getMainHandler().post(new Runnable() { // from class: io.dcloud.h.c.c.f.d.e.b$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m6967a(relativeLayout, layoutParams);
            }
        });
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a, io.dcloud.p058h.p066c.p070c.p079f.p083c.p084d.InterfaceC2523a
    /* JADX INFO: renamed from: b */
    public DCBaseAOLLoader mo6857b() {
        if (this.f6627y.isEmpty()) {
            return m6984s();
        }
        return this.f6627y.remove();
    }

    /* JADX INFO: renamed from: a */
    public void m6986a(SplashAOLConfig splashAOLConfig, InterfaceC2515c interfaceC2515c) {
        this.f6626x = splashAOLConfig;
        super.mo6943a(new DCloudAOLSlot.Builder().height(splashAOLConfig.getHeight()).width(splashAOLConfig.getWidth()).build(), interfaceC2515c);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public /* synthetic */ void m6967a(RelativeLayout relativeLayout, FrameLayout.LayoutParams layoutParams) {
        InterfaceC2515c interfaceC2515c = this.f6632s;
        if (interfaceC2515c instanceof AOLLoader.SplashAOLLoadListener) {
            ((AOLLoader.SplashAOLLoadListener) interfaceC2515c).redBag(relativeLayout, layoutParams);
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a, io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c
    /* JADX INFO: renamed from: a */
    protected void mo6855a(C2488b c2488b) {
        super.mo6855a(c2488b);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p078e.AbstractC2510a, io.dcloud.p058h.p066c.p070c.p078e.AbstractRunnableC2512c
    /* JADX INFO: renamed from: a */
    protected void mo6853a(int i, String str) {
        super.mo6853a(i, str);
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.f.d.e.b$a */
    class a extends CustomTarget<Bitmap> {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ JSONObject f6628a;

        a(JSONObject jSONObject) {
            this.f6628a = jSONObject;
        }

        @Override // com.bumptech.glide.request.target.Target
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onResourceReady(Bitmap bitmap, Transition<? super Bitmap> transition) {
            if (this.f6628a.optJSONObject("pos") == null) {
                return;
            }
            final RelativeLayout relativeLayout = new RelativeLayout(C2532b.this.mo6852a());
            ImageView imageView = new ImageView(C2532b.this.mo6852a());
            int iPxFromDp = AdSizeUtil.pxFromDp(r12.optInt("width", -2), C2532b.this.mo6852a().getResources().getDisplayMetrics());
            int iPxFromDp2 = AdSizeUtil.pxFromDp(r12.optInt("height", -2), C2532b.this.mo6852a().getResources().getDisplayMetrics());
            int iPxFromDp3 = AdSizeUtil.pxFromDp(r12.optInt("left", -1), C2532b.this.mo6852a().getResources().getDisplayMetrics());
            int iPxFromDp4 = AdSizeUtil.pxFromDp(r12.optInt("right", -1), C2532b.this.mo6852a().getResources().getDisplayMetrics());
            int iPxFromDp5 = AdSizeUtil.pxFromDp(r12.optInt("top", -1), C2532b.this.mo6852a().getResources().getDisplayMetrics());
            int iPxFromDp6 = AdSizeUtil.pxFromDp(r12.optInt("bottom", -1), C2532b.this.mo6852a().getResources().getDisplayMetrics());
            imageView.setImageBitmap(bitmap);
            imageView.setScaleType(ImageView.ScaleType.FIT_XY);
            relativeLayout.addView(imageView, new ViewGroup.LayoutParams(iPxFromDp, iPxFromDp2));
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
            if (iPxFromDp4 >= 0) {
                layoutParams.rightMargin = iPxFromDp4;
            } else if (iPxFromDp3 >= 0) {
                layoutParams.leftMargin = iPxFromDp3;
            }
            if (iPxFromDp6 >= 0) {
                layoutParams.bottomMargin = iPxFromDp6;
            } else if (iPxFromDp5 >= 0) {
                layoutParams.topMargin = iPxFromDp5;
            }
            if (iPxFromDp3 >= 0) {
                if (iPxFromDp5 >= 0) {
                    layoutParams.gravity = 8388659;
                }
                if (iPxFromDp6 >= 0) {
                    layoutParams.gravity = 8388691;
                }
            }
            if (iPxFromDp4 >= 0) {
                if (iPxFromDp5 >= 0) {
                    layoutParams.gravity = 8388661;
                }
                if (iPxFromDp6 >= 0) {
                    layoutParams.gravity = 8388693;
                }
            }
            final JSONObject jSONObject = this.f6628a;
            imageView.setOnClickListener(new View.OnClickListener() { // from class: io.dcloud.h.c.c.f.d.e.b$a$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m6990a(relativeLayout, jSONObject, view);
                }
            });
            C2532b.this.mo6987b(relativeLayout, layoutParams);
        }

        @Override // com.bumptech.glide.request.target.Target
        public void onLoadCleared(Drawable drawable) {
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: a */
        public /* synthetic */ void m6990a(RelativeLayout relativeLayout, final JSONObject jSONObject, View view) {
            if (relativeLayout.getParent() != null) {
                ((ViewGroup) relativeLayout.getParent()).removeView(relativeLayout);
            }
            String strOptString = jSONObject.optString("click_action", "");
            if (strOptString.equals("browser")) {
                C2474b.m6539c(C2532b.this.mo6852a(), jSONObject.optString("url"));
            } else if (strOptString.equals("url")) {
                C2474b.m6541e(C2532b.this.mo6852a(), jSONObject.optString("url"));
            }
            final String appId = C2482a.m6616d().m6621b().getAppId();
            final String adId = C2482a.m6616d().m6621b().getAdId();
            C2478f.m6557a().m6558a(new Runnable() { // from class: io.dcloud.h.c.c.f.d.e.b$a$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m6991a(appId, jSONObject, adId);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX INFO: renamed from: a */
        public /* synthetic */ void m6991a(String str, JSONObject jSONObject, String str2) {
            C2493b.m6763a(C2532b.this.mo6852a(), str, jSONObject.optString("tid"), str2, 10, "");
        }
    }
}
