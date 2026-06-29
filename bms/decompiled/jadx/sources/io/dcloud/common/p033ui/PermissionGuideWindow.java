package io.dcloud.common.p033ui;

import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.amap.api.services.core.AMapException;
import io.dcloud.PdrR;
import io.dcloud.common.DHInterface.IReflectAble;
import io.dcloud.common.adapter.util.MobilePhoneModel;
import io.dcloud.common.p033ui.GifImageView;
import io.dcloud.common.util.DensityUtils;
import io.dcloud.common.util.PdrUtil;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes2.dex */
public class PermissionGuideWindow implements IReflectAble {

    /* JADX INFO: renamed from: a */
    private static WeakReference<PermissionGuideWindow> f5187a;

    /* JADX INFO: renamed from: b */
    private Context f5188b;

    /* JADX INFO: renamed from: c */
    private final Handler f5189c = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: d */
    private WindowManager f5190d;

    /* JADX INFO: renamed from: e */
    private WindowManager.LayoutParams f5191e;

    /* JADX INFO: renamed from: f */
    private ViewGroup f5192f;

    /* JADX INFO: renamed from: io.dcloud.common.ui.PermissionGuideWindow$a */
    class RunnableC1987a implements Runnable {
        RunnableC1987a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            PermissionGuideWindow.this.dismissWindow();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.PermissionGuideWindow$b */
    class ViewOnClickListenerC1988b implements View.OnClickListener {
        ViewOnClickListenerC1988b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            PermissionGuideWindow.this.dismissWindow();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.PermissionGuideWindow$c */
    class C1989c implements GifImageView.InterfaceC1986a {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ ImageView f5195a;

        C1989c(ImageView imageView) {
            this.f5195a = imageView;
        }

        @Override // io.dcloud.common.p033ui.GifImageView.InterfaceC1986a
        /* JADX INFO: renamed from: a */
        public void mo5549a() {
        }

        @Override // io.dcloud.common.p033ui.GifImageView.InterfaceC1986a
        /* JADX INFO: renamed from: a */
        public void mo5550a(float f) {
        }

        @Override // io.dcloud.common.p033ui.GifImageView.InterfaceC1986a
        /* JADX INFO: renamed from: a */
        public void mo5551a(boolean z) {
        }

        @Override // io.dcloud.common.p033ui.GifImageView.InterfaceC1986a
        /* JADX INFO: renamed from: b */
        public void mo5552b() {
        }

        @Override // io.dcloud.common.p033ui.GifImageView.InterfaceC1986a
        /* JADX INFO: renamed from: c */
        public void mo5553c() {
            ImageView imageView = this.f5195a;
            if (imageView != null) {
                imageView.setVisibility(0);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.PermissionGuideWindow$d */
    class ViewOnClickListenerC1990d implements View.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ GifImageView f5197a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ ImageView f5198b;

        ViewOnClickListenerC1990d(GifImageView gifImageView, ImageView imageView) {
            this.f5197a = gifImageView;
            this.f5198b = imageView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            GifImageView gifImageView = this.f5197a;
            if (gifImageView != null) {
                gifImageView.pause();
            }
            ImageView imageView = this.f5198b;
            if (imageView != null) {
                imageView.setVisibility(0);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.PermissionGuideWindow$e */
    class ViewOnClickListenerC1991e implements View.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ GifImageView f5200a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ ImageView f5201b;

        ViewOnClickListenerC1991e(GifImageView gifImageView, ImageView imageView) {
            this.f5200a = gifImageView;
            this.f5201b = imageView;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            GifImageView gifImageView = this.f5200a;
            if (gifImageView != null) {
                gifImageView.play();
            }
            ImageView imageView = this.f5201b;
            if (imageView != null) {
                imageView.setVisibility(8);
            }
        }
    }

    public PermissionGuideWindow(Context context) {
        this.f5188b = context.getApplicationContext();
    }

    public static PermissionGuideWindow getInstance(Context context) {
        WeakReference<PermissionGuideWindow> weakReference = f5187a;
        if (weakReference == null || weakReference.get() == null) {
            f5187a = new WeakReference<>(new PermissionGuideWindow(context));
        }
        return f5187a.get();
    }

    public void dismissWindowDelayed(long j) {
        this.f5189c.postDelayed(new RunnableC1987a(), j);
    }

    public void dismissWindow() {
        try {
            WindowManager windowManager = this.f5190d;
            if (windowManager != null) {
                windowManager.removeView(this.f5192f);
                this.f5192f.removeAllViews();
                this.f5192f = null;
                this.f5190d = null;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void showWindow(String str, int i) {
        if (i == 0) {
            return;
        }
        try {
            if (this.f5190d == null) {
                this.f5190d = (WindowManager) this.f5188b.getSystemService("window");
                WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
                this.f5191e = layoutParams;
                layoutParams.gravity = 21;
                layoutParams.type = 2005;
                if (Build.BRAND.equalsIgnoreCase(MobilePhoneModel.XIAOMI) && Build.VERSION.SDK_INT >= 25) {
                    this.f5191e.type = AMapException.CODE_AMAP_SERVICE_MAINTENANCE;
                }
                WindowManager.LayoutParams layoutParams2 = this.f5191e;
                layoutParams2.format = -3;
                layoutParams2.flags = 40;
                layoutParams2.width = DensityUtils.dip2px(this.f5188b, 220.0f);
                this.f5191e.height = -2;
            }
            if (this.f5192f == null) {
                this.f5192f = (ViewGroup) LayoutInflater.from(this.f5188b).inflate(PdrR.DCLOUD_SHORTCUT_PERMISSION_GUIDE_LAYOUT, (ViewGroup) null);
            }
            if (this.f5192f.getParent() != null) {
                this.f5190d.removeViewImmediate(this.f5192f);
            }
            this.f5190d.addView(this.f5192f, this.f5191e);
            this.f5192f.findViewById(PdrR.DCLOUD_GUIDE_CLOSE).setOnClickListener(new ViewOnClickListenerC1988b());
            ImageView imageView = (ImageView) this.f5192f.findViewById(PdrR.DCLOUD_GUIDE_PLAY);
            GifImageView gifImageView = (GifImageView) this.f5192f.findViewById(PdrR.DCLOUD_GUIDE_GIFVIEW);
            RelativeLayout relativeLayout = (RelativeLayout) this.f5192f.findViewById(PdrR.DCLOUD_GUIDE_PLAY_LAYOUT);
            TextView textView = (TextView) this.f5192f.findViewById(PdrR.DCLOUD_GUIDE_TIP);
            if (!PdrUtil.isEmpty(str)) {
                textView.setText(str);
            }
            if (1 == i) {
                relativeLayout.setVisibility(8);
                gifImageView.setVisibility(8);
            } else {
                gifImageView.setGifResource(i);
            }
            gifImageView.setOnPlayListener(new C1989c(imageView));
            gifImageView.setOnClickListener(new ViewOnClickListenerC1990d(gifImageView, imageView));
            imageView.setOnClickListener(new ViewOnClickListenerC1991e(gifImageView, imageView));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
