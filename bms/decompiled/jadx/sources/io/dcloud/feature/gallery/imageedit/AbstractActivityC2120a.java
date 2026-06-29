package io.dcloud.feature.gallery.imageedit;

import android.app.Activity;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.RadioGroup;
import android.widget.ViewSwitcher;
import io.dcloud.base.C1853R;
import io.dcloud.feature.gallery.imageedit.DialogC2121b;
import io.dcloud.feature.gallery.imageedit.p046c.C2122a;
import io.dcloud.feature.gallery.imageedit.p046c.EnumC2123b;
import io.dcloud.feature.gallery.imageedit.view.IMGColorGroup;
import io.dcloud.feature.gallery.imageedit.view.IMGView;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.a */
/* JADX INFO: loaded from: classes2.dex */
abstract class AbstractActivityC2120a extends Activity implements View.OnClickListener, DialogC2121b.a, RadioGroup.OnCheckedChangeListener, DialogInterface.OnShowListener, DialogInterface.OnDismissListener, C2122a.b {

    /* JADX INFO: renamed from: a */
    protected IMGView f5629a;

    /* JADX INFO: renamed from: b */
    private RadioGroup f5630b;

    /* JADX INFO: renamed from: c */
    private IMGColorGroup f5631c;

    /* JADX INFO: renamed from: d */
    private DialogC2121b f5632d;

    /* JADX INFO: renamed from: e */
    private View f5633e;

    /* JADX INFO: renamed from: f */
    private View f5634f;

    /* JADX INFO: renamed from: g */
    private View f5635g;

    /* JADX INFO: renamed from: h */
    private ViewSwitcher f5636h;

    /* JADX INFO: renamed from: i */
    private ViewSwitcher f5637i;

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.a$a */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f5638a;

        static {
            int[] iArr = new int[EnumC2123b.values().length];
            f5638a = iArr;
            try {
                iArr[EnumC2123b.DOODLE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f5638a[EnumC2123b.MOSAIC.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f5638a[EnumC2123b.NONE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    AbstractActivityC2120a() {
    }

    /* JADX INFO: renamed from: d */
    private void m5915d() {
        this.f5629a = (IMGView) findViewById(C1853R.id.image_canvas);
        this.f5630b = (RadioGroup) findViewById(C1853R.id.rg_modes);
        this.f5629a.setDoodleTouchListener(this);
        this.f5636h = (ViewSwitcher) findViewById(C1853R.id.vs_op);
        this.f5637i = (ViewSwitcher) findViewById(C1853R.id.vs_op_sub);
        IMGColorGroup iMGColorGroup = (IMGColorGroup) findViewById(C1853R.id.cg_colors);
        this.f5631c = iMGColorGroup;
        iMGColorGroup.setOnCheckedChangeListener(this);
        this.f5633e = findViewById(C1853R.id.layout_op_sub);
        this.f5634f = findViewById(C1853R.id.dcloud_image_edit_head);
        this.f5635g = findViewById(C1853R.id.dcloud_image_edit_foot);
    }

    /* JADX INFO: renamed from: a */
    public void mo5897a() {
        this.f5634f.setVisibility(0);
        this.f5635g.setVisibility(0);
    }

    /* JADX INFO: renamed from: a */
    public abstract void mo5898a(int i);

    /* JADX INFO: renamed from: a */
    public abstract void mo5899a(EnumC2123b enumC2123b);

    /* JADX INFO: renamed from: b */
    public void mo5902b(int i) {
        if (i >= 0) {
            this.f5636h.setDisplayedChild(i);
        }
    }

    /* JADX INFO: renamed from: c */
    public abstract Bitmap mo5903c();

    /* JADX INFO: renamed from: c */
    public void mo5904c(int i) {
        if (i < 0) {
            this.f5633e.setVisibility(8);
        } else {
            this.f5637i.setDisplayedChild(i);
            this.f5633e.setVisibility(0);
        }
    }

    /* JADX INFO: renamed from: e */
    public abstract void mo5905e();

    /* JADX INFO: renamed from: f */
    public abstract void mo5906f();

    /* JADX INFO: renamed from: g */
    public void mo5907g() {
    }

    /* JADX INFO: renamed from: h */
    public abstract void mo5908h();

    /* JADX INFO: renamed from: i */
    public abstract void mo5909i();

    /* JADX INFO: renamed from: j */
    public abstract void mo5910j();

    /* JADX INFO: renamed from: k */
    public abstract void mo5911k();

    /* JADX INFO: renamed from: m */
    public abstract void mo5913m();

    /* JADX INFO: renamed from: n */
    public void mo5914n() {
        int i = a.f5638a[this.f5629a.getMode().ordinal()];
        if (i == 1) {
            this.f5630b.check(C1853R.id.rb_doodle);
            mo5904c(0);
        } else if (i == 2) {
            this.f5630b.check(C1853R.id.rb_mosaic);
            mo5904c(1);
        } else {
            if (i != 3) {
                return;
            }
            this.f5630b.clearCheck();
            mo5904c(-1);
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.f5629a.getMode() == EnumC2123b.CLIP) {
            mo5906f();
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.widget.RadioGroup.OnCheckedChangeListener
    public final void onCheckedChanged(RadioGroup radioGroup, int i) {
        mo5898a(this.f5631c.getCheckColor());
    }

    public void onClick(View view) {
        int id = view.getId();
        if (id == C1853R.id.rb_doodle) {
            mo5899a(EnumC2123b.DOODLE);
            return;
        }
        if (id == C1853R.id.btn_text) {
            mo5912l();
            return;
        }
        if (id == C1853R.id.rb_mosaic) {
            mo5899a(EnumC2123b.MOSAIC);
            return;
        }
        if (id == C1853R.id.btn_clip) {
            mo5899a(EnumC2123b.CLIP);
            return;
        }
        if (id == C1853R.id.btn_undo) {
            mo5913m();
            return;
        }
        if (id == C1853R.id.tv_done) {
            mo5908h();
            return;
        }
        if (id == C1853R.id.tv_cancel) {
            mo5905e();
            return;
        }
        if (id == C1853R.id.ib_clip_cancel) {
            mo5906f();
            return;
        }
        if (id == C1853R.id.ib_clip_done) {
            mo5909i();
        } else if (id == C1853R.id.tv_clip_reset) {
            mo5910j();
        } else if (id == C1853R.id.ib_clip_rotate) {
            mo5911k();
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Bitmap bitmapMo5903c = mo5903c();
        if (bitmapMo5903c != null) {
            setContentView(C1853R.layout.image_edit_activity);
            m5915d();
            this.f5629a.setImageBitmap(bitmapMo5903c);
            mo5907g();
        } else {
            finish();
        }
        int i = Build.VERSION.SDK_INT;
        if (i >= 21) {
            Window window = getWindow();
            window.getDecorView().setSystemUiVisibility(512);
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(0);
            window.setNavigationBarColor(0);
            if (i >= 28) {
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.layoutInDisplayCutoutMode = 1;
                getWindow().setAttributes(attributes);
            }
        }
    }

    public void onDismiss(DialogInterface dialogInterface) {
        this.f5636h.setVisibility(0);
    }

    public void onShow(DialogInterface dialogInterface) {
        this.f5636h.setVisibility(8);
    }

    /* JADX INFO: renamed from: b */
    public void mo5901b() {
        this.f5634f.setVisibility(4);
        this.f5635g.setVisibility(4);
    }

    /* JADX INFO: renamed from: l */
    public void mo5912l() {
        if (this.f5632d == null) {
            DialogC2121b dialogC2121b = new DialogC2121b(this, this);
            this.f5632d = dialogC2121b;
            dialogC2121b.setOnShowListener(this);
            this.f5632d.setOnDismissListener(this);
        }
        this.f5632d.show();
    }
}
