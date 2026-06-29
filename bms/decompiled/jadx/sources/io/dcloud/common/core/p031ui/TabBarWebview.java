package io.dcloud.common.core.p031ui;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.TranslateAnimation;
import android.widget.FrameLayout;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.dcloud.android.widget.TabView;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.p029ui.AdaWebview;
import io.dcloud.common.adapter.p029ui.ReceiveJSValue;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.ArrayList;
import java.util.Iterator;
import org.json.JSONException;

/* JADX INFO: loaded from: classes.dex */
public class TabBarWebview extends AdaWebview {
    private boolean isVisible;
    private IApp mApp;
    private JSONArray mChildJson;
    private ArrayList<String> mPagePaths;
    ViewGroup mRoot;
    float mScale;
    private int mSelectIndex;
    private TabView mTabBar;
    private JSONObject mTabBarJson;
    private ArrayList<C1973b> mTabItems;
    private FrameLayout mTabLayout;
    private C1983l mWindowMgr;

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.TabBarWebview$a */
    /* JADX INFO: loaded from: classes2.dex */
    class RunnableC1967a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f4860a;

        RunnableC1967a(C1973b c1973b) {
            this.f4860a = c1973b;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f4860a.resize();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.TabBarWebview$b */
    /* JADX INFO: loaded from: classes2.dex */
    class AnimationAnimationListenerC1968b implements Animation.AnimationListener {
        AnimationAnimationListenerC1968b() {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            TabBarWebview.this.mTabBar.setVisibility(8);
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.TabBarWebview$c */
    /* JADX INFO: loaded from: classes2.dex */
    class RunnableC1969c implements Runnable {
        RunnableC1969c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            TabBarWebview.this.mTabBar.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.TabBarWebview$d */
    /* JADX INFO: loaded from: classes2.dex */
    class AnimationAnimationListenerC1970d implements Animation.AnimationListener {
        AnimationAnimationListenerC1970d() {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            TabBarWebview tabBarWebview = TabBarWebview.this;
            tabBarWebview.setTabItemsBottomMargin(tabBarWebview.mTabBar.getTabHeight());
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.core.ui.TabBarWebview$e */
    /* JADX INFO: loaded from: classes2.dex */
    class RunnableC1971e implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C1973b f4865a;

        RunnableC1971e(C1973b c1973b) {
            this.f4865a = c1973b;
        }

        @Override // java.lang.Runnable
        public void run() {
            ViewGroup viewGroup = (ViewGroup) this.f4865a.obtainWebviewParent().obtainMainView();
            if (viewGroup != null && viewGroup.getHeight() != this.f4865a.obtainMainView().getHeight()) {
                AdaFrameItem.LayoutParamsUtil.setViewLayoutParams(viewGroup, 0, 0, -1, -1);
            }
            this.f4865a.resize();
        }
    }

    public TabBarWebview(Context context, IApp iApp, C1983l c1983l, C1974c c1974c, org.json.JSONObject jSONObject) {
        super(context);
        this.mScale = 3.0f;
        this.mSelectIndex = 0;
        this.mFrameView = c1974c;
        this.mWindowMgr = c1983l;
        this.mTabItems = new ArrayList<>();
        this.mPagePaths = new ArrayList<>();
        initWebviewUUID("TabBar");
        initPagePaths(JSON.parseObject(jSONObject.toString()));
        this.mScale = context.getResources().getDisplayMetrics().density;
        this.mApp = iApp;
        JSONObject object = JSON.parseObject(jSONObject.toString());
        this.mTabBarJson = object;
        this.mChildJson = object.getJSONArray("child");
        this.mTabLayout = new FrameLayout(context);
        if (this.mTabBarJson.containsKey("selected")) {
            String string = this.mTabBarJson.getString("selected");
            if (!TextUtils.isEmpty(string)) {
                this.mSelectIndex = Integer.valueOf(string).intValue();
            }
        }
        this.mRoot = (FrameLayout) c1974c.obtainMainView();
        TabView tabView = new TabView(context, this.mRoot, this.mTabBarJson, this.mScale, iApp);
        this.mTabBar = tabView;
        setMainView(tabView);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.bottomMargin = this.mTabBar.getTabHeight();
        this.mRoot.addView(this.mTabLayout, layoutParams);
        TabBarWebviewMgr.getInstance().setLancheTabBar(this);
        this.isVisible = true;
        c1974c.addFrameItem(this, new ViewGroup.LayoutParams(-1, -1));
    }

    private void initPagePaths(JSONObject jSONObject) {
        if (jSONObject.containsKey(WXBasicComponentType.LIST)) {
            JSONArray jSONArray = jSONObject.getJSONArray(WXBasicComponentType.LIST);
            for (int i = 0; i < jSONArray.size(); i++) {
                String string = jSONArray.getJSONObject(i).getString("pagePath");
                if (!TextUtils.isEmpty(string)) {
                    if (string.startsWith("/")) {
                        string = string.substring(1);
                    }
                    this.mPagePaths.add(string);
                }
            }
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public void append(String str, ICallBack iCallBack) {
        C1983l c1983l;
        if (TextUtils.isEmpty(str) || (c1983l = this.mWindowMgr) == null) {
            iCallBack.onCallBack(-1, null);
            return;
        }
        IMgr.MgrType mgrType = IMgr.MgrType.FeatureMgr;
        IApp iApp = this.mApp;
        Object objProcessEvent = c1983l.processEvent(mgrType, 10, new Object[]{iApp, AbsoluteConst.F_UI, "findWebview", new String[]{iApp.obtainAppId(), str}});
        if (objProcessEvent == null || !(objProcessEvent instanceof IWebview)) {
            iCallBack.onCallBack(-1, null);
            return;
        }
        IFrameView iFrameViewObtainFrameView = ((IWebview) objProcessEvent).obtainFrameView();
        if (iFrameViewObtainFrameView instanceof C1973b) {
            append((C1973b) iFrameViewObtainFrameView);
            iCallBack.onCallBack(0, null);
        }
    }

    public boolean checkPagePathIsTab(String str) {
        Iterator<String> it = this.mPagePaths.iterator();
        while (it.hasNext()) {
            if (it.next().equalsIgnoreCase(str)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public boolean checkUrlToReload(String str) {
        try {
            for (C1973b c1973b : this.mTabItems) {
                if (str.endsWith(".js")) {
                    c1973b.mWindowMgr.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{c1973b.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "updateReload", new Object[]{str}});
                    return true;
                }
                if (c1973b.obtainWebView().obtainUrl().startsWith(str)) {
                    c1973b.obtainWebView().reload();
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaWebview, io.dcloud.common.adapter.p029ui.AdaContainerFrameItem, io.dcloud.common.adapter.p029ui.AdaFrameItem
    public void dispose() {
        super.dispose();
        TabView tabView = this.mTabBar;
        if (tabView != null) {
            tabView.dispose();
        }
        this.mTabItems.clear();
        ArrayList<String> arrayList = this.mPagePaths;
        if (arrayList != null) {
            arrayList.clear();
        }
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaWebview, io.dcloud.common.DHInterface.IWebview
    public void evalJS(String str) {
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaWebview, io.dcloud.common.DHInterface.IWebview
    public void evalJS(String str, ReceiveJSValue.ReceiveJSValueCallback receiveJSValueCallback) {
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaWebview, io.dcloud.common.DHInterface.IWebview
    public void executeScript(String str) {
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaWebview, io.dcloud.common.DHInterface.IWebview
    public float getScale() {
        return this.mScale;
    }

    public int getSelectIndex() {
        return this.mSelectIndex;
    }

    public String getTabBarHeight() {
        return this.mTabBar.getTabHeightStr().substring(0, this.mTabBar.getTabHeightStr().length() - 2);
    }

    public void hideTabBarRedDot(JSONObject jSONObject) {
        this.mTabBar.hideTabBarRedDot(jSONObject);
    }

    public boolean isVisible() {
        return this.isVisible;
    }

    @Override // io.dcloud.common.DHInterface.IWebview
    public IApp obtainApp() {
        return this.mApp;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaWebview, io.dcloud.common.DHInterface.IWebview
    public ViewGroup obtainWindowView() {
        return this.mRoot;
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaContainerFrameItem, io.dcloud.common.adapter.p029ui.AdaFrameItem
    protected void onResize() {
        super.onResize();
    }

    public void removeTabBarBadge(JSONObject jSONObject) {
        this.mTabBar.removeTabBarBadge(jSONObject);
    }

    public void setClickCallBack(ICallBack iCallBack) {
        this.mTabBar.setSingleCallbackListener(iCallBack);
    }

    public void setDoubleClickCallBack(ICallBack iCallBack) {
        this.mTabBar.setDoubleCallbackListener(iCallBack);
    }

    @Override // io.dcloud.common.adapter.p029ui.AdaWebview, io.dcloud.common.DHInterface.IWebview
    public void setIWebViewFocusable(boolean z) {
        super.setIWebViewFocusable(z);
        ArrayList<C1973b> arrayList = this.mTabItems;
        if (arrayList != null) {
            for (C1973b c1973b : arrayList) {
                if (c1973b != null && c1973b.obtainWebView() != null) {
                    c1973b.obtainWebView().setIWebViewFocusable(z);
                }
            }
        }
        TabView tabView = this.mTabBar;
        if (tabView != null) {
            tabView.setIWebViewFocusable(z);
        }
    }

    public void setItem(JSONObject jSONObject) {
        this.mTabBar.setTabBarItem(jSONObject);
    }

    public void setMask(JSONObject jSONObject) {
        this.mTabBar.setMask(jSONObject);
    }

    public void setMaskButtonClickCallBack(ICallBack iCallBack) {
        this.mTabBar.setMaskCallbackListener(iCallBack);
    }

    public void setMidButtonClickCallBack(ICallBack iCallBack) {
        this.mTabBar.setMidCallbackListener(iCallBack);
    }

    public void setStyle(JSONObject jSONObject) {
        if (jSONObject != null) {
            this.mTabBar.setTabBarStyle(jSONObject);
            if (jSONObject.containsKey("height")) {
                setTabItemsBottomMargin(this.isVisible ? this.mTabBar.getTabHeight() : 0);
            }
        }
    }

    public void setTabBarBadge(JSONObject jSONObject) {
        this.mTabBar.setTabBarBadge(jSONObject);
    }

    @Override // io.dcloud.common.DHInterface.IWebview
    public void show(Animation animation) {
    }

    public void showTabBarRedDot(JSONObject jSONObject) {
        this.mTabBar.showTabBarRedDot(jSONObject);
    }

    public void tabItemActive(C1973b c1973b) {
        for (int i = 0; i < this.mTabItems.size(); i++) {
            C1973b c1973b2 = this.mTabItems.get(i);
            if (c1973b == null || c1973b2 != c1973b) {
                this.mTabItems.get(i).obtainMainView().setImportantForAccessibility(4);
                c1973b2.obtainMainView().setImportantForAccessibility(4);
            } else {
                c1973b2.obtainMainView().setImportantForAccessibility(0);
            }
        }
    }

    public void updateMidButton(JSONObject jSONObject) {
        this.mTabBar.updateMidButton(jSONObject);
    }

    public boolean isInsertLauch() {
        if (this.mChildJson != null) {
            for (int i = 0; i < this.mChildJson.size(); i++) {
                if (this.mChildJson.getString(i).equals("lauchwebview")) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public void popFrame(String str) {
        if (this.mTabLayout != null) {
            C1983l c1983l = this.mWindowMgr;
            IMgr.MgrType mgrType = IMgr.MgrType.FeatureMgr;
            IApp iApp = this.mApp;
            Object objProcessEvent = c1983l.processEvent(mgrType, 10, new Object[]{iApp, AbsoluteConst.F_UI, "findWebview", new String[]{iApp.obtainAppId(), str}});
            if (objProcessEvent == null || !(objProcessEvent instanceof IWebview)) {
                return;
            }
            ((IWebview) objProcessEvent).obtainFrameView().obtainMainView().setVisibility(8);
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public void pushFrame(String str) {
        if (this.mTabLayout != null) {
            C1983l c1983l = this.mWindowMgr;
            IMgr.MgrType mgrType = IMgr.MgrType.FeatureMgr;
            IApp iApp = this.mApp;
            Object objProcessEvent = c1983l.processEvent(mgrType, 10, new Object[]{iApp, AbsoluteConst.F_UI, "findWebview", new String[]{iApp.obtainAppId(), str}});
            if (objProcessEvent == null || !(objProcessEvent instanceof IWebview)) {
                return;
            }
            ((IWebview) objProcessEvent).obtainFrameView().obtainMainView().setVisibility(0);
        }
    }

    public void removeFrameView(C1973b c1973b) {
        FrameLayout frameLayout;
        if (c1973b == null || (frameLayout = this.mTabLayout) == null) {
            return;
        }
        frameLayout.removeView(c1973b.obtainMainView());
        if (this.mTabItems.contains(c1973b)) {
            this.mTabItems.remove(c1973b);
        }
        if (this.mTabItems.size() == 0 && this.mTabBar.getVisibility() == 0) {
            this.mTabBar.setVisibility(4);
        }
    }

    public void setTabItemsBottomMargin(int i) {
        if (this.mTabItems != null) {
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.mTabLayout.getLayoutParams();
            layoutParams.bottomMargin = i;
            this.mTabLayout.setLayoutParams(layoutParams);
            for (C1973b c1973b : this.mTabItems) {
                if (c1973b != null && c1973b.obtainMainView() != null) {
                    org.json.JSONObject jSONObject = new org.json.JSONObject();
                    try {
                        jSONObject.put("top", "0px");
                        jSONObject.put("bottom", i > 0 ? this.mTabBar.getTabHeightStr() : "0px");
                        jSONObject.put("isTab", true);
                    } catch (JSONException e) {
                        e.printStackTrace();
                    }
                    c1973b.obtainFrameOptions().updateViewData(jSONObject);
                    c1973b.obtainMainView().post(new RunnableC1971e(c1973b));
                }
            }
            this.mFrameView.resize();
        }
    }

    public void switchSelect(int i) {
        this.mSelectIndex = i;
        this.mTabBar.switchTab(i);
    }

    public void hideTabBar(JSONObject jSONObject) {
        if (this.isVisible) {
            boolean zBooleanValue = jSONObject.containsKey("animation") ? jSONObject.getBoolean("animation").booleanValue() : false;
            setTabItemsBottomMargin(0);
            this.mTabBar.bringToFront();
            this.mTabBar.bringMaskToFront();
            if (zBooleanValue) {
                TranslateAnimation translateAnimation = new TranslateAnimation(0.0f, 0.0f, 0.0f, this.mTabBar.getTabHeight() + this.mTabBar.getMidHeight());
                translateAnimation.setDuration(100L);
                translateAnimation.setAnimationListener(new AnimationAnimationListenerC1968b());
                this.mTabBar.startAnimation(translateAnimation);
            } else {
                this.mTabBar.postDelayed(new RunnableC1969c(), 150L);
            }
            this.isVisible = false;
        }
    }

    public void showTabBar(JSONObject jSONObject) {
        if (this.isVisible) {
            return;
        }
        if (jSONObject.containsKey("animation") && jSONObject.getBoolean("animation").booleanValue()) {
            TranslateAnimation translateAnimation = new TranslateAnimation(0.0f, 0.0f, this.mTabBar.getTabHeight() + this.mTabBar.getMidHeight(), 0.0f);
            translateAnimation.setDuration(100L);
            translateAnimation.setAnimationListener(new AnimationAnimationListenerC1970d());
            this.mTabBar.startAnimation(translateAnimation);
        } else {
            setTabItemsBottomMargin(this.mTabBar.getTabHeight());
        }
        this.mTabBar.setVisibility(0);
        this.isVisible = true;
    }

    public void append(C1973b c1973b) {
        int iIndexOfChild;
        if (c1973b != null) {
            View viewObtainMainView = c1973b.obtainMainView();
            if (viewObtainMainView.getParent() != null) {
                c1973b.m5340q();
                c1973b.getAnimOptions().mOption = (byte) 1;
                c1973b.f4949p.m5285b(c1973b);
                if (c1973b.m5329f()) {
                    this.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 28, c1973b.f4940g);
                    c1973b.f4940g = null;
                }
                c1973b.m5342s();
                c1973b.m5323b(false);
                c1973b.getAnimOptions().mOption = (byte) 0;
                ViewGroup viewGroup = (ViewGroup) viewObtainMainView.getParent();
                iIndexOfChild = viewGroup == this.mTabLayout ? viewGroup.indexOfChild(viewObtainMainView) : -1;
                viewGroup.removeView(viewObtainMainView);
            } else {
                iIndexOfChild = -1;
            }
            c1973b.setTabItem(true);
            this.mWindowMgr.processEvent(IMgr.MgrType.WindowMgr, 22, c1973b);
            org.json.JSONObject jSONObject = new org.json.JSONObject();
            try {
                jSONObject.put("top", "0px");
                jSONObject.put("bottom", this.isVisible ? this.mTabBar.getTabHeightStr() : "0px");
                jSONObject.put("isTab", true);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            c1973b.obtainFrameOptions().setParentViewRect(this.mFrameView.obtainFrameOptions());
            c1973b.obtainFrameOptions().updateViewData(jSONObject);
            c1973b.setParentFrameItem(this.mFrameView);
            this.mFrameView.mChildArrayList.add(c1973b);
            c1973b.inStack = true;
            c1973b.isChildOfFrameView = true;
            this.mTabLayout.addView(viewObtainMainView, iIndexOfChild, new FrameLayout.LayoutParams(-1, -1));
            c1973b.obtainWebView().setIWebViewFocusable(true);
            if (!this.mTabItems.contains(c1973b)) {
                this.mTabItems.add(c1973b);
            }
            if (this.mTabItems.size() > 0 && this.mTabBar.getVisibility() != 0 && this.isVisible) {
                this.mTabBar.setVisibility(0);
            }
            if (viewObtainMainView.getImportantForAccessibility() == 4) {
                viewObtainMainView.setImportantForAccessibility(0);
            }
            c1973b.obtainMainView().post(new RunnableC1967a(c1973b));
        }
    }
}
