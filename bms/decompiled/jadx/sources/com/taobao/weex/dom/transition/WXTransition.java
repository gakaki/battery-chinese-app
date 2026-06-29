package com.taobao.weex.dom.transition;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ArgbEvaluator;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.graphics.drawable.ColorDrawable;
import android.os.Handler;
import android.text.TextUtils;
import android.util.Property;
import android.view.View;
import android.view.animation.Interpolator;
import androidx.collection.ArrayMap;
import androidx.core.view.animation.PathInterpolatorCompat;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.WXSDKManager;
import com.taobao.weex.bridge.WXBridgeManager;
import com.taobao.weex.common.Constants;
import com.taobao.weex.dom.CSSShorthand;
import com.taobao.weex.p024ui.animation.BackgroundColorProperty;
import com.taobao.weex.p024ui.animation.TransformParser;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.utils.SingleFunctionParser;
import com.taobao.weex.utils.WXLogUtils;
import com.taobao.weex.utils.WXResourceUtils;
import com.taobao.weex.utils.WXUtils;
import com.taobao.weex.utils.WXViewUtils;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public class WXTransition {
    private static final Set<String> LAYOUT_PROPERTIES;
    public static final Pattern PROPERTY_SPLIT_PATTERN = Pattern.compile("\\||,");
    private static final Set<String> TRANSFORM_PROPERTIES;
    public static final String TRANSITION_DELAY = "transitionDelay";
    public static final String TRANSITION_DURATION = "transitionDuration";
    public static final String TRANSITION_PROPERTY = "transitionProperty";
    public static final String TRANSITION_TIMING_FUNCTION = "transitionTimingFunction";
    private Runnable animationRunnable;
    private long delay;
    private long duration;
    private Interpolator interpolator;
    private ValueAnimator layoutValueAnimator;
    private WXComponent mWXComponent;
    private Runnable transformAnimationRunnable;
    private ObjectAnimator transformAnimator;
    private Runnable transitionEndEvent;
    private volatile AtomicInteger lockToken = new AtomicInteger(0);
    private List<String> properties = new ArrayList(4);
    private Handler handler = new Handler();
    private Map<String, Object> layoutPendingUpdates = new ArrayMap();
    private Map<String, Object> transformPendingUpdates = new ArrayMap();
    private Map<String, Object> targetStyles = new ArrayMap();

    static {
        HashSet hashSet = new HashSet();
        LAYOUT_PROPERTIES = hashSet;
        hashSet.add("width");
        hashSet.add("height");
        hashSet.add(Constants.Name.MARGIN_TOP);
        hashSet.add(Constants.Name.MARGIN_BOTTOM);
        hashSet.add(Constants.Name.MARGIN_LEFT);
        hashSet.add(Constants.Name.MARGIN_RIGHT);
        hashSet.add("left");
        hashSet.add("right");
        hashSet.add("top");
        hashSet.add("bottom");
        hashSet.add(Constants.Name.PADDING_LEFT);
        hashSet.add(Constants.Name.PADDING_RIGHT);
        hashSet.add(Constants.Name.PADDING_TOP);
        hashSet.add(Constants.Name.PADDING_BOTTOM);
        HashSet hashSet2 = new HashSet();
        TRANSFORM_PROPERTIES = hashSet2;
        hashSet2.add("opacity");
        hashSet2.add("backgroundColor");
        hashSet2.add("transform");
    }

    public static void asynchronouslyUpdateLayout(WXComponent wXComponent, final String str, final float f) {
        if (wXComponent == null || wXComponent.getInstance() == null) {
            return;
        }
        final String ref = wXComponent.getRef();
        final String instanceId = wXComponent.getInstanceId();
        if (TextUtils.isEmpty(ref) || TextUtils.isEmpty(instanceId)) {
            return;
        }
        WXSDKManager.getInstance().getWXBridgeManager().post(new Runnable() { // from class: com.taobao.weex.dom.transition.WXTransition.7
            @Override // java.lang.Runnable
            public void run() {
                WXBridgeManager wXBridgeManager;
                String str2;
                String str3;
                CSSShorthand.EDGE edge;
                WXBridgeManager wXBridgeManager2;
                String str4;
                String str5;
                CSSShorthand.EDGE edge2;
                WXBridgeManager wXBridgeManager3;
                String str6;
                String str7;
                CSSShorthand.EDGE edge3;
                String str8 = str;
                str8.hashCode();
                str8.hashCode();
                switch (str8) {
                    case "paddingLeft":
                        wXBridgeManager = WXBridgeManager.getInstance();
                        str2 = instanceId;
                        str3 = ref;
                        edge = CSSShorthand.EDGE.LEFT;
                        wXBridgeManager.setPadding(str2, str3, edge, f);
                        break;
                    case "bottom":
                        wXBridgeManager2 = WXBridgeManager.getInstance();
                        str4 = instanceId;
                        str5 = ref;
                        edge2 = CSSShorthand.EDGE.BOTTOM;
                        wXBridgeManager2.setPosition(str4, str5, edge2, f);
                        break;
                    case "height":
                        WXBridgeManager.getInstance().setStyleHeight(instanceId, ref, f);
                        break;
                    case "marginTop":
                        wXBridgeManager3 = WXBridgeManager.getInstance();
                        str6 = instanceId;
                        str7 = ref;
                        edge3 = CSSShorthand.EDGE.TOP;
                        wXBridgeManager3.setMargin(str6, str7, edge3, f);
                        break;
                    case "marginBottom":
                        wXBridgeManager3 = WXBridgeManager.getInstance();
                        str6 = instanceId;
                        str7 = ref;
                        edge3 = CSSShorthand.EDGE.BOTTOM;
                        wXBridgeManager3.setMargin(str6, str7, edge3, f);
                        break;
                    case "top":
                        wXBridgeManager2 = WXBridgeManager.getInstance();
                        str4 = instanceId;
                        str5 = ref;
                        edge2 = CSSShorthand.EDGE.TOP;
                        wXBridgeManager2.setPosition(str4, str5, edge2, f);
                        break;
                    case "left":
                        wXBridgeManager2 = WXBridgeManager.getInstance();
                        str4 = instanceId;
                        str5 = ref;
                        edge2 = CSSShorthand.EDGE.LEFT;
                        wXBridgeManager2.setPosition(str4, str5, edge2, f);
                        break;
                    case "paddingTop":
                        wXBridgeManager = WXBridgeManager.getInstance();
                        str2 = instanceId;
                        str3 = ref;
                        edge = CSSShorthand.EDGE.TOP;
                        wXBridgeManager.setPadding(str2, str3, edge, f);
                        break;
                    case "right":
                        wXBridgeManager2 = WXBridgeManager.getInstance();
                        str4 = instanceId;
                        str5 = ref;
                        edge2 = CSSShorthand.EDGE.RIGHT;
                        wXBridgeManager2.setPosition(str4, str5, edge2, f);
                        break;
                    case "width":
                        WXBridgeManager.getInstance().setStyleWidth(instanceId, ref, f);
                        break;
                    case "paddingBottom":
                        wXBridgeManager = WXBridgeManager.getInstance();
                        str2 = instanceId;
                        str3 = ref;
                        edge = CSSShorthand.EDGE.BOTTOM;
                        wXBridgeManager.setPadding(str2, str3, edge, f);
                        break;
                    case "paddingRight":
                        wXBridgeManager = WXBridgeManager.getInstance();
                        str2 = instanceId;
                        str3 = ref;
                        edge = CSSShorthand.EDGE.RIGHT;
                        wXBridgeManager.setPadding(str2, str3, edge, f);
                        break;
                    case "marginRight":
                        wXBridgeManager3 = WXBridgeManager.getInstance();
                        str6 = instanceId;
                        str7 = ref;
                        edge3 = CSSShorthand.EDGE.RIGHT;
                        wXBridgeManager3.setMargin(str6, str7, edge3, f);
                        break;
                    case "marginLeft":
                        wXBridgeManager3 = WXBridgeManager.getInstance();
                        str6 = instanceId;
                        str7 = ref;
                        edge3 = CSSShorthand.EDGE.LEFT;
                        wXBridgeManager3.setMargin(str6, str7, edge3, f);
                        break;
                }
            }
        });
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:4:0x0038 A[PHI: r19
      0x0038: PHI (r19v16 byte) = 
      (r19v0 byte)
      (r19v0 byte)
      (r19v0 byte)
      (r19v0 byte)
      (r19v4 byte)
      (r19v0 byte)
      (r19v5 byte)
      (r19v0 byte)
      (r19v6 byte)
      (r19v0 byte)
      (r19v7 byte)
      (r19v0 byte)
      (r19v8 byte)
      (r19v0 byte)
      (r19v9 byte)
      (r19v0 byte)
      (r19v10 byte)
      (r19v0 byte)
      (r19v11 byte)
      (r19v0 byte)
      (r19v12 byte)
      (r19v0 byte)
      (r19v13 byte)
      (r19v0 byte)
      (r19v14 byte)
     binds: [B:3:0x0035, B:54:0x00ba, B:50:0x00ae, B:46:0x00a4, B:48:0x00a7, B:42:0x009a, B:44:0x009d, B:38:0x0090, B:40:0x0093, B:34:0x0086, B:36:0x0089, B:30:0x007c, B:32:0x007f, B:26:0x0072, B:28:0x0075, B:22:0x0068, B:24:0x006b, B:18:0x005e, B:20:0x0061, B:14:0x0054, B:16:0x0057, B:10:0x004a, B:12:0x004d, B:6:0x0040, B:8:0x0043] A[DONT_GENERATE, DONT_INLINE]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private PropertyValuesHolder createLayoutPropertyValueHolder(String str, Object obj) {
        String str2;
        PropertyValuesHolder propertyValuesHolderOfFloat;
        str.hashCode();
        str.hashCode();
        byte b = -1;
        switch (str.hashCode()) {
            case -1501175880:
                str2 = Constants.Name.PADDING_LEFT;
                if (str.equals(str2)) {
                    b = 0;
                }
                break;
            case -1383228885:
                if (!str.equals("bottom")) {
                    str2 = Constants.Name.PADDING_LEFT;
                } else {
                    str2 = Constants.Name.PADDING_LEFT;
                    b = 1;
                }
                break;
            case -1221029593:
                if (str.equals("height")) {
                    str2 = Constants.Name.PADDING_LEFT;
                    b = 2;
                    break;
                }
                break;
            case -1044792121:
                if (str.equals(Constants.Name.MARGIN_TOP)) {
                    b = 3;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case -289173127:
                if (str.equals(Constants.Name.MARGIN_BOTTOM)) {
                    b = 4;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 115029:
                if (str.equals("top")) {
                    b = 5;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 3317767:
                if (str.equals("left")) {
                    b = 6;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 90130308:
                if (str.equals(Constants.Name.PADDING_TOP)) {
                    b = 7;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 108511772:
                if (str.equals("right")) {
                    b = 8;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 113126854:
                if (str.equals("width")) {
                    b = 9;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 202355100:
                if (str.equals(Constants.Name.PADDING_BOTTOM)) {
                    b = 10;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 713848971:
                if (str.equals(Constants.Name.PADDING_RIGHT)) {
                    b = 11;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 975087886:
                if (str.equals(Constants.Name.MARGIN_RIGHT)) {
                    b = 12;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
            case 1970934485:
                if (str.equals(Constants.Name.MARGIN_LEFT)) {
                    b = 13;
                }
                str2 = Constants.Name.PADDING_LEFT;
                break;
        }
        switch (b) {
            case 0:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(str2, this.mWXComponent.getPadding().get(CSSShorthand.EDGE.LEFT), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 1:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("bottom", this.mWXComponent.getLayoutPosition().getBottom(), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 2:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("height", this.mWXComponent.getLayoutHeight(), WXViewUtils.getRealPxByWidth(WXUtils.getFloat(obj, Float.valueOf(0.0f)).floatValue(), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 3:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(Constants.Name.MARGIN_TOP, this.mWXComponent.getMargin().get(CSSShorthand.EDGE.TOP), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 4:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(Constants.Name.MARGIN_BOTTOM, this.mWXComponent.getMargin().get(CSSShorthand.EDGE.BOTTOM), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 5:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("top", this.mWXComponent.getLayoutPosition().getTop(), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 6:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("left", this.mWXComponent.getLayoutPosition().getLeft(), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 7:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(Constants.Name.PADDING_TOP, this.mWXComponent.getPadding().get(CSSShorthand.EDGE.TOP), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 8:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("right", this.mWXComponent.getLayoutPosition().getRight(), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 9:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat("width", this.mWXComponent.getLayoutWidth(), WXViewUtils.getRealPxByWidth(WXUtils.getFloat(obj, Float.valueOf(0.0f)).floatValue(), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 10:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(Constants.Name.PADDING_BOTTOM, this.mWXComponent.getPadding().get(CSSShorthand.EDGE.BOTTOM), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 11:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(Constants.Name.PADDING_RIGHT, this.mWXComponent.getPadding().get(CSSShorthand.EDGE.RIGHT), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 12:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(Constants.Name.MARGIN_RIGHT, this.mWXComponent.getMargin().get(CSSShorthand.EDGE.RIGHT), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            case 13:
                propertyValuesHolderOfFloat = PropertyValuesHolder.ofFloat(Constants.Name.MARGIN_LEFT, this.mWXComponent.getMargin().get(CSSShorthand.EDGE.LEFT), WXViewUtils.getRealPxByWidth(WXUtils.getFloatByViewport(obj, this.mWXComponent.getViewPortWidthForFloat()), this.mWXComponent.getViewPortWidthForFloat()));
                break;
            default:
                propertyValuesHolderOfFloat = null;
                break;
        }
        return propertyValuesHolderOfFloat == null ? PropertyValuesHolder.ofFloat(str, 1.0f, 1.0f) : propertyValuesHolderOfFloat;
    }

    private static Interpolator createTimeInterpolator(String str) {
        if (!TextUtils.isEmpty(str)) {
            str.hashCode();
            str.hashCode();
            switch (str) {
                case "ease-in":
                    return PathInterpolatorCompat.create(0.42f, 0.0f, 1.0f, 1.0f);
                case "linear":
                    return PathInterpolatorCompat.create(0.0f, 0.0f, 1.0f, 1.0f);
                case "ease-out":
                    return PathInterpolatorCompat.create(0.0f, 0.0f, 0.58f, 1.0f);
                case "ease-in-out":
                    return PathInterpolatorCompat.create(0.42f, 0.0f, 0.58f, 1.0f);
                case "ease":
                    return PathInterpolatorCompat.create(0.25f, 0.1f, 0.25f, 1.0f);
                default:
                    try {
                        List list = new SingleFunctionParser(str, new SingleFunctionParser.FlatMapper<Float>() { // from class: com.taobao.weex.dom.transition.WXTransition.8
                            /* JADX WARN: Can't rename method to resolve collision */
                            @Override // com.taobao.weex.utils.SingleFunctionParser.FlatMapper
                            public Float map(String str2) {
                                return Float.valueOf(Float.parseFloat(str2));
                            }
                        }).parse("cubic-bezier");
                        if (list != null && list.size() == 4) {
                            return PathInterpolatorCompat.create(((Float) list.get(0)).floatValue(), ((Float) list.get(1)).floatValue(), ((Float) list.get(2)).floatValue(), ((Float) list.get(3)).floatValue());
                        }
                    } catch (RuntimeException e) {
                        if (WXEnvironment.isApkDebugable()) {
                            WXLogUtils.m5039e("WXTransition", e);
                        }
                        break;
                    }
                    break;
            }
        }
        return PathInterpolatorCompat.create(0.25f, 0.1f, 0.25f, 1.0f);
    }

    private void doLayoutPropertyValuesHolderAnimation(PropertyValuesHolder[] propertyValuesHolderArr) {
        ValueAnimator valueAnimatorOfPropertyValuesHolder = ValueAnimator.ofPropertyValuesHolder(propertyValuesHolderArr);
        this.layoutValueAnimator = valueAnimatorOfPropertyValuesHolder;
        valueAnimatorOfPropertyValuesHolder.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.taobao.weex.dom.transition.WXTransition.5
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                for (PropertyValuesHolder propertyValuesHolder : valueAnimator.getValues()) {
                    String propertyName = propertyValuesHolder.getPropertyName();
                    WXTransition.asynchronouslyUpdateLayout(WXTransition.this.mWXComponent, propertyName, ((Float) valueAnimator.getAnimatedValue(propertyName)).floatValue());
                }
            }
        });
        this.layoutValueAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.taobao.weex.dom.transition.WXTransition.6
            boolean hasCancel = false;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                super.onAnimationCancel(animator);
                this.hasCancel = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (this.hasCancel) {
                    return;
                }
                super.onAnimationEnd(animator);
                WXTransition.this.onTransitionAnimationEnd();
            }
        });
        Interpolator interpolator = this.interpolator;
        if (interpolator != null) {
            this.layoutValueAnimator.setInterpolator(interpolator);
        }
        this.layoutValueAnimator.setStartDelay(this.delay);
        this.layoutValueAnimator.setDuration(this.duration);
        this.layoutValueAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doPendingTransformAnimation(int i) {
        View targetView;
        ObjectAnimator objectAnimator = this.transformAnimator;
        if (objectAnimator != null) {
            objectAnimator.cancel();
            this.transformAnimator = null;
        }
        if (this.transformPendingUpdates.size() == 0 || (targetView = getTargetView()) == null || this.mWXComponent.getInstance() == null) {
            return;
        }
        ArrayList arrayList = new ArrayList(8);
        String string = WXUtils.getString(this.transformPendingUpdates.remove("transform"), null);
        if (!TextUtils.isEmpty(string)) {
            for (PropertyValuesHolder propertyValuesHolder : TransformParser.toHolders(TransformParser.parseTransForm(this.mWXComponent.getInstanceId(), string, (int) this.mWXComponent.getLayoutWidth(), (int) this.mWXComponent.getLayoutHeight(), this.mWXComponent.getViewPortWidthForFloat()))) {
                arrayList.add(propertyValuesHolder);
            }
            synchronized (this.targetStyles) {
                this.targetStyles.put("transform", string);
            }
        }
        for (String str : this.properties) {
            if (TRANSFORM_PROPERTIES.contains(str) && this.transformPendingUpdates.containsKey(str)) {
                Object objRemove = this.transformPendingUpdates.remove(str);
                synchronized (this.targetStyles) {
                    this.targetStyles.put(str, objRemove);
                }
                str.hashCode();
                if (str.equals("opacity")) {
                    arrayList.add(PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, targetView.getAlpha(), WXUtils.getFloat(objRemove, Float.valueOf(1.0f)).floatValue()));
                    targetView.setLayerType(1, null);
                } else if (str.equals("backgroundColor")) {
                    int color = WXResourceUtils.getColor(WXUtils.getString(this.mWXComponent.getStyles().getBackgroundColor(), null), 0);
                    int color2 = WXResourceUtils.getColor(WXUtils.getString(objRemove, null), 0);
                    if (WXViewUtils.getBorderDrawable(targetView) != null) {
                        color = WXViewUtils.getBorderDrawable(targetView).getColor();
                    } else if (targetView.getBackground() instanceof ColorDrawable) {
                        color = ((ColorDrawable) targetView.getBackground()).getColor();
                    }
                    arrayList.add(PropertyValuesHolder.ofObject(new BackgroundColorProperty(), new ArgbEvaluator(), Integer.valueOf(color), Integer.valueOf(color2)));
                }
            }
        }
        if (i == this.lockToken.get()) {
            this.transformPendingUpdates.clear();
        }
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(targetView, (PropertyValuesHolder[]) arrayList.toArray(new PropertyValuesHolder[arrayList.size()]));
        this.transformAnimator = objectAnimatorOfPropertyValuesHolder;
        objectAnimatorOfPropertyValuesHolder.setDuration(this.duration);
        long j = this.delay;
        if (j > 0) {
            this.transformAnimator.setStartDelay(j);
        }
        Interpolator interpolator = this.interpolator;
        if (interpolator != null) {
            this.transformAnimator.setInterpolator(interpolator);
        }
        this.transformAnimator.addListener(new AnimatorListenerAdapter() { // from class: com.taobao.weex.dom.transition.WXTransition.4
            boolean hasCancel = false;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                super.onAnimationCancel(animator);
                this.hasCancel = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (this.hasCancel) {
                    return;
                }
                super.onAnimationEnd(animator);
                WXTransition.this.onTransitionAnimationEnd();
            }
        });
        this.transformAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doTransitionAnimation(final int i) {
        View targetView = getTargetView();
        if (targetView == null) {
            return;
        }
        if (this.targetStyles.size() > 0) {
            for (String str : this.properties) {
                if (LAYOUT_PROPERTIES.contains(str) || TRANSFORM_PROPERTIES.contains(str)) {
                    if (!this.layoutPendingUpdates.containsKey(str) && !this.transformPendingUpdates.containsKey(str)) {
                        synchronized (this.targetStyles) {
                            if (this.targetStyles.containsKey(str)) {
                                this.mWXComponent.getStyles().put(str, this.targetStyles.remove(str));
                            }
                        }
                    }
                }
            }
        }
        Runnable runnable = this.transitionEndEvent;
        if (runnable != null) {
            targetView.removeCallbacks(runnable);
        }
        if (this.transitionEndEvent == null && this.duration > Float.MIN_NORMAL) {
            this.transitionEndEvent = new Runnable() { // from class: com.taobao.weex.dom.transition.WXTransition.2
                @Override // java.lang.Runnable
                public void run() {
                    WXTransition.this.transitionEndEvent = null;
                    if (WXTransition.this.duration >= Float.MIN_NORMAL && WXTransition.this.mWXComponent != null && WXTransition.this.mWXComponent.getEvents().contains(Constants.Event.ON_TRANSITION_END)) {
                        WXTransition.this.mWXComponent.fireEvent(Constants.Event.ON_TRANSITION_END);
                    }
                }
            };
        }
        Runnable runnable2 = this.transformAnimationRunnable;
        if (runnable2 != null) {
            targetView.removeCallbacks(runnable2);
        }
        Runnable runnable3 = new Runnable() { // from class: com.taobao.weex.dom.transition.WXTransition.3
            @Override // java.lang.Runnable
            public void run() {
                synchronized (WXTransition.this.lockToken) {
                    if (i == WXTransition.this.lockToken.get()) {
                        WXTransition.this.doPendingTransformAnimation(i);
                    }
                }
            }
        };
        this.transformAnimationRunnable = runnable3;
        targetView.post(runnable3);
        doPendingLayoutAnimation();
    }

    public static WXTransition fromMap(Map<String, Object> map, WXComponent wXComponent) {
        String string;
        if (map.get(TRANSITION_PROPERTY) == null || (string = WXUtils.getString(map.get(TRANSITION_PROPERTY), null)) == null) {
            return null;
        }
        WXTransition wXTransition = new WXTransition();
        updateTransitionProperties(wXTransition, string);
        if (wXTransition.properties.isEmpty()) {
            return null;
        }
        wXTransition.duration = parseTimeMillis(map, TRANSITION_DURATION, 0L);
        wXTransition.delay = parseTimeMillis(map, TRANSITION_DELAY, 0L);
        wXTransition.interpolator = createTimeInterpolator(WXUtils.getString(map.get(TRANSITION_TIMING_FUNCTION), null));
        wXTransition.mWXComponent = wXComponent;
        return wXTransition;
    }

    private View getTargetView() {
        WXComponent wXComponent = this.mWXComponent;
        if (wXComponent != null) {
            return wXComponent.getHostView();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void onTransitionAnimationEnd() {
        Runnable runnable;
        if (this.duration > 0 && this.transitionEndEvent != null) {
            View targetView = getTargetView();
            if (targetView != null && (runnable = this.transitionEndEvent) != null) {
                targetView.post(runnable);
            }
            this.transitionEndEvent = null;
        }
        synchronized (this.targetStyles) {
            if (this.targetStyles.size() > 0) {
                for (String str : this.properties) {
                    if (this.targetStyles.containsKey(str)) {
                        this.mWXComponent.getStyles().put(str, this.targetStyles.remove(str));
                    }
                }
                this.targetStyles.clear();
            }
        }
    }

    private static long parseTimeMillis(Map<String, Object> map, String str, long j) {
        String string = WXUtils.getString(map.get(str), null);
        if (string != null) {
            string = string.replaceAll("ms", "");
        }
        if (string != null) {
            if (WXEnvironment.isApkDebugable() && string.contains("px")) {
                WXLogUtils.m5050w("Transition Duration Unit Only Support ms, " + string + " is not ms Unit");
            }
            string = string.replaceAll("px", "");
        }
        if (TextUtils.isEmpty(string)) {
            return j;
        }
        try {
            return (long) Float.parseFloat(string);
        } catch (NumberFormatException unused) {
            return j;
        }
    }

    private static void updateTransitionProperties(WXTransition wXTransition, String str) {
        if (str == null) {
            return;
        }
        wXTransition.properties.clear();
        for (String str2 : PROPERTY_SPLIT_PATTERN.split(str)) {
            String strTrim = str2.trim();
            if (!TextUtils.isEmpty(strTrim)) {
                if (LAYOUT_PROPERTIES.contains(strTrim) || TRANSFORM_PROPERTIES.contains(strTrim)) {
                    wXTransition.properties.add(strTrim);
                } else if (WXEnvironment.isApkDebugable()) {
                    WXLogUtils.m5037e("WXTransition Property Not Supported" + strTrim + " in " + str);
                }
            }
        }
    }

    public void doPendingLayoutAnimation() {
        ValueAnimator valueAnimator = this.layoutValueAnimator;
        if (valueAnimator != null) {
            valueAnimator.cancel();
            this.layoutValueAnimator = null;
        }
        if (this.layoutPendingUpdates.size() == 0) {
            return;
        }
        PropertyValuesHolder[] propertyValuesHolderArr = new PropertyValuesHolder[this.layoutPendingUpdates.size()];
        if (this.properties.size() == 0) {
            return;
        }
        int i = 0;
        for (String str : this.properties) {
            if (LAYOUT_PROPERTIES.contains(str) && this.layoutPendingUpdates.containsKey(str)) {
                Object objRemove = this.layoutPendingUpdates.remove(str);
                synchronized (this.targetStyles) {
                    this.targetStyles.put(str, objRemove);
                }
                propertyValuesHolderArr[i] = createLayoutPropertyValueHolder(str, objRemove);
                i++;
            }
        }
        this.layoutPendingUpdates.clear();
        doLayoutPropertyValuesHolderAnimation(propertyValuesHolderArr);
    }

    public List<String> getProperties() {
        return this.properties;
    }

    public boolean hasTransitionProperty(Map<String, Object> map) {
        Iterator<String> it = this.properties.iterator();
        while (it.hasNext()) {
            if (map.containsKey(it.next())) {
                return true;
            }
        }
        return false;
    }

    public void startTransition(Map<String, Object> map) {
        Map<String, Object> map2;
        synchronized (this.lockToken) {
            if (getTargetView() == null) {
                return;
            }
            final int iIncrementAndGet = this.lockToken.incrementAndGet();
            for (String str : this.properties) {
                if (map.containsKey(str)) {
                    Object objRemove = map.remove(str);
                    if (LAYOUT_PROPERTIES.contains(str)) {
                        map2 = this.layoutPendingUpdates;
                    } else if (TRANSFORM_PROPERTIES.contains(str)) {
                        map2 = this.transformPendingUpdates;
                    }
                    map2.put(str, objRemove);
                }
            }
            int numberInt = WXUtils.getNumberInt(this.mWXComponent.getAttrs().get("actionDelay"), 16);
            long j = numberInt;
            long j2 = this.duration;
            if (j > j2) {
                numberInt = (int) j2;
            }
            Runnable runnable = this.animationRunnable;
            if (runnable != null) {
                this.handler.removeCallbacks(runnable);
            }
            Runnable runnable2 = new Runnable() { // from class: com.taobao.weex.dom.transition.WXTransition.1
                @Override // java.lang.Runnable
                public void run() {
                    if (iIncrementAndGet == WXTransition.this.lockToken.get()) {
                        WXTransition.this.doTransitionAnimation(iIncrementAndGet);
                    }
                    WXTransition.this.animationRunnable = null;
                }
            };
            this.animationRunnable = runnable2;
            if (numberInt > 0) {
                this.handler.postDelayed(runnable2, numberInt);
            } else {
                runnable2.run();
            }
        }
    }

    public void updateTranstionParams(Map<String, Object> map) {
        if (map.containsKey(TRANSITION_DELAY)) {
            this.mWXComponent.getStyles().put(TRANSITION_DELAY, map.remove(TRANSITION_DELAY));
            this.delay = parseTimeMillis(this.mWXComponent.getStyles(), TRANSITION_DELAY, 0L);
        }
        if (map.containsKey(TRANSITION_TIMING_FUNCTION) && map.get(TRANSITION_TIMING_FUNCTION) != null) {
            this.mWXComponent.getStyles().put(TRANSITION_TIMING_FUNCTION, map.remove(TRANSITION_TIMING_FUNCTION));
            this.interpolator = createTimeInterpolator(this.mWXComponent.getStyles().get(TRANSITION_TIMING_FUNCTION).toString());
        }
        if (map.containsKey(TRANSITION_DURATION)) {
            this.mWXComponent.getStyles().put(TRANSITION_DURATION, map.remove(TRANSITION_DURATION));
            this.duration = parseTimeMillis(this.mWXComponent.getStyles(), TRANSITION_DURATION, 0L);
        }
        if (map.containsKey(TRANSITION_PROPERTY)) {
            this.mWXComponent.getStyles().put(TRANSITION_PROPERTY, map.remove(TRANSITION_PROPERTY));
            updateTransitionProperties(this, WXUtils.getString(this.mWXComponent.getStyles().get(TRANSITION_PROPERTY), null));
        }
    }
}
