package io.dcloud.feature.nativeObj;

import android.graphics.Color;
import android.text.TextUtils;
import android.view.ViewGroup;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.INativeBitmap;
import io.dcloud.common.DHInterface.INativeView;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.DHImageView;
import io.dcloud.common.adapter.p029ui.FrameSwitchView;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.TitleNViewUtil;
import io.dcloud.feature.internal.splash.ISplash;
import io.dcloud.feature.nativeObj.richtext.RichTextLayout;
import io.dcloud.feature.uniapp.adapter.AbsURIAdapter;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class NativeBitmapMgr {
    private HashMap<String, INativeBitmap> mSnaps = new HashMap<>();
    private HashMap<String, String> mIds = new HashMap<>();
    protected LinkedHashMap<String, NativeView> mNativeViews = new LinkedHashMap<>();
    public final String SUCCESS_INFO = "{path:'file://%s', w:%d, h:%d, size:%d}";

    /* JADX INFO: renamed from: io.dcloud.feature.nativeObj.NativeBitmapMgr$7 */
    static /* synthetic */ class C22087 {
        static final /* synthetic */ int[] $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action;

        static {
            int[] iArr = new int[Action.values().length];
            $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action = iArr;
            try {
                iArr[Action.View.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.setStyle.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.addEventListener.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.interceptTouchEvent.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.setTouchEventRect.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.getViewById.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.evalWeexJS.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.drawRichText.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.drawBitmap.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.drawText.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.drawInput.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.getInputValueById.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.getInputFocusById.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.setInputFocusById.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.show.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.hide.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.view_close.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.view_animate.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.view_reset.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.view_restore.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.view_drawRect.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.isVisible.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.Bitmap.ordinal()] = 23;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.getItems.ordinal()] = 24;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.getBitmapById.ordinal()] = 25;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.clear.ordinal()] = 26;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.bitmapRecycle.ordinal()] = 27;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.load.ordinal()] = 28;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.loadBase64Data.ordinal()] = 29;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.save.ordinal()] = 30;
            } catch (NoSuchFieldError unused30) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.toBase64Data.ordinal()] = 31;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.startAnimation.ordinal()] = 32;
            } catch (NoSuchFieldError unused32) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.clearAnimation.ordinal()] = 33;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.view_clearRect.ordinal()] = 34;
            } catch (NoSuchFieldError unused34) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.view_draw.ordinal()] = 35;
            } catch (NoSuchFieldError unused35) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.setImages.ordinal()] = 36;
            } catch (NoSuchFieldError unused36) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.addImages.ordinal()] = 37;
            } catch (NoSuchFieldError unused37) {
            }
            try {
                $SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[Action.currentImageIndex.ordinal()] = 38;
            } catch (NoSuchFieldError unused38) {
            }
        }
    }

    protected enum Action {
        Bitmap,
        getItems,
        getBitmapById,
        clear,
        load,
        loadBase64Data,
        save,
        toBase64Data,
        View,
        startAnimation,
        clearAnimation,
        getViewById,
        drawBitmap,
        drawText,
        evalWeexJS,
        drawRichText,
        show,
        hide,
        setImages,
        addImages,
        view_animate,
        view_reset,
        view_restore,
        view_drawRect,
        isVisible,
        addEventListener,
        interceptTouchEvent,
        setTouchEventRect,
        bitmapRecycle,
        setStyle,
        view_clearRect,
        view_draw,
        view_close,
        currentImageIndex,
        drawInput,
        getInputValueById,
        getInputFocusById,
        setInputFocusById
    }

    private void createBitmap(IApp iApp, String str, String str2, String str3) {
        if (TextUtils.isEmpty(str2)) {
            str2 = "" + System.currentTimeMillis();
        }
        if (this.mSnaps.containsKey(str)) {
            return;
        }
        this.mSnaps.put(str, new NativeBitmap(iApp, str2, str, str3));
        this.mIds.put(str2, str);
    }

    private NativeView getNativeView(String str, String str2) {
        NativeView nativeView = this.mNativeViews.get(str2);
        if (nativeView != null || TextUtils.isEmpty(str)) {
            return nativeView;
        }
        for (NativeView nativeView2 : this.mNativeViews.values()) {
            if (TextUtils.equals(nativeView2.mID, str)) {
                return nativeView2;
            }
        }
        return nativeView;
    }

    private void load(final IWebview iWebview, NativeBitmap nativeBitmap, String str, final String str2) {
        nativeBitmap.load(iWebview, iWebview.obtainFrameView().obtainMainView().getContext(), str, TextUtils.isEmpty(str2) ? null : new ICallBack() { // from class: io.dcloud.feature.nativeObj.NativeBitmapMgr.1
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                Deprecated_JSUtil.execCallback(iWebview, str2, null, JSUtil.f5263OK, false, false);
                return null;
            }
        }, TextUtils.isEmpty(str2) ? null : new ICallBack() { // from class: io.dcloud.feature.nativeObj.NativeBitmapMgr.2
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                String string = obj == null ? iWebview.getContext().getString(C1853R.string.dcloud_native_obj_load_failed) : obj.toString();
                Deprecated_JSUtil.execCallback(iWebview, str2, "{\"code\":-100,\"message\":\"" + string + "\"}", JSUtil.ERROR, true, false);
                return null;
            }
        });
    }

    private void loadBase64Data(final IWebview iWebview, NativeBitmap nativeBitmap, String str, final String str2) {
        nativeBitmap.loadBase64Data(str, TextUtils.isEmpty(str2) ? null : new ICallBack() { // from class: io.dcloud.feature.nativeObj.NativeBitmapMgr.3
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                Deprecated_JSUtil.execCallback(iWebview, str2, null, JSUtil.f5263OK, false, false);
                return null;
            }
        }, TextUtils.isEmpty(str2) ? null : new ICallBack() { // from class: io.dcloud.feature.nativeObj.NativeBitmapMgr.4
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                Deprecated_JSUtil.execCallback(iWebview, str2, "{\"code\":-100,\"message\":\"" + iWebview.getContext().getString(C1853R.string.dcloud_native_obj_load_failed) + "\"}", JSUtil.ERROR, true, false);
                return null;
            }
        });
    }

    private void save(final IWebview iWebview, NativeBitmap nativeBitmap, String str, JSONObject jSONObject, final String str2) {
        nativeBitmap.save(iWebview.obtainFrameView().obtainApp(), str, new NativeBitmapSaveOptions(jSONObject.toString()), iWebview.getScale(), TextUtils.isEmpty(str2) ? null : new ICallBack() { // from class: io.dcloud.feature.nativeObj.NativeBitmapMgr.5
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                String str3;
                if (obj == null || !(obj instanceof NativeBitmapSaveOptions)) {
                    str3 = null;
                } else {
                    NativeBitmapSaveOptions nativeBitmapSaveOptions = (NativeBitmapSaveOptions) obj;
                    str3 = StringUtil.format("{path:'file://%s', w:%d, h:%d, size:%d}", nativeBitmapSaveOptions.path, Integer.valueOf(nativeBitmapSaveOptions.width), Integer.valueOf(nativeBitmapSaveOptions.height), Long.valueOf(nativeBitmapSaveOptions.size));
                }
                Deprecated_JSUtil.execCallback(iWebview, str2, str3, JSUtil.f5263OK, true, false);
                return null;
            }
        }, TextUtils.isEmpty(str2) ? null : new ICallBack() { // from class: io.dcloud.feature.nativeObj.NativeBitmapMgr.6
            @Override // io.dcloud.common.DHInterface.ICallBack
            public Object onCallBack(int i, Object obj) {
                Deprecated_JSUtil.execCallback(iWebview, str2, "{\"code\":-100,\"message\":\"\"+webview.getContext().getString(R.string.dcloud_native_obj_load_failed)+\"\"}", JSUtil.ERROR, true, false);
                return null;
            }
        });
    }

    public void destroy() {
        try {
            Iterator<INativeBitmap> it = this.mSnaps.values().iterator();
            while (it.hasNext()) {
                try {
                    it.next().clear();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            this.mIds.clear();
            this.mSnaps.clear();
            for (NativeView nativeView : this.mNativeViews.values()) {
                if (nativeView != null) {
                    nativeView.clearNativeViewData();
                }
            }
            this.mNativeViews.clear();
            NativeTypefaceFactory.clearCache();
            System.gc();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    public void destroyNativeView(NativeView nativeView) {
        NativeView nativeView2 = this.mNativeViews.get(nativeView.mUUID);
        nativeView.clearNativeViewData();
        if (nativeView2 == nativeView) {
            this.mNativeViews.remove(nativeView.mUUID);
        } else {
            this.mNativeViews.remove(nativeView.mID);
        }
    }

    public Object doForFeature(String str, Object obj) {
        NativeView nativeView;
        NativeView nativeView2 = null;
        if ("addNativeView".equals(str)) {
            Object[] objArr = (Object[]) obj;
            IFrameView iFrameView = (IFrameView) objArr[0];
            String str2 = (String) objArr[1];
            NativeView nativeView3 = getNativeView(str2, str2);
            Logger.m5244d("adadad", "addNativeView outter" + nativeView3);
            if (nativeView3 != null) {
                Logger.m5244d("adadad", "addNativeView inner" + iFrameView);
                nativeView3.attachToViewGroup(iFrameView);
            }
        } else if ("removeNativeView".equals(str)) {
            String str3 = (String) ((Object[]) obj)[1];
            NativeView nativeView4 = getNativeView(str3, str3);
            if (nativeView4 != null) {
                nativeView4.removeFromViewGroup();
            }
        } else if ("getNativeView".equals(str)) {
            try {
                Object[] objArr2 = (Object[]) obj;
                String str4 = (String) objArr2[1];
                nativeView2 = getNativeView(str4, str4);
            } catch (Exception e) {
                e.printStackTrace();
            }
        } else {
            if ("makeRichText".equals(str)) {
                return RichTextLayout.makeRichText((Object[]) obj);
            }
            if ("View".equals(str)) {
                try {
                    Object[] objArr3 = (Object[]) obj;
                    IWebview iWebview = (IWebview) objArr3[1];
                    String str5 = (String) objArr3[2];
                    String str6 = (String) objArr3[3];
                    JSONObject jSONObject = (JSONObject) objArr3[4];
                    if (jSONObject == null) {
                        jSONObject = new JSONObject();
                    }
                    JSONObject jSONObject2 = jSONObject;
                    JSONArray jSONArray = objArr3.length > 5 ? (JSONArray) objArr3[5] : null;
                    String str7 = objArr3.length > 6 ? (String) objArr3[6] : AbsoluteConst.NATIVE_NVIEW;
                    if (!this.mNativeViews.containsKey(str6)) {
                        NativeView nativeImageSlider = str7.equals(AbsoluteConst.NATIVE_IMAGESLIDER) ? new NativeImageSlider(iWebview.getContext(), iWebview, str6, str5, jSONObject2) : AbsoluteConst.NATIVE_TITLE_N_VIEW.equals(str7) ? new TitleNView(iWebview.getContext(), iWebview, str6, str5, jSONObject2) : new NativeView(iWebview.getContext(), iWebview, str6, str5, jSONObject2);
                        this.mNativeViews.put(nativeImageSlider.mUUID, nativeImageSlider);
                        initViewDrawItme(iWebview, nativeImageSlider, jSONArray);
                        return nativeImageSlider;
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            } else if ("updateSubNViews".equals(str)) {
                Object[] objArr4 = (Object[]) obj;
                IWebview iWebview2 = (IWebview) objArr4[1];
                JSONArray jSONArray2 = (JSONArray) objArr4[2];
                AdaFrameView adaFrameView = (AdaFrameView) iWebview2.obtainFrameView();
                for (int i = 0; i < jSONArray2.length(); i++) {
                    try {
                        JSONObject jSONObject3 = jSONArray2.getJSONObject(i);
                        String strOptString = jSONObject3.optString("id");
                        if (!PdrUtil.isEmpty(strOptString)) {
                            Iterator<INativeView> it = adaFrameView.mChildNativeViewList.iterator();
                            while (true) {
                                if (!it.hasNext()) {
                                    nativeView = null;
                                    break;
                                }
                                INativeView next = it.next();
                                if (strOptString.equals(next.getViewId())) {
                                    nativeView = (NativeView) next;
                                    break;
                                }
                            }
                            if (nativeView != null) {
                                JSONArray jSONArrayOptJSONArray = jSONObject3.optJSONArray("tags");
                                nativeView.setStyle(jSONObject3.optJSONObject("styles"), jSONArrayOptJSONArray == null);
                                initViewDrawItme(iWebview2, nativeView, jSONArrayOptJSONArray);
                            }
                        }
                    } catch (JSONException e3) {
                        e3.printStackTrace();
                    }
                }
            }
        }
        return nativeView2;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:123:0x02a6  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0035  */
    /* JADX WARN: Removed duplicated region for block: B:309:0x0653 A[Catch: Exception -> 0x067d, TryCatch #10 {Exception -> 0x067d, blocks: (B:88:0x01ed, B:89:0x01f2, B:91:0x0202, B:92:0x0207, B:94:0x0217, B:95:0x021c, B:97:0x0228, B:98:0x022d, B:99:0x0256, B:101:0x0262, B:107:0x0270, B:113:0x0285, B:115:0x0288, B:124:0x02a8, B:118:0x0291, B:120:0x0297, B:122:0x029d, B:125:0x02b1, B:127:0x02bd, B:129:0x02c3, B:133:0x02cb, B:134:0x02d4, B:135:0x02dd, B:137:0x02e9, B:140:0x02f3, B:141:0x02fa, B:143:0x0300, B:152:0x0313, B:154:0x031b, B:156:0x0321, B:158:0x032a, B:162:0x0338, B:161:0x0333, B:149:0x030a, B:163:0x034d, B:165:0x0359, B:166:0x035e, B:168:0x036a, B:169:0x036f, B:171:0x037b, B:172:0x0384, B:174:0x0390, B:175:0x039a, B:177:0x03a6, B:179:0x03b1, B:181:0x03b5, B:182:0x03bf, B:184:0x03cb, B:187:0x03e8, B:189:0x03f0, B:192:0x03fa, B:193:0x03fd, B:194:0x0402, B:202:0x0424, B:208:0x0440, B:214:0x0458, B:216:0x0462, B:220:0x0471, B:228:0x048b, B:222:0x047a, B:218:0x046b, B:229:0x0496, B:232:0x04a6, B:236:0x04b5, B:239:0x04c4, B:238:0x04be, B:234:0x04af, B:240:0x04dc, B:242:0x04e8, B:244:0x04f0, B:246:0x04f6, B:250:0x0505, B:253:0x0515, B:252:0x050f, B:248:0x04ff, B:254:0x0525, B:256:0x0533, B:258:0x0539, B:262:0x0548, B:265:0x0558, B:264:0x0552, B:260:0x0542, B:266:0x0562, B:267:0x059b, B:269:0x05a2, B:271:0x05a7, B:273:0x05ad, B:274:0x05b7, B:276:0x05c3, B:278:0x05cb, B:280:0x05d1, B:281:0x05d6, B:283:0x05e2, B:284:0x05ed, B:286:0x05f9, B:287:0x0602, B:288:0x0608, B:291:0x0615, B:293:0x061b, B:290:0x0610, B:294:0x0620, B:296:0x0629, B:299:0x062e, B:302:0x063d, B:304:0x0640, B:307:0x064b, B:309:0x0653, B:311:0x0659, B:313:0x0672, B:312:0x0666, B:301:0x0637, B:159:0x032c), top: B:345:0x0032, inners: #0, #3, #4, #5, #6, #7, #12, #14, #18, #19, #20 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String execute(IWebview iWebview, String str, String[] strArr) {
        Action actionValueOf;
        String str2;
        JSONObject jSONObject;
        JSONArray jSONArray;
        JSONObject jSONObject2;
        String strWrapJsVar;
        JSONObject jSONObject3;
        JSONObject jSONObject4;
        NativeBitmap srcNativeBitmap;
        JSONObject jSONObject5;
        JSONObject jSONObject6;
        JSONObject jSONObject7;
        JSONObject jSONObject8;
        JSONObject jSONObject9;
        JSONObject jSONObject10;
        String str3;
        JSONObject jSONObject11;
        String strOptString;
        int iStringToColor;
        String strOptString2;
        Object bitmapByUuid;
        Object bitmapByUuid2;
        String strOptString3;
        try {
            IApp iAppObtainApp = iWebview.obtainFrameView().obtainApp();
            if (iAppObtainApp == null) {
                return null;
            }
            iAppObtainApp.obtainAppId();
            try {
                actionValueOf = Action.valueOf(str);
            } catch (Exception unused) {
                actionValueOf = null;
            }
            boolean z = true;
            int i = 0;
            try {
                try {
                    try {
                        try {
                        } catch (Exception e) {
                            e = e;
                            str = str2;
                        }
                    } catch (JSONException | Exception unused2) {
                    }
                } catch (Exception e2) {
                    e = e2;
                }
            } catch (Exception unused3) {
            }
            switch (C22087.$SwitchMap$io$dcloud$feature$nativeObj$NativeBitmapMgr$Action[actionValueOf.ordinal()]) {
                case 1:
                    str2 = null;
                    String str4 = strArr[0];
                    String str5 = strArr[1];
                    String str6 = strArr.length > 4 ? strArr[4] : AbsoluteConst.NATIVE_NVIEW;
                    try {
                        jSONObject = new JSONObject(strArr[2]);
                        break;
                    } catch (JSONException unused4) {
                        jSONObject = new JSONObject();
                    }
                    JSONObject jSONObject12 = jSONObject;
                    if (strArr.length > 3) {
                        try {
                            jSONArray = new JSONArray(strArr[3]);
                        } catch (JSONException unused5) {
                            jSONArray = null;
                        }
                        if (!this.mNativeViews.containsKey(str5)) {
                            NativeView nativeImageSlider = str6.equals(AbsoluteConst.NATIVE_IMAGESLIDER) ? new NativeImageSlider(iWebview.getContext(), iWebview, str5, str4, jSONObject12) : new NativeView(iWebview.getContext(), iWebview, str5, str4, jSONObject12);
                            initViewDrawItme(iWebview, nativeImageSlider, jSONArray);
                            this.mNativeViews.put(nativeImageSlider.mUUID, nativeImageSlider);
                        }
                    } else {
                        jSONArray = null;
                        if (!this.mNativeViews.containsKey(str5)) {
                        }
                    }
                    return str2;
                case 2:
                    str2 = null;
                    String str7 = strArr[0];
                    String str8 = strArr[1];
                    try {
                        jSONObject2 = new JSONObject(strArr[2]);
                        break;
                    } catch (JSONException unused6) {
                        jSONObject2 = new JSONObject();
                    }
                    NativeView nativeView = getNativeView(str7, str8);
                    if (nativeView != null) {
                        nativeView.setStyle(jSONObject2, true);
                    }
                    return str2;
                case 3:
                    str2 = null;
                    NativeView nativeView2 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView2 != null) {
                        nativeView2.addEventListener(strArr[2], iWebview, strArr[3]);
                    }
                    return str2;
                case 4:
                    str2 = null;
                    NativeView nativeView3 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView3 != null) {
                        nativeView3.interceptTouchEvent(PdrUtil.parseBoolean(strArr[2], true, false));
                    }
                    return str2;
                case 5:
                    str2 = null;
                    NativeView nativeView4 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView4 != null) {
                        String str9 = strArr[2];
                        if (!TextUtils.isEmpty(str9) && !str9.equals("null")) {
                            nativeView4.setTouchEventRect(str9);
                        }
                    }
                    return str2;
                case 6:
                    str2 = null;
                    NativeView nativeView5 = getNativeView(strArr[0], strArr.length > 1 ? strArr[1] : null);
                    if (nativeView5 != null) {
                        strWrapJsVar = JSUtil.wrapJsVar(nativeView5.toJSON());
                        return strWrapJsVar;
                    }
                    return str2;
                case 7:
                    str2 = null;
                    String str10 = strArr[0];
                    String str11 = strArr[1];
                    iWebview.obtainFrameView().obtainWindowMgr().processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview.obtainApp(), "weex,io.dcloud.feature.weex.WeexFeature", "evalWeexJS", new Object[]{iWebview, strArr[2], strArr[3], strArr[4]}});
                    return str2;
                case 8:
                    str2 = null;
                    NativeView nativeView6 = getNativeView(strArr[0], strArr[1]);
                    String str12 = strArr[2];
                    if (nativeView6 != null && !TextUtils.isEmpty(str12)) {
                        try {
                            jSONObject3 = new JSONObject(strArr[3]);
                        } catch (JSONException unused7) {
                            jSONObject3 = new JSONObject();
                        }
                        JSONObject jSONObject13 = jSONObject3;
                        try {
                            jSONObject4 = new JSONObject(strArr[4]);
                        } catch (JSONException unused8) {
                            jSONObject4 = new JSONObject();
                        }
                        nativeView6.makeRichText(iWebview, str12, jSONObject13, jSONObject4, strArr[5]);
                        break;
                    }
                    return str2;
                case 9:
                    str2 = null;
                    NativeView nativeView7 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView7 != null && (srcNativeBitmap = getSrcNativeBitmap(iWebview, iAppObtainApp, strArr[2])) != null && srcNativeBitmap.getBitmap() != null) {
                        try {
                            jSONObject5 = new JSONObject(strArr[3]);
                        } catch (JSONException unused9) {
                            jSONObject5 = new JSONObject();
                        }
                        JSONObject jSONObject14 = jSONObject5;
                        try {
                            jSONObject6 = new JSONObject(strArr[4]);
                        } catch (JSONException unused10) {
                            jSONObject6 = new JSONObject();
                        }
                        nativeView7.makeOverlay(iWebview, srcNativeBitmap, null, -1, jSONObject14, jSONObject6, null, strArr[5], WXBasicComponentType.IMG, true);
                        break;
                    }
                    return str2;
                case 10:
                    str2 = null;
                    NativeView nativeView8 = getNativeView(strArr[0], strArr[1]);
                    String str13 = strArr[2];
                    if (nativeView8 != null && str13 != null) {
                        try {
                            jSONObject7 = new JSONObject(strArr[3]);
                        } catch (JSONException unused11) {
                            jSONObject7 = new JSONObject();
                        }
                        JSONObject jSONObject15 = jSONObject7;
                        try {
                            jSONObject8 = new JSONObject(strArr[4]);
                        } catch (JSONException unused12) {
                            jSONObject8 = new JSONObject();
                        }
                        nativeView8.makeOverlay(iWebview, null, str13, -1, null, jSONObject15, jSONObject8, strArr[5], AbsURIAdapter.FONT, !AbsoluteConst.FALSE.equals(strArr[6]));
                        break;
                    }
                    return str2;
                case 11:
                    str2 = null;
                    NativeView nativeView9 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView9 != null) {
                        try {
                            jSONObject9 = new JSONObject(strArr[2]);
                        } catch (JSONException unused13) {
                            jSONObject9 = new JSONObject();
                        }
                        JSONObject jSONObject16 = jSONObject9;
                        try {
                            jSONObject10 = new JSONObject(strArr[3]);
                        } catch (JSONException unused14) {
                            jSONObject10 = new JSONObject();
                        }
                        JSONObject jSONObject17 = jSONObject10;
                        try {
                            str3 = strArr[4];
                        } catch (Exception unused15) {
                            str3 = null;
                        }
                        nativeView9.makeOverlay(iWebview, null, null, -1, null, jSONObject16, jSONObject17, str3, "input", true);
                        break;
                    }
                    return str2;
                case 12:
                    str2 = null;
                    NativeView nativeView10 = getNativeView(strArr[0], strArr[1]);
                    String str14 = strArr[2];
                    if (nativeView10 != null) {
                        strWrapJsVar = Deprecated_JSUtil.wrapJsVar(nativeView10.getInputValueById(str14), true);
                        return strWrapJsVar;
                    }
                    return str2;
                case 13:
                    str2 = null;
                    NativeView nativeView11 = getNativeView(strArr[0], strArr[1]);
                    String str15 = strArr[2];
                    if (nativeView11 != null) {
                        strWrapJsVar = Deprecated_JSUtil.wrapJsVar(String.valueOf(nativeView11.getInputFocusById(str15)), false);
                        return strWrapJsVar;
                    }
                    return str2;
                case 14:
                    str2 = null;
                    NativeView nativeView12 = getNativeView(strArr[0], strArr[1]);
                    String str16 = strArr[2];
                    boolean zBooleanValue = 4 <= strArr.length ? Boolean.valueOf(strArr[3]).booleanValue() : false;
                    if (nativeView12 != null) {
                        nativeView12.setInputFocusById(str16, zBooleanValue);
                    }
                    return str2;
                case 15:
                    str2 = null;
                    NativeView nativeView13 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView13 != null) {
                        nativeView13.setVisibility(0);
                        ViewGroup viewGroup = (ViewGroup) iWebview.obtainApp().obtainWebAppRootView().obtainMainView().getParent();
                        if (nativeView13.getParent() == null) {
                            nativeView13.mShow = true;
                            int childCount = viewGroup.getChildCount();
                            while (true) {
                                if (i < childCount) {
                                    if (viewGroup.getChildAt(i) instanceof ISplash) {
                                        childCount = i;
                                    } else {
                                        i++;
                                    }
                                }
                            }
                            viewGroup.addView(nativeView13, childCount);
                        }
                    }
                    return str2;
                case 16:
                    str2 = null;
                    NativeView nativeView14 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView14 != null) {
                        nativeView14.setVisibility(4);
                        ViewGroup viewGroup2 = (ViewGroup) nativeView14.getParent();
                        if (viewGroup2 != null && (viewGroup2 instanceof DHImageView)) {
                            DHImageView dHImageView = (DHImageView) viewGroup2;
                            dHImageView.clear();
                            dHImageView.setVisibility(4);
                        }
                    }
                    return str2;
                case 17:
                    str2 = null;
                    String str17 = strArr[0];
                    String str18 = strArr[1];
                    NativeView nativeView15 = getNativeView(str17, str18);
                    if (nativeView15 != null) {
                        this.mNativeViews.remove(str18);
                        nativeView15.removeFromViewGroup();
                    }
                    return str2;
                case 18:
                    str2 = null;
                    NativeView nativeView16 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView16 != null) {
                        nativeView16.StartAnimate(iWebview, strArr[2], strArr[3]);
                    }
                    return str2;
                case 19:
                    str2 = null;
                    NativeView nativeView17 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView17 != null) {
                        nativeView17.resetNativeView();
                    }
                    return str2;
                case 20:
                    str2 = null;
                    NativeView nativeView18 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView18 != null) {
                        nativeView18.clearAnimate();
                    }
                    return str2;
                case 21:
                    str2 = null;
                    NativeView nativeView19 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView19 != null) {
                        boolean zIsEmpty = PdrUtil.isEmpty(strArr[2]);
                        String str19 = TitleNViewUtil.TRANSPARENT_BUTTON_TEXT_COLOR;
                        if (zIsEmpty) {
                            jSONObject11 = null;
                        } else {
                            try {
                                jSONObject11 = new JSONObject(strArr[2]);
                                try {
                                } catch (JSONException e3) {
                                    e = e3;
                                    e.printStackTrace();
                                    strOptString = strArr[2];
                                }
                            } catch (JSONException e4) {
                                e = e4;
                                jSONObject11 = null;
                            }
                            if (jSONObject11.has("color")) {
                                strOptString = jSONObject11.optString("color");
                                str19 = strOptString;
                            }
                        }
                        String str20 = strArr[3];
                        JSONObject jSONObject18 = (TextUtils.isEmpty(str20) || str20.equals("null")) ? null : new JSONObject(str20);
                        String str21 = strArr[4];
                        try {
                            iStringToColor = Color.parseColor(str19);
                        } catch (Exception unused16) {
                            iStringToColor = PdrUtil.stringToColor(str19);
                        }
                        nativeView19.makeOverlay(iWebview, null, null, iStringToColor, null, jSONObject18, jSONObject11, str21, "rect", !AbsoluteConst.FALSE.equals(strArr[5]));
                        break;
                    }
                    return str2;
                case 22:
                    NativeView nativeView20 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView20 == null || nativeView20.getParent() == null) {
                        strWrapJsVar = Deprecated_JSUtil.wrapJsVar(String.valueOf(false), false);
                    } else {
                        if (nativeView20.getVisibility() != 0) {
                            z = false;
                        }
                        strWrapJsVar = Deprecated_JSUtil.wrapJsVar(String.valueOf(z), false);
                    }
                    return strWrapJsVar;
                case 23:
                    str2 = null;
                    if (strArr.length > 2) {
                        String strConvert2AbsFullPath = strArr[2];
                        if (!PdrUtil.isNetPath(strConvert2AbsFullPath)) {
                            strConvert2AbsFullPath = (TextUtils.isEmpty(strConvert2AbsFullPath) || strConvert2AbsFullPath.equals("null")) ? null : iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), strConvert2AbsFullPath);
                        }
                        createBitmap(iAppObtainApp, strArr[0], strArr[1], strConvert2AbsFullPath);
                    }
                    return str2;
                case 24:
                    String string = getItems().toString();
                    try {
                        strWrapJsVar = Deprecated_JSUtil.wrapJsVar(string, false);
                        return strWrapJsVar;
                    } catch (Exception e5) {
                        e = e5;
                        str = string;
                    }
                    break;
                case 25:
                    NativeBitmap nativeBitmap = (NativeBitmap) getBitmapById(strArr[0]);
                    strWrapJsVar = Deprecated_JSUtil.wrapJsVar(nativeBitmap != null ? nativeBitmap.toJsString() : null, false);
                    return strWrapJsVar;
                case 26:
                    str2 = null;
                    NativeBitmap nativeBitmap2 = (NativeBitmap) getBitmapByUuid(strArr[0]);
                    this.mSnaps.remove(this.mIds.get(nativeBitmap2.getId()));
                    this.mIds.remove(nativeBitmap2.getId());
                    nativeBitmap2.clear();
                    return str2;
                case 27:
                    str2 = null;
                    NativeBitmap nativeBitmap3 = (NativeBitmap) getBitmapByUuid(strArr[0]);
                    if (nativeBitmap3 != null) {
                        nativeBitmap3.recycle();
                    }
                    return str2;
                case 28:
                    str2 = null;
                    NativeBitmap nativeBitmap4 = (NativeBitmap) getBitmapByUuid(strArr[0]);
                    String str22 = strArr[1];
                    String str23 = strArr[2];
                    if (nativeBitmap4 != null) {
                        load(iWebview, nativeBitmap4, str22, str23);
                    }
                    return str2;
                case 29:
                    str2 = null;
                    NativeBitmap nativeBitmap5 = (NativeBitmap) getBitmapByUuid(strArr[0]);
                    String str24 = strArr[1];
                    String str25 = strArr[2];
                    if (nativeBitmap5 != null) {
                        loadBase64Data(iWebview, nativeBitmap5, str24, str25);
                    }
                    return str2;
                case 30:
                    NativeBitmap nativeBitmap6 = (NativeBitmap) getBitmapByUuid(strArr[0]);
                    String str26 = strArr[1];
                    JSONObject jSONObject19 = new JSONObject(strArr[2]);
                    String str27 = strArr[3];
                    String strConvert2AbsFullPath2 = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), str26);
                    if (nativeBitmap6 != null) {
                        str2 = null;
                        save(iWebview, nativeBitmap6, strConvert2AbsFullPath2, jSONObject19, str27);
                    } else {
                        str2 = null;
                    }
                    return str2;
                case 31:
                    NativeBitmap nativeBitmap7 = (NativeBitmap) getBitmapByUuid(strArr[0]);
                    strWrapJsVar = Deprecated_JSUtil.wrapJsVar(nativeBitmap7 != null ? nativeBitmap7.toBase64Data() : null, true);
                    return strWrapJsVar;
                case 32:
                    String str28 = strArr[0];
                    String str29 = strArr[1];
                    String str30 = strArr.length > 2 ? strArr[2] : null;
                    String str31 = strArr.length > 3 ? strArr[3] : null;
                    JSONObject jSONObject20 = new JSONObject(str29);
                    String strOptString4 = jSONObject20.optString("viewId", null);
                    if (TextUtils.isEmpty(strOptString4)) {
                        strOptString2 = jSONObject20.optString("texts", null);
                        bitmapByUuid = getBitmapByUuid(jSONObject20.optString("uuid", null));
                    } else if (this.mNativeViews.containsKey(strOptString4)) {
                        bitmapByUuid = this.mNativeViews.get(strOptString4);
                        this.mNativeViews.get(strOptString4).mShow = true;
                        strOptString2 = null;
                    } else {
                        strOptString2 = null;
                        bitmapByUuid = null;
                    }
                    if (TextUtils.isEmpty(str30) || str30.equals("null")) {
                        bitmapByUuid2 = null;
                        strOptString3 = null;
                    } else {
                        JSONObject jSONObject21 = new JSONObject(str30);
                        String strOptString5 = jSONObject21.optString("viewId", null);
                        if (TextUtils.isEmpty(strOptString5)) {
                            strOptString3 = jSONObject21.optString("texts", null);
                            bitmapByUuid2 = getBitmapByUuid(jSONObject21.optString("uuid", null));
                        } else {
                            NativeView nativeView21 = this.mNativeViews.get(strOptString5);
                            this.mNativeViews.get(strOptString5).mShow = true;
                            bitmapByUuid2 = nativeView21;
                            strOptString3 = null;
                        }
                    }
                    FrameSwitchView frameSwitchView = FrameSwitchView.getInstance(iAppObtainApp.getActivity());
                    if (!frameSwitchView.isInit()) {
                        frameSwitchView.initView();
                    }
                    frameSwitchView.startAnimation(iWebview, str28, bitmapByUuid, strOptString2, bitmapByUuid2, strOptString3, str31);
                    str2 = null;
                    return str2;
                case 33:
                    FrameSwitchView frameSwitchView2 = FrameSwitchView.getInstance(iAppObtainApp.getActivity());
                    if (!frameSwitchView2.isInit()) {
                        frameSwitchView2.initView();
                    }
                    frameSwitchView2.clearSwitchAnimation(strArr[0]);
                    str2 = null;
                    return str2;
                case 34:
                    NativeView nativeView22 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView22 != null) {
                        String str32 = strArr[2];
                        nativeView22.makeOverlay(iWebview, null, null, -1, null, (TextUtils.isEmpty(str32) || str32.equals("null")) ? null : new JSONObject(str32), null, strArr[3], "clear", false, true);
                    }
                    str2 = null;
                    return str2;
                case 35:
                    NativeView nativeView23 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView23 != null) {
                        initViewDrawItme(iWebview, nativeView23, new JSONArray(strArr[2]));
                    }
                    str2 = null;
                    return str2;
                case 36:
                    String str33 = strArr[0];
                    String str34 = strArr[1];
                    String str35 = strArr[2];
                    NativeView nativeView24 = getNativeView(str33, str34);
                    if (!PdrUtil.isEmpty(str35) && nativeView24 != null && nativeView24.getViewType().equals(AbsoluteConst.NATIVE_IMAGESLIDER)) {
                        ((NativeImageSlider) nativeView24).setImages(iWebview, new JSONArray(str35));
                    }
                    str2 = null;
                    return str2;
                case 37:
                    String str36 = strArr[0];
                    String str37 = strArr[1];
                    String str38 = strArr[2];
                    NativeView nativeView25 = getNativeView(str36, str37);
                    if (!PdrUtil.isEmpty(str38) && nativeView25 != null && nativeView25.getViewType().equals(AbsoluteConst.NATIVE_IMAGESLIDER)) {
                        ((NativeImageSlider) nativeView25).addImages(iWebview, new JSONArray(str38));
                    }
                    str2 = null;
                    return str2;
                case 38:
                    NativeView nativeView26 = getNativeView(strArr[0], strArr[1]);
                    if (nativeView26 != null && nativeView26.getViewType().equals(AbsoluteConst.NATIVE_IMAGESLIDER)) {
                        strWrapJsVar = String.valueOf(((NativeImageSlider) nativeView26).getCurrentImageIndex());
                        return strWrapJsVar;
                    }
                    str2 = null;
                    return str2;
            }
        } catch (Exception e6) {
            e = e6;
        }
        Logger.m5247e("NativeBitmapMgr", e.toString());
        e.printStackTrace();
        return str;
    }

    public INativeBitmap getBitmapById(String str) {
        return getBitmapByUuid(this.mIds.get(str));
    }

    public INativeBitmap getBitmapByUuid(String str) {
        return this.mSnaps.get(str);
    }

    public JSONArray getItems() {
        JSONArray jSONArray = new JSONArray();
        Iterator<Map.Entry<String, INativeBitmap>> it = this.mSnaps.entrySet().iterator();
        while (it.hasNext()) {
            try {
                jSONArray.put(new JSONObject(((NativeBitmap) it.next().getValue()).toJsString()));
            } catch (Exception unused) {
            }
        }
        return jSONArray;
    }

    public NativeBitmap getSrcNativeBitmap(IWebview iWebview, IApp iApp, String str) {
        JSONObject jSONObject;
        try {
            jSONObject = new JSONObject(str);
        } catch (JSONException unused) {
            jSONObject = null;
        }
        if (jSONObject != null) {
            return (NativeBitmap) getBitmapById(jSONObject.optString("id"));
        }
        if (!PdrUtil.isNetPath(str)) {
            str = (TextUtils.isEmpty(str) || str.equals("null")) ? null : iApp.convert2AbsFullPath(iWebview.obtainFullUrl(), str);
        }
        if (PdrUtil.isEmpty(str)) {
            return null;
        }
        String str2 = iApp.obtainAppId() + str.hashCode();
        return new NativeBitmap(iApp, str2, str2, str);
    }

    protected void initViewDrawItme(IWebview iWebview, NativeView nativeView, JSONArray jSONArray) {
        JSONObject jSONObject;
        String strOptString;
        String strOptString2;
        int i;
        String str;
        String str2;
        String str3;
        String str4;
        JSONObject jSONObject2;
        JSONObject jSONObject3;
        JSONObject jSONObject4;
        int iStringToColor;
        JSONObject jSONObject5;
        JSONObject jSONObject6;
        JSONObject jSONObject7;
        JSONObject jSONObject8;
        JSONArray jSONArray2 = jSONArray;
        String str5 = "rectStyles";
        String str6 = "id";
        String str7 = "color";
        if (jSONArray2 == null || nativeView == null) {
            return;
        }
        int i2 = 0;
        while (i2 < jSONArray.length()) {
            try {
                jSONObject = jSONArray2.getJSONObject(i2);
                strOptString = jSONObject.has(str6) ? jSONObject.optString(str6) : null;
                strOptString2 = jSONObject.optString("tag");
            } catch (Exception e) {
                e.printStackTrace();
                return;
            }
            if (!strOptString2.equals(WXBasicComponentType.IMG)) {
                String str8 = strOptString;
                i = i2;
                str = str7;
                str2 = str6;
                str3 = str5;
                if (strOptString2.equals(AbsURIAdapter.FONT)) {
                    String strOptString3 = jSONObject.optString("text");
                    if (strOptString3 != null) {
                        try {
                            jSONObject5 = new JSONObject(jSONObject.optString("position"));
                        } catch (JSONException unused) {
                            jSONObject5 = new JSONObject();
                        }
                        JSONObject jSONObject9 = jSONObject5;
                        try {
                            jSONObject6 = new JSONObject(jSONObject.optString("textStyles"));
                        } catch (JSONException unused2) {
                            jSONObject6 = new JSONObject();
                        }
                        nativeView.makeOverlay(iWebview, null, strOptString3, -1, null, jSONObject9, jSONObject6, str8, AbsURIAdapter.FONT, false, true);
                    }
                } else {
                    if (strOptString2.equals("rect")) {
                        String strOptString4 = jSONObject.has(str) ? jSONObject.optString(str) : TitleNViewUtil.TRANSPARENT_BUTTON_TEXT_COLOR;
                        String strOptString5 = jSONObject.optString("position");
                        JSONObject jSONObject10 = (TextUtils.isEmpty(strOptString5) || strOptString5.equals("null")) ? null : new JSONObject(strOptString5);
                        if (jSONObject.has(str3)) {
                            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(str3);
                            if (jSONObjectOptJSONObject.has(str)) {
                                strOptString4 = jSONObjectOptJSONObject.optString(str);
                            }
                            jSONObject4 = jSONObjectOptJSONObject;
                        } else {
                            jSONObject4 = null;
                        }
                        try {
                            iStringToColor = Color.parseColor(strOptString4);
                        } catch (Exception unused3) {
                            iStringToColor = PdrUtil.stringToColor(strOptString4);
                        }
                        str4 = str;
                        nativeView.makeOverlay(iWebview, null, null, iStringToColor, null, jSONObject10, jSONObject4, str8, "rect", false, true);
                    } else {
                        str4 = str;
                        if (strOptString2.equals(WXBasicComponentType.RICHTEXT)) {
                            String strOptString6 = jSONObject.optString("text");
                            String strOptString7 = jSONObject.optString("position");
                            nativeView.makeRichText(iWebview, strOptString6, (TextUtils.isEmpty(strOptString7) || strOptString7.equals("null")) ? null : new JSONObject(strOptString7), jSONObject.has("richTextStyles") ? jSONObject.optJSONObject("richTextStyles") : null, str8);
                        } else if (strOptString2.equals("input")) {
                            try {
                                jSONObject2 = new JSONObject(jSONObject.optString("position"));
                            } catch (JSONException unused4) {
                                jSONObject2 = new JSONObject();
                            }
                            JSONObject jSONObject11 = jSONObject2;
                            try {
                                jSONObject3 = new JSONObject(jSONObject.optString("inputStyles"));
                            } catch (JSONException unused5) {
                                jSONObject3 = new JSONObject();
                            }
                            nativeView.makeOverlay(iWebview, null, null, -1, null, jSONObject11, jSONObject3, str8, "input", false, true);
                        } else if (strOptString2.equals("weex")) {
                            nativeView.makeWeexView(iWebview, jSONObject, str8);
                        }
                    }
                    i2 = i + 1;
                    str5 = str3;
                    str6 = str2;
                    str7 = str4;
                    jSONArray2 = jSONArray;
                }
                e.printStackTrace();
                return;
            }
            NativeBitmap srcNativeBitmap = getSrcNativeBitmap(iWebview, iWebview.obtainApp(), jSONObject.optString("src"));
            try {
                jSONObject7 = new JSONObject(jSONObject.optString("sprite"));
            } catch (JSONException unused6) {
                jSONObject7 = new JSONObject();
            }
            JSONObject jSONObject12 = jSONObject7;
            try {
                jSONObject8 = new JSONObject(jSONObject.optString("position"));
            } catch (JSONException unused7) {
                jSONObject8 = new JSONObject();
            }
            i = i2;
            str = str7;
            str2 = str6;
            str3 = str5;
            nativeView.makeOverlay(iWebview, srcNativeBitmap, null, -1, jSONObject12, jSONObject8, null, strOptString, WXBasicComponentType.IMG, false, true);
            str4 = str;
            i2 = i + 1;
            str5 = str3;
            str6 = str2;
            str7 = str4;
            jSONArray2 = jSONArray;
        }
        nativeView.nativeInvalidate(true);
    }
}
