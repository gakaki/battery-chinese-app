package com.g.gysdk.cta;

import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import com.alipay.sdk.m.y.o;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class ELoginThemeConfig {
    private Builder a;

    public static class Builder {
        private Drawable P;
        private Integer a = null;
        private Integer b = null;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f460c = false;
        private int d = -13011969;
        private int e = 49;
        private boolean f = true;
        private boolean g = false;
        private String h = "gy_one_login_ic_chevron_left_black";
        private int i = 24;
        private int j = 24;
        private boolean k = false;
        private int l = 12;
        private int m = 0;
        private boolean n = true;
        private int o = -13011969;
        private String p = "一键登录";
        private int q = -1;
        private int r = -16777216;
        private String s = "gy_one_login_ic_chevron_left_black";
        private boolean t = true;
        private Drawable u = null;
        private String v = "gy_one_login_bg";
        private String w = null;
        private String x = null;
        private String y = null;
        private String z = "gy_logo";
        private int A = 71;
        private int B = 71;
        private boolean C = false;
        private int D = o.h;
        private int E = 0;
        private int F = -12762548;
        private int G = 24;
        private int H = 200;
        private int I = 0;
        private int J = -5723992;
        private int K = 382;
        private int L = 0;
        private String M = "一键登录";
        private int N = -1;
        private String O = "gy_one_login_btn_normal";
        private int Q = 324;
        private int R = 0;
        private int S = -13011969;
        private boolean T = false;
        private int U = 249;
        private int V = 0;
        private String[] W = null;
        private String X = "";
        private String Y = "";
        private String Z = "";
        private String aa = "";
        private String ab = "";
        private String ac = "";
        private int ad = -5723992;
        private int ae = -13011969;
        private String af = "gy_one_login_checked";
        private String ag = "gy_one_login_unchecked";
        private Drawable ah = null;
        private Drawable ai = null;
        private boolean aj = true;
        private int ak = 0;
        private int al = 18;
        private boolean am = false;
        private int an = 300;
        private int ao = 500;
        private int ap = 0;
        private int aq = 0;
        private boolean ar = false;
        private String as = "gy_load_dot_white";
        private int at = 20;
        private int au = 20;
        private Integer av = null;
        private boolean aw = false;
        private int ax = 24;
        private int ay = 24;
        private boolean az = false;
        private int aA = 17;
        private int aB = 17;
        private boolean aC = false;
        private int aD = 49;
        private int aE = 12;
        private int aF = 0;
        private boolean aG = true;
        private int aH = 0;
        private int aI = 0;
        private String aJ = "切换账号";
        private int aK = 14;
        private int aL = 0;
        private int aM = 268;
        private int aN = 36;
        private int aO = 15;
        private int aP = 0;
        private int aQ = 12;
        private boolean aR = true;
        private int aS = 0;
        private int aT = 10;
        private int aU = 0;
        private int aV = 256;
        private int aW = 0;
        private int aX = 9;
        private int aY = 9;
        private int aZ = 0;
        private int ba = 10;
        private String bb = "登录即同意";
        private String bc = "和";
        private String bd = "、";
        private String be = "并使用本机号码登录";
        private boolean bf = false;
        private Integer bg = null;
        private boolean bh = false;
        private String bi = "服务条款";
        private boolean bj = true;
        private String bs = "请同意服务条款";
        private boolean bt = true;
        private boolean bu = false;
        private Typeface bk = Typeface.DEFAULT;
        private Typeface bl = Typeface.DEFAULT;
        private Typeface bm = Typeface.DEFAULT;
        private Typeface bn = Typeface.DEFAULT;
        private Typeface bo = Typeface.DEFAULT;
        private Typeface bp = Typeface.DEFAULT;
        private Typeface bq = Typeface.DEFAULT;
        private Typeface br = Typeface.DEFAULT;

        public ELoginThemeConfig build() {
            return new ELoginThemeConfig(this);
        }

        public String getAuthBGColor() {
            return this.w;
        }

        public Drawable getAuthBGDrawable() {
            return this.u;
        }

        public String getAuthBGImgPath() {
            return this.v;
        }

        public String getAuthGifBGUriPath() {
            return this.x;
        }

        public int getAuthNavHeight() {
            return this.aD;
        }

        public String getAuthVideoBGPath() {
            return this.y;
        }

        public int getBaseClauseColor() {
            return this.ad;
        }

        public Drawable getCheckedDrawable() {
            return this.ah;
        }

        public String getCheckedImgPath() {
            return this.af;
        }

        public int getClauseColor() {
            return this.ae;
        }

        public String[] getClauseTextStrings() {
            return this.W;
        }

        public String getClause_name() {
            return this.X;
        }

        public String getClause_name_three() {
            return this.ab;
        }

        public String getClause_name_two() {
            return this.Z;
        }

        public String getClause_url() {
            return this.Y;
        }

        public String getClause_url_three() {
            return this.ac;
        }

        public String getClause_url_two() {
            return this.aa;
        }

        public int getDialogHeight() {
            return this.ao;
        }

        public int getDialogWidth() {
            return this.an;
        }

        public int getDialogX() {
            return this.ap;
        }

        public int getDialogY() {
            return this.aq;
        }

        public String getLoadingView() {
            return this.as;
        }

        public int getLoadingViewHeight() {
            return this.au;
        }

        public int getLoadingViewOffsetRight() {
            return this.aQ;
        }

        public int getLoadingViewOffsetY() {
            return this.aS;
        }

        public int getLoadingViewWidth() {
            return this.at;
        }

        public int getLogBtnHeight() {
            return this.aN;
        }

        public int getLogBtnOffsetX() {
            return this.aP;
        }

        public int getLogBtnOffsetY() {
            return this.Q;
        }

        public int getLogBtnOffsetY_B() {
            return this.R;
        }

        public int getLogBtnTextSize() {
            return this.aO;
        }

        public Typeface getLogBtnTextViewTypeface() {
            return this.bo;
        }

        public int getLogBtnWidth() {
            return this.aM;
        }

        public Drawable getLoginButtonBgDrawable() {
            return this.P;
        }

        public int getLoginButtonColor() {
            return this.N;
        }

        public String getLoginButtonText() {
            return this.M;
        }

        public String getLoginImgPath() {
            return this.O;
        }

        public int getLogoHeight() {
            return this.B;
        }

        public String getLogoImgPath() {
            return this.z;
        }

        public int getLogoOffsetX() {
            return this.aH;
        }

        public int getLogoOffsetY() {
            return this.D;
        }

        public int getLogoOffsetY_B() {
            return this.E;
        }

        public int getLogoWidth() {
            return this.A;
        }

        public int getNavColor() {
            return this.o;
        }

        public String getNavReturnImgPath() {
            return this.s;
        }

        public String getNavText() {
            return this.p;
        }

        public int getNavTextColor() {
            return this.q;
        }

        public int getNavTextSize() {
            return this.aA;
        }

        public Typeface getNavTextTypeface() {
            return this.bk;
        }

        public String getNavWebViewText() {
            return this.bi;
        }

        public int getNavWebViewTextColor() {
            return this.r;
        }

        public int getNavWebViewTextSize() {
            return this.aB;
        }

        public Typeface getNavWebViewTextTypeface() {
            return this.bl;
        }

        public Integer getNavigationBarColor() {
            return this.bg;
        }

        public int getNumFieldOffsetX() {
            return this.aI;
        }

        public int getNumFieldOffsetY() {
            return this.H;
        }

        public int getNumFieldOffsetY_B() {
            return this.I;
        }

        public int getNumberColor() {
            return this.F;
        }

        public int getNumberSize() {
            return this.G;
        }

        public Typeface getNumberViewTypeface() {
            return this.bm;
        }

        public int getPrivacyCheckBoxHeight() {
            return this.aY;
        }

        public int getPrivacyCheckBoxOffsetY() {
            return this.aZ;
        }

        public int getPrivacyCheckBoxWidth() {
            return this.aX;
        }

        public Typeface getPrivacyClauseBaseTextViewTypeface() {
            return this.bq;
        }

        public Typeface getPrivacyClauseTextViewTypeface() {
            return this.br;
        }

        public int getPrivacyClausetextSize() {
            return this.ba;
        }

        public int getPrivacyLayoutWidth() {
            return this.aV;
        }

        public int getPrivacyNavColor() {
            return this.d;
        }

        public int getPrivacyNavHeight() {
            return this.e;
        }

        public int getPrivacyNavReturnHeight() {
            return this.i;
        }

        public int getPrivacyNavReturnImgOffsetX() {
            return this.l;
        }

        public int getPrivacyNavReturnImgOffsetY() {
            return this.m;
        }

        public String getPrivacyNavReturnImgPath() {
            return this.h;
        }

        public int getPrivacyNavReturnWidth() {
            return this.j;
        }

        public Integer getPrivacyNavigationBarColor() {
            return this.a;
        }

        public int getPrivacyOffsetX() {
            return this.aW;
        }

        public int getPrivacyOffsetY() {
            return this.ak;
        }

        public int getPrivacyOffsetY_B() {
            return this.al;
        }

        public Integer getPrivacyStatusBarColor() {
            return this.b;
        }

        public String getPrivacyTextViewTv1() {
            return this.bb;
        }

        public String getPrivacyTextViewTv2() {
            return this.bc;
        }

        public String getPrivacyTextViewTv3() {
            return this.bd;
        }

        public String getPrivacyTextViewTv4() {
            return this.be;
        }

        public String getPrivacyUnCheckedToastText() {
            return this.bs;
        }

        public int getReturnImgHeight() {
            return this.ay;
        }

        public int getReturnImgOffsetX() {
            return this.aE;
        }

        public int getReturnImgOffsetY() {
            return this.aF;
        }

        public int getReturnImgWidth() {
            return this.ax;
        }

        public int getSloganColor() {
            return this.J;
        }

        public int getSloganOffsetX() {
            return this.aU;
        }

        public int getSloganOffsetY() {
            return this.K;
        }

        public int getSloganOffsetY_B() {
            return this.L;
        }

        public int getSloganSize() {
            return this.aT;
        }

        public Typeface getSloganViewTypeface() {
            return this.bp;
        }

        public Integer getStatusBarColor() {
            return this.av;
        }

        public int getSwitchAccOffsetY() {
            return this.U;
        }

        public int getSwitchColor() {
            return this.S;
        }

        public int getSwitchOffsetX() {
            return this.aL;
        }

        public int getSwitchOffsetY_B() {
            return this.V;
        }

        public int getSwitchSize() {
            return this.aK;
        }

        public String getSwitchText() {
            return this.aJ;
        }

        public Typeface getSwitchViewTypeface() {
            return this.bn;
        }

        public Drawable getUnCheckedDrawable() {
            return this.ai;
        }

        public String getUnCheckedImgPath() {
            return this.ag;
        }

        public boolean isAuthNavGone() {
            return this.aC;
        }

        public boolean isAuthNavTransparent() {
            return this.t;
        }

        public boolean isDialogBottom() {
            return this.ar;
        }

        public boolean isDialogTheme() {
            return this.am;
        }

        public boolean isHasQuotationMarkOnCarrierProtocol() {
            return this.bu;
        }

        public boolean isLightColor() {
            return this.aw;
        }

        public boolean isLoadingViewCenterInVertical() {
            return this.aR;
        }

        public boolean isLogoHidden() {
            return this.C;
        }

        public boolean isNavReturnImgHidden() {
            return this.az;
        }

        public boolean isNavTextNormal() {
            return this.bh;
        }

        public boolean isPrivacyNavGone() {
            return this.g;
        }

        public boolean isPrivacyNavReturnImgHidden() {
            return this.k;
        }

        public boolean isPrivacyNavTransparent() {
            return this.f;
        }

        public boolean isPrivacyReturnImgCenterInVertical() {
            return this.n;
        }

        public boolean isPrivacyState() {
            return this.aj;
        }

        public boolean isPrivacyisLightColor() {
            return this.f460c;
        }

        public boolean isReturnImgCenterInVertical() {
            return this.aG;
        }

        public boolean isShowPrivacyUncheckedToast() {
            return this.bt;
        }

        public boolean isSwitchAccHidden() {
            return this.T;
        }

        public boolean isUseNormalWebActivity() {
            return this.bj;
        }

        public boolean isWebViewDialogTheme() {
            return this.bf;
        }

        public Builder setAuthBGColor(String str) {
            this.w = str;
            return this;
        }

        public Builder setAuthBGDrawable(Drawable drawable) {
            this.u = drawable;
            return this;
        }

        public Builder setAuthBGImgPath(String str) {
            this.v = str;
            return this;
        }

        public Builder setAuthGifBGPath(String str) {
            this.x = str;
            return this;
        }

        public Builder setAuthNavGone(boolean z) {
            this.aC = z;
            return this;
        }

        public Builder setAuthNavHeight(int i) {
            this.aD = i;
            return this;
        }

        public Builder setAuthNavLayout(int i, int i2, boolean z, boolean z2) {
            this.o = i;
            this.aD = i2;
            this.t = z;
            this.aC = z2;
            return this;
        }

        public Builder setAuthNavLayout(NavLayoutConfig navLayoutConfig) {
            this.o = navLayoutConfig.navColor;
            this.aD = navLayoutConfig.authNavHeight;
            this.t = navLayoutConfig.authNavTransparent;
            this.aC = navLayoutConfig.authNavGone;
            return this;
        }

        public Builder setAuthNavReturnImg(NavReturnImgConfig navReturnImgConfig) {
            this.s = navReturnImgConfig.navReturnImgPath;
            this.ax = navReturnImgConfig.navReturnWidth;
            this.ay = navReturnImgConfig.navReturnHeight;
            this.az = navReturnImgConfig.navReturnImgHidden;
            this.aE = navReturnImgConfig.navReturnImgOffsetX;
            this.aF = navReturnImgConfig.returnImgOffsetY;
            this.aG = navReturnImgConfig.returnImgCenterInVertical;
            return this;
        }

        public Builder setAuthNavReturnImgView(String str, int i, int i2, boolean z, int i3) {
            this.s = str;
            this.ax = i;
            this.ay = i2;
            this.az = z;
            this.aE = i3;
            this.aF = 0;
            this.aG = true;
            return this;
        }

        public Builder setAuthNavReturnImgView(String str, int i, int i2, boolean z, int i3, int i4) {
            this.s = str;
            this.ax = i;
            this.ay = i2;
            this.az = z;
            this.aE = i3;
            this.aG = false;
            this.aF = i4;
            return this;
        }

        public Builder setAuthNavTextView(String str, int i, int i2, boolean z, String str2, int i3, int i4) {
            this.p = str;
            this.q = i;
            this.aA = i2;
            this.bh = z;
            this.bi = str2;
            this.r = i3;
            this.aB = i4;
            return this;
        }

        public Builder setAuthNavTextViewTypeface(Typeface typeface, Typeface typeface2) {
            this.bk = typeface;
            this.bl = typeface2;
            return this;
        }

        public Builder setAuthNavTransparent(boolean z) {
            this.t = z;
            return this;
        }

        public Builder setAuthVideoBGPath(String str) {
            this.y = str;
            return this;
        }

        public Builder setBaseClauseColor(int i) {
            this.ad = i;
            return this;
        }

        public Builder setCheckedImgPath(String str) {
            this.af = str;
            return this;
        }

        public Builder setClauseColor(int i) {
            this.ae = i;
            return this;
        }

        public Builder setClause_name(String str) {
            this.X = str;
            return this;
        }

        public Builder setClause_name_three(String str) {
            this.ab = str;
            return this;
        }

        public Builder setClause_name_two(String str) {
            this.Z = str;
            return this;
        }

        public Builder setClause_url(String str) {
            this.Y = str;
            return this;
        }

        public Builder setClause_url_three(String str) {
            this.ac = str;
            return this;
        }

        public Builder setClause_url_two(String str) {
            this.aa = str;
            return this;
        }

        public Builder setDialogBottom(boolean z) {
            this.ar = z;
            return this;
        }

        public Builder setDialogHeight(int i) {
            this.ao = i;
            return this;
        }

        public Builder setDialogTheme(boolean z) {
            this.am = z;
            return this;
        }

        public Builder setDialogTheme(boolean z, int i, int i2, int i3, int i4, boolean z2, boolean z3) {
            this.am = z;
            this.an = i;
            this.ao = i2;
            this.ap = i3;
            this.aq = i4;
            this.ar = z2;
            this.bf = z3;
            return this;
        }

        public Builder setDialogWidth(int i) {
            this.an = i;
            return this;
        }

        public Builder setDialogX(int i) {
            this.ap = i;
            return this;
        }

        public Builder setDialogY(int i) {
            this.aq = i;
            return this;
        }

        public Builder setHasQuotationMarkOnCarrierProtocol(boolean z) {
            this.bu = z;
            return this;
        }

        public Builder setLightColor(boolean z) {
            this.aw = z;
            return this;
        }

        public Builder setLoadingView(String str) {
            this.as = str;
            return this;
        }

        public Builder setLoadingViewHeight(int i) {
            this.au = i;
            return this;
        }

        public Builder setLoadingViewOffsetRight(int i) {
            this.aQ = i;
            return this;
        }

        public Builder setLoadingViewOffsetY(int i) {
            this.aS = i;
            return this;
        }

        public Builder setLoadingViewWidth(int i) {
            this.at = i;
            return this;
        }

        public Builder setLogBtnHeight(int i) {
            this.aN = i;
            return this;
        }

        public Builder setLogBtnLayout(String str, int i, int i2, int i3, int i4, int i5) {
            this.O = str;
            this.aM = i;
            this.aN = i2;
            this.Q = i3;
            this.R = i4;
            this.aP = i5;
            return this;
        }

        public Builder setLogBtnLoadingView(String str, int i, int i2, int i3) {
            this.as = str;
            this.at = i;
            this.au = i2;
            this.aQ = i3;
            this.aR = true;
            this.aS = 0;
            return this;
        }

        public Builder setLogBtnLoadingView(String str, int i, int i2, int i3, int i4) {
            this.as = str;
            this.at = i;
            this.au = i2;
            this.aQ = i3;
            this.aR = false;
            this.aS = i4;
            return this;
        }

        public Builder setLogBtnOffsetX(int i) {
            this.aP = i;
            return this;
        }

        public Builder setLogBtnOffsetY(int i) {
            this.Q = i;
            return this;
        }

        public Builder setLogBtnOffsetY_B(int i) {
            this.R = i;
            return this;
        }

        public Builder setLogBtnTextSize(int i) {
            this.aO = i;
            return this;
        }

        public Builder setLogBtnTextView(String str, int i, int i2) {
            this.M = str;
            this.N = i;
            this.aO = i2;
            return this;
        }

        public Builder setLogBtnTextViewTypeface(Typeface typeface) {
            this.bo = typeface;
            return this;
        }

        public Builder setLogBtnWidth(int i) {
            this.aM = i;
            return this;
        }

        public Builder setLoginButtonBgDrawable(Drawable drawable) {
            this.P = drawable;
            return this;
        }

        public Builder setLoginButtonColor(int i) {
            this.N = i;
            return this;
        }

        public Builder setLoginButtonText(String str) {
            this.M = str;
            return this;
        }

        public Builder setLoginImgPath(String str) {
            this.O = str;
            return this;
        }

        public Builder setLogoHeight(int i) {
            this.B = i;
            return this;
        }

        public Builder setLogoHidden(boolean z) {
            this.C = z;
            return this;
        }

        public Builder setLogoImgPath(String str) {
            this.z = str;
            return this;
        }

        public Builder setLogoImgView(String str, int i, int i2, boolean z, int i3, int i4, int i5) {
            this.z = str;
            this.A = i;
            this.B = i2;
            this.C = z;
            this.D = i3;
            this.E = i4;
            this.aH = i5;
            return this;
        }

        public Builder setLogoOffsetX(int i) {
            this.aH = i;
            return this;
        }

        public Builder setLogoOffsetY(int i) {
            this.D = i;
            return this;
        }

        public Builder setLogoOffsetY_B(int i) {
            this.E = i;
            return this;
        }

        public Builder setLogoWidth(int i) {
            this.A = i;
            return this;
        }

        public Builder setNavColor(int i) {
            this.o = i;
            return this;
        }

        public Builder setNavReturnImgHidden(boolean z) {
            this.az = z;
            return this;
        }

        public Builder setNavReturnImgPath(String str) {
            this.s = str;
            return this;
        }

        public Builder setNavText(String str) {
            this.p = str;
            return this;
        }

        public Builder setNavTextColor(int i) {
            this.q = i;
            return this;
        }

        public Builder setNavTextNormal(boolean z) {
            this.bh = z;
            return this;
        }

        public Builder setNavTextSize(int i) {
            this.aA = i;
            return this;
        }

        public Builder setNavTextTypeface(Typeface typeface) {
            this.bk = typeface;
            return this;
        }

        public Builder setNavWebViewText(String str) {
            this.bi = str;
            return this;
        }

        public Builder setNavWebViewTextColor(int i) {
            this.r = i;
            return this;
        }

        public Builder setNavWebViewTextSize(int i) {
            this.aB = i;
            return this;
        }

        public Builder setNavWebViewTextTypeface(Typeface typeface) {
            this.bl = typeface;
            return this;
        }

        public Builder setNavigationBarColor(int i) {
            this.bg = Integer.valueOf(i);
            return this;
        }

        public Builder setNumFieldOffsetX(int i) {
            this.aI = i;
            return this;
        }

        public Builder setNumFieldOffsetY(int i) {
            this.H = i;
            return this;
        }

        public Builder setNumFieldOffsetY_B(int i) {
            this.I = i;
            return this;
        }

        public Builder setNumberColor(int i) {
            this.F = i;
            return this;
        }

        public Builder setNumberSize(int i) {
            this.G = i;
            return this;
        }

        public Builder setNumberView(int i, int i2, int i3, int i4, int i5) {
            this.F = i;
            this.G = i2;
            this.H = i3;
            this.I = i4;
            this.aI = i5;
            return this;
        }

        public Builder setNumberViewTypeface(Typeface typeface) {
            this.bm = typeface;
            return this;
        }

        public Builder setPrivacyCheckBox(String str, String str2, boolean z, int i, int i2) {
            this.ag = str;
            this.af = str2;
            this.aj = z;
            this.aX = i;
            this.aY = i2;
            return this;
        }

        public Builder setPrivacyCheckBox(String str, String str2, boolean z, int i, int i2, int i3) {
            this.ag = str;
            this.af = str2;
            this.aj = z;
            this.aX = i;
            this.aY = i2;
            this.aZ = i3;
            return this;
        }

        public Builder setPrivacyCheckBoxDrawable(Drawable drawable, Drawable drawable2) {
            this.ai = drawable;
            this.ah = drawable2;
            return this;
        }

        public Builder setPrivacyCheckBoxHeight(int i) {
            this.aY = i;
            return this;
        }

        public Builder setPrivacyCheckBoxOffsetY(int i) {
            this.aZ = i;
            return this;
        }

        public Builder setPrivacyCheckBoxWidth(int i) {
            this.aX = i;
            return this;
        }

        public Builder setPrivacyClauseBaseTextViewTypeface(Typeface typeface) {
            this.bq = typeface;
            return this;
        }

        public Builder setPrivacyClauseText(String str, String str2, String str3, String str4, String str5, String str6) {
            this.X = str;
            this.Y = str2;
            this.Z = str3;
            this.aa = str4;
            this.ab = str5;
            this.ac = str6;
            return this;
        }

        public Builder setPrivacyClauseTextStrings(String... strArr) {
            this.W = strArr;
            return this;
        }

        public Builder setPrivacyClauseTextViewTypeface(Typeface typeface) {
            this.br = typeface;
            return this;
        }

        public Builder setPrivacyClauseView(int i, int i2, int i3) {
            this.ad = i;
            this.ae = i2;
            this.ba = i3;
            return this;
        }

        public Builder setPrivacyClauseViewTypeface(Typeface typeface, Typeface typeface2) {
            this.bq = typeface;
            this.br = typeface2;
            return this;
        }

        public Builder setPrivacyClausetextSize(int i) {
            this.ba = i;
            return this;
        }

        public Builder setPrivacyLayout(int i, int i2, int i3, int i4) {
            this.aV = i;
            this.ak = i2;
            this.al = i3;
            this.aW = i4;
            return this;
        }

        public Builder setPrivacyLayout(int i, int i2, int i3, int i4, boolean z) {
            this.aV = i;
            this.ak = i2;
            this.al = i3;
            this.aW = i4;
            this.bj = z;
            return this;
        }

        public Builder setPrivacyLayoutWidth(int i) {
            this.aV = i;
            return this;
        }

        public Builder setPrivacyNavLayout(NavLayoutConfig navLayoutConfig) {
            this.d = navLayoutConfig.navColor;
            this.e = navLayoutConfig.authNavHeight;
            this.f = navLayoutConfig.authNavTransparent;
            this.g = navLayoutConfig.authNavGone;
            return this;
        }

        public Builder setPrivacyNavReturnImg(NavReturnImgConfig navReturnImgConfig) {
            this.h = navReturnImgConfig.navReturnImgPath;
            this.j = navReturnImgConfig.navReturnWidth;
            this.i = navReturnImgConfig.navReturnHeight;
            this.k = navReturnImgConfig.navReturnImgHidden;
            this.l = navReturnImgConfig.navReturnImgOffsetX;
            this.m = navReturnImgConfig.returnImgOffsetY;
            this.n = navReturnImgConfig.returnImgCenterInVertical;
            return this;
        }

        public Builder setPrivacyOffsetX(int i) {
            this.aW = i;
            return this;
        }

        public Builder setPrivacyOffsetY(int i) {
            this.ak = i;
            return this;
        }

        public Builder setPrivacyOffsetY_B(int i) {
            this.al = i;
            return this;
        }

        public Builder setPrivacyState(boolean z) {
            this.aj = z;
            return this;
        }

        public Builder setPrivacyStatusBar(StatusBarConfig statusBarConfig) {
            this.b = Integer.valueOf(statusBarConfig.statusBarColor);
            this.a = Integer.valueOf(statusBarConfig.navigationBarColor);
            this.f460c = statusBarConfig.isLightColor;
            return this;
        }

        public Builder setPrivacyTextView(String str, String str2, String str3, String str4) {
            this.bb = str;
            this.bc = str2;
            this.bd = str3;
            this.be = str4;
            return this;
        }

        public Builder setPrivacyTextViewTv1(String str) {
            this.bb = str;
            return this;
        }

        public Builder setPrivacyTextViewTv2(String str) {
            this.bc = str;
            return this;
        }

        public Builder setPrivacyTextViewTv3(String str) {
            this.bd = str;
            return this;
        }

        public Builder setPrivacyTextViewTv4(String str) {
            this.be = str;
            return this;
        }

        public Builder setPrivacyUnCheckedToastText(String str) {
            this.bs = str;
            return this;
        }

        public Builder setReturnImgHeight(int i) {
            this.ay = i;
            return this;
        }

        public Builder setReturnImgOffsetX(int i) {
            this.aE = i;
            return this;
        }

        public Builder setReturnImgOffsetY(int i) {
            this.aF = i;
            return this;
        }

        public Builder setReturnImgWidth(int i) {
            this.ax = i;
            return this;
        }

        public Builder setShowPrivacyUncheckedToast(boolean z) {
            this.bt = z;
            return this;
        }

        public Builder setSloganColor(int i) {
            this.J = i;
            return this;
        }

        public Builder setSloganOffsetX(int i) {
            this.aU = i;
            return this;
        }

        public Builder setSloganOffsetY(int i) {
            this.K = i;
            return this;
        }

        public Builder setSloganOffsetY_B(int i) {
            this.L = i;
            return this;
        }

        public Builder setSloganSize(int i) {
            this.aT = i;
            return this;
        }

        public Builder setSloganView(int i, int i2, int i3, int i4, int i5) {
            this.J = i;
            this.aT = i2;
            this.K = i3;
            this.L = i4;
            this.aU = i5;
            return this;
        }

        public Builder setSloganViewTypeface(Typeface typeface) {
            this.bp = typeface;
            return this;
        }

        public Builder setStatusBar(int i, int i2, boolean z) {
            this.av = Integer.valueOf(i);
            this.bg = Integer.valueOf(i2);
            this.aw = z;
            return this;
        }

        public Builder setStatusBar(StatusBarConfig statusBarConfig) {
            this.av = Integer.valueOf(statusBarConfig.statusBarColor);
            this.bg = Integer.valueOf(statusBarConfig.navigationBarColor);
            this.aw = statusBarConfig.isLightColor;
            return this;
        }

        public Builder setStatusBarColor(int i) {
            this.av = Integer.valueOf(i);
            return this;
        }

        public Builder setSwitchAccHidden(boolean z) {
            this.T = z;
            return this;
        }

        public Builder setSwitchAccOffsetY(int i) {
            this.U = i;
            return this;
        }

        public Builder setSwitchColor(int i) {
            this.S = i;
            return this;
        }

        public Builder setSwitchOffsetX(int i) {
            this.aL = i;
            return this;
        }

        public Builder setSwitchOffsetY_B(int i) {
            this.V = i;
            return this;
        }

        public Builder setSwitchSize(int i) {
            this.aK = i;
            return this;
        }

        public Builder setSwitchText(String str) {
            this.aJ = str;
            return this;
        }

        public Builder setSwitchView(String str, int i, int i2, boolean z, int i3, int i4, int i5) {
            this.aJ = str;
            this.S = i;
            this.aK = i2;
            this.T = z;
            this.U = i3;
            this.V = i4;
            this.aL = i5;
            return this;
        }

        public Builder setSwitchViewTypeface(Typeface typeface) {
            this.bn = typeface;
            return this;
        }

        public Builder setUnCheckedImgPath(String str) {
            this.ag = str;
            return this;
        }

        public Builder setUseNormalWebActivity(boolean z) {
            this.bj = z;
            return this;
        }

        public Builder setWebViewDialogTheme(boolean z) {
            this.bf = z;
            return this;
        }
    }

    public static class NavLayoutConfig {
        public int navColor = -13011969;
        public int authNavHeight = 49;
        public boolean authNavTransparent = false;
        public boolean authNavGone = false;
    }

    public static class NavReturnImgConfig {
        public String navReturnImgPath = "gy_one_login_ic_chevron_left_black";
        public int navReturnHeight = 24;
        public int navReturnWidth = 24;
        public boolean navReturnImgHidden = false;
        public int navReturnImgOffsetX = 12;
        public int returnImgOffsetY = 0;
        public boolean returnImgCenterInVertical = true;
    }

    public static class StatusBarConfig {
        public int navigationBarColor = -1;
        public int statusBarColor = -1;
        public boolean isLightColor = false;
    }

    private ELoginThemeConfig(Builder builder) {
        this.a = builder;
    }

    public Builder getBuilder() {
        return this.a;
    }
}
