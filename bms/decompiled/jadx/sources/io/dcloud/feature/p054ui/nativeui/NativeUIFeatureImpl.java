package io.dcloud.feature.p054ui.nativeui;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.app.TimePickerDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.text.Editable;
import android.text.Selection;
import android.text.Spannable;
import android.text.TextUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.view.Window;
import android.view.WindowManager;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.TimePicker;
import android.widget.Toast;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.dcloud.android.widget.dialog.DCloudAlertDialog;
import com.dcloud.android.widget.toast.ToastCompat;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.p024ui.component.WXBasicComponentType;
import com.taobao.weex.p024ui.module.WXModalUIModule;
import io.dcloud.base.C1853R;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.CanvasHelper;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.constant.DataInterface;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.DialogUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.RuningAcitvityUtil;
import io.dcloud.feature.nativeObj.photoview.LongClickEventManager;
import io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.TimeZone;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class NativeUIFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: d */
    int f6096d;

    /* JADX INFO: renamed from: e */
    int f6097e;

    /* JADX INFO: renamed from: f */
    int f6098f;

    /* JADX INFO: renamed from: h */
    int f6100h;

    /* JADX INFO: renamed from: i */
    int f6101i;

    /* JADX INFO: renamed from: m */
    AbsMgr f6105m;

    /* JADX INFO: renamed from: a */
    HashMap<String, C2286c> f6093a = null;

    /* JADX INFO: renamed from: b */
    HashMap<String, AlertDialogC2284a> f6094b = null;

    /* JADX INFO: renamed from: c */
    DatePickerDialog f6095c = null;

    /* JADX INFO: renamed from: g */
    TimePickerDialog f6099g = null;

    /* JADX INFO: renamed from: j */
    final byte f6102j = 0;

    /* JADX INFO: renamed from: k */
    final byte f6103k = 1;

    /* JADX INFO: renamed from: l */
    final byte f6104l = 2;

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$a */
    class DialogInterfaceOnClickListenerC2272a implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ byte f6106a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ EditText f6107b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6108c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6109d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ int f6110e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ AlertDialog f6111f;

        DialogInterfaceOnClickListenerC2272a(byte b, EditText editText, IWebview iWebview, String str, int i, AlertDialog alertDialog) {
            this.f6106a = b;
            this.f6107b = editText;
            this.f6108c = iWebview;
            this.f6109d = str;
            this.f6110e = i;
            this.f6111f = alertDialog;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            if (this.f6106a == 2) {
                String jSONableString = JSONUtil.toJSONableString(this.f6107b.getText().toString());
                Deprecated_JSUtil.execCallback(this.f6108c, this.f6109d, "{index:" + this.f6110e + ",message:" + jSONableString + Operators.BLOCK_END_STR, JSUtil.f5263OK, true, false);
            }
            if (this.f6106a == 1) {
                Deprecated_JSUtil.execCallback(this.f6108c, this.f6109d, String.valueOf(this.f6110e), JSUtil.f5263OK, true, false);
            }
            this.f6111f.dismiss();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$b */
    class DialogInterfaceOnKeyListenerC2273b implements DialogInterface.OnKeyListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ byte f6113a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ EditText f6114b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6115c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6116d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ AlertDialog f6117e;

        DialogInterfaceOnKeyListenerC2273b(byte b, EditText editText, IWebview iWebview, String str, AlertDialog alertDialog) {
            this.f6113a = b;
            this.f6114b = editText;
            this.f6115c = iWebview;
            this.f6116d = str;
            this.f6117e = alertDialog;
        }

        @Override // android.content.DialogInterface.OnKeyListener
        public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
            if (keyEvent.getAction() != 1 || i != 4) {
                return false;
            }
            if (this.f6113a == 2) {
                String jSONableString = JSONUtil.toJSONableString(this.f6114b.getText().toString());
                Deprecated_JSUtil.execCallback(this.f6115c, this.f6116d, "{index:-1,message:" + jSONableString + Operators.BLOCK_END_STR, JSUtil.f5263OK, true, false);
            }
            if (this.f6113a == 1) {
                Deprecated_JSUtil.execCallback(this.f6115c, this.f6116d, String.valueOf(-1), JSUtil.f5263OK, true, false);
            }
            this.f6117e.dismiss();
            return true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$c */
    class C2274c extends LongClickEventManager.OnLongClickListener {
        C2274c(IWebview iWebview, String str) {
            super(iWebview, str);
        }

        @Override // io.dcloud.feature.nativeObj.photoview.LongClickEventManager.OnLongClickListener
        public void onLongClickListener(JSONObject jSONObject) {
            Deprecated_JSUtil.execCallback(getPwebview(), getCallbackIds(), jSONObject.toString(), JSUtil.f5263OK, true, true);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$d */
    class C2275d implements AlertDialogC2284a.b {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6120a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6121b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6122c;

        C2275d(IWebview iWebview, String str, String str2) {
            this.f6120a = iWebview;
            this.f6121b = str;
            this.f6122c = str2;
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public void initCancelText(TextView textView) {
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public void initTextItem(int i, TextView textView, String str) {
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public boolean onDismiss(int i) {
            HashMap<String, AlertDialogC2284a> map = NativeUIFeatureImpl.this.f6094b;
            if (map == null || !map.containsKey(this.f6122c)) {
                return false;
            }
            NativeUIFeatureImpl.this.f6094b.remove(this.f6122c);
            return false;
        }

        @Override // io.dcloud.feature.p054ui.nativeui.AlertDialogC2284a.b
        public void onItemClick(int i) {
            Deprecated_JSUtil.execCallback(this.f6120a, this.f6121b, "" + i, JSUtil.f5263OK, true, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$e */
    class C2276e implements DatePickerDialog.OnDateSetListener {
        C2276e() {
        }

        @Override // android.app.DatePickerDialog.OnDateSetListener
        public void onDateSet(DatePicker datePicker, int i, int i2, int i3) {
            NativeUIFeatureImpl nativeUIFeatureImpl = NativeUIFeatureImpl.this;
            nativeUIFeatureImpl.f6096d = i;
            nativeUIFeatureImpl.f6097e = i2;
            nativeUIFeatureImpl.f6098f = i3;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$g */
    class DialogInterfaceOnDismissListenerC2278g implements DialogInterface.OnDismissListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6135a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6136b;

        DialogInterfaceOnDismissListenerC2278g(IWebview iWebview, String str) {
            this.f6135a = iWebview;
            this.f6136b = str;
        }

        @Override // android.content.DialogInterface.OnDismissListener
        public void onDismiss(DialogInterface dialogInterface) {
            if (NativeUIFeatureImpl.this.f6095c != null) {
                Deprecated_JSUtil.execCallback(this.f6135a, this.f6136b, DOMException.toJSON(-2, DOMException.MSG_USER_CANCEL), JSUtil.ERROR, true, false);
                NativeUIFeatureImpl.this.m6312a();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$h */
    class C2279h implements TimePickerDialog.OnTimeSetListener {
        C2279h() {
        }

        @Override // android.app.TimePickerDialog.OnTimeSetListener
        public void onTimeSet(TimePicker timePicker, int i, int i2) {
            NativeUIFeatureImpl nativeUIFeatureImpl = NativeUIFeatureImpl.this;
            nativeUIFeatureImpl.f6100h = i;
            nativeUIFeatureImpl.f6101i = i2;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$j */
    class DialogInterfaceOnDismissListenerC2281j implements DialogInterface.OnDismissListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6147a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6148b;

        DialogInterfaceOnDismissListenerC2281j(IWebview iWebview, String str) {
            this.f6147a = iWebview;
            this.f6148b = str;
        }

        @Override // android.content.DialogInterface.OnDismissListener
        public void onDismiss(DialogInterface dialogInterface) {
            if (NativeUIFeatureImpl.this.f6099g != null) {
                Deprecated_JSUtil.execCallback(this.f6147a, this.f6148b, DOMException.toJSON(-2, DOMException.MSG_USER_CANCEL), JSUtil.ERROR, true, false);
                NativeUIFeatureImpl.this.m6323b();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$k */
    class DialogInterfaceOnClickListenerC2282k implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ AlertDialog f6150a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6151b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6152c;

        DialogInterfaceOnClickListenerC2282k(AlertDialog alertDialog, IWebview iWebview, String str) {
            this.f6150a = alertDialog;
            this.f6151b = iWebview;
            this.f6152c = str;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            this.f6150a.dismiss();
            Deprecated_JSUtil.execCallback(this.f6151b, this.f6152c, "{index:0}", JSUtil.f5263OK, true, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$l */
    class DialogInterfaceOnKeyListenerC2283l implements DialogInterface.OnKeyListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ AlertDialog f6154a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6155b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6156c;

        DialogInterfaceOnKeyListenerC2283l(AlertDialog alertDialog, IWebview iWebview, String str) {
            this.f6154a = alertDialog;
            this.f6155b = iWebview;
            this.f6156c = str;
        }

        @Override // android.content.DialogInterface.OnKeyListener
        public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
            if (keyEvent.getAction() != 1 || i != 4) {
                return false;
            }
            this.f6154a.dismiss();
            Deprecated_JSUtil.execCallback(this.f6155b, this.f6156c, "{index:-1}", JSUtil.f5263OK, true, false);
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m6312a() {
        this.f6095c = null;
        this.f6096d = 0;
        this.f6097e = 0;
        this.f6098f = 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m6323b() {
        this.f6099g = null;
        this.f6100h = 0;
        this.f6101i = 0;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        if (PdrUtil.isEmpty(str)) {
            this.f6105m = null;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:12:0x003b  */
    @Override // io.dcloud.common.DHInterface.IFeature
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String execute(IWebview iWebview, String str, String[] strArr) throws Throwable {
        IApp iAppObtainApp;
        int i;
        String str2;
        JSONArray jSONArrayCreateJSONArray;
        boolean z;
        String[] strArr2;
        IActivityHandler iActivityHandler;
        String strOptString;
        C2286c c2286c;
        String[] strArr3;
        IActivityHandler iActivityHandler2;
        AlertDialogC2284a alertDialogC2284aRemove;
        C2286c c2286cRemove;
        iAppObtainApp = iWebview.obtainApp();
        i = 0;
        str2 = strArr.length >= 1 ? strArr[0] : null;
        jSONArrayCreateJSONArray = strArr.length >= 2 ? JSONUtil.createJSONArray(strArr[1]) : null;
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "closeToast":
                C2285b.m6354a(iAppObtainApp.obtainAppId());
                return null;
            case "hideMenu":
                PlatformUtil.invokeMethod("io.dcloud.appstream.actionbar.StreamAppActionBarUtil", "hideMenu", null, new Class[]{Activity.class, String.class}, new Object[]{iWebview.getActivity(), iWebview.obtainApp().obtainAppId()});
                if (iWebview.getActivity() != null && (iActivityHandler = DCloudAdapterUtil.getIActivityHandler(iWebview.getActivity())) != null) {
                    iActivityHandler.sideBarHideMenu();
                }
                return null;
            case "setUiStyle":
                AppRuntime.setAppDarkMode(iWebview.getActivity(), iWebview, strArr[0]);
                return null;
            case "closePreviewImage":
                Activity activity = RuningAcitvityUtil.getActivity("io.dcloud.feature.nativeObj.photoview.PhotoActivity");
                if (activity != null) {
                    activity.onBackPressed();
                }
                return null;
            case "previewImage":
                JSONArray jSONArray = JSONUtil.getJSONArray(jSONArrayCreateJSONArray, 0);
                JSONObject jSONObject = JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 1);
                if (jSONArray != null) {
                    ArrayList arrayList = new ArrayList();
                    ArrayList arrayList2 = new ArrayList();
                    for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                        try {
                            String string = jSONArray.getString(i2);
                            arrayList.add((PdrUtil.isNetPath(string) || PdrUtil.isBase64ImagePath(string)) ? string : iWebview.obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), string));
                            arrayList2.add(string);
                        } catch (JSONException e) {
                            e.printStackTrace();
                        }
                    }
                    Intent intent = new Intent();
                    intent.setClassName(iAppObtainApp.getActivity().getPackageName(), "io.dcloud.feature.nativeObj.photoview.PhotoActivity");
                    intent.putExtra("image_urlList", arrayList);
                    intent.putExtra("original_image_urlArray", arrayList2);
                    if (jSONObject != null) {
                        intent.putExtra("image_current_index", jSONObject.optInt("current", 0));
                        if (jSONObject.has("background")) {
                            intent.putExtra("image_backgroud_color", PdrUtil.stringToColor(jSONObject.optString("background")));
                        }
                        if (jSONObject.has("loop")) {
                            intent.putExtra("image_loop", jSONObject.optBoolean("loop"));
                        }
                        if (jSONObject.has(WXBasicComponentType.INDICATOR)) {
                            intent.putExtra("image_indicator", jSONObject.optString(WXBasicComponentType.INDICATOR));
                        }
                    }
                    intent.putExtra("image_photo", true);
                    if (jSONArrayCreateJSONArray != null && jSONArrayCreateJSONArray.length() > 2 && (strOptString = jSONArrayCreateJSONArray.optString(2)) != null) {
                        intent.putExtra("preview_callback", strOptString);
                        LongClickEventManager.getInstance().addOnlongClickListener(strOptString, new C2274c(iWebview, strOptString));
                    }
                    intent.putExtra("screen_orientation", iAppObtainApp.getRequestedOrientation());
                    iAppObtainApp.getActivity().startActivity(intent);
                    iAppObtainApp.getActivity().overridePendingTransition(R.anim.fade_in, R.anim.fade_out);
                }
                return null;
            case "WaitingView_setTitle":
                HashMap<String, C2286c> map = this.f6093a;
                if (map != null && (c2286c = map.get(str2)) != null) {
                    c2286c.m6374b(JSONUtil.getString(jSONArrayCreateJSONArray, 0));
                }
                return null;
            case "prompt":
                String string2 = JSONUtil.getString(jSONArrayCreateJSONArray, 0);
                String string3 = JSONUtil.getString(jSONArrayCreateJSONArray, 1);
                String string4 = JSONUtil.getString(jSONArrayCreateJSONArray, 2);
                String string5 = JSONUtil.getString(jSONArrayCreateJSONArray, 3);
                JSONArray jSONArray2 = JSONUtil.getJSONArray(jSONArrayCreateJSONArray, 4);
                if (jSONArray2 != null) {
                    int length = jSONArray2.length();
                    String[] strArr4 = new String[length];
                    while (i < length) {
                        strArr4[i] = JSONUtil.getString(jSONArray2, i);
                        i++;
                    }
                    strArr3 = strArr4;
                } else {
                    strArr3 = null;
                }
                m6313a((byte) 2, string4, null, string2, strArr3, string5, iWebview, string3);
                return null;
            case "pickDate":
                m6318a(iWebview, JSONUtil.getString(jSONArrayCreateJSONArray, 0), JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 1));
                return null;
            case "pickTime":
                m6324b(iWebview, JSONUtil.getString(jSONArrayCreateJSONArray, 0), JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 1));
                return null;
            case "showMenu":
                PlatformUtil.invokeMethod("io.dcloud.appstream.actionbar.StreamAppActionBarUtil", "showMenu", null, new Class[]{Activity.class, String.class, String.class, String.class, IWebview.class, String.class}, new Object[]{iWebview.getActivity(), iWebview.obtainApp().obtainAppId(), JSONUtil.getString(jSONArrayCreateJSONArray, 0), JSONUtil.getString(jSONArrayCreateJSONArray, 1), iWebview, JSONUtil.getString(jSONArrayCreateJSONArray, 2)});
                if (iWebview.getActivity() != null && (iActivityHandler2 = DCloudAdapterUtil.getIActivityHandler(iWebview.getActivity())) != null) {
                    iActivityHandler2.sideBarShowMenu(JSONUtil.getString(jSONArrayCreateJSONArray, 0), JSONUtil.getString(jSONArrayCreateJSONArray, 1), iWebview, JSONUtil.getString(jSONArrayCreateJSONArray, 2));
                }
                return null;
            case "closeWaiting":
                HashMap<String, C2286c> map2 = this.f6093a;
                if (map2 != null) {
                    Iterator<C2286c> it = map2.values().iterator();
                    while (it.hasNext()) {
                        it.next().m6373a();
                    }
                    this.f6093a.clear();
                }
                return null;
            case "getTitlebarHeight":
                Object objInvokeMethod = PlatformUtil.invokeMethod("io.dcloud.appstream.actionbar.StreamAppActionBarUtil", "getTitlebarHeight", null, new Class[]{Activity.class}, new Object[]{iWebview.getActivity()});
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(objInvokeMethod instanceof Integer ? Integer.valueOf(objInvokeMethod.toString()).intValue() : 0), false);
            case "setTitlebarVisible":
                try {
                    z = jSONArrayCreateJSONArray.getBoolean(0);
                    break;
                } catch (Exception e2) {
                    e2.printStackTrace();
                    z = true;
                }
                PlatformUtil.invokeMethod("io.dcloud.appstream.actionbar.StreamAppActionBarUtil", "setTitlebarVisible", null, new Class[]{Activity.class, String.class, Boolean.TYPE}, new Object[]{iWebview.getActivity(), iWebview.obtainApp().obtainAppId(), Boolean.valueOf(z)});
                return null;
            case "_NativeObj_close":
                HashMap<String, AlertDialogC2284a> map3 = this.f6094b;
                if (map3 != null && (alertDialogC2284aRemove = map3.remove(str2)) != null) {
                    alertDialogC2284aRemove.m6343a(-1);
                    alertDialogC2284aRemove.f6159b.onItemClick(-1);
                }
                return null;
            case "alert":
                m6313a((byte) 0, JSONUtil.getString(jSONArrayCreateJSONArray, 2), null, JSONUtil.getString(jSONArrayCreateJSONArray, 0), new String[]{JSONUtil.getString(jSONArrayCreateJSONArray, 3)}, null, iWebview, JSONUtil.getString(jSONArrayCreateJSONArray, 1));
                return null;
            case "toast":
                m6317a(iAppObtainApp, iWebview, JSONUtil.getString(jSONArrayCreateJSONArray, 0), JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 1));
                return null;
            case "isTitlebarVisible":
                Object objInvokeMethod2 = PlatformUtil.invokeMethod("io.dcloud.appstream.actionbar.StreamAppActionBarUtil", "isTitlebarVisible", null, new Class[]{Activity.class, String.class}, new Object[]{iWebview.getActivity(), iWebview.obtainApp().obtainAppId()});
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(objInvokeMethod2 instanceof Boolean ? Boolean.valueOf(objInvokeMethod2.toString()).booleanValue() : false), false);
            case "confirm":
                try {
                    String string6 = JSONUtil.getString(jSONArrayCreateJSONArray, 0);
                    String string7 = JSONUtil.getString(jSONArrayCreateJSONArray, 1);
                    Object obj = jSONArrayCreateJSONArray.get(2);
                    if (obj instanceof JSONObject) {
                        m6315a((byte) 1, string6, (JSONObject) obj, iWebview, string7);
                    } else if (obj instanceof String) {
                        String str3 = (String) obj;
                        JSONArray jSONArray3 = JSONUtil.getJSONArray(jSONArrayCreateJSONArray, 3);
                        if (jSONArray3 != null) {
                            int length2 = jSONArray3.length();
                            String[] strArr5 = new String[length2];
                            while (i < length2) {
                                strArr5[i] = JSONUtil.getString(jSONArray3, i);
                                i++;
                            }
                            strArr2 = strArr5;
                        } else {
                            strArr2 = null;
                        }
                        m6313a((byte) 1, str3, null, string6, strArr2, null, iWebview, string7);
                    } else {
                        m6313a((byte) 1, null, null, string6, null, null, iWebview, string7);
                    }
                } catch (JSONException e3) {
                    e3.printStackTrace();
                }
                return null;
            case "WaitingView_close":
                HashMap<String, C2286c> map4 = this.f6093a;
                if (map4 != null && (c2286cRemove = map4.remove(str2)) != null) {
                    c2286cRemove.m6373a();
                }
                return null;
            case "actionSheet":
                String string8 = JSONUtil.getString(jSONArrayCreateJSONArray, 2);
                AlertDialogC2284a alertDialogC2284aM6311a = m6311a(string8, JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 0), JSONUtil.getString(jSONArrayCreateJSONArray, 1), iWebview);
                if (!PdrUtil.isEmpty(string8) && !PdrUtil.isEmpty(alertDialogC2284aM6311a)) {
                    if (this.f6094b == null) {
                        this.f6094b = new HashMap<>();
                    }
                    this.f6094b.put(string8, alertDialogC2284aM6311a);
                }
                return null;
            case "WaitingView":
                String string9 = JSONUtil.getString(jSONArrayCreateJSONArray, 0);
                JSONObject jSONObject2 = JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 1);
                String string10 = JSONUtil.getString(jSONArrayCreateJSONArray, 2);
                Activity topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(iWebview.getActivity());
                if (!topRuningActivity.isDestroyed()) {
                    C2286c c2286c2 = new C2286c(this, iWebview, string9, jSONObject2, string10, topRuningActivity);
                    if (this.f6093a == null) {
                        this.f6093a = new HashMap<>();
                    }
                    c2286c2.f6205g = str2;
                    this.f6093a.put(str2, c2286c2);
                }
                return null;
            default:
                return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f6105m = absMgr;
    }

    /* JADX INFO: renamed from: a */
    void m6326a(String str) {
        this.f6093a.remove(str);
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$i */
    class TimePickerDialogC2280i extends TimePickerDialog {

        /* JADX INFO: renamed from: a */
        int f6139a;

        /* JADX INFO: renamed from: b */
        int f6140b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ int f6141c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ int f6142d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ boolean f6143e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ IWebview f6144f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ String f6145g;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        TimePickerDialogC2280i(Context context, int i, TimePickerDialog.OnTimeSetListener onTimeSetListener, int i2, int i3, boolean z, int i4, int i5, boolean z2, IWebview iWebview, String str) {
            super(context, i, onTimeSetListener, i2, i3, z);
            this.f6141c = i4;
            this.f6142d = i5;
            this.f6143e = z2;
            this.f6144f = iWebview;
            this.f6145g = str;
            this.f6139a = i4;
            this.f6140b = i5;
        }

        @Override // android.app.TimePickerDialog, android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            super.onClick(dialogInterface, i);
            if (i == -2) {
                Deprecated_JSUtil.execCallback(this.f6144f, this.f6145g, DOMException.toJSON(-2, DOMException.MSG_USER_CANCEL), JSUtil.ERROR, true, false);
            } else if (i == -1) {
                Date date = new Date();
                if (DeviceInfo.sDeviceSdkVer >= 21) {
                    date.setHours(NativeUIFeatureImpl.this.f6100h);
                    date.setMinutes(NativeUIFeatureImpl.this.f6101i);
                } else {
                    date.setHours(this.f6139a);
                    date.setMinutes(this.f6140b);
                }
                Deprecated_JSUtil.execCallback(this.f6144f, this.f6145g, String.valueOf(date.getTime()), JSUtil.f5263OK, true, false);
            }
            NativeUIFeatureImpl.this.m6323b();
        }

        @Override // android.app.AlertDialog, android.app.Dialog
        protected void onCreate(Bundle bundle) {
            super.onCreate(bundle);
            getWindow().setSoftInputMode(2);
        }

        @Override // android.app.TimePickerDialog, android.widget.TimePicker.OnTimeChangedListener
        public void onTimeChanged(TimePicker timePicker, int i, int i2) {
            this.f6139a = i;
            this.f6140b = i2;
            if (this.f6143e) {
                return;
            }
            setTitle(i + ":" + i2);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:101:0x028c  */
    /* JADX WARN: Removed duplicated region for block: B:102:0x0293  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x009d  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x011b  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x011d  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0127  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0156  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0199  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x01b7  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x022a  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x023a  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x0270  */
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
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void m6317a(IApp iApp, IWebview iWebview, String str, JSONObject jSONObject) throws Throwable {
        boolean zEquals;
        int i;
        int i2;
        int iStringToColor;
        Activity topRuningActivity;
        Toast toastCompat;
        int i3;
        int i4;
        TextView textView;
        Toast toast;
        int i5;
        float scale = iWebview.getScale();
        int i6 = 80;
        String str2 = AbsoluteConst.JSON_VALUE_BLOCK;
        Bitmap bitmapDecodeStream = null;
        if (jSONObject != null) {
            zEquals = TextUtils.equals(WXBasicComponentType.RICHTEXT, jSONObject.optString("type"));
            if (!jSONObject.isNull("style") && !AbsoluteConst.JSON_VALUE_BLOCK.equals(JSONUtil.getString(jSONObject, "style").toLowerCase(Locale.ENGLISH))) {
                str2 = AbsoluteConst.JSON_VALUE_INLINE;
            }
            if (!jSONObject.isNull("icon")) {
                String strConvert2AbsFullPath = iApp.convert2AbsFullPath(iWebview.obtainFullUrl(), JSONUtil.getString(jSONObject, "icon"));
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inScaled = false;
                bitmapDecodeStream = BitmapFactory.decodeStream(PlatformUtil.getInputStream(strConvert2AbsFullPath), null, options);
            }
            i = (jSONObject.isNull("duration") || !"long".equals(JSONUtil.getString(jSONObject, "duration").toLowerCase(Locale.ENGLISH))) ? 0 : 1;
            if (!jSONObject.isNull(AbsoluteConst.JSON_KEY_ALIGN)) {
                String string = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_ALIGN);
                if ("left".equals(string)) {
                    i2 = 3;
                } else {
                    i2 = "right".equals(string) ? 5 : 1;
                }
                if (!jSONObject.isNull(AbsoluteConst.JSON_KEY_VERTICAL_ALIGN)) {
                    String string2 = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_VERTICAL_ALIGN);
                    if ("top".equals(string2)) {
                        i6 = 48;
                    } else if (!"bottom".equals(string2)) {
                        i6 = 16;
                    }
                }
                if (!jSONObject.isNull("background")) {
                    String string3 = JSONUtil.getString(jSONObject, "background");
                    iStringToColor = PdrUtil.isEmpty(string3) ? 1 : PdrUtil.stringToColor(string3);
                }
            }
            topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(iWebview.getActivity());
            if (topRuningActivity == null && topRuningActivity.isFinishing()) {
                return;
            }
            if (bitmapDecodeStream != null && !zEquals) {
                Toast toastMakeText = ToastCompat.makeText(topRuningActivity.getApplicationContext(), (CharSequence) str, i);
                toastMakeText.setGravity(i2 | i6, toastMakeText.getXOffset(), toastMakeText.getYOffset());
                if (iStringToColor <= 0) {
                    toastMakeText.getView().getBackground().setColorFilter(iStringToColor, PorterDuff.Mode.SRC);
                }
                toast = toastMakeText;
            } else {
                if (!zEquals) {
                    toastCompat = new C2285b(topRuningActivity, iApp.obtainAppId());
                } else {
                    toastCompat = new ToastCompat(topRuningActivity.getApplicationContext());
                }
                LinearLayout linearLayout = new LinearLayout(topRuningActivity);
                int iDip2px = CanvasHelper.dip2px(topRuningActivity, 10.0f);
                int iDip2px2 = CanvasHelper.dip2px(topRuningActivity, 8.0f);
                linearLayout.setPadding(iDip2px, iDip2px2, iDip2px, iDip2px2);
                linearLayout.setGravity(17);
                int i7 = i;
                if (Build.BRAND.equalsIgnoreCase("xiaomi")) {
                    GradientDrawable gradientDrawable = new GradientDrawable();
                    gradientDrawable.setCornerRadius(iDip2px2);
                    gradientDrawable.setShape(0);
                    if (iStringToColor <= 0) {
                        gradientDrawable.setColor(iStringToColor);
                    } else {
                        gradientDrawable.setColor(-1308622848);
                    }
                    linearLayout.setBackground(gradientDrawable);
                } else if (iStringToColor <= 0) {
                    Drawable drawable = iWebview.getContext().getResources().getDrawable(R.drawable.toast_frame);
                    drawable.setColorFilter(iStringToColor, PorterDuff.Mode.SRC);
                    linearLayout.setBackground(drawable);
                } else {
                    String systemProperty = DataInterface.getSystemProperty();
                    String[] strArr = {"v11", "v12"};
                    if (!PdrUtil.isEmpty(systemProperty) && Arrays.binarySearch(strArr, systemProperty.toLowerCase(Locale.ENGLISH)) != -1) {
                        linearLayout.setBackgroundResource(C1853R.drawable.toast_bg);
                    } else {
                        linearLayout.setBackgroundResource(R.drawable.toast_frame);
                    }
                }
                if (bitmapDecodeStream == null) {
                    ImageView imageView = new ImageView(topRuningActivity);
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams.gravity = 17;
                    String string4 = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_ICON_WIDTH);
                    String string5 = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_ICON_HEIGHT);
                    i3 = i6;
                    if (TextUtils.isEmpty(string4) || !string4.endsWith("px")) {
                        i4 = i2;
                        i5 = 0;
                    } else {
                        i4 = i2;
                        i5 = 0;
                        layoutParams.width = PdrUtil.convertToScreenInt(string4, 0, 0, scale);
                    }
                    if (!TextUtils.isEmpty(string5) && string5.endsWith("px")) {
                        layoutParams.height = PdrUtil.convertToScreenInt(string5, i5, i5, scale);
                    }
                    int iDip2px3 = CanvasHelper.dip2px(topRuningActivity, 7.0f);
                    if (str2.equals(AbsoluteConst.JSON_VALUE_INLINE)) {
                        linearLayout.setOrientation(i5);
                        layoutParams.setMargins(iDip2px3, iDip2px3, iDip2px3, iDip2px3);
                    } else {
                        int iDip2px4 = CanvasHelper.dip2px(topRuningActivity, 1.0f);
                        linearLayout.setOrientation(1);
                        layoutParams.setMargins(iDip2px3, iDip2px3, iDip2px3, iDip2px4);
                    }
                    imageView.setLayoutParams(layoutParams);
                    imageView.setImageBitmap(bitmapDecodeStream);
                    linearLayout.addView(imageView);
                } else {
                    i3 = i6;
                    i4 = i2;
                }
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
                layoutParams2.gravity = 17;
                if (zEquals) {
                    TextView textView2 = new TextView(topRuningActivity);
                    textView2.setText(str);
                    textView = textView2;
                } else {
                    textView = (TextView) this.f6105m.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{iWebview, "nativeobj", "makeRichText", new Object[]{iWebview.obtainFrameView(), str, jSONObject.optJSONObject("richTextStyle"), toastCompat}});
                }
                textView.setTextColor(Color.parseColor("#ffffffff"));
                textView.setLayoutParams(layoutParams2);
                linearLayout.addView(textView);
                if (!zEquals) {
                    ((C2285b) toastCompat).m6355a(linearLayout, textView);
                } else {
                    toastCompat.setView(linearLayout);
                }
                toastCompat.setGravity(i4 | i3, toastCompat.getXOffset(), toastCompat.getYOffset());
                toastCompat.setDuration(i7);
                toast = toastCompat;
            }
            toast.show();
        }
        zEquals = false;
        i = 0;
        i2 = 1;
        topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(iWebview.getActivity());
        if (topRuningActivity == null) {
        }
        if (bitmapDecodeStream != null) {
            if (!zEquals) {
            }
            LinearLayout linearLayout2 = new LinearLayout(topRuningActivity);
            int iDip2px5 = CanvasHelper.dip2px(topRuningActivity, 10.0f);
            int iDip2px22 = CanvasHelper.dip2px(topRuningActivity, 8.0f);
            linearLayout2.setPadding(iDip2px5, iDip2px22, iDip2px5, iDip2px22);
            linearLayout2.setGravity(17);
            int i72 = i;
            if (Build.BRAND.equalsIgnoreCase("xiaomi")) {
            }
            if (bitmapDecodeStream == null) {
            }
            LinearLayout.LayoutParams layoutParams22 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams22.gravity = 17;
            if (zEquals) {
            }
            textView.setTextColor(Color.parseColor("#ffffffff"));
            textView.setLayoutParams(layoutParams22);
            linearLayout2.addView(textView);
            if (!zEquals) {
            }
            toastCompat.setGravity(i4 | i3, toastCompat.getXOffset(), toastCompat.getYOffset());
            toastCompat.setDuration(i72);
            toast = toastCompat;
        }
        toast.show();
    }

    /* JADX INFO: renamed from: io.dcloud.feature.ui.nativeui.NativeUIFeatureImpl$f */
    class DatePickerDialogC2277f extends DatePickerDialog {

        /* JADX INFO: renamed from: a */
        int f6125a;

        /* JADX INFO: renamed from: b */
        int f6126b;

        /* JADX INFO: renamed from: c */
        int f6127c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ int f6128d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ int f6129e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ int f6130f;

        /* JADX INFO: renamed from: g */
        final /* synthetic */ boolean f6131g;

        /* JADX INFO: renamed from: h */
        final /* synthetic */ IWebview f6132h;

        /* JADX INFO: renamed from: i */
        final /* synthetic */ String f6133i;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        DatePickerDialogC2277f(Context context, int i, DatePickerDialog.OnDateSetListener onDateSetListener, int i2, int i3, int i4, int i5, int i6, int i7, boolean z, IWebview iWebview, String str) {
            super(context, i, onDateSetListener, i2, i3, i4);
            this.f6128d = i5;
            this.f6129e = i6;
            this.f6130f = i7;
            this.f6131g = z;
            this.f6132h = iWebview;
            this.f6133i = str;
            this.f6125a = i5;
            this.f6126b = i6;
            this.f6127c = i7;
        }

        @Override // android.app.DatePickerDialog, android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            super.onClick(dialogInterface, i);
            if (i == -2) {
                Deprecated_JSUtil.execCallback(this.f6132h, this.f6133i, DOMException.toJSON(-2, DOMException.MSG_USER_CANCEL), JSUtil.ERROR, true, false);
            } else if (i == -1) {
                GregorianCalendar gregorianCalendar = new GregorianCalendar(TimeZone.getTimeZone("GMT"));
                if (DeviceInfo.sDeviceSdkVer >= 21) {
                    NativeUIFeatureImpl nativeUIFeatureImpl = NativeUIFeatureImpl.this;
                    gregorianCalendar.set(nativeUIFeatureImpl.f6096d, nativeUIFeatureImpl.f6097e, nativeUIFeatureImpl.f6098f, 0, 0, 0);
                } else {
                    gregorianCalendar.set(this.f6125a, this.f6126b, this.f6127c, 0, 0, 0);
                }
                Deprecated_JSUtil.execCallback(this.f6132h, this.f6133i, String.valueOf(gregorianCalendar.getTime().getTime()), JSUtil.f5263OK, true, false);
            }
            NativeUIFeatureImpl.this.m6312a();
        }

        @Override // android.app.AlertDialog, android.app.Dialog
        protected void onCreate(Bundle bundle) {
            super.onCreate(bundle);
            getWindow().setSoftInputMode(2);
        }

        @Override // android.app.DatePickerDialog, android.widget.DatePicker.OnDateChangedListener
        public void onDateChanged(DatePicker datePicker, int i, int i2, int i3) {
            this.f6125a = i;
            this.f6126b = i2;
            this.f6127c = i3;
            if (this.f6131g || DeviceInfo.sVersion_release.equals("4.0.3") || DeviceInfo.sVersion_release.equals("4.0.4")) {
                return;
            }
            super.onDateChanged(datePicker, i, i2, i3);
        }
    }

    /* JADX INFO: renamed from: b */
    private void m6324b(IWebview iWebview, String str, JSONObject jSONObject) {
        int i;
        int i2;
        if (this.f6099g != null) {
            Deprecated_JSUtil.execCallback(iWebview, str, DOMException.toJSON(5, ""), JSUtil.ERROR, true, false);
            return;
        }
        Activity topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(iWebview.getActivity());
        boolean z = (jSONObject == null || jSONObject.isNull("title")) ? false : true;
        boolean z2 = PdrUtil.parseBoolean(JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_IS24HOUR), true, false);
        String string = JSONUtil.getString(jSONObject, Constants.Value.TIME);
        String string2 = JSONUtil.getString(jSONObject, "__minutes");
        String string3 = JSONUtil.getString(jSONObject, "__hours");
        if (PdrUtil.isEmpty(string3)) {
            GregorianCalendar gregorianCalendar = new GregorianCalendar();
            PdrUtil.isEmpty(string);
            if (z2) {
                i = gregorianCalendar.get(11);
            } else {
                i = gregorianCalendar.get(10);
            }
            i2 = gregorianCalendar.get(12);
        } else {
            i = Integer.parseInt(string3);
            i2 = Integer.parseInt(string2);
        }
        int i3 = i;
        int i4 = i2;
        TimePickerDialogC2280i timePickerDialogC2280i = new TimePickerDialogC2280i(topRuningActivity, AppRuntime.getAppDarkMode(iWebview.getContext()) ? 4 : 0, new C2279h(), i3, i4, z2, i3, i4, z, iWebview, str);
        if (z) {
            timePickerDialogC2280i.setTitle(JSONUtil.getString(jSONObject, "title"));
        }
        timePickerDialogC2280i.setOnDismissListener(new DialogInterfaceOnDismissListenerC2281j(iWebview, str));
        timePickerDialogC2280i.show();
        this.f6099g = timePickerDialogC2280i;
    }

    /* JADX INFO: renamed from: a */
    private void m6318a(IWebview iWebview, String str, JSONObject jSONObject) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        if (this.f6095c != null) {
            Deprecated_JSUtil.execCallback(iWebview, str, DOMException.toJSON(5, ""), JSUtil.ERROR, true, false);
            return;
        }
        Activity topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(iWebview.getActivity());
        int i6 = JSONUtil.getInt(jSONObject, AbsoluteConst.JSON_KEY_STARTYEAR);
        int i7 = JSONUtil.getInt(jSONObject, "startMonth");
        int i8 = JSONUtil.getInt(jSONObject, "startDay");
        int i9 = JSONUtil.getInt(jSONObject, AbsoluteConst.JSON_KEY_ENDYEAR);
        int i10 = JSONUtil.getInt(jSONObject, "endMonth");
        int i11 = JSONUtil.getInt(jSONObject, "endDay");
        int i12 = JSONUtil.getInt(jSONObject, "setYear");
        int i13 = JSONUtil.getInt(jSONObject, "setMonth");
        int i14 = JSONUtil.getInt(jSONObject, "setDay");
        if (i12 == 0) {
            GregorianCalendar gregorianCalendar = new GregorianCalendar();
            gregorianCalendar.setTime(new Date());
            int i15 = gregorianCalendar.get(1);
            int i16 = gregorianCalendar.get(2);
            i3 = gregorianCalendar.get(5);
            i = i15;
            i2 = i16;
        } else {
            i = i12;
            i2 = i13;
            i3 = i14;
        }
        boolean z = (jSONObject == null || jSONObject.isNull("title")) ? false : true;
        GregorianCalendar gregorianCalendar2 = new GregorianCalendar();
        DatePickerDialogC2277f datePickerDialogC2277f = new DatePickerDialogC2277f(topRuningActivity, AppRuntime.getAppDarkMode(iWebview.getContext()) ? 4 : 0, new C2276e(), i, i2, i3, i, i2, i3, z, iWebview, str);
        if (DeviceInfo.sDeviceSdkVer >= 11) {
            if (i6 > 1900) {
                gregorianCalendar2.set(1, i6);
                i4 = 2;
                gregorianCalendar2.set(2, i7);
                i5 = 5;
                gregorianCalendar2.set(5, i8);
                datePickerDialogC2277f.getDatePicker().setMinDate(gregorianCalendar2.getTimeInMillis());
            } else {
                i4 = 2;
                i5 = 5;
            }
            if (i9 > 1900 && i9 >= i6) {
                gregorianCalendar2.set(1, i9);
                gregorianCalendar2.set(i4, i10);
                gregorianCalendar2.set(i5, i11);
                datePickerDialogC2277f.getDatePicker().setMaxDate(gregorianCalendar2.getTimeInMillis());
            }
        }
        datePickerDialogC2277f.setOnDismissListener(new DialogInterfaceOnDismissListenerC2278g(iWebview, str));
        if (z) {
            datePickerDialogC2277f.setTitle(JSONUtil.getString(jSONObject, "title"));
        }
        datePickerDialogC2277f.show();
        this.f6095c = datePickerDialogC2277f;
    }

    /* JADX INFO: renamed from: a */
    private AlertDialogC2284a m6311a(String str, JSONObject jSONObject, String str2, IWebview iWebview) {
        AlertDialogC2284a alertDialogC2284a;
        String strOptString = jSONObject.has("title") ? jSONObject.optString("title") : null;
        String strOptString2 = jSONObject.has(BindingXConstants.STATE_CANCEL) ? jSONObject.optString(BindingXConstants.STATE_CANCEL) : null;
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("buttons");
        if (jSONArrayOptJSONArray == null || m6322a(jSONArrayOptJSONArray, iWebview.obtainApp(), str2, iWebview)) {
            return null;
        }
        C2275d c2275d = new C2275d(iWebview, str2, str);
        Activity topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(iWebview.getActivity());
        topRuningActivity.setTheme(NativeUIR.ACTS_STYLE_ActionSheetStyleIOS7);
        int i = iWebview.obtainApp().isFullScreen() ? R.style.Theme.Light.NoTitleBar.Fullscreen : R.style.Theme.Light.NoTitleBar;
        if (Build.VERSION.SDK_INT >= 21) {
            alertDialogC2284a = new AlertDialogC2284a(topRuningActivity);
        } else {
            alertDialogC2284a = new AlertDialogC2284a(topRuningActivity, i);
        }
        alertDialogC2284a.m6345b(strOptString2);
        alertDialogC2284a.m6340a(strOptString);
        alertDialogC2284a.m6341a(jSONArrayOptJSONArray);
        alertDialogC2284a.m6339a(c2275d);
        alertDialogC2284a.m6342a(true);
        alertDialogC2284a.m6351j();
        return alertDialogC2284a;
    }

    /* JADX INFO: renamed from: a */
    private void m6315a(byte b, String str, JSONObject jSONObject, IWebview iWebview, String str2) {
        String[] strArr;
        String strOptString = jSONObject.optString(AbsoluteConst.JSON_KEY_VERTICAL_ALIGN, "center");
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("buttons");
        if (jSONArrayOptJSONArray != null) {
            int length = jSONArrayOptJSONArray.length();
            strArr = new String[length];
            for (int i = 0; i < length; i++) {
                strArr[i] = JSONUtil.getString(jSONArrayOptJSONArray, i);
            }
        } else {
            strArr = null;
        }
        String[] strArr2 = strArr;
        if (TextUtils.equals(strOptString, "center")) {
            m6314a(b, jSONObject.optString("title"), null, str, strArr2, null, iWebview, str2, 17);
        } else if (TextUtils.equals(strOptString, "top")) {
            m6314a(b, jSONObject.optString("title"), null, str, strArr2, null, iWebview, str2, 49);
        } else if (TextUtils.equals(strOptString, "bottom")) {
            m6314a(b, jSONObject.optString("title"), null, str, strArr2, null, iWebview, str2, 81);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6313a(byte b, String str, String str2, String str3, String[] strArr, String str4, IWebview iWebview, String str5) {
        m6314a(b, str, str2, str3, strArr, str4, iWebview, str5, 17);
    }

    /* JADX INFO: renamed from: a */
    private void m6314a(byte b, String str, String str2, String str3, String[] strArr, String str4, IWebview iWebview, String str5, int i) {
        EditText editText;
        Activity topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(iWebview.getActivity());
        int i2 = 0;
        if (b == 0) {
            if (m6321a(str3, iWebview.obtainApp(), iWebview, str5)) {
                return;
            }
            DCloudAlertDialog dCloudAlertDialogInitDialogTheme = DialogUtil.initDialogTheme(topRuningActivity, true);
            if (strArr != null && PdrUtil.isEmpty(strArr[0])) {
                strArr[0] = AndroidResources.getString(R.string.ok);
            }
            if (!PdrUtil.isEmpty(str)) {
                dCloudAlertDialogInitDialogTheme.setTitle(str);
            }
            dCloudAlertDialogInitDialogTheme.setCanceledOnTouchOutside(false);
            dCloudAlertDialogInitDialogTheme.setMessage(str3);
            dCloudAlertDialogInitDialogTheme.setButton(-1, strArr[0], new DialogInterfaceOnClickListenerC2282k(dCloudAlertDialogInitDialogTheme, iWebview, str5));
            dCloudAlertDialogInitDialogTheme.setOnKeyListener(new DialogInterfaceOnKeyListenerC2283l(dCloudAlertDialogInitDialogTheme, iWebview, str5));
            dCloudAlertDialogInitDialogTheme.show();
            return;
        }
        DCloudAlertDialog dCloudAlertDialogInitDialogTheme2 = DialogUtil.initDialogTheme(topRuningActivity, true);
        dCloudAlertDialogInitDialogTheme2.setMessage(str3);
        if (b == 2) {
            editText = new EditText(topRuningActivity);
            if (str4 != null) {
                editText.setHint(str4);
            }
            dCloudAlertDialogInitDialogTheme2.setView(editText);
            Editable text = editText.getText();
            if (text instanceof Spannable) {
                Selection.setSelection(text, text.length());
            }
        } else {
            editText = null;
        }
        EditText editText2 = editText;
        if (b == 1) {
            Window window = dCloudAlertDialogInitDialogTheme2.getWindow();
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.gravity = i;
            window.setAttributes(attributes);
        }
        if (!PdrUtil.isEmpty(str)) {
            dCloudAlertDialogInitDialogTheme2.setTitle(str);
        }
        dCloudAlertDialogInitDialogTheme2.setCanceledOnTouchOutside(false);
        dCloudAlertDialogInitDialogTheme2.setMessage(str3);
        String[] strArr2 = strArr == null ? new String[]{AndroidResources.getString(R.string.ok), AndroidResources.getString(R.string.cancel)} : strArr;
        String[] strArr3 = strArr2;
        if (m6320a(b, str3, strArr2, iWebview.obtainApp(), iWebview, str5)) {
            return;
        }
        while (i2 < strArr3.length && i2 < 3) {
            int i3 = i2;
            DialogInterfaceOnClickListenerC2272a dialogInterfaceOnClickListenerC2272a = new DialogInterfaceOnClickListenerC2272a(b, editText2, iWebview, str5, i2, dCloudAlertDialogInitDialogTheme2);
            if (i3 == 0) {
                dCloudAlertDialogInitDialogTheme2.setButton(-1, strArr3[i3], dialogInterfaceOnClickListenerC2272a);
            } else if (i3 == 1) {
                dCloudAlertDialogInitDialogTheme2.setButton(-2, strArr3[i3], dialogInterfaceOnClickListenerC2272a);
            } else if (i3 == 2) {
                dCloudAlertDialogInitDialogTheme2.setButton(-3, strArr3[i3], dialogInterfaceOnClickListenerC2272a);
            }
            i2 = i3 + 1;
        }
        dCloudAlertDialogInitDialogTheme2.setOnKeyListener(new DialogInterfaceOnKeyListenerC2273b(b, editText2, iWebview, str5, dCloudAlertDialogInitDialogTheme2));
        dCloudAlertDialogInitDialogTheme2.show();
        if (b != 2 || Build.FINGERPRINT.toLowerCase(Locale.ENGLISH).contains("flyme")) {
            return;
        }
        DeviceInfo.showIME(editText2);
    }

    /* JADX INFO: renamed from: a */
    private boolean m6321a(String str, IApp iApp, IWebview iWebview, String str2) {
        if (TextUtils.isEmpty(str) || !BaseInfo.ISAMU) {
            return false;
        }
        if (!str.contains("更新") && !str.contains("升级") && !str.contains("版本")) {
            return false;
        }
        try {
            Deprecated_JSUtil.execCallback(iWebview, str2, "{index:0}", JSUtil.f5263OK, true, false);
            m6316a(iApp);
            return true;
        } catch (JSONException e) {
            e.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m6320a(byte b, String str, String[] strArr, IApp iApp, IWebview iWebview, String str2) {
        if (!TextUtils.isEmpty(str) && strArr != null && BaseInfo.ISAMU) {
            for (int i = 0; i < strArr.length && i < 3; i++) {
                String str3 = strArr[i];
                if (str3.contains("更新") || str3.contains("升级") || ((str.contains("更新") || str.contains("升级") || str.contains("版本")) && (str3.equals(WXModalUIModule.f4664OK) || str3.equals("是") || str3.equals("确定")))) {
                    try {
                        if (b == 2) {
                            Deprecated_JSUtil.execCallback(iWebview, str2, "{index:" + i + ",message:" + JSONUtil.toJSONableString("") + Operators.BLOCK_END_STR, JSUtil.f5263OK, true, false);
                            m6316a(iApp);
                            return true;
                        }
                        if (b == 1) {
                            Deprecated_JSUtil.execCallback(iWebview, str2, String.valueOf(i), JSUtil.f5263OK, true, false);
                            m6316a(iApp);
                            return true;
                        }
                    } catch (JSONException e) {
                        e.printStackTrace();
                    }
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private boolean m6322a(JSONArray jSONArray, IApp iApp, String str, IWebview iWebview) {
        if (jSONArray != null && BaseInfo.ISAMU) {
            for (int i = 0; i < jSONArray.length(); i++) {
                try {
                    String string = jSONArray.getJSONObject(i).getString("title");
                    if (string.contains("更新") || string.contains("升级") || string.contains("版本")) {
                        Deprecated_JSUtil.execCallback(iWebview, str, "" + (i + 1), JSUtil.f5263OK, true, false);
                        m6316a(iApp);
                        return true;
                    }
                } catch (JSONException e) {
                    e.printStackTrace();
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    private void m6316a(IApp iApp) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "notify");
        jSONObject.put("appid", iApp.obtainOriginalAppId());
        jSONObject.put("version", iApp.obtainAppVersionName());
        Log.i(AbsoluteConst.HBUILDER_TAG, jSONObject.toString());
    }
}
