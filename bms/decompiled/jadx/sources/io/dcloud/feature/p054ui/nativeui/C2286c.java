package io.dcloud.feature.p054ui.nativeui;

import android.R;
import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ProgressBar;
import android.widget.TextView;
import io.dcloud.PandoraEntryActivity;
import io.dcloud.PdrR;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.EventDispatchManager;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.c */
/* JADX INFO: loaded from: classes2.dex */
class C2286c implements PopupWindow.OnDismissListener, ISysEventListener, EventDispatchManager.ActivityEventDispatchListener {

    /* JADX INFO: renamed from: a */
    public static final String f6186a = "c";

    /* JADX INFO: renamed from: A */
    private int f6187A;

    /* JADX INFO: renamed from: B */
    private int f6188B;

    /* JADX INFO: renamed from: D */
    private long f6190D;

    /* JADX INFO: renamed from: E */
    private String f6191E;

    /* JADX INFO: renamed from: G */
    private String f6193G;

    /* JADX INFO: renamed from: H */
    private AnimationDrawable f6194H;

    /* JADX INFO: renamed from: I */
    private Bitmap f6195I;

    /* JADX INFO: renamed from: J */
    private int f6196J;

    /* JADX INFO: renamed from: M */
    LinearLayout f6199M;

    /* JADX INFO: renamed from: b */
    private Activity f6200b;

    /* JADX INFO: renamed from: c */
    private NativeUIFeatureImpl f6201c;

    /* JADX INFO: renamed from: d */
    private IWebview f6202d;

    /* JADX INFO: renamed from: e */
    private IApp f6203e;

    /* JADX INFO: renamed from: f */
    private String f6204f;

    /* JADX INFO: renamed from: g */
    public String f6205g;

    /* JADX INFO: renamed from: i */
    private PopupWindow f6207i;

    /* JADX INFO: renamed from: j */
    private TextView f6208j;

    /* JADX INFO: renamed from: k */
    private View f6209k;

    /* JADX INFO: renamed from: l */
    private ProgressBar f6210l;

    /* JADX INFO: renamed from: m */
    private ImageView f6211m;

    /* JADX INFO: renamed from: n */
    private String f6212n;

    /* JADX INFO: renamed from: o */
    private String f6213o;

    /* JADX INFO: renamed from: p */
    private LinearLayout f6214p;

    /* JADX INFO: renamed from: q */
    private String f6215q;

    /* JADX INFO: renamed from: r */
    private String f6216r;

    /* JADX INFO: renamed from: t */
    private String f6218t;

    /* JADX INFO: renamed from: u */
    private String f6219u;

    /* JADX INFO: renamed from: v */
    private int f6220v;

    /* JADX INFO: renamed from: w */
    private int f6221w;

    /* JADX INFO: renamed from: y */
    private View f6223y;

    /* JADX INFO: renamed from: z */
    private int f6224z;

    /* JADX INFO: renamed from: h */
    private String f6206h = AbsoluteConst.EVENTS_CLOSE;

    /* JADX INFO: renamed from: s */
    private boolean f6217s = true;

    /* JADX INFO: renamed from: x */
    private int f6222x = -1308622848;

    /* JADX INFO: renamed from: C */
    private boolean f6189C = false;

    /* JADX INFO: renamed from: F */
    private int f6192F = -1;

    /* JADX INFO: renamed from: K */
    private int f6197K = -2;

    /* JADX INFO: renamed from: L */
    private int f6198L = -2;

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.c$a */
    class a implements View.OnTouchListener {
        a() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            return C2286c.this.f6217s;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.c$b */
    class b implements View.OnKeyListener {
        b() {
        }

        @Override // android.view.View.OnKeyListener
        public boolean onKey(View view, int i, KeyEvent keyEvent) {
            if (keyEvent.getAction() == 0 && i == 4) {
                if (AbsoluteConst.EVENTS_CLOSE.equalsIgnoreCase(C2286c.this.f6206h)) {
                    C2286c.this.m6373a();
                    C2286c.this.m6375c();
                    return true;
                }
                if ("transmit".equalsIgnoreCase(C2286c.this.f6206h)) {
                    if (!(C2286c.this.f6200b instanceof PandoraEntryActivity)) {
                        C2286c.this.f6200b.onBackPressed();
                    } else if (C2286c.this.f6202d.canGoBack()) {
                        C2286c.this.f6202d.goBackOrForward(-1);
                    } else {
                        C2286c.this.f6202d.getActivity().onBackPressed();
                    }
                    return false;
                }
                if ("none".equalsIgnoreCase(C2286c.this.f6206h)) {
                    return true;
                }
            }
            return false;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.c$c */
    class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            C2286c.this.m6373a();
            C2286c.this.m6375c();
        }
    }

    C2286c(NativeUIFeatureImpl nativeUIFeatureImpl, IWebview iWebview, String str, JSONObject jSONObject, String str2, Activity activity) {
        this.f6201c = nativeUIFeatureImpl;
        this.f6202d = iWebview;
        this.f6203e = iWebview.obtainApp();
        this.f6204f = str2;
        this.f6200b = activity;
        if (activity instanceof PandoraEntryActivity) {
            this.f6223y = ((AdaFrameItem) iWebview.obtainFrameView()).obtainMainView();
        } else {
            this.f6223y = ((ViewGroup) activity.findViewById(R.id.content)).getChildAt(0);
        }
        this.f6224z = this.f6203e.getInt(0);
        this.f6187A = this.f6203e.getInt(1);
        m6358a(iWebview, jSONObject);
        m6363b();
        m6357a(this.f6214p);
        m6359a(str);
        m6366d();
    }

    /* JADX INFO: renamed from: e */
    private void m6367e() {
        this.f6214p.setFocusable(true);
        this.f6214p.setFocusableInTouchMode(true);
        this.f6214p.setOnKeyListener(new b());
    }

    /* JADX INFO: renamed from: f */
    private void m6368f() {
        if (AbsoluteConst.JSON_VALUE_BLOCK.equalsIgnoreCase(this.f6216r)) {
            this.f6214p.setOrientation(1);
            return;
        }
        if (AbsoluteConst.JSON_VALUE_INLINE.equalsIgnoreCase(this.f6216r)) {
            this.f6214p.setOrientation(0);
        } else if ("none".equalsIgnoreCase(this.f6216r)) {
            this.f6209k.setVisibility(8);
            this.f6210l.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: g */
    private void m6369g() {
        if (TextUtils.isEmpty(this.f6193G)) {
            return;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        byte[] bArrM6361a = new byte[0];
        try {
            bArrM6361a = m6361a(this.f6203e.obtainResInStream(this.f6202d.obtainFullUrl(), this.f6193G));
        } catch (IOException e) {
            e.printStackTrace();
        }
        BitmapFactory.decodeByteArray(bArrM6361a, 0, bArrM6361a.length, options);
        int i = options.outWidth;
        int i2 = options.outHeight;
        if (i == 0 || i2 == 0) {
            return;
        }
        options.inSampleSize = m6356a(i2);
        options.inJustDecodeBounds = false;
        Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrM6361a, 0, bArrM6361a.length, options);
        this.f6195I = bitmapDecodeByteArray;
        if (i % i2 != 0) {
            if (bitmapDecodeByteArray != null) {
                this.f6210l.setVisibility(8);
                this.f6211m.setVisibility(0);
                this.f6211m.setImageBitmap(this.f6195I);
                return;
            }
            return;
        }
        if (bitmapDecodeByteArray != null) {
            int width = bitmapDecodeByteArray.getWidth();
            int height = this.f6195I.getHeight();
            int i3 = width / height;
            if (this.f6190D <= 0) {
                this.f6190D = 100L;
            }
            AnimationDrawable animationDrawable = new AnimationDrawable();
            for (int i4 = 0; i4 < i3; i4++) {
                animationDrawable.addFrame(new BitmapDrawable(Bitmap.createBitmap(this.f6195I, i4 * height, 0, height, height)), (int) this.f6190D);
            }
            animationDrawable.setOneShot(false);
            ViewGroup.LayoutParams layoutParams = this.f6211m.getLayoutParams();
            if (layoutParams != null) {
                int i5 = this.f6192F;
                if (i5 > 0) {
                    height = i5;
                }
                layoutParams.width = height;
                layoutParams.height = height;
                this.f6211m.setLayoutParams(layoutParams);
            }
            this.f6210l.setVisibility(8);
            this.f6211m.setVisibility(0);
            this.f6211m.setBackground(animationDrawable);
            this.f6194H = (AnimationDrawable) this.f6211m.getBackground();
        }
    }

    /* JADX INFO: renamed from: h */
    private void m6370h() {
        Drawable drawable = PdrUtil.isEquals(this.f6219u, "snow") ? PdrUtil.isEquals(this.f6218t, "black") ? this.f6200b.getResources().getDrawable(PdrR.DRAWBLE_PROGRESSBAR_BLACK_SNOW) : this.f6200b.getResources().getDrawable(PdrR.DRAWBLE_PROGRESSBAR_WHITE_SNOW) : PdrUtil.isEquals(this.f6218t, "black") ? this.f6200b.getResources().getDrawable(PdrR.DRAWBLE_PROGRESSBAR_BLACK_CIRCLE) : this.f6200b.getResources().getDrawable(PdrR.DRAWBLE_PROGRESSBAR_WHITE_CIRCLE);
        if (this.f6192F > 0) {
            ProgressBar progressBar = this.f6210l;
            int i = this.f6192F;
            progressBar.setLayoutParams(new LinearLayout.LayoutParams(i, i));
        } else {
            double intrinsicHeight = drawable.getIntrinsicHeight();
            Double.isNaN(intrinsicHeight);
            int i2 = (int) (intrinsicHeight * 0.3d);
            this.f6210l.setLayoutParams(new LinearLayout.LayoutParams(i2, i2));
        }
        this.f6210l.setIndeterminateDrawable(drawable);
    }

    /* JADX INFO: renamed from: i */
    private void m6371i() {
        LinearLayout linearLayout = this.f6214p;
        int i = this.f6220v;
        int i2 = this.f6221w;
        linearLayout.setPadding(i, i2, i, i2);
        GradientDrawable gradientDrawable = (GradientDrawable) this.f6214p.getBackground();
        int i3 = this.f6188B;
        if (i3 > 0) {
            gradientDrawable.setCornerRadius(i3);
        }
        gradientDrawable.setColor(this.f6222x);
        if (this.f6189C) {
            this.f6214p.setOnClickListener(new c());
        }
    }

    /* JADX INFO: renamed from: j */
    private void m6372j() {
        this.f6208j.setTextColor(!PdrUtil.isEmpty(this.f6212n) ? PdrUtil.stringToColor(this.f6212n) : -1);
        if (PdrUtil.isEmpty(this.f6213o)) {
            this.f6208j.setGravity(17);
        } else if ("left".equals(this.f6213o)) {
            this.f6208j.setGravity(3);
        } else if ("right".equals(this.f6213o)) {
            this.f6208j.setGravity(5);
        } else {
            this.f6208j.setGravity(17);
        }
        int i = this.f6196J;
        if (i > 0) {
            this.f6208j.setTextSize(0, i);
        }
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public void onDismiss() {
        Deprecated_JSUtil.execCallback(this.f6202d, this.f6204f, null, JSUtil.f5263OK, false, false);
        this.f6207i = null;
        if (!this.f6217s || (!TextUtils.isEmpty(this.f6206h) && !AbsoluteConst.EVENTS_CLOSE.equalsIgnoreCase(this.f6206h))) {
            this.f6203e.unregisterSysEventListener(this, ISysEventListener.SysEventType.onKeyUp);
            EventDispatchManager.getInstance().removeListener(this);
        }
        Bitmap bitmap = this.f6195I;
        if (bitmap == null || bitmap.isRecycled()) {
            return;
        }
        this.f6195I.recycle();
        System.gc();
    }

    @Override // io.dcloud.common.DHInterface.ISysEventListener
    public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
        if (sysEventType != ISysEventListener.SysEventType.onKeyUp || ((Integer) ((Object[]) obj)[0]).intValue() != 4) {
            return false;
        }
        if ("none".equalsIgnoreCase(this.f6206h)) {
            return true;
        }
        if ("transmit".equalsIgnoreCase(this.f6206h)) {
            return false;
        }
        m6373a();
        m6375c();
        return true;
    }

    /* JADX INFO: renamed from: a */
    private void m6358a(IWebview iWebview, JSONObject jSONObject) {
        if (!JSONUtil.isNull(jSONObject, "background")) {
            this.f6222x = PdrUtil.stringToColor(JSONUtil.getString(jSONObject, "background"));
        }
        if (!PdrUtil.isEmpty(JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_MODAL))) {
            this.f6217s = !PdrUtil.isEquals(AbsoluteConst.FALSE, r0);
        }
        float scale = iWebview.getScale();
        this.f6188B = (int) (PdrUtil.parseInt(JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_ROUND), 10) * scale);
        String string = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_PADLOCK);
        if (!PdrUtil.isEmpty(string)) {
            this.f6189C = Boolean.valueOf(string).booleanValue() | this.f6189C;
        }
        this.f6197K = PdrUtil.convertToScreenInt(JSONUtil.getString(jSONObject, "width"), this.f6224z, this.f6197K, scale);
        this.f6198L = PdrUtil.convertToScreenInt(JSONUtil.getString(jSONObject, "height"), this.f6187A, this.f6198L, scale);
        String string2 = JSONUtil.getString(jSONObject, "back");
        if (!TextUtils.isEmpty(string2)) {
            this.f6206h = string2;
        }
        this.f6218t = JSONUtil.getString(jSONObject, "style");
        if (!JSONUtil.isNull(jSONObject, "color")) {
            this.f6212n = JSONUtil.getString(jSONObject, "color");
        }
        this.f6215q = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_PADDIN);
        if (JSONUtil.isNull(jSONObject, "padding")) {
            int i = PdrUtil.parseInt(this.f6215q, this.f6224z, PdrUtil.parseInt("3%", this.f6224z, 0));
            this.f6221w = i;
            this.f6220v = i;
        } else {
            String string3 = JSONUtil.getString(jSONObject, "padding");
            if (string3.indexOf(37) >= 0) {
                this.f6220v = PdrUtil.convertToScreenInt(string3, this.f6224z, this.f6220v, scale);
                this.f6221w = PdrUtil.convertToScreenInt(string3, this.f6187A, this.f6221w, scale);
            } else {
                int iConvertToScreenInt = PdrUtil.convertToScreenInt(string3, this.f6224z, this.f6221w, scale);
                this.f6221w = iConvertToScreenInt;
                this.f6220v = iConvertToScreenInt;
            }
        }
        if (!JSONUtil.isNull(jSONObject, AbsoluteConst.JSON_KEY_TEXTALIGN)) {
            this.f6213o = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_TEXTALIGN);
        }
        JSONObject jSONObject2 = JSONUtil.getJSONObject(jSONObject, "loading");
        if (jSONObject2 != null) {
            this.f6216r = JSONUtil.getString(jSONObject2, "display");
            this.f6190D = JSONUtil.getLong(jSONObject2, "interval");
            this.f6191E = JSONUtil.getString(jSONObject2, "icon");
            this.f6192F = PdrUtil.convertToScreenInt(JSONUtil.getString(jSONObject2, "height"), this.f6224z, -1, scale);
            this.f6219u = JSONUtil.getString(jSONObject2, "type");
        }
        if (!TextUtils.isEmpty(this.f6191E)) {
            this.f6193G = this.f6191E;
        }
        this.f6196J = PdrUtil.convertToScreenInt(JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_SIZE), this.f6224z, 0, scale);
    }

    /* JADX INFO: renamed from: c */
    public void m6375c() {
        this.f6201c.m6326a(this.f6205g);
        this.f6203e.unregisterSysEventListener(this, ISysEventListener.SysEventType.onKeyUp);
        EventDispatchManager.getInstance().removeListener(this);
    }

    /* JADX INFO: renamed from: b */
    private void m6363b() {
        LinearLayout linearLayout = (LinearLayout) ((LayoutInflater) this.f6200b.getSystemService("layout_inflater")).inflate(NativeUIR.LAYOUT_DIALOG_LAYOUT_LOADING_DCLOUD, (ViewGroup) null, false);
        this.f6199M = linearLayout;
        LinearLayout linearLayout2 = (LinearLayout) linearLayout.findViewById(NativeUIR.DCLOUD_LOADING_LAYOUT_ROOT);
        this.f6214p = linearLayout2;
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) linearLayout2.getLayoutParams();
        layoutParams.width = this.f6197K;
        layoutParams.height = this.f6198L;
        this.f6214p.setLayoutParams(layoutParams);
    }

    /* JADX INFO: renamed from: d */
    private void m6366d() {
        int i;
        int i2;
        if (Build.VERSION.SDK_INT < 23 || !this.f6217s) {
            i = -2;
            i2 = -2;
        } else {
            this.f6217s = false;
            i = -1;
            i2 = -1;
        }
        if (!this.f6217s || (!TextUtils.isEmpty(this.f6206h) && !AbsoluteConst.EVENTS_CLOSE.equalsIgnoreCase(this.f6206h))) {
            if (this.f6200b instanceof PandoraEntryActivity) {
                this.f6203e.registerSysEventListener(this, ISysEventListener.SysEventType.onKeyUp);
            } else {
                EventDispatchManager.getInstance().addListener(this);
            }
        }
        PopupWindow popupWindow = new PopupWindow(this.f6199M, i, i2, this.f6217s);
        this.f6207i = popupWindow;
        popupWindow.showAtLocation(this.f6223y, 17, 0, 0);
        this.f6207i.setOnDismissListener(this);
        this.f6207i.setBackgroundDrawable(new BitmapDrawable());
        this.f6207i.setOutsideTouchable(true);
        this.f6207i.setTouchInterceptor(new a());
        AnimationDrawable animationDrawable = this.f6194H;
        if (animationDrawable == null || animationDrawable.isRunning()) {
            return;
        }
        this.f6194H.start();
    }

    /* JADX INFO: renamed from: b */
    void m6374b(String str) {
        String strTrim = this.f6208j.getText().toString().trim();
        if (!TextUtils.isEmpty(strTrim)) {
            if (strTrim.length() == str.length()) {
                if (this.f6208j.getLayoutParams() != null) {
                    this.f6208j.setLayoutParams(new LinearLayout.LayoutParams(this.f6208j.getWidth(), this.f6208j.getHeight()));
                }
            } else {
                this.f6208j.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
            }
        }
        if (TextUtils.isEmpty(str)) {
            this.f6209k.setVisibility(8);
            this.f6208j.setVisibility(8);
        } else {
            this.f6208j.setText(str);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6357a(View view) {
        this.f6208j = (TextView) view.findViewById(NativeUIR.ID_TEXT_LOADING_DCLOUD);
        this.f6210l = (ProgressBar) view.findViewById(NativeUIR.ID_PROGRESSBAR_LOADING_DCLOUD);
        this.f6211m = (ImageView) view.findViewById(NativeUIR.ID_IMAGE_LOADING_DCLOUD);
        this.f6209k = view.findViewById(NativeUIR.ID_WAITING_SEPARATOR_DCLOUD);
    }

    /* JADX INFO: renamed from: a */
    private void m6359a(String str) {
        m6368f();
        m6372j();
        m6370h();
        m6369g();
        m6374b(str);
        m6367e();
        m6371i();
    }

    /* JADX INFO: renamed from: a */
    private int m6356a(int i) {
        int iMin = Math.min(this.f6224z, this.f6187A);
        int i2 = this.f6220v;
        int i3 = (iMin - i2) - i2;
        if (i3 <= 0 || i <= i3) {
            return 1;
        }
        return i / i3;
    }

    /* JADX INFO: renamed from: a */
    private byte[] m6361a(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[1024];
        while (true) {
            int i = inputStream.read(bArr);
            if (i != -1) {
                byteArrayOutputStream.write(bArr, 0, i);
            } else {
                inputStream.close();
                byteArrayOutputStream.close();
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    void m6373a() {
        PopupWindow popupWindow = this.f6207i;
        if (popupWindow == null || !popupWindow.isShowing()) {
            return;
        }
        try {
            this.f6207i.dismiss();
        } catch (Exception unused) {
            onDismiss();
        }
    }
}
