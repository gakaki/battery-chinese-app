package io.dcloud.common.core.p031ui;

import android.content.Context;
import android.graphics.Rect;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.webkit.WebView;
import android.widget.AbsoluteLayout;
import android.widget.FrameLayout;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.view.gesture.WXGesture;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.INativeView;
import io.dcloud.common.adapter.util.DragBean;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.nineoldandroids.animation.Animator;
import io.dcloud.nineoldandroids.animation.ValueAnimator;
import io.dcloud.nineoldandroids.view.ViewHelper;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.regex.Pattern;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.common.core.ui.g */
/* JADX INFO: loaded from: classes2.dex */
public class C1978g {

    /* JADX INFO: renamed from: a */
    private static boolean f4965a = false;

    /* JADX INFO: renamed from: B */
    private String f4967B;

    /* JADX INFO: renamed from: D */
    private String f4969D;

    /* JADX INFO: renamed from: E */
    private String f4970E;

    /* JADX INFO: renamed from: K */
    private IFrameView f4976K;

    /* JADX INFO: renamed from: L */
    private String f4977L;

    /* JADX INFO: renamed from: M */
    private String f4978M;

    /* JADX INFO: renamed from: N */
    private String f4979N;

    /* JADX INFO: renamed from: O */
    private int f4980O;

    /* JADX INFO: renamed from: P */
    private boolean f4981P;

    /* JADX INFO: renamed from: Q */
    private float f4982Q;

    /* JADX INFO: renamed from: R */
    private int f4983R;

    /* JADX INFO: renamed from: S */
    private int f4984S;

    /* JADX INFO: renamed from: X */
    private int f4989X;

    /* JADX INFO: renamed from: Y */
    private DisplayMetrics f4990Y;

    /* JADX INFO: renamed from: a0 */
    private float f4992a0;

    /* JADX INFO: renamed from: b0 */
    private float f4994b0;

    /* JADX INFO: renamed from: c0 */
    private float f4996c0;

    /* JADX INFO: renamed from: d0 */
    private float f4998d0;

    /* JADX INFO: renamed from: e0 */
    private float f5000e0;

    /* JADX INFO: renamed from: f0 */
    private float f5002f0;

    /* JADX INFO: renamed from: g */
    private VelocityTracker f5003g;

    /* JADX INFO: renamed from: h0 */
    boolean f5006h0;

    /* JADX INFO: renamed from: i */
    private int f5007i;

    /* JADX INFO: renamed from: j */
    private float f5009j;

    /* JADX INFO: renamed from: j0 */
    private Pattern f5010j0;

    /* JADX INFO: renamed from: k */
    private float f5011k;

    /* JADX INFO: renamed from: l */
    private float f5012l;

    /* JADX INFO: renamed from: m */
    private int f5013m;

    /* JADX INFO: renamed from: r */
    private C1973b f5018r;

    /* JADX INFO: renamed from: s */
    private C1973b f5019s;

    /* JADX INFO: renamed from: u */
    private View f5021u;

    /* JADX INFO: renamed from: x */
    private String f5024x;

    /* JADX INFO: renamed from: z */
    private String f5026z;

    /* JADX INFO: renamed from: b */
    private boolean f4993b = false;

    /* JADX INFO: renamed from: c */
    private boolean f4995c = false;

    /* JADX INFO: renamed from: d */
    private boolean f4997d = false;

    /* JADX INFO: renamed from: e */
    private boolean f4999e = false;

    /* JADX INFO: renamed from: f */
    private boolean f5001f = false;

    /* JADX INFO: renamed from: h */
    private boolean f5005h = true;

    /* JADX INFO: renamed from: n */
    private int f5014n = 0;

    /* JADX INFO: renamed from: o */
    private int f5015o = 0;

    /* JADX INFO: renamed from: p */
    private int f5016p = 0;

    /* JADX INFO: renamed from: q */
    private int f5017q = 0;

    /* JADX INFO: renamed from: t */
    private View f5020t = null;

    /* JADX INFO: renamed from: v */
    private boolean f5022v = false;

    /* JADX INFO: renamed from: w */
    private int f5023w = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: y */
    private int f5025y = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: A */
    private int f4966A = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: C */
    private int f4968C = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: F */
    private boolean f4971F = false;

    /* JADX INFO: renamed from: G */
    private boolean f4972G = true;

    /* JADX INFO: renamed from: H */
    private boolean f4973H = true;

    /* JADX INFO: renamed from: I */
    private boolean f4974I = true;

    /* JADX INFO: renamed from: J */
    private int f4975J = -1;

    /* JADX INFO: renamed from: T */
    private boolean f4985T = false;

    /* JADX INFO: renamed from: U */
    private boolean f4986U = false;

    /* JADX INFO: renamed from: V */
    private boolean f4987V = false;

    /* JADX INFO: renamed from: W */
    private int f4988W = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: Z */
    private float f4991Z = 20.0f;

    /* JADX INFO: renamed from: g0 */
    boolean f5004g0 = true;

    /* JADX INFO: renamed from: i0 */
    private String f5008i0 = "^([1-9]|[1-9]\\d|100)$";

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.g$a */
    class a implements ViewTreeObserver.OnGlobalLayoutListener {
        a() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            int i;
            C1978g.this.f5021u.getViewTreeObserver().removeOnGlobalLayoutListener(this);
            C1978g c1978g = C1978g.this;
            boolean z = true;
            if (c1978g.m5391d(c1978g.f4978M)) {
                i = C1978g.this.f5017q;
            } else {
                C1978g c1978g2 = C1978g.this;
                int iM5374b = c1978g2.m5374b(c1978g2.f5021u) / 2;
                Rect rect = new Rect();
                C1978g.this.f5021u.getGlobalVisibleRect(rect);
                if (rect.right - rect.left >= iM5374b) {
                    i = C1978g.this.f5017q;
                } else {
                    i = C1978g.this.f5016p;
                    z = false;
                }
            }
            C1978g c1978g3 = C1978g.this;
            int iM5352a = c1978g3.m5352a(c1978g3.f5021u);
            C1978g c1978g4 = C1978g.this;
            ValueAnimator valueAnimatorM5356a = c1978g4.m5356a(c1978g4.f5021u, iM5352a, i, z);
            if (valueAnimatorM5356a != null) {
                valueAnimatorM5356a.start();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.g$b */
    class b implements ViewTreeObserver.OnGlobalLayoutListener {
        b() {
        }

        /* JADX WARN: Removed duplicated region for block: B:32:0x00e0  */
        /* JADX WARN: Removed duplicated region for block: B:53:0x0166  */
        /* JADX WARN: Removed duplicated region for block: B:63:0x019c  */
        /* JADX WARN: Removed duplicated region for block: B:66:0x01ab  */
        /* JADX WARN: Removed duplicated region for block: B:67:0x01bb  */
        /* JADX WARN: Removed duplicated region for block: B:70:0x01d4  */
        /* JADX WARN: Removed duplicated region for block: B:72:? A[RETURN, SYNTHETIC] */
        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void onGlobalLayout() {
            int i;
            boolean z;
            int i2;
            boolean z2;
            boolean z3;
            ValueAnimator valueAnimatorM5357a;
            C1978g.this.f5020t.getViewTreeObserver().removeOnGlobalLayoutListener(this);
            C1978g c1978g = C1978g.this;
            boolean z4 = true;
            if (!c1978g.m5391d(c1978g.f4978M)) {
                if (C1978g.this.f5021u != null) {
                    C1978g c1978g2 = C1978g.this;
                    int iM5374b = c1978g2.m5374b(c1978g2.f5021u) / 2;
                    Rect rect = new Rect();
                    C1978g.this.f5021u.getGlobalVisibleRect(rect);
                    Rect rect2 = new Rect();
                    C1978g.this.f5020t.getGlobalVisibleRect(rect2);
                    int i3 = rect.left;
                    if (i3 == 0) {
                        int i4 = rect2.left - i3;
                        if (!"right".equals(C1978g.this.f4978M)) {
                            if (!"left".equals(C1978g.this.f4978M)) {
                                i = 0;
                            } else if (i4 <= iM5374b) {
                                i = C1978g.this.f5015o;
                            } else {
                                i = C1978g.this.f5014n;
                            }
                            z = false;
                        } else if (i4 >= iM5374b) {
                            i = C1978g.this.f5015o;
                        } else {
                            i = C1978g.this.f5014n;
                            z = false;
                        }
                    } else if (rect.right == C1978g.this.f4983R) {
                        int i5 = rect.right - rect2.right;
                        if (!"right".equals(C1978g.this.f4978M)) {
                            if ("left".equals(C1978g.this.f4978M)) {
                                if (i5 >= iM5374b) {
                                    i = C1978g.this.f5015o;
                                } else {
                                    i = C1978g.this.f5014n;
                                }
                            }
                            z = false;
                        } else if (i5 <= iM5374b) {
                            i = C1978g.this.f5015o;
                        } else {
                            i = C1978g.this.f5014n;
                            z = false;
                        }
                    }
                } else {
                    Rect rect3 = new Rect();
                    C1978g.this.f5020t.getGlobalVisibleRect(rect3);
                    int i6 = rect3.right - rect3.left;
                    int width = C1978g.this.f5020t.getWidth() / 2;
                    if (!"right".equals(C1978g.this.f4978M) || C1978g.this.f5014n >= 0) {
                        if (!"left".equals(C1978g.this.f4978M) || C1978g.this.f5015o < 0) {
                            if (i6 <= width) {
                                i = C1978g.this.f5015o;
                            } else {
                                i = C1978g.this.f5014n;
                                z = false;
                            }
                        } else if (i6 >= width) {
                            i = C1978g.this.f5015o;
                        } else {
                            i = C1978g.this.f5014n;
                            z = false;
                        }
                    } else if (i6 >= width) {
                        i = C1978g.this.f5015o;
                    } else {
                        i = C1978g.this.f5014n;
                        z = false;
                    }
                }
                if (C1978g.this.f5021u == null) {
                    Rect rect4 = new Rect();
                    C1978g.this.f5021u.getGlobalVisibleRect(rect4);
                    if (rect4.left != 0 ? rect4.right != C1978g.this.f4983R || !"right".equals(C1978g.this.f4978M) : !"left".equals(C1978g.this.f4978M)) {
                        z4 = false;
                    }
                }
                if ("bounce".equalsIgnoreCase(C1978g.this.f4970E)) {
                    i2 = i;
                    z2 = z4;
                    z3 = z;
                } else {
                    int i7 = C1978g.this.f5014n;
                    C1978g.this.f4970E = null;
                    i2 = i7;
                    z3 = false;
                    z2 = false;
                }
                C1978g c1978g3 = C1978g.this;
                int iM5352a = c1978g3.m5352a(c1978g3.f5020t);
                C1978g c1978g4 = C1978g.this;
                valueAnimatorM5357a = c1978g4.m5357a(c1978g4.f5020t, iM5352a, i2, z3, z2);
                if (valueAnimatorM5357a == null) {
                    valueAnimatorM5357a.start();
                    return;
                }
                return;
            }
            i = C1978g.this.f5015o;
            z = true;
            if (C1978g.this.f5021u == null) {
            }
            if ("bounce".equalsIgnoreCase(C1978g.this.f4970E)) {
            }
            C1978g c1978g32 = C1978g.this;
            int iM5352a2 = c1978g32.m5352a(c1978g32.f5020t);
            C1978g c1978g42 = C1978g.this;
            valueAnimatorM5357a = c1978g42.m5357a(c1978g42.f5020t, iM5352a2, i2, z3, z2);
            if (valueAnimatorM5357a == null) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.g$c */
    class c implements ViewTreeObserver.OnGlobalLayoutListener {
        c() {
        }

        /* JADX WARN: Removed duplicated region for block: B:54:0x0201  */
        /* JADX WARN: Removed duplicated region for block: B:57:0x0216  */
        /* JADX WARN: Removed duplicated region for block: B:69:? A[RETURN, SYNTHETIC] */
        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void onGlobalLayout() {
            int i;
            int i2;
            int i3;
            int i4;
            int i5;
            ValueAnimator valueAnimatorM5356a;
            C1978g.this.f5020t.getViewTreeObserver().removeOnGlobalLayoutListener(this);
            C1978g c1978g = C1978g.this;
            boolean z = true;
            int i6 = 0;
            if (c1978g.m5391d(c1978g.f4978M)) {
                int i7 = C1978g.this.f5015o;
                int i8 = C1978g.this.f5017q;
                if (!"bounce".equalsIgnoreCase(C1978g.this.f4970E)) {
                    i6 = i7;
                    i3 = i8;
                    C1978g c1978g2 = C1978g.this;
                    int iM5352a = c1978g2.m5352a(c1978g2.f5020t);
                    C1978g c1978g3 = C1978g.this;
                    valueAnimatorM5356a = c1978g3.m5356a(c1978g3.f5020t, iM5352a, i6, z);
                    if (valueAnimatorM5356a != null) {
                        valueAnimatorM5356a.start();
                    }
                    C1978g c1978g4 = C1978g.this;
                    int iM5352a2 = c1978g4.m5352a(c1978g4.f5021u);
                    if (C1978g.this.f5021u == null) {
                        C1978g c1978g5 = C1978g.this;
                        ValueAnimator valueAnimatorM5356a2 = c1978g5.m5356a(c1978g5.f5021u, iM5352a2, i3, z);
                        if (valueAnimatorM5356a2 != null) {
                            valueAnimatorM5356a2.start();
                            return;
                        }
                        return;
                    }
                    return;
                }
                i4 = C1978g.this.f5014n;
                i5 = C1978g.this.f5016p;
                C1978g.this.f4970E = null;
                i6 = i4;
                i3 = i5;
            } else if ("bounce".equalsIgnoreCase(C1978g.this.f4970E)) {
                i4 = C1978g.this.f5014n;
                i5 = C1978g.this.f5016p;
                C1978g.this.f4970E = null;
                i6 = i4;
                i3 = i5;
            } else {
                int i9 = C1978g.this.f4983R;
                C1978g c1978g6 = C1978g.this;
                int iM5352a3 = c1978g6.m5352a(c1978g6.f5021u);
                C1978g c1978g7 = C1978g.this;
                int iM5374b = c1978g7.m5374b(c1978g7.f5021u) + iM5352a3;
                C1978g c1978g8 = C1978g.this;
                c1978g8.m5352a(c1978g8.f5020t);
                C1978g.this.f5020t.getWidth();
                if (C1978g.this.f5020t.getWidth() >= C1978g.this.f4983R) {
                    if (iM5352a3 <= 0 && iM5374b > 0) {
                        if (iM5374b > 0) {
                            C1978g c1978g9 = C1978g.this;
                            if (iM5374b < c1978g9.m5374b(c1978g9.f5021u)) {
                                C1978g c1978g10 = C1978g.this;
                                if (iM5374b >= c1978g10.m5374b(c1978g10.f5021u) / 2) {
                                    i6 = C1978g.this.f5015o;
                                    i3 = C1978g.this.f5017q;
                                    C1978g c1978g22 = C1978g.this;
                                    int iM5352a4 = c1978g22.m5352a(c1978g22.f5020t);
                                    C1978g c1978g32 = C1978g.this;
                                    valueAnimatorM5356a = c1978g32.m5356a(c1978g32.f5020t, iM5352a4, i6, z);
                                    if (valueAnimatorM5356a != null) {
                                    }
                                    C1978g c1978g42 = C1978g.this;
                                    int iM5352a22 = c1978g42.m5352a(c1978g42.f5021u);
                                    if (C1978g.this.f5021u == null) {
                                    }
                                } else {
                                    i = C1978g.this.f5014n;
                                    i2 = C1978g.this.f5016p;
                                    i6 = i;
                                    i3 = i2;
                                }
                            }
                        }
                        C1978g c1978g11 = C1978g.this;
                        if (iM5374b == c1978g11.m5374b(c1978g11.f5021u)) {
                            C1978g.this.m5381b(true);
                            C1978g c1978g12 = C1978g.this;
                            c1978g12.m5362a(c1978g12.f5020t, C1978g.this.f5015o);
                            C1978g c1978g13 = C1978g.this;
                            c1978g13.m5362a(c1978g13.f5021u, C1978g.this.f5017q);
                            boolean unused = C1978g.f4965a = false;
                            return;
                        }
                        C1978g.this.m5381b(false);
                        C1978g c1978g14 = C1978g.this;
                        c1978g14.m5362a(c1978g14.f5020t, C1978g.this.f5014n);
                        C1978g c1978g15 = C1978g.this;
                        c1978g15.m5362a(c1978g15.f5021u, C1978g.this.f5016p);
                        boolean unused2 = C1978g.f4965a = false;
                        return;
                    }
                    if (iM5352a3 >= i9 || i9 > iM5374b) {
                        C1978g.this.m5381b(false);
                        C1978g c1978g16 = C1978g.this;
                        c1978g16.m5362a(c1978g16.f5020t, C1978g.this.f5014n);
                        C1978g c1978g17 = C1978g.this;
                        c1978g17.m5362a(c1978g17.f5021u, C1978g.this.f5016p);
                        boolean unused3 = C1978g.f4965a = false;
                        return;
                    }
                    int i10 = i9 - iM5352a3;
                    if (i10 > 0) {
                        C1978g c1978g18 = C1978g.this;
                        if (i10 < c1978g18.m5374b(c1978g18.f5021u)) {
                            C1978g c1978g19 = C1978g.this;
                            if (i10 >= c1978g19.m5374b(c1978g19.f5021u) / 2) {
                                i6 = C1978g.this.f5015o;
                                i3 = C1978g.this.f5017q;
                                C1978g c1978g222 = C1978g.this;
                                int iM5352a42 = c1978g222.m5352a(c1978g222.f5020t);
                                C1978g c1978g322 = C1978g.this;
                                valueAnimatorM5356a = c1978g322.m5356a(c1978g322.f5020t, iM5352a42, i6, z);
                                if (valueAnimatorM5356a != null) {
                                }
                                C1978g c1978g422 = C1978g.this;
                                int iM5352a222 = c1978g422.m5352a(c1978g422.f5021u);
                                if (C1978g.this.f5021u == null) {
                                }
                            } else {
                                i = C1978g.this.f5014n;
                                i2 = C1978g.this.f5016p;
                                i6 = i;
                                i3 = i2;
                            }
                        }
                    }
                    C1978g c1978g20 = C1978g.this;
                    if (i10 == c1978g20.m5374b(c1978g20.f5021u)) {
                        C1978g.this.m5381b(true);
                        C1978g c1978g21 = C1978g.this;
                        c1978g21.m5362a(c1978g21.f5020t, C1978g.this.f5015o);
                        C1978g c1978g23 = C1978g.this;
                        c1978g23.m5362a(c1978g23.f5021u, C1978g.this.f5017q);
                        boolean unused4 = C1978g.f4965a = false;
                        return;
                    }
                    C1978g.this.m5381b(false);
                    C1978g c1978g24 = C1978g.this;
                    c1978g24.m5362a(c1978g24.f5020t, C1978g.this.f5014n);
                    C1978g c1978g25 = C1978g.this;
                    c1978g25.m5362a(c1978g25.f5021u, C1978g.this.f5016p);
                    boolean unused5 = C1978g.f4965a = false;
                    return;
                }
                Rect rect = new Rect();
                C1978g.this.f5020t.getGlobalVisibleRect(rect);
                int i11 = rect.right - rect.left;
                int width = C1978g.this.f5020t.getWidth() / 2;
                if (rect.left == 0) {
                    if (i11 <= width) {
                        i6 = C1978g.this.f5015o;
                        i3 = C1978g.this.f5017q;
                        C1978g c1978g2222 = C1978g.this;
                        int iM5352a422 = c1978g2222.m5352a(c1978g2222.f5020t);
                        C1978g c1978g3222 = C1978g.this;
                        valueAnimatorM5356a = c1978g3222.m5356a(c1978g3222.f5020t, iM5352a422, i6, z);
                        if (valueAnimatorM5356a != null) {
                        }
                        C1978g c1978g4222 = C1978g.this;
                        int iM5352a2222 = c1978g4222.m5352a(c1978g4222.f5021u);
                        if (C1978g.this.f5021u == null) {
                        }
                    } else {
                        i = C1978g.this.f5014n;
                        i2 = C1978g.this.f5016p;
                        i6 = i;
                        i3 = i2;
                    }
                } else if (C1978g.this.f4983R != rect.right) {
                    i3 = 0;
                } else if (i11 <= width) {
                    i6 = C1978g.this.f5015o;
                    i3 = C1978g.this.f5017q;
                    C1978g c1978g22222 = C1978g.this;
                    int iM5352a4222 = c1978g22222.m5352a(c1978g22222.f5020t);
                    C1978g c1978g32222 = C1978g.this;
                    valueAnimatorM5356a = c1978g32222.m5356a(c1978g32222.f5020t, iM5352a4222, i6, z);
                    if (valueAnimatorM5356a != null) {
                    }
                    C1978g c1978g42222 = C1978g.this;
                    int iM5352a22222 = c1978g42222.m5352a(c1978g42222.f5021u);
                    if (C1978g.this.f5021u == null) {
                    }
                } else {
                    i = C1978g.this.f5014n;
                    i2 = C1978g.this.f5016p;
                    i6 = i;
                    i3 = i2;
                }
            }
            z = false;
            C1978g c1978g222222 = C1978g.this;
            int iM5352a42222 = c1978g222222.m5352a(c1978g222222.f5020t);
            C1978g c1978g322222 = C1978g.this;
            valueAnimatorM5356a = c1978g322222.m5356a(c1978g322222.f5020t, iM5352a42222, i6, z);
            if (valueAnimatorM5356a != null) {
            }
            C1978g c1978g422222 = C1978g.this;
            int iM5352a222222 = c1978g422222.m5352a(c1978g422222.f5021u);
            if (C1978g.this.f5021u == null) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.g$d */
    class d implements Animator.AnimatorListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ boolean f5030a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ boolean f5031b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ View f5032c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ int f5033d;

        d(boolean z, boolean z2, View view, int i) {
            this.f5030a = z;
            this.f5031b = z2;
            this.f5032c = view;
            this.f5033d = i;
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
        }

        /* JADX WARN: Removed duplicated region for block: B:57:0x0137  */
        /* JADX WARN: Removed duplicated region for block: B:62:0x0149  */
        /* JADX WARN: Removed duplicated region for block: B:64:0x0152  */
        /* JADX WARN: Removed duplicated region for block: B:68:0x01ad  */
        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void onAnimationEnd(Animator animator) {
            C1973b c1973b;
            String str;
            KeyEvent.Callback callback;
            if (C1978g.this.f4985T) {
                C1978g.this.f4985T = false;
                C1978g c1978g = C1978g.this;
                boolean z = this.f5030a;
                c1978g.m5368a("end", z, this.f5031b, z ? "100" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            }
            if (this.f5030a) {
                if (this.f5032c == C1978g.this.f5020t && C1978g.this.f5018r != null) {
                    C1978g c1978g2 = C1978g.this;
                    int iM5352a = c1978g2.m5352a(c1978g2.f5020t);
                    if (iM5352a <= (-C1978g.this.f5020t.getWidth()) || iM5352a >= C1978g.this.f4983R) {
                        C1978g.this.f5018r.popFromViewStack();
                    }
                }
            } else if (this.f5032c == C1978g.this.f5021u) {
                C1978g c1978g3 = C1978g.this;
                int iM5352a2 = c1978g3.m5352a(c1978g3.f5021u);
                if (iM5352a2 <= (-C1978g.this.f4983R) || iM5352a2 >= C1978g.this.f4983R) {
                    if (Integer.MAX_VALUE != C1978g.this.f4988W && C1978g.this.f4988W != iM5352a2) {
                        C1978g c1978g4 = C1978g.this;
                        c1978g4.m5379b(c1978g4.f5021u, C1978g.this.f4988W);
                    }
                    C1978g.this.f4988W = Integer.MAX_VALUE;
                }
                if (!(this.f5032c instanceof INativeView) && C1978g.this.f5019s != null) {
                    C1978g c1978g5 = C1978g.this;
                    int iM5352a3 = c1978g5.m5352a(c1978g5.f5021u);
                    C1978g c1978g6 = C1978g.this;
                    if (iM5352a3 <= (-c1978g6.m5374b(c1978g6.f5021u)) || iM5352a3 >= C1978g.this.f4983R) {
                        C1978g.this.f5019s.popFromViewStack();
                    }
                }
            }
            C1978g.this.m5362a(this.f5032c, this.f5033d);
            View view = this.f5032c;
            if (view != null) {
                if (this.f5031b) {
                    c1973b = null;
                    str = null;
                    if (!"hide".equalsIgnoreCase(str) || AbsoluteConst.EVENTS_CLOSE.equalsIgnoreCase(str)) {
                        callback = this.f5032c;
                        if (!(callback instanceof INativeView)) {
                            String viewId = ((INativeView) callback).getViewId();
                            String viewUUId = ((INativeView) this.f5032c).getViewUUId();
                            if (str.equalsIgnoreCase(AbsoluteConst.EVENTS_CLOSE)) {
                                str = "view_close";
                            }
                            C1978g.this.f5018r.obtainWindowMgr().processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{C1978g.this.f5018r.obtainWebView(), "nativeobj", str, JSONUtil.createJSONArray("['" + viewId + "','" + viewUUId + "']")});
                        } else if (c1973b != null) {
                            c1973b.obtainWindowMgr().processEvent(IMgr.MgrType.FeatureMgr, 1, new Object[]{c1973b.obtainWebView(), AbsoluteConst.F_UI, "execMethod", JSONUtil.createJSONArray("[\"NWindow\",\"" + str + "\",[\"" + c1973b.obtainWebView().getWebviewUUID() + "\",[null,null,null]]]")});
                        }
                    }
                } else {
                    if (view == C1978g.this.f5020t) {
                        c1973b = C1978g.this.f5018r;
                        str = this.f5030a ? C1978g.this.f5024x : C1978g.this.f5026z;
                    } else if (this.f5032c == C1978g.this.f5021u) {
                        c1973b = C1978g.this.f5019s;
                        str = this.f5030a ? C1978g.this.f4967B : C1978g.this.f4969D;
                    }
                    if (!"hide".equalsIgnoreCase(str)) {
                        callback = this.f5032c;
                        if (!(callback instanceof INativeView)) {
                        }
                    }
                }
            }
            if (C1978g.this.f4989X <= 1) {
                boolean unused = C1978g.f4965a = false;
                C1978g.this.f5021u = null;
            }
            if (C1978g.this.f4989X >= 1) {
                C1978g.m5401h(C1978g.this);
            }
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationRepeat(Animator animator) {
        }

        @Override // io.dcloud.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            C1978g.m5398g(C1978g.this);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.g$e */
    class e implements ValueAnimator.AnimatorUpdateListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ View f5035a;

        e(View view) {
            this.f5035a = view;
        }

        @Override // io.dcloud.nineoldandroids.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            ViewGroup.LayoutParams layoutParams = this.f5035a.getLayoutParams();
            View view = this.f5035a;
            if (view instanceof INativeView) {
                C1978g.this.m5379b(view, ((Integer) valueAnimator.getAnimatedValue()).intValue());
                this.f5035a.requestLayout();
                this.f5035a.invalidate();
            } else {
                if (layoutParams instanceof FrameLayout.LayoutParams) {
                    ViewHelper.setX(view, ((Float) valueAnimator.getAnimatedValue()).floatValue());
                    return;
                }
                if (layoutParams instanceof AbsoluteLayout.LayoutParams) {
                    try {
                        ViewHelper.setX(this.f5035a, ((Integer) valueAnimator.getAnimatedValue()).intValue());
                    } catch (Exception unused) {
                        ViewHelper.setX(this.f5035a, ((Float) valueAnimator.getAnimatedValue()).floatValue());
                    }
                    this.f5035a.requestLayout();
                }
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.g$f */
    class f implements ViewTreeObserver.OnGlobalLayoutListener {
        f() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            int iM5374b;
            int iM5374b2;
            int iM5374b3;
            C1978g.this.f5020t.getViewTreeObserver().removeOnGlobalLayoutListener(this);
            C1978g c1978g = C1978g.this;
            boolean z = true;
            if (c1978g.m5391d(c1978g.f4978M)) {
                if ("right".equals(C1978g.this.f4978M)) {
                    iM5374b2 = C1978g.this.f4983R;
                } else if ("left".equals(C1978g.this.f4978M)) {
                    C1978g c1978g2 = C1978g.this;
                    iM5374b3 = c1978g2.m5374b(c1978g2.f5021u);
                    iM5374b2 = -iM5374b3;
                } else {
                    iM5374b2 = 0;
                }
                iM5374b = 0;
            } else {
                View view = (View) C1978g.this.f5020t.getParent();
                int[] iArr = new int[2];
                int[] iArr2 = new int[2];
                int[] iArr3 = new int[2];
                view.getLocationOnScreen(iArr);
                C1978g.this.f5020t.getLocationOnScreen(iArr2);
                C1978g.this.f5021u.getLocationOnScreen(iArr3);
                int width = iArr[0] + view.getWidth();
                int i = iArr2[0];
                C1978g.this.f5020t.getWidth();
                int i2 = iArr3[0];
                C1978g c1978g3 = C1978g.this;
                int iM5374b4 = i2 + c1978g3.m5374b(c1978g3.f5021u);
                int i3 = iArr3[0];
                int i4 = iArr[0];
                if (i3 <= i4 && i4 < iM5374b4) {
                    int i5 = iM5374b4 - i4;
                    if (i5 > 0) {
                        C1978g c1978g4 = C1978g.this;
                        if (i5 < c1978g4.m5374b(c1978g4.f5021u)) {
                            C1978g c1978g5 = C1978g.this;
                            if (i5 <= c1978g5.m5374b(c1978g5.f5021u) / 2) {
                                C1978g c1978g6 = C1978g.this;
                                iM5374b3 = c1978g6.m5374b(c1978g6.f5021u);
                                iM5374b2 = -iM5374b3;
                                iM5374b = 0;
                            } else {
                                C1978g c1978g7 = C1978g.this;
                                iM5374b = c1978g7.m5374b(c1978g7.f5021u);
                                iM5374b2 = 0;
                            }
                        }
                    }
                    C1978g c1978g8 = C1978g.this;
                    if (i5 == c1978g8.m5374b(c1978g8.f5021u)) {
                        C1978g.this.m5370a(false, true);
                        C1978g c1978g9 = C1978g.this;
                        View view2 = c1978g9.f5020t;
                        C1978g c1978g10 = C1978g.this;
                        c1978g9.m5362a(view2, c1978g10.m5374b(c1978g10.f5021u));
                        C1978g c1978g11 = C1978g.this;
                        c1978g11.m5362a(c1978g11.f5021u, 0);
                        boolean unused = C1978g.f4965a = false;
                        return;
                    }
                    C1978g.this.m5370a(true, true);
                    C1978g c1978g12 = C1978g.this;
                    c1978g12.m5362a(c1978g12.f5020t, 0);
                    C1978g c1978g13 = C1978g.this;
                    View view3 = c1978g13.f5021u;
                    C1978g c1978g14 = C1978g.this;
                    c1978g13.m5362a(view3, -c1978g14.m5374b(c1978g14.f5021u));
                    boolean unused2 = C1978g.f4965a = false;
                    return;
                }
                if (i3 >= width || width > iM5374b4) {
                    C1978g.this.m5370a(true, true);
                    C1978g c1978g15 = C1978g.this;
                    c1978g15.m5362a(c1978g15.f5020t, 0);
                    C1978g c1978g16 = C1978g.this;
                    c1978g16.m5362a(c1978g16.f5021u, C1978g.this.f4983R);
                    boolean unused3 = C1978g.f4965a = false;
                    return;
                }
                int i6 = width - i3;
                if (i6 > 0) {
                    C1978g c1978g17 = C1978g.this;
                    if (i6 < c1978g17.m5374b(c1978g17.f5021u)) {
                        C1978g c1978g18 = C1978g.this;
                        if (i6 <= c1978g18.m5374b(c1978g18.f5021u) / 2) {
                            iM5374b2 = C1978g.this.f4983R;
                            iM5374b = 0;
                        } else {
                            C1978g c1978g19 = C1978g.this;
                            int i7 = -c1978g19.m5374b(c1978g19.f5021u);
                            int i8 = C1978g.this.f4983R;
                            C1978g c1978g20 = C1978g.this;
                            iM5374b = i7;
                            iM5374b2 = i8 - c1978g20.m5374b(c1978g20.f5021u);
                        }
                    }
                }
                C1978g c1978g21 = C1978g.this;
                if (i6 != c1978g21.m5374b(c1978g21.f5021u)) {
                    C1978g.this.m5370a(true, true);
                    C1978g c1978g22 = C1978g.this;
                    c1978g22.m5362a(c1978g22.f5020t, 0);
                    C1978g c1978g23 = C1978g.this;
                    c1978g23.m5362a(c1978g23.f5021u, C1978g.this.f4983R);
                    boolean unused4 = C1978g.f4965a = false;
                    return;
                }
                C1978g.this.m5370a(false, true);
                C1978g c1978g24 = C1978g.this;
                View view4 = c1978g24.f5020t;
                C1978g c1978g25 = C1978g.this;
                c1978g24.m5362a(view4, -c1978g25.m5374b(c1978g25.f5021u));
                C1978g c1978g26 = C1978g.this;
                View view5 = c1978g26.f5021u;
                int i9 = C1978g.this.f4983R;
                C1978g c1978g27 = C1978g.this;
                c1978g26.m5362a(view5, i9 - c1978g27.m5374b(c1978g27.f5021u));
                boolean unused5 = C1978g.f4965a = false;
                return;
                z = false;
            }
            C1978g c1978g28 = C1978g.this;
            int iM5352a = c1978g28.m5352a(c1978g28.f5020t);
            if (iM5352a != 0) {
                C1978g c1978g29 = C1978g.this;
                ValueAnimator valueAnimatorM5357a = c1978g29.m5357a(c1978g29.f5020t, iM5352a, iM5374b, z, true);
                if (valueAnimatorM5357a != null) {
                    valueAnimatorM5357a.start();
                }
            }
            C1978g c1978g30 = C1978g.this;
            int iM5352a2 = c1978g30.m5352a(c1978g30.f5021u);
            C1978g c1978g31 = C1978g.this;
            ValueAnimator valueAnimatorM5357a2 = c1978g31.m5357a(c1978g31.f5021u, iM5352a2, iM5374b2, z, true);
            if (valueAnimatorM5357a2 != null) {
                valueAnimatorM5357a2.start();
            }
        }
    }

    public C1978g(IFrameView iFrameView, Context context) {
        f4965a = false;
        this.f4989X = 0;
        if (iFrameView instanceof C1973b) {
            this.f5018r = (C1973b) iFrameView;
            if (this.f4990Y == null) {
                DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
                this.f4990Y = displayMetrics;
                int i = displayMetrics.widthPixels;
                this.f4983R = i;
                this.f4984S = i;
            }
        }
        this.f5007i = ViewConfiguration.get(context).getScaledTouchSlop();
        this.f5010j0 = Pattern.compile(this.f5008i0);
    }

    /* JADX INFO: renamed from: g */
    static /* synthetic */ int m5398g(C1978g c1978g) {
        int i = c1978g.f4989X;
        c1978g.f4989X = i + 1;
        return i;
    }

    /* JADX INFO: renamed from: h */
    static /* synthetic */ int m5401h(C1978g c1978g) {
        int i = c1978g.f4989X;
        c1978g.f4989X = i - 1;
        return i;
    }

    /* JADX INFO: renamed from: c */
    public void m5421c(boolean z) {
        this.f4993b = z;
    }

    /* JADX WARN: Code restructure failed: missing block: B:7:0x000f, code lost:
    
        if (r5 != 3) goto L38;
     */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0048 A[PHI: r2
      0x0048: PHI (r2v16 int) = (r2v15 int), (r2v19 int) binds: [B:12:0x003e, B:15:0x0046] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0051  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0072 A[PHI: r2
      0x0072: PHI (r2v9 int) = (r2v8 int), (r2v12 int) binds: [B:26:0x0068, B:29:0x0070] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:34:0x007b  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0082 A[PHI: r0 r2
      0x0082: PHI (r0v8 float) = (r0v7 float), (r0v7 float), (r0v13 float), (r0v13 float) binds: [B:32:0x0078, B:35:0x0080, B:18:0x004e, B:21:0x0056] A[DONT_GENERATE, DONT_INLINE]
      0x0082: PHI (r2v13 int) = (r2v10 int), (r2v11 int), (r2v17 int), (r2v18 int) binds: [B:32:0x0078, B:35:0x0080, B:18:0x004e, B:21:0x0056] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX INFO: renamed from: d */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean m5390d(MotionEvent motionEvent) {
        int i;
        float rawX = motionEvent.getRawX();
        int action = motionEvent.getAction();
        if (action != 1) {
            if (action == 2) {
                float f2 = (int) (rawX - this.f5009j);
                this.f5009j = rawX;
                float fM5351a = m5351a(f2);
                float fM5352a = m5352a(this.f5020t) + fM5351a;
                float fM5352a2 = fM5351a + m5352a(this.f5021u);
                if ("right".equals(this.f4978M)) {
                    int i2 = this.f5015o;
                    if (fM5352a >= i2) {
                        fM5352a = i2;
                        i = this.f5017q;
                        if (fM5352a2 < i) {
                            fM5352a2 = i;
                            m5379b(this.f5020t, (int) fM5352a);
                            m5379b(this.f5021u, (int) fM5352a2);
                        } else {
                            i = this.f5016p;
                            if (fM5352a2 <= i) {
                            }
                            m5379b(this.f5020t, (int) fM5352a);
                            m5379b(this.f5021u, (int) fM5352a2);
                        }
                    } else {
                        i2 = this.f5014n;
                        if (fM5352a <= i2) {
                        }
                        i = this.f5017q;
                        if (fM5352a2 < i) {
                        }
                    }
                } else {
                    if ("left".equals(this.f4978M)) {
                        int i3 = this.f5014n;
                        if (fM5352a >= i3) {
                            fM5352a = i3;
                            i = this.f5016p;
                            if (fM5352a2 >= i) {
                                i = this.f5017q;
                                if (fM5352a2 <= i) {
                                }
                            }
                        } else {
                            i3 = this.f5015o;
                            if (fM5352a <= i3) {
                            }
                            i = this.f5016p;
                            if (fM5352a2 >= i) {
                            }
                        }
                    }
                    m5379b(this.f5020t, (int) fM5352a);
                    m5379b(this.f5021u, (int) fM5352a2);
                }
            }
            return true;
        }
        this.f5005h = false;
        if (this.f4974I) {
            m5361a();
        }
        return false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:7:0x000f, code lost:
    
        if (r4 != 3) goto L26;
     */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0053 A[PHI: r4
      0x0053: PHI (r4v11 int) = (r4v9 int), (r4v10 int), (r4v13 int), (r4v14 int) binds: [B:20:0x0049, B:23:0x0051, B:12:0x002f, B:15:0x0037] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX INFO: renamed from: f */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean m5397f(MotionEvent motionEvent) {
        int i;
        float rawX = motionEvent.getRawX();
        int action = motionEvent.getAction();
        if (action != 1) {
            if (action == 2) {
                float f2 = rawX - this.f5009j;
                this.f5009j = rawX;
                float fM5352a = m5352a(this.f5021u) + f2;
                if ("right".equals(this.f4978M)) {
                    i = this.f5017q;
                    if (fM5352a > i) {
                        fM5352a = i;
                        m5379b(this.f5021u, (int) fM5352a);
                    } else {
                        i = this.f5016p;
                        if (fM5352a < i) {
                        }
                        m5379b(this.f5021u, (int) fM5352a);
                    }
                } else {
                    if ("left".equals(this.f4978M)) {
                        i = this.f5016p;
                        if (fM5352a <= i) {
                            i = this.f5017q;
                            if (fM5352a < i) {
                            }
                        }
                    }
                    m5379b(this.f5021u, (int) fM5352a);
                }
            }
            return true;
        }
        this.f5005h = false;
        if (this.f4974I) {
            m5387c();
        }
        return false;
    }

    /* JADX WARN: Code restructure failed: missing block: B:7:0x000f, code lost:
    
        if (r4 != 3) goto L26;
     */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0057 A[PHI: r4
      0x0057: PHI (r4v12 int) = (r4v10 int), (r4v11 int), (r4v14 int), (r4v15 int) binds: [B:20:0x004d, B:23:0x0055, B:12:0x0033, B:15:0x003b] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX INFO: renamed from: g */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean m5400g(MotionEvent motionEvent) {
        int i;
        float rawX = motionEvent.getRawX();
        int action = motionEvent.getAction();
        if (action != 1) {
            if (action == 2) {
                float f2 = rawX - this.f5009j;
                this.f5009j = rawX;
                float fM5352a = m5352a(this.f5020t) + m5351a(f2);
                if ("right".equals(this.f4978M)) {
                    i = this.f5015o;
                    if (fM5352a > i) {
                        fM5352a = i;
                        m5379b(this.f5020t, (int) fM5352a);
                    } else {
                        i = this.f5014n;
                        if (fM5352a < i) {
                        }
                        m5379b(this.f5020t, (int) fM5352a);
                    }
                } else {
                    if ("left".equals(this.f4978M)) {
                        i = this.f5014n;
                        if (fM5352a <= i) {
                            i = this.f5015o;
                            if (fM5352a < i) {
                            }
                        }
                    }
                    m5379b(this.f5020t, (int) fM5352a);
                }
            }
            return true;
        }
        this.f5005h = false;
        if (this.f4974I) {
            m5389d();
        }
        return false;
    }

    /* JADX INFO: renamed from: h */
    private boolean m5402h() {
        this.f5014n = m5352a(this.f5020t);
        if ("right".equals(this.f4978M)) {
            int i = this.f5023w;
            if (Integer.MAX_VALUE != i) {
                this.f5015o = i;
                return this.f5014n != i;
            }
            this.f5015o = this.f4983R;
            View view = this.f5021u;
            if (view == null) {
                if (view != null || this.f5014n >= 0) {
                    return true;
                }
                this.f5015o = 0;
                return true;
            }
            if ("bounce".equalsIgnoreCase(this.f4970E)) {
                this.f5015o = this.f5014n + (m5374b(this.f5020t) / 2);
                return true;
            }
            if (m5374b(this.f5021u) >= this.f4983R) {
                return true;
            }
            int iM5352a = m5352a(this.f5020t);
            int iM5352a2 = m5352a(this.f5021u);
            int iM5352a3 = m5352a(this.f5021u) + m5374b(this.f5021u);
            if (iM5352a2 == 0 && iM5352a3 == iM5352a) {
                return false;
            }
            boolean z = this.f4973H;
            if (!z && iM5352a2 == 0) {
                this.f5015o = m5374b(this.f5021u);
                return true;
            }
            if (z && iM5352a3 == 0) {
                this.f5015o = m5374b(this.f5021u);
                return true;
            }
            if (this.f4983R != iM5352a3) {
                return true;
            }
            this.f5015o = 0;
            return true;
        }
        if (!"left".equals(this.f4978M)) {
            return true;
        }
        int i2 = this.f5023w;
        if (Integer.MAX_VALUE != i2) {
            this.f5015o = i2;
            return this.f5014n != i2;
        }
        this.f5015o = -m5374b(this.f5020t);
        View view2 = this.f5021u;
        if (view2 == null) {
            if (view2 != null || this.f5014n <= 0) {
                return true;
            }
            this.f5015o = 0;
            return true;
        }
        if ("bounce".equalsIgnoreCase(this.f4970E)) {
            this.f5015o = this.f5014n - (m5374b(this.f5020t) / 2);
            return true;
        }
        if (m5374b(this.f5021u) >= this.f4983R) {
            return true;
        }
        int iM5352a4 = m5352a(this.f5020t) + m5374b(this.f5020t);
        int iM5352a5 = m5352a(this.f5021u);
        int iM5352a6 = m5352a(this.f5021u) + m5374b(this.f5021u);
        int i3 = this.f4983R;
        if (i3 == iM5352a6 && iM5352a5 == iM5352a4) {
            return false;
        }
        boolean z2 = this.f4973H;
        if (!z2 && i3 == iM5352a6) {
            this.f5015o = -m5374b(this.f5021u);
            return true;
        }
        if (z2 && i3 == iM5352a5) {
            this.f5015o = -m5374b(this.f5021u);
            return true;
        }
        if (iM5352a5 != 0) {
            return true;
        }
        this.f5015o = 0;
        return true;
    }

    /* JADX INFO: renamed from: j */
    private boolean m5406j() {
        return "right".equals(this.f4978M) ? m5352a(this.f5021u) != 0 : ("left".equals(this.f4978M) && m5352a(this.f5021u) + m5374b(this.f5021u) == this.f4983R) ? false : true;
    }

    /* JADX INFO: renamed from: k */
    private void m5408k() {
        float fM5352a = m5352a(this.f5020t);
        this.f4998d0 = fM5352a;
        if (this.f5004g0) {
            float f2 = this.f4992a0;
            if (fM5352a == f2) {
                this.f5006h0 = true;
                this.f5004g0 = false;
                this.f4996c0 = f2;
                m5367a(WXGesture.MOVE, false, WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                return;
            }
        }
        if (Math.abs(fM5352a - this.f4996c0) >= this.f5002f0) {
            this.f5004g0 = true;
            this.f5006h0 = true;
            m5367a(WXGesture.MOVE, false, "" + ((int) ((Math.abs(this.f4998d0 - this.f4992a0) / this.f5000e0) * 100.0f)));
            this.f4996c0 = this.f4998d0;
            return;
        }
        if (this.f5006h0) {
            float f3 = this.f4998d0;
            float f4 = this.f4994b0;
            if (f3 == f4) {
                this.f5006h0 = false;
                this.f5004g0 = true;
                this.f4996c0 = f4;
                m5367a(WXGesture.MOVE, false, "100");
            }
        }
    }

    /* JADX INFO: renamed from: e */
    public HashMap<String, DragBean> m5423e() {
        C1973b c1973b = this.f5018r;
        if (c1973b == null || c1973b.obtainFrameOptions() == null) {
            return null;
        }
        return this.f5018r.obtainFrameOptions().dragData;
    }

    /* JADX INFO: renamed from: e */
    private boolean m5394e(String str) {
        JSONObject jSONObject;
        JSONObject jSONObject2;
        this.f5020t = this.f5018r.obtainMainView();
        this.f5023w = Integer.MAX_VALUE;
        this.f5025y = Integer.MAX_VALUE;
        this.f5024x = null;
        this.f5026z = null;
        HashMap<String, DragBean> mapM5423e = m5423e();
        if (mapM5423e == null || !mapM5423e.containsKey(str)) {
            return false;
        }
        DragBean dragBean = mapM5423e.get(str);
        if (dragBean != null) {
            this.f4977L = dragBean.dragCbId;
            this.f4976K = dragBean.dragCallBackWebView;
            JSONObject jSONObject3 = dragBean.dragCurrentViewOp;
            try {
                this.f4979N = JSONUtil.getString(jSONObject3, "direction");
                if (jSONObject3.has("moveMode")) {
                    String string = JSONUtil.getString(jSONObject3, "moveMode");
                    this.f4970E = string;
                    this.f4972G = "followFinger".equalsIgnoreCase(string) || "follow".equalsIgnoreCase(this.f4970E) || "bounce".equalsIgnoreCase(this.f4970E);
                }
                this.f4991Z = 20.0f;
                if (jSONObject3.has("callbackStep")) {
                    try {
                        if (this.f5010j0.matcher(jSONObject3.getString("callbackStep")).find()) {
                            this.f4991Z = Integer.valueOf(r2).intValue();
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
                if (jSONObject3.has("over") && (jSONObject2 = JSONUtil.getJSONObject(jSONObject3, "over")) != null) {
                    if (jSONObject2.has("left")) {
                        this.f5023w = PdrUtil.parseInt(JSONUtil.getString(jSONObject2, "left"), this.f4983R, Integer.MAX_VALUE);
                    }
                    if (jSONObject2.has("action")) {
                        this.f5024x = JSONUtil.getString(jSONObject2, "action");
                    }
                }
                if (jSONObject3.has(BindingXConstants.STATE_CANCEL) && (jSONObject = JSONUtil.getJSONObject(jSONObject3, BindingXConstants.STATE_CANCEL)) != null) {
                    if (jSONObject.has("left")) {
                        this.f5025y = PdrUtil.parseInt(JSONUtil.getString(jSONObject, "left"), this.f4983R, Integer.MAX_VALUE);
                    }
                    if (jSONObject.has("action")) {
                        this.f5026z = JSONUtil.getString(jSONObject, "action");
                    }
                }
            } catch (Exception e3) {
                e3.printStackTrace();
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: i */
    private void m5403i() {
        float f2 = this.f5014n;
        this.f4992a0 = f2;
        float f3 = this.f5015o;
        this.f4994b0 = f3;
        this.f4998d0 = f2;
        this.f4996c0 = f2;
        float fAbs = Math.abs(f3 - f2);
        this.f5000e0 = fAbs;
        this.f5002f0 = (fAbs * this.f4991Z) / 100.0f;
        this.f5004g0 = true;
        this.f5006h0 = false;
    }

    /* JADX INFO: renamed from: b */
    public void m5420b(MotionEvent motionEvent) {
        DisplayMetrics displayMetrics = this.f4990Y;
        if (displayMetrics != null) {
            this.f4983R = displayMetrics.widthPixels;
        }
        this.f4982Q = motionEvent.getRawX();
        float rawX = motionEvent.getRawX();
        this.f5009j = rawX;
        this.f5012l = rawX;
        this.f5011k = motionEvent.getRawY();
        this.f5005h = false;
        this.f4971F = false;
        this.f5022v = false;
        this.f4987V = false;
        this.f4975J = -1;
        this.f5018r.obtainWebView().loadUrl("javascript:window.__needNotifyNative__=true;");
        this.f5018r.obtainWebView().setWebviewProperty("needTouchEvent", AbsoluteConst.FALSE);
        this.f4981P = false;
        this.f4980O = this.f5018r.obtainWebView().obtainWindowView().getScrollY();
        if (this.f5003g == null) {
            this.f5003g = VelocityTracker.obtain();
        }
        this.f5003g.addMovement(motionEvent);
    }

    /* JADX INFO: renamed from: c */
    public boolean m5422c(MotionEvent motionEvent) {
        View view;
        View view2;
        if (!this.f5005h) {
            return false;
        }
        if (motionEvent.getPointerCount() > 1) {
            return true;
        }
        if (BaseInfo.sDoingAnimation) {
            if (this.f4987V) {
                return false;
            }
            this.f4987V = true;
            motionEvent.setAction(3);
        }
        if (this.f4993b && !this.f5005h) {
            return true;
        }
        if (this.f5003g == null) {
            this.f5003g = VelocityTracker.obtain();
        }
        if (this.f4975J == -1 || f4965a) {
            return false;
        }
        if (2 == motionEvent.getAction()) {
            m5408k();
            if ("left".equals(this.f4978M)) {
                if (motionEvent.getRawX() < this.f5009j) {
                    this.f5003g.addMovement(motionEvent);
                }
            } else if ("right".equals(this.f4978M) && motionEvent.getRawX() > this.f5009j) {
                this.f5003g.addMovement(motionEvent);
            }
        }
        if (1 == motionEvent.getAction() || 3 == motionEvent.getAction()) {
            this.f5003g.addMovement(motionEvent);
        }
        if (this.f4986U) {
            return m5393e(motionEvent);
        }
        boolean z = this.f4971F;
        if (z && this.f4972G && this.f4973H) {
            if ((!m5372a(this.f5018r) && !m5372a(this.f5019s)) || ((view2 = this.f5021u) != null && (view2 instanceof INativeView))) {
                return m5390d(motionEvent);
            }
        } else if (z && !this.f4972G && this.f4973H) {
            if ((!m5372a(this.f5018r) && !m5372a(this.f5019s)) || ((view = this.f5021u) != null && (view instanceof INativeView))) {
                return m5397f(motionEvent);
            }
        } else if (z && !this.f4973H && this.f4972G) {
            if (!m5372a(this.f5018r) && !m5372a(this.f5019s)) {
                return m5400g(motionEvent);
            }
        } else if (!z && this.f4972G && !m5372a(this.f5018r)) {
            return m5400g(motionEvent);
        }
        return true;
    }

    /* JADX INFO: renamed from: a */
    public boolean m5419a(MotionEvent motionEvent) {
        View view;
        View view2;
        String str;
        if (this.f4993b) {
            return true;
        }
        if (m5423e() == null || BaseInfo.sDoingAnimation || f4965a) {
            this.f5005h = false;
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        float rawX = motionEvent.getRawX();
        float rawY = motionEvent.getRawY();
        if (actionMasked == 0 && motionEvent.getEdgeFlags() != 0) {
            return false;
        }
        if (actionMasked == 0) {
            m5420b(motionEvent);
        } else if (actionMasked == 1) {
            this.f5022v = false;
            this.f4975J = -1;
        } else if (actionMasked == 2) {
            if (this.f4980O != this.f5018r.obtainWebView().obtainWindowView().getScrollY()) {
                this.f4981P = true;
            }
            if (this.f4981P) {
                return false;
            }
            float f2 = rawX - this.f5009j;
            if (Math.abs(f2) >= Math.abs(rawY - this.f5011k)) {
                if (this.f5007i * 3 <= Math.abs(motionEvent.getRawX() - this.f4982Q) && AbsoluteConst.FALSE.equals(this.f5018r.obtainWebView().getWebviewProperty("needTouchEvent"))) {
                    if (f2 >= 0.0f) {
                        str = "right";
                        if (!this.f5022v && m5394e("right")) {
                            this.f4978M = "right";
                            this.f5005h = true;
                            this.f5022v = true;
                        }
                    } else {
                        str = "left";
                        if (!this.f5022v && m5394e("left")) {
                            this.f4978M = "left";
                            this.f5005h = true;
                            this.f5022v = true;
                        }
                    }
                    if (-1 == this.f4975J) {
                        this.f5009j = rawX;
                        View viewM5418a = m5418a(str);
                        if (viewM5418a != null) {
                            HashMap<String, DragBean> mapM5423e = m5423e();
                            String strM5386c = m5386c(str);
                            if (mapM5423e != null && mapM5423e.containsKey(strM5386c)) {
                                m5369a(mapM5423e.get(strM5386c).dragBindViewOp);
                            }
                            this.f4978M = str;
                            this.f5005h = true;
                            this.f5021u = viewM5418a;
                            this.f4986U = true;
                            this.f4975J = 1;
                        } else {
                            m5376b(this.f4978M);
                        }
                    }
                }
            }
        }
        if (this.f5005h) {
            if (this.f4986U) {
                this.f5005h = m5406j();
            } else {
                boolean z = this.f4971F;
                if (z && this.f4972G && this.f4973H) {
                    if ((!m5372a(this.f5018r) && !m5372a(this.f5019s)) || ((view2 = this.f5021u) != null && (view2 instanceof INativeView))) {
                        this.f5005h = m5399g();
                    }
                } else if (z && !this.f4972G && this.f4973H) {
                    if ((!m5372a(this.f5018r) && !m5372a(this.f5019s)) || ((view = this.f5021u) != null && (view instanceof INativeView))) {
                        this.f5005h = m5396f();
                    }
                } else if (z || !this.f4972G) {
                    if (!z || this.f4973H || !this.f4972G) {
                        this.f5005h = false;
                    } else if (!m5372a(this.f5018r) && !m5372a(this.f5019s)) {
                        this.f5005h = m5402h();
                    }
                } else if (!m5372a(this.f5018r)) {
                    m5402h();
                }
            }
        }
        if (this.f5005h) {
            if (!m5372a(this.f5018r)) {
                this.f4995c = this.f5018r.obtainWebView().obtainWindowView().isVerticalScrollBarEnabled();
                this.f4997d = this.f5018r.obtainWebView().obtainWindowView().isHorizontalScrollBarEnabled();
                this.f5018r.obtainWebView().obtainWindowView().setVerticalScrollBarEnabled(false);
                this.f5018r.obtainWebView().obtainWindowView().setHorizontalScrollBarEnabled(false);
            }
            View view3 = this.f5021u;
            if (view3 != null && (view3 instanceof com.dcloud.android.widget.AbsoluteLayout)) {
                ((com.dcloud.android.widget.AbsoluteLayout) view3).getDrag().m5421c(true);
                if (!m5372a(this.f5019s)) {
                    this.f4999e = this.f5019s.obtainWebView().obtainWindowView().isVerticalScrollBarEnabled();
                    this.f5001f = this.f5019s.obtainWebView().obtainWindowView().isHorizontalScrollBarEnabled();
                    this.f5019s.obtainWebView().obtainWindowView().setVerticalScrollBarEnabled(false);
                    this.f5019s.obtainWebView().obtainWindowView().setHorizontalScrollBarEnabled(false);
                }
            }
            m5367a("start", false, WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            m5403i();
        }
        return this.f5005h;
    }

    /* JADX INFO: renamed from: f */
    private boolean m5396f() {
        this.f5016p = m5352a(this.f5021u);
        if ("right".equals(this.f4978M)) {
            int i = this.f4966A;
            if (Integer.MAX_VALUE != i) {
                this.f5017q = i;
                return this.f5016p != i;
            }
            this.f5017q = m5374b(this.f5021u);
            int i2 = this.f5016p;
            if (i2 == 0 || i2 == this.f4983R) {
                return false;
            }
            if ("bounce".equalsIgnoreCase(this.f4970E)) {
                this.f5017q = this.f5016p + (m5374b(this.f5020t) / 2);
                return true;
            }
            if (this.f5016p >= 0) {
                return true;
            }
            this.f5017q = 0;
            return true;
        }
        if (!"left".equals(this.f4978M)) {
            return true;
        }
        int i3 = this.f4966A;
        if (Integer.MAX_VALUE != i3) {
            this.f5017q = i3;
            return this.f5016p != i3;
        }
        int iM5374b = m5374b(this.f5021u);
        this.f5017q = -iM5374b;
        if ("bounce".equalsIgnoreCase(this.f4970E)) {
            this.f5017q = this.f5016p - (m5374b(this.f5020t) / 2);
            return true;
        }
        int i4 = this.f4983R;
        if (iM5374b >= i4) {
            if (iM5374b != i4 || this.f5016p <= 0) {
                return true;
            }
            this.f5017q = 0;
            return true;
        }
        int iM5352a = m5352a(this.f5021u) + m5374b(this.f5021u);
        if (iM5352a == this.f4983R || iM5352a == 0) {
            return false;
        }
        Rect rect = new Rect();
        this.f5021u.getGlobalVisibleRect(rect);
        int i5 = this.f4983R;
        if (i5 == rect.left) {
            this.f5017q = i5 - iM5374b;
            return true;
        }
        if (rect.right != 0) {
            return true;
        }
        this.f5017q = 0;
        return true;
    }

    /* JADX INFO: renamed from: b */
    private int m5376b(String str) {
        View view;
        DragBean dragBean;
        int i = this.f4975J;
        if (i != -1) {
            return i;
        }
        this.f5019s = null;
        this.f5021u = null;
        HashMap<String, DragBean> mapM5423e = m5423e();
        if (mapM5423e != null && mapM5423e.containsKey(str) && (dragBean = mapM5423e.get(str)) != null) {
            m5369a(dragBean.dragBindViewOp);
            IFrameView iFrameView = dragBean.dragBindWebView;
            if (iFrameView != null && (iFrameView instanceof C1973b)) {
                this.f4971F = true;
                C1973b c1973b = (C1973b) iFrameView;
                this.f5019s = c1973b;
                this.f5021u = c1973b.obtainMainView();
            } else {
                View view2 = dragBean.nativeView;
                this.f5021u = view2;
                if (view2 != null) {
                    this.f4971F = true;
                }
            }
        }
        if (m5372a(this.f5019s) && ((view = this.f5021u) == null || !(view instanceof INativeView))) {
            this.f4975J = 0;
        } else {
            if (this.f5021u.getVisibility() != 0) {
                this.f5019s = null;
                this.f5021u = null;
                return 0;
            }
            if (this.f5021u.getParent() == null && (this.f5020t.getParent() instanceof FrameLayout) && !(this.f5021u instanceof INativeView)) {
                this.f5019s.pushToViewStack();
            }
            if (!m5371a(this.f5020t, this.f5021u) && !(this.f5021u instanceof INativeView)) {
                this.f5019s = null;
                this.f5021u = null;
                return 0;
            }
            if (!(this.f5021u instanceof INativeView) && this.f4973H && this.f5020t.getParent() != this.f5021u.getParent()) {
                this.f4975J = 0;
                return 0;
            }
            View view3 = this.f5021u;
            if (view3 instanceof INativeView) {
                view3.bringToFront();
            }
            int iM5352a = m5352a(this.f5021u);
            int iM5352a2 = m5352a(this.f5020t);
            if (iM5352a2 == 0) {
                int width = this.f5020t.getWidth();
                int i2 = this.f4983R;
                if (width == i2 && (iM5352a >= i2 || iM5352a <= (-m5374b(this.f5021u)))) {
                    this.f4988W = iM5352a;
                    boolean z = this.f4972G;
                    if (z && this.f4973H) {
                        if ("right".equals(str)) {
                            this.f5013m = iM5352a2 - m5374b(this.f5021u);
                        } else if ("left".equals(str)) {
                            this.f5013m = iM5352a2 + this.f5020t.getWidth();
                        }
                        m5379b(this.f5021u, this.f5013m);
                    } else if (!z && this.f4973H) {
                        if ("right".equals(str)) {
                            this.f5013m = -m5374b(this.f5021u);
                        } else if ("left".equals(str)) {
                            this.f5013m = this.f5020t.getWidth();
                        }
                        m5379b(this.f5021u, this.f5013m);
                    }
                }
            }
            this.f4975J = 1;
        }
        return this.f4975J;
    }

    /* JADX INFO: renamed from: g */
    private boolean m5399g() {
        return m5402h() && m5396f();
    }

    /* JADX INFO: renamed from: d */
    private void m5389d() {
        this.f4985T = true;
        f4965a = true;
        this.f5020t.requestLayout();
        this.f5020t.getViewTreeObserver().addOnGlobalLayoutListener(new b());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: d */
    public boolean m5391d(String str) {
        VelocityTracker velocityTracker = this.f5003g;
        if (velocityTracker == null) {
            return false;
        }
        velocityTracker.computeCurrentVelocity(1000, 1000.0f);
        float xVelocity = velocityTracker.getXVelocity();
        this.f5003g.clear();
        this.f5003g.recycle();
        this.f5003g = null;
        return Math.abs(xVelocity) >= 200.0f;
    }

    /* JADX WARN: Code restructure failed: missing block: B:8:0x0015, code lost:
    
        if (r0 != 3) goto L84;
     */
    /* JADX WARN: Removed duplicated region for block: B:32:0x006d  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x009d  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00b1 A[PHI: r10 r12
      0x00b1: PHI (r10v12 int) = (r10v11 int), (r10v19 int) binds: [B:46:0x00af, B:38:0x008c] A[DONT_GENERATE, DONT_INLINE]
      0x00b1: PHI (r12v1 int) = (r12v0 int), (r12v3 int) binds: [B:46:0x00af, B:38:0x008c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:50:0x00bb  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x00dc  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x00ff  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0123  */
    /* JADX WARN: Removed duplicated region for block: B:73:0x0133  */
    /* JADX INFO: renamed from: e */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean m5393e(MotionEvent motionEvent) {
        float x;
        float x2;
        int iM5352a;
        View view;
        int width;
        int i;
        int action = motionEvent.getAction();
        float rawX = motionEvent.getRawX();
        float rawY = motionEvent.getRawY();
        if (action != 0) {
            if (action != 1) {
                if (action == 2) {
                    float f2 = rawX - this.f5009j;
                    this.f5009j = rawX;
                    ViewGroup.LayoutParams layoutParams = this.f5020t.getLayoutParams();
                    boolean z = layoutParams instanceof FrameLayout.LayoutParams;
                    if (z) {
                        x = ViewHelper.getX(this.f5020t);
                    } else {
                        x = layoutParams instanceof AbsoluteLayout.LayoutParams ? ((AbsoluteLayout.LayoutParams) layoutParams).x : 0.0f;
                    }
                    View view2 = this.f5021u;
                    if (view2 != null) {
                        ViewGroup.LayoutParams layoutParams2 = view2.getLayoutParams();
                        View view3 = this.f5021u;
                        if (view3 instanceof INativeView) {
                            iM5352a = m5352a(view3);
                        } else {
                            if (layoutParams2 instanceof FrameLayout.LayoutParams) {
                                x2 = ViewHelper.getX(view3);
                            } else if (layoutParams2 instanceof AbsoluteLayout.LayoutParams) {
                                iM5352a = ((AbsoluteLayout.LayoutParams) layoutParams2).x;
                            } else {
                                x2 = 0.0f;
                            }
                            if (0.0f != x) {
                                if ("right".equals(this.f4978M)) {
                                    if (x + f2 >= 0.0f) {
                                        f2 = -x;
                                    } else {
                                        width = (int) (this.f5020t.getWidth() + x);
                                        float f3 = width + f2;
                                        i = this.f4983R;
                                        if (f3 >= i) {
                                            f2 = i - width;
                                        }
                                    }
                                } else if ("left".equals(this.f4978M)) {
                                    if (x + f2 > 0.0f) {
                                        width = (int) (this.f5020t.getWidth() + x);
                                        float f4 = width + f2;
                                        i = this.f4983R;
                                        if (f4 <= i) {
                                        }
                                    }
                                }
                            }
                            if (!"right".equals(this.f4978M)) {
                                float f5 = x2 + f2;
                                float f6 = this.f4983R;
                                if (f5 >= f6) {
                                    f2 = f6 - x2;
                                } else {
                                    int iM5374b = (int) (x2 + m5374b(this.f5021u));
                                    float f7 = iM5374b + f2;
                                    int i2 = this.f4983R;
                                    if (f7 <= i2) {
                                        f2 = i2 - iM5374b;
                                    }
                                }
                            } else if ("left".equals(this.f4978M)) {
                                int iM5374b2 = (int) (m5374b(this.f5021u) + x2);
                                if (iM5374b2 + f2 <= 0.0f) {
                                    f2 = -iM5374b2;
                                } else if (x2 + f2 >= 0.0f) {
                                    f2 = -x2;
                                }
                            }
                            if (0.0f != x) {
                                if (z) {
                                    View view4 = this.f5020t;
                                    ViewHelper.setX(view4, ViewHelper.getX(view4) + f2);
                                } else if (layoutParams instanceof AbsoluteLayout.LayoutParams) {
                                    ((AbsoluteLayout.LayoutParams) layoutParams).x += (int) f2;
                                    this.f5020t.requestLayout();
                                }
                            }
                            view = this.f5021u;
                            if (!(view instanceof INativeView)) {
                                m5379b(view, (int) (x + f2));
                                this.f5021u.requestLayout();
                                this.f5021u.invalidate();
                            } else if (layoutParams2 instanceof FrameLayout.LayoutParams) {
                                ViewHelper.setX(view, ViewHelper.getX(view) + f2);
                            } else if (layoutParams2 instanceof AbsoluteLayout.LayoutParams) {
                                ((AbsoluteLayout.LayoutParams) layoutParams2).x += (int) f2;
                                view.requestLayout();
                            }
                        }
                        x2 = iM5352a;
                        if (0.0f != x) {
                        }
                        if (!"right".equals(this.f4978M)) {
                        }
                        if (0.0f != x) {
                        }
                        view = this.f5021u;
                        if (!(view instanceof INativeView)) {
                        }
                    }
                }
            }
            this.f4986U = false;
            this.f5005h = false;
            if (this.f4974I) {
                m5378b();
            }
            return false;
        }
        this.f5009j = rawX;
        this.f5011k = rawY;
        return true;
    }

    /* JADX INFO: renamed from: c */
    private void m5387c() {
        this.f4985T = true;
        f4965a = true;
        View view = this.f5021u;
        if (view != null) {
            view.requestLayout();
            this.f5021u.getViewTreeObserver().addOnGlobalLayoutListener(new a());
        }
    }

    /* JADX INFO: renamed from: c */
    private String m5386c(String str) {
        if ("left".equals(str)) {
            return "right";
        }
        if ("right".equals(str)) {
            return "left";
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m5381b(boolean z) {
        if (this.f4985T) {
            this.f4985T = false;
            m5367a("end", z, z ? "100" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        }
    }

    /* JADX INFO: renamed from: b */
    private void m5378b() {
        this.f4985T = true;
        f4965a = true;
        if (this.f5021u != null) {
            this.f5020t.requestLayout();
            this.f5020t.getViewTreeObserver().addOnGlobalLayoutListener(new f());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: b */
    public int m5374b(View view) {
        if (view == 0) {
            return 0;
        }
        if (view instanceof INativeView) {
            return ((INativeView) view).getStyleWidth();
        }
        return view.getWidth();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: b */
    public void m5379b(View view, int i) {
        if (view != 0) {
            if (view instanceof INativeView) {
                ((INativeView) view).setStyleLeft(i);
                return;
            }
            if (view.getLayoutParams() instanceof AbsoluteLayout.LayoutParams) {
                AbsoluteLayout.LayoutParams layoutParams = (AbsoluteLayout.LayoutParams) view.getLayoutParams();
                layoutParams.height = view.getHeight();
                layoutParams.width = view.getWidth();
                ViewHelper.setX(view, i);
                view.requestLayout();
                return;
            }
            if (view.getLayoutParams() instanceof FrameLayout.LayoutParams) {
                ViewHelper.setX(view, i);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m5369a(JSONObject jSONObject) {
        JSONObject jSONObject2;
        JSONObject jSONObject3;
        if (jSONObject != null) {
            this.f4966A = Integer.MAX_VALUE;
            this.f4968C = Integer.MAX_VALUE;
            this.f4967B = null;
            this.f4969D = null;
            this.f4973H = "follow".equalsIgnoreCase(JSONUtil.getString(jSONObject, "moveMode"));
            if (jSONObject.has("over") && (jSONObject3 = JSONUtil.getJSONObject(jSONObject, "over")) != null) {
                if (jSONObject3.has("left")) {
                    this.f4966A = PdrUtil.parseInt(JSONUtil.getString(jSONObject3, "left"), this.f4983R, Integer.MAX_VALUE);
                }
                if (jSONObject3.has("action")) {
                    this.f4967B = JSONUtil.getString(jSONObject3, "action");
                }
            }
            if (!jSONObject.has(BindingXConstants.STATE_CANCEL) || (jSONObject2 = JSONUtil.getJSONObject(jSONObject, BindingXConstants.STATE_CANCEL)) == null) {
                return;
            }
            if (jSONObject2.has("left")) {
                this.f4968C = PdrUtil.parseInt(JSONUtil.getString(jSONObject2, "left"), this.f4983R, Integer.MAX_VALUE);
            }
            if (jSONObject2.has("action")) {
                this.f4969D = JSONUtil.getString(jSONObject2, "action");
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m5371a(View view, View view2) {
        if (view != null && view2 != null) {
            ViewParent parent = view2.getParent();
            for (ViewParent parent2 = view.getParent(); parent2 != null && parent2 != view2; parent2 = parent2.getParent()) {
                while (parent != null) {
                    if (parent == view) {
                        return false;
                    }
                    if (parent2 == parent) {
                        return true;
                    }
                    parent = parent.getParent();
                }
                parent = view2.getParent();
            }
            return false;
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private void m5361a() {
        this.f4985T = true;
        f4965a = true;
        this.f5020t.requestLayout();
        this.f5020t.getViewTreeObserver().addOnGlobalLayoutListener(new c());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5370a(boolean z, boolean z2) {
        if (this.f4985T) {
            this.f4985T = false;
            m5368a("end", z, z2, z ? "100" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5362a(View view, int i) {
        C1973b c1973b;
        C1973b c1973b2;
        if (view != null) {
            if (view == this.f5020t && (c1973b2 = this.f5018r) != null) {
                c1973b2.obtainFrameOptions().left = i;
                this.f5018r.obtainFrameOptions().checkValueIsPercentage("left", i, this.f4983R, true, true);
            } else {
                if (view != this.f5021u || (c1973b = this.f5019s) == null) {
                    return;
                }
                c1973b.obtainFrameOptions().left = i;
                this.f5019s.obtainFrameOptions().checkValueIsPercentage("left", i, this.f4983R, true, true);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public ValueAnimator m5356a(View view, int i, int i2, boolean z) {
        return m5357a(view, i, i2, z, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public ValueAnimator m5357a(View view, int i, int i2, boolean z, boolean z2) {
        ValueAnimator valueAnimatorOfFloat = null;
        if (view == null) {
            return null;
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if ((view instanceof INativeView) || (layoutParams instanceof AbsoluteLayout.LayoutParams)) {
            valueAnimatorOfFloat = ValueAnimator.ofInt(i, i2);
        } else if (layoutParams instanceof FrameLayout.LayoutParams) {
            valueAnimatorOfFloat = ValueAnimator.ofFloat(i, i2);
        }
        valueAnimatorOfFloat.setDuration(Math.min(Math.max(new BigDecimal(450).multiply(new BigDecimal(Math.abs(i2 - i)).divide(new BigDecimal(this.f4983R), 4, 4)).longValue(), 200L), 250L));
        valueAnimatorOfFloat.addListener(new d(z, z2, view, i2));
        valueAnimatorOfFloat.addUpdateListener(new e(view));
        return valueAnimatorOfFloat;
    }

    /* JADX INFO: renamed from: a */
    private void m5367a(String str, boolean z, String str2) {
        m5368a(str, z, false, str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:32:0x009f  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void m5368a(String str, boolean z, boolean z2, String str2) {
        String strObtainFrameId;
        String str3;
        if ("end".equals(str)) {
            if (!m5372a(this.f5018r)) {
                this.f5018r.obtainWebView().obtainWindowView().setVerticalScrollBarEnabled(this.f4995c);
                this.f5018r.obtainWebView().obtainWindowView().setHorizontalScrollBarEnabled(this.f4997d);
            }
            View view = this.f5021u;
            if (view != null && (view instanceof com.dcloud.android.widget.AbsoluteLayout)) {
                ((com.dcloud.android.widget.AbsoluteLayout) view).getDrag().m5421c(false);
                if (!m5372a(this.f5019s)) {
                    this.f5019s.obtainWebView().obtainWindowView().setVerticalScrollBarEnabled(this.f4999e);
                    WebView webViewObtainWebview = this.f5019s.obtainWebView().obtainWebview();
                    if (webViewObtainWebview != null) {
                        webViewObtainWebview.setHorizontalScrollbarOverlay(this.f5001f);
                    }
                }
            }
        }
        if (this.f4976K == null || TextUtils.isEmpty(this.f4977L) || TextUtils.isEmpty(str)) {
            return;
        }
        KeyEvent.Callback callback = this.f5021u;
        String strObtainFrameId2 = null;
        if (callback == null) {
            strObtainFrameId = null;
        } else if (callback instanceof INativeView) {
            strObtainFrameId = ((INativeView) callback).getViewId();
        } else {
            C1973b c1973b = this.f5019s;
            if (c1973b != null && c1973b.obtainWebView() != null) {
                strObtainFrameId = this.f5019s.obtainWebView().obtainFrameId();
            }
        }
        C1973b c1973b2 = this.f5018r;
        if (c1973b2 != null && c1973b2.obtainWebView() != null) {
            strObtainFrameId2 = this.f5018r.obtainWebView().obtainFrameId();
        }
        String str4 = (!z ? z2 : !z2) ? strObtainFrameId2 : strObtainFrameId;
        if (!m5372a(this.f5019s) && this.f5019s.isWebviewCovered()) {
            if (!m5372a(this.f5018r) && !this.f5018r.isWebviewCovered()) {
                str4 = strObtainFrameId2;
            }
        } else if (!m5372a(this.f5018r) && this.f5018r.isWebviewCovered() && !m5372a(this.f5019s) && !this.f5019s.isWebviewCovered()) {
            str4 = strObtainFrameId;
        }
        if (TextUtils.isEmpty(str4)) {
            str4 = Constants.Name.UNDEFINED;
        }
        String str5 = "";
        if (TextUtils.isEmpty(strObtainFrameId2)) {
            strObtainFrameId2 = "";
        }
        if (TextUtils.isEmpty(strObtainFrameId)) {
            strObtainFrameId = "";
        }
        if ("left".equals(this.f4978M)) {
            str5 = Constants.Name.RTL;
        } else if ("right".equals(this.f4978M)) {
            str5 = "ltr";
        }
        if (this.f4976K.obtainWebView() != null) {
            if ("end".equals(str)) {
                str3 = StringUtil.format("{\"type\":\"%s\",\"result\":%b,\"id\":\"%s\",\"targetId\":\"%s\",\"otherId\":\"%s\",\"direction\":\"%s\",\"progress\":\"%s\"}", str, Boolean.valueOf(z), str4, strObtainFrameId2, strObtainFrameId, str5, str2);
            } else {
                str3 = StringUtil.format("{\"type\":\"%s\",\"id\":\"%s\",\"targetId\":\"%s\",\"otherId\":\"%s\",\"direction\":\"%s\",\"progress\":\"%s\"}", str, str4, strObtainFrameId2, strObtainFrameId, str5, str2);
            }
            Deprecated_JSUtil.execCallback(this.f4976K.obtainWebView(), this.f4977L, str3, JSUtil.f5263OK, true, true);
        }
    }

    /* JADX INFO: renamed from: a */
    public View m5418a(String str) {
        DragBean dragBean;
        IFrameView iFrameView;
        View viewObtainMainView;
        String strM5386c = m5386c(str);
        HashMap<String, DragBean> map = this.f5018r.obtainFrameOptions().dragData;
        if (map == null || !map.containsKey(strM5386c) || (dragBean = map.get(strM5386c)) == null || (iFrameView = dragBean.dragBindWebView) == null || !"follow".equalsIgnoreCase(JSONUtil.getString(dragBean.dragBindViewOp, "moveMode")) || (viewObtainMainView = iFrameView.obtainMainView()) == null || viewObtainMainView.getVisibility() != 0 || viewObtainMainView.getWidth() >= this.f4983R) {
            return null;
        }
        int iM5352a = m5352a(viewObtainMainView);
        int width = viewObtainMainView.getWidth() + iM5352a;
        if ((iM5352a < 0 || iM5352a >= this.f4983R) && (width <= 0 || width > this.f4983R)) {
            return null;
        }
        return viewObtainMainView;
    }

    /* JADX INFO: renamed from: a */
    private float m5351a(float f2) {
        if (!"bounce".equalsIgnoreCase(this.f4970E) || 0.0f == f2) {
            return f2;
        }
        boolean z = f2 < 0.0f;
        float fFloatValue = new BigDecimal(f2).multiply(new BigDecimal(Math.abs(this.f5015o - m5352a(this.f5020t))).divide(new BigDecimal(this.f5015o - this.f5014n), 4, 4)).floatValue();
        if (z) {
            fFloatValue = -fFloatValue;
        }
        return z ? Math.min(fFloatValue, -2.0f) : Math.max(fFloatValue, 2.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    public int m5352a(View view) {
        if (view == 0) {
            return 0;
        }
        if (view instanceof INativeView) {
            return ((INativeView) view).getStyleLeft();
        }
        if (view.getLayoutParams() instanceof AbsoluteLayout.LayoutParams) {
            return (int) ViewHelper.getX(view);
        }
        if (view.getLayoutParams() instanceof FrameLayout.LayoutParams) {
            return (int) ViewHelper.getX(view);
        }
        return 0;
    }

    /* JADX INFO: renamed from: a */
    private boolean m5372a(C1973b c1973b) {
        if (c1973b == null) {
            return true;
        }
        if (c1973b != null && c1973b.obtainWebView() == null) {
            return true;
        }
        if (c1973b == null || c1973b.obtainMainView() != null) {
            return c1973b != null && c1973b.obtainWebView() == null && c1973b.obtainMainView() == null;
        }
        return true;
    }
}
