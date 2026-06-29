package io.dcloud.p093js.gallery;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.BitmapFactory;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.core.app.ActivityCompat;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import com.bumptech.glide.Glide;
import com.bumptech.glide.request.target.CustomTarget;
import com.bumptech.glide.request.transition.Transition;
import com.dmcbig.mediapicker.PickerConfig;
import com.dmcbig.mediapicker.entity.Media;
import com.hjq.permissions.Permission;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.ContentUriUtil;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.FileUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class GalleryFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    private static String f6789a = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DCIM).getAbsolutePath() + "/Camera/";

    /* JADX INFO: renamed from: b */
    private static int f6790b = 1001;

    /* JADX INFO: renamed from: c */
    private static int f6791c = 1002;

    /* JADX INFO: renamed from: d */
    private static int f6792d = 1003;

    /* JADX INFO: renamed from: e */
    private static int f6793e = 1004;

    /* JADX INFO: renamed from: f */
    private static IWebview f6794f;

    /* JADX INFO: renamed from: h */
    private ArrayList<BroadcastReceiver> f6796h;

    /* JADX INFO: renamed from: g */
    AbsMgr f6795g = null;

    /* JADX INFO: renamed from: i */
    private boolean f6797i = false;

    /* JADX INFO: renamed from: io.dcloud.js.gallery.GalleryFeatureImpl$a */
    class C2554a extends PermissionUtil.Request {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String[] f6798a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6799b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6800c;

        C2554a(String[] strArr, IWebview iWebview, String str) {
            this.f6798a = strArr;
            this.f6799b = iWebview;
            this.f6800c = str;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            if (Permission.READ_MEDIA_VIDEO.equals(str)) {
                return;
            }
            if (ActivityCompat.checkSelfPermission(this.f6799b.getContext(), Permission.READ_MEDIA_VISUAL_USER_SELECTED) != -1) {
                onGranted(Permission.READ_MEDIA_IMAGES);
                return;
            }
            String json = DOMException.toJSON(12, DOMException.MSG_NO_PERMISSION);
            Deprecated_JSUtil.execCallback(this.f6799b, this.f6798a[0], json, JSUtil.ERROR, true, false);
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            String[] strArr = this.f6798a;
            boolean zOptBoolean = false;
            if (strArr.length >= 2) {
                String str2 = strArr[1];
                if (!PdrUtil.isEmpty(str2)) {
                    try {
                        zOptBoolean = new JSONObject(str2).optBoolean("multiple", false);
                    } catch (JSONException e) {
                        e.printStackTrace();
                    }
                }
            }
            if (GalleryFeatureImpl.this.f6797i) {
                return;
            }
            if (zOptBoolean) {
                GalleryFeatureImpl.this.m7162a(this.f6799b, this.f6800c, this.f6798a);
            } else {
                GalleryFeatureImpl.this.m7169b(this.f6799b, this.f6800c, this.f6798a);
            }
            GalleryFeatureImpl.this.f6797i = true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.gallery.GalleryFeatureImpl$c */
    class C2556c implements ISysEventListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IApp f6809a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6810b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6811c;

        C2556c(IApp iApp, IWebview iWebview, String str) {
            this.f6809a = iApp;
            this.f6810b = iWebview;
            this.f6811c = str;
        }

        /* JADX WARN: Removed duplicated region for block: B:35:0x00b4  */
        /* JADX WARN: Removed duplicated region for block: B:36:0x00b6  */
        @Override // io.dcloud.common.DHInterface.ISysEventListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
            String[] strArr;
            String[] strArrMediasToJSONArray;
            Object[] objArr = (Object[]) obj;
            int iIntValue = ((Integer) objArr[0]).intValue();
            ((Integer) objArr[1]).intValue();
            Intent intent = (Intent) objArr[2];
            ISysEventListener.SysEventType sysEventType2 = ISysEventListener.SysEventType.onActivityResult;
            if (sysEventType == sysEventType2) {
                this.f6809a.unregisterSysEventListener(this, sysEventType2);
                if (iIntValue == GalleryFeatureImpl.f6791c) {
                    strArrMediasToJSONArray = intent.getStringArrayExtra("all_path");
                } else {
                    if (iIntValue == GalleryFeatureImpl.f6792d) {
                        if (intent != null) {
                            ClipData clipData = intent.getClipData();
                            if (clipData != null) {
                                int itemCount = clipData.getItemCount();
                                strArr = new String[itemCount];
                                for (int i = 0; i < itemCount; i++) {
                                    try {
                                        strArr[i] = ContentUriUtil.getImageAbsolutePath(this.f6810b.getActivity(), clipData.getItemAt(i).getUri());
                                    } catch (Exception unused) {
                                    }
                                }
                            } else if (intent.getData() != null) {
                                String path = PdrUtil.isDeviceRootDir(intent.getData().getPath()) ? intent.getData().getPath() : ContentUriUtil.getImageAbsolutePath(this.f6810b.getActivity(), intent.getData());
                                if (path != null) {
                                    strArr = new String[]{path};
                                }
                            }
                            GalleryFeatureImpl.this.m7161a(this.f6809a, this.f6810b, this.f6811c, intent != null ? strArr : null, true);
                        }
                    } else if (iIntValue == GalleryFeatureImpl.f6793e) {
                        strArrMediasToJSONArray = GalleryFeatureImpl.this.mediasToJSONArray(intent.getParcelableArrayListExtra(PickerConfig.EXTRA_RESULT));
                    }
                    strArr = null;
                    GalleryFeatureImpl.this.m7161a(this.f6809a, this.f6810b, this.f6811c, intent != null ? strArr : null, true);
                }
                strArr = strArrMediasToJSONArray;
                GalleryFeatureImpl.this.m7161a(this.f6809a, this.f6810b, this.f6811c, intent != null ? strArr : null, true);
            }
            return false;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.gallery.GalleryFeatureImpl$d */
    class C2557d extends BroadcastReceiver {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Activity f6813a;

        C2557d(Activity activity) {
            this.f6813a = activity;
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String stringExtra = intent.getStringExtra("_onMaxedId");
            if (!TextUtils.isEmpty(stringExtra)) {
                GalleryFeatureImpl.onMaxed(this.f6813a, stringExtra);
                return;
            }
            if (GalleryFeatureImpl.this.f6796h != null) {
                GalleryFeatureImpl.this.f6796h.remove(this);
            }
            LocalBroadcastManager.getInstance(this.f6813a).unregisterReceiver(this);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.gallery.GalleryFeatureImpl$e */
    class C2558e implements ISysEventListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IApp f6815a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6816b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6817c;

        C2558e(IApp iApp, IWebview iWebview, String str) {
            this.f6815a = iApp;
            this.f6816b = iWebview;
            this.f6817c = str;
        }

        /* JADX WARN: Removed duplicated region for block: B:26:0x0075  */
        @Override // io.dcloud.common.DHInterface.ISysEventListener
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
            Uri data;
            Object[] objArr = (Object[]) obj;
            int iIntValue = ((Integer) objArr[0]).intValue();
            ((Integer) objArr[1]).intValue();
            Intent intent = (Intent) objArr[2];
            ISysEventListener.SysEventType sysEventType2 = ISysEventListener.SysEventType.onActivityResult;
            if (sysEventType == sysEventType2) {
                this.f6815a.unregisterSysEventListener(this, sysEventType2);
                if (iIntValue == GalleryFeatureImpl.f6790b) {
                    String path = (intent == null || (data = intent.getData()) == null) ? null : PdrUtil.isDeviceRootDir(data.getPath()) ? data.getPath() : data.toString();
                    GalleryFeatureImpl.this.m7161a(this.f6815a, this.f6816b, this.f6817c, path != null ? new String[]{path} : null, false);
                } else if (iIntValue == GalleryFeatureImpl.f6793e) {
                    if (intent != null) {
                        String[] strArrMediasToJSONArray = GalleryFeatureImpl.this.mediasToJSONArray(intent.getParcelableArrayListExtra(PickerConfig.EXTRA_RESULT));
                        String str = (strArrMediasToJSONArray == null || strArrMediasToJSONArray.length <= 0) ? null : strArrMediasToJSONArray[0];
                        GalleryFeatureImpl.this.m7161a(this.f6815a, this.f6816b, this.f6817c, str != null ? new String[]{str} : null, false);
                    }
                }
            }
            return false;
        }
    }

    public ArrayList<Media> JSONArrayToMedias(int i, JSONArray jSONArray) {
        ArrayList<Media> arrayList = null;
        for (int i2 = 0; i2 < jSONArray.length(); i2++) {
            try {
                if (arrayList == null) {
                    arrayList = new ArrayList<>();
                }
                File file = new File(URI.create(jSONArray.getString(i2)));
                if (file.exists()) {
                    arrayList.add(new Media(file.getPath(), file.getName(), 0L, i == 102 ? 3 : 1, file.length(), 0, ""));
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return arrayList;
    }

    public Intent getMediaPickerIntent(Context context, String str, int i, JSONArray jSONArray, String str2, boolean z, String str3, JSONObject jSONObject, String str4, String str5, boolean z2) {
        Intent intent = new Intent();
        int i2 = (str.contains("video") && str.contains("image")) ? 101 : str.contains("video") ? 102 : 100;
        boolean zContains = str.contains("__Single__");
        intent.setClassName(context, "com.dmcbig.mediapicker.PickerActivity");
        intent.putExtra(PickerConfig.SELECT_MODE, i2);
        intent.putExtra(PickerConfig.SINGLE_SELECT, zContains);
        intent.putExtra(PickerConfig.COMPRESSED, z2);
        if (i > 0) {
            intent.putExtra(PickerConfig.MAX_SELECT_COUNT, i);
        }
        if (jSONArray != null) {
            intent.putExtra(PickerConfig.DEFAULT_SELECTED_LIST, JSONArrayToMedias(i2, jSONArray));
        }
        if (!TextUtils.isEmpty(str3)) {
            intent.putExtra(PickerConfig.SELECTED_MAX_CALLBACK_ID, str3);
        }
        if (!TextUtils.isEmpty(str2)) {
            intent.putExtra(PickerConfig.DONE_BUTTON_TEXT, str2);
        }
        if (!TextUtils.isEmpty(str4)) {
            intent.putExtra(PickerConfig.SIZE_TYPE, str4);
        }
        if (!TextUtils.isEmpty(str5)) {
            intent.putExtra(PickerConfig.DOC_PATH, str5);
        }
        if (jSONObject != null && jSONObject.has("width") && jSONObject.has("height")) {
            Pattern patternCompile = Pattern.compile("[^0-9]");
            try {
                int i3 = Integer.parseInt(patternCompile.matcher(jSONObject.optString("width")).replaceAll(""));
                int i4 = Integer.parseInt(patternCompile.matcher(jSONObject.optString("height")).replaceAll(""));
                if (i3 > 0 && i4 > 0) {
                    jSONObject.put("width", i3);
                    jSONObject.put("height", i4);
                    intent.putExtra(PickerConfig.IMAGE_CROP, jSONObject.toString());
                    intent.putExtra(PickerConfig.MAX_SELECT_COUNT, 1);
                }
            } catch (Exception unused) {
            }
        }
        intent.putExtra(PickerConfig.IMAGE_EDITABLE, z);
        return intent;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f6795g = absMgr;
    }

    public String[] mediasToJSONArray(ArrayList<Parcelable> arrayList) {
        String[] strArr = null;
        for (int i = 0; i < arrayList.size(); i++) {
            Media media = (Media) arrayList.get(i);
            if (strArr == null) {
                strArr = new String[arrayList.size()];
            }
            strArr[i] = media.path;
        }
        return strArr;
    }

    public static void onMaxed(Context context, String str) {
        IWebview iWebview = f6794f;
        if (iWebview != null) {
            JSUtil.execCallback(iWebview, str, "", JSUtil.f5263OK, true);
            return;
        }
        Intent intent = new Intent("io.dcloud.streamapp.Gallery.onMax." + str);
        intent.putExtra("_onMaxedId", str);
        LocalBroadcastManager.getInstance(context).sendBroadcast(intent);
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        ArrayList<BroadcastReceiver> arrayList = this.f6796h;
        if (arrayList != null && f6794f != null) {
            Iterator<BroadcastReceiver> it = arrayList.iterator();
            while (it.hasNext()) {
                LocalBroadcastManager.getInstance(f6794f.getActivity()).unregisterReceiver(it.next());
            }
            this.f6796h.clear();
        }
        f6794f = null;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        f6794f = iWebview;
        AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Gallery-" + str);
        if (!"pick".equals(str)) {
            if (!"save".equals(str)) {
                return null;
            }
            IApp iAppObtainApp = iWebview.obtainFrameView().obtainApp();
            PermissionUtil.usePermission(iAppObtainApp.getActivity(), "gallery", PermissionUtil.PMS_STORAGE, 2, new C2555b(iAppObtainApp, strArr[0], iAppObtainApp, iWebview, strArr[1], strArr));
            return null;
        }
        this.f6797i = false;
        C2554a c2554a = new C2554a(strArr, iWebview, str);
        if (Build.VERSION.SDK_INT < 34) {
            PermissionUtil.usePermission(iWebview.obtainApp().getActivity(), "gallery", PermissionUtil.PMS_STORAGE_IMAGE, 2, c2554a);
            return null;
        }
        if (ActivityCompat.checkSelfPermission(iWebview.getContext(), Permission.READ_MEDIA_VISUAL_USER_SELECTED) == -1) {
            PermissionUtil.usePermission(iWebview.obtainApp().getActivity(), "gallery", PermissionUtil.PMS_STORAGE_IMAGE, 2, c2554a);
            return null;
        }
        c2554a.onGranted(Permission.READ_MEDIA_IMAGES);
        return null;
    }

    /* JADX INFO: renamed from: io.dcloud.js.gallery.GalleryFeatureImpl$b */
    class C2555b extends PermissionUtil.StreamPermissionRequest {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f6802a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IApp f6803b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6804c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6805d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String[] f6806e;

        /* JADX INFO: renamed from: io.dcloud.js.gallery.GalleryFeatureImpl$b$a */
        class a extends CustomTarget<byte[]> {
            a() {
            }

            @Override // com.bumptech.glide.request.target.Target
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onResourceReady(byte[] bArr, Transition<? super byte[]> transition) throws Throwable {
                String downloadFilename = PdrUtil.getDownloadFilename(null, "image/*", C2555b.this.f6802a);
                if (!downloadFilename.contains(Operators.DOT_STR) || FileUtil.getFileTypeForSuffix(downloadFilename.substring(downloadFilename.lastIndexOf(Operators.DOT_STR) + 1)) == null) {
                    BitmapFactory.Options options = new BitmapFactory.Options();
                    options.inJustDecodeBounds = true;
                    BitmapFactory.decodeByteArray(bArr, 0, bArr.length, options);
                    String str = options.outMimeType;
                    if (!PdrUtil.isEmpty(str)) {
                        String[] strArrSplit = str.split("/");
                        if (strArrSplit.length > 1 && !PdrUtil.isEmpty(strArrSplit[1]) && !strArrSplit[1].contains("*")) {
                            downloadFilename = downloadFilename + "_" + System.currentTimeMillis() + Operators.DOT_STR + strArrSplit[1];
                        }
                    }
                }
                String pathFromUri = GalleryFeatureImpl.f6789a + downloadFilename;
                ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
                if (FileUtil.needMediaStoreOpenFile(C2555b.this.f6803b.getActivity())) {
                    Uri uriCopyMediaFileToDCIM = FileUtil.copyMediaFileToDCIM(C2555b.this.f6804c.getContext(), byteArrayInputStream, downloadFilename);
                    if (uriCopyMediaFileToDCIM != null) {
                        pathFromUri = FileUtil.getPathFromUri(C2555b.this.f6804c.getContext(), uriCopyMediaFileToDCIM);
                    } else {
                        String json = DOMException.toJSON(12, "SAVE ERROR");
                        C2555b c2555b = C2555b.this;
                        Deprecated_JSUtil.execCallback(c2555b.f6804c, c2555b.f6805d, json, JSUtil.ERROR, true, false);
                    }
                } else {
                    FileUtil.writeStream2File(byteArrayInputStream, new File(pathFromUri));
                }
                String strConvert2WebviewFullPath = C2555b.this.f6803b.convert2WebviewFullPath(null, pathFromUri);
                try {
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("file", strConvert2WebviewFullPath);
                    jSONObject.put("path", strConvert2WebviewFullPath);
                    C2555b c2555b2 = C2555b.this;
                    JSUtil.execCallback(c2555b2.f6804c, c2555b2.f6805d, jSONObject, JSUtil.f5263OK, false);
                    C2555b.this.f6804c.getContext().sendBroadcast(new Intent("android.intent.action.MEDIA_SCANNER_SCAN_FILE", Uri.parse(DeviceInfo.FILE_PROTOCOL + pathFromUri)));
                } catch (JSONException unused) {
                }
            }

            @Override // com.bumptech.glide.request.target.Target
            public void onLoadCleared(Drawable drawable) {
            }

            @Override // com.bumptech.glide.request.target.CustomTarget, com.bumptech.glide.request.target.Target
            public void onLoadFailed(Drawable drawable) {
                String json = DOMException.toJSON(12, "UNKOWN ERROR");
                C2555b c2555b = C2555b.this;
                Deprecated_JSUtil.execCallback(c2555b.f6804c, c2555b.f6805d, json, JSUtil.ERROR, true, false);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C2555b(IApp iApp, String str, IApp iApp2, IWebview iWebview, String str2, String[] strArr) {
            super(iApp);
            this.f6802a = str;
            this.f6803b = iApp2;
            this.f6804c = iWebview;
            this.f6805d = str2;
            this.f6806e = strArr;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            Deprecated_JSUtil.execCallback(this.f6804c, this.f6805d, DOMException.toJSON(12, DOMException.MSG_NO_PERMISSION), JSUtil.ERROR, true, false);
        }

        /* JADX WARN: Removed duplicated region for block: B:27:0x00c0  */
        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public void onGranted(String str) {
            try {
                String str2 = this.f6802a;
                if (str2 != null) {
                    if (PdrUtil.isNetPath(str2)) {
                        Glide.with(this.f6803b.getActivity()).m4778as(byte[].class).load(this.f6802a).into(new a());
                        return;
                    }
                    String strConvert2AbsFullPath = this.f6803b.convert2AbsFullPath(this.f6804c.obtainFullUrl(), this.f6806e[0]);
                    if (!FileUtil.checkPrivatePath(this.f6803b.getActivity(), strConvert2AbsFullPath) && !FileUtil.isFilePathForPublic(this.f6803b.getActivity(), strConvert2AbsFullPath)) {
                        Deprecated_JSUtil.execCallback(this.f6804c, this.f6805d, DOMException.toJSON(12, DOMException.MSG_PATH_NOT_PRIVATE_ERROR), JSUtil.ERROR, true, false);
                        return;
                    }
                    boolean z = true;
                    String pathFromUri = GalleryFeatureImpl.f6789a + strConvert2AbsFullPath.substring(strConvert2AbsFullPath.lastIndexOf("/") + 1);
                    if (Build.VERSION.SDK_INT >= 29) {
                        if (!FileUtil.needMediaStoreOpenFile(this.f6803b.getActivity())) {
                            if (1 != DHFile.copyFile(strConvert2AbsFullPath, pathFromUri)) {
                                z = false;
                            }
                        } else {
                            Uri uriCopyMediaFileToDCIM = FileUtil.copyMediaFileToDCIM(this.f6804c.getContext(), strConvert2AbsFullPath);
                            if (uriCopyMediaFileToDCIM != null) {
                                pathFromUri = FileUtil.getPathFromUri(this.f6804c.getContext(), uriCopyMediaFileToDCIM);
                            }
                        }
                    } else if (1 == DHFile.copyFile(strConvert2AbsFullPath, pathFromUri)) {
                    }
                    if (z) {
                        String strConvert2WebviewFullPath = this.f6803b.convert2WebviewFullPath(null, pathFromUri);
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put("file", strConvert2WebviewFullPath);
                        jSONObject.put("path", strConvert2WebviewFullPath);
                        JSUtil.execCallback(this.f6804c, this.f6805d, jSONObject, JSUtil.f5263OK, false);
                        this.f6804c.getContext().sendBroadcast(new Intent("android.intent.action.MEDIA_SCANNER_SCAN_FILE", Uri.parse(DeviceInfo.FILE_PROTOCOL + pathFromUri)));
                        return;
                    }
                    Deprecated_JSUtil.execCallback(this.f6804c, this.f6805d, DOMException.toJSON(12, "UNKOWN ERROR3"), JSUtil.ERROR, true, false);
                    return;
                }
                throw new IOException();
            } catch (Exception e) {
                e.printStackTrace();
                Deprecated_JSUtil.execCallback(this.f6804c, this.f6805d, DOMException.toJSON(12, "UNKOWN ERROR4"), JSUtil.ERROR, true, false);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public void m7169b(IWebview iWebview, String str, String[] strArr) {
        String str2;
        String str3;
        IApp iAppObtainApp;
        String strOptString;
        JSONObject jSONObject;
        String str4;
        boolean z;
        boolean zOptBoolean;
        String str5;
        try {
            str3 = strArr[0];
            try {
                iAppObtainApp = iWebview.obtainFrameView().obtainApp();
            } catch (Exception e) {
                e = e;
            }
        } catch (Exception e2) {
            e = e2;
            str2 = null;
        }
        try {
            iAppObtainApp.registerSysEventListener(new C2558e(iAppObtainApp, iWebview, str3), ISysEventListener.SysEventType.onActivityResult);
            String str6 = "image/*";
            if (PdrUtil.isEmpty(strArr[1])) {
                strOptString = null;
                jSONObject = null;
                str4 = null;
                z = true;
                zOptBoolean = false;
            } else {
                JSONObject jSONObjectCreateJSONObject = JSONUtil.createJSONObject(strArr[1]);
                String string = JSONUtil.getString(jSONObjectCreateJSONObject, Constants.Name.FILTER);
                if ("video".equals(string)) {
                    str6 = "video/*";
                } else if ("none".equals(string)) {
                    str6 = "image/*|video/*";
                }
                strOptString = jSONObjectCreateJSONObject.optString("confirmText");
                boolean zOptBoolean2 = jSONObjectCreateJSONObject.optBoolean("editable", true);
                JSONObject jSONObjectOptJSONObject = jSONObjectCreateJSONObject.optJSONObject("crop");
                String strOptString2 = jSONObjectCreateJSONObject.optString("sizeType");
                zOptBoolean = jSONObjectCreateJSONObject.optBoolean("videoCompress", false);
                str4 = strOptString2;
                jSONObject = jSONObjectOptJSONObject;
                z = zOptBoolean2;
            }
            new Intent("android.intent.action.PICK");
            String strConcat = str6.concat("__Single__");
            if (strArr.length > 2) {
                str5 = strArr[2];
                m7160a(iWebview.getActivity(), str5);
            } else {
                str5 = null;
            }
            iWebview.getActivity().startActivityForResult(getMediaPickerIntent(iWebview.getContext(), strConcat, 1, null, strOptString, z, str5, jSONObject, str4, iWebview.obtainApp().convert2LocalFullPath(null, BaseInfo.REL_PRIVATE_DOC_DIR), zOptBoolean), f6793e);
        } catch (Exception e3) {
            e = e3;
            str2 = str3;
            e.printStackTrace();
            Deprecated_JSUtil.execCallback(iWebview, str2, DOMException.toJSON(12, e.getMessage()), JSUtil.ERROR, true, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7162a(IWebview iWebview, String str, String[] strArr) {
        String str2;
        String str3;
        IApp iAppObtainApp;
        int i;
        String str4;
        JSONArray jSONArrayOptJSONArray;
        boolean zOptBoolean;
        JSONObject jSONObjectOptJSONObject;
        String strOptString;
        boolean zOptBoolean2;
        String str5;
        try {
            str3 = strArr[0];
            try {
                iAppObtainApp = iWebview.obtainFrameView().obtainApp();
            } catch (Exception e) {
                e = e;
            }
        } catch (Exception e2) {
            e = e2;
            str2 = null;
        }
        try {
            iAppObtainApp.registerSysEventListener(new C2556c(iAppObtainApp, iWebview, str3), ISysEventListener.SysEventType.onActivityResult);
            Intent intent = new Intent();
            String str6 = "image/*";
            if (PdrUtil.isEmpty(strArr[1])) {
                i = -1;
                str4 = null;
                jSONArrayOptJSONArray = null;
                zOptBoolean = true;
                jSONObjectOptJSONObject = null;
                strOptString = null;
                zOptBoolean2 = false;
            } else {
                JSONObject jSONObjectCreateJSONObject = JSONUtil.createJSONObject(strArr[1]);
                String string = JSONUtil.getString(jSONObjectCreateJSONObject, Constants.Name.FILTER);
                if ("video".equals(string)) {
                    str6 = "video/*";
                } else if ("none".equals(string)) {
                    str6 = "image/*|video/*";
                }
                int iOptInt = jSONObjectCreateJSONObject.optInt("maximum", -1);
                jSONArrayOptJSONArray = jSONObjectCreateJSONObject.optJSONArray("selected");
                String strOptString2 = jSONObjectCreateJSONObject.optString("confirmText");
                zOptBoolean = jSONObjectCreateJSONObject.optBoolean("editable", true);
                jSONObjectOptJSONObject = jSONObjectCreateJSONObject.optJSONObject("crop");
                strOptString = jSONObjectCreateJSONObject.optString("sizeType");
                zOptBoolean2 = jSONObjectCreateJSONObject.optBoolean("videoCompress", false);
                i = iOptInt;
                str4 = strOptString2;
            }
            intent.setType(str6);
            intent.setAction("android.intent.action.OPEN_DOCUMENT");
            intent.putExtra("android.intent.extra.ALLOW_MULTIPLE", true);
            intent.addCategory("android.intent.category.OPENABLE");
            int i2 = f6792d;
            try {
                if (strArr.length > 2) {
                    try {
                        String str7 = strArr[2];
                        m7160a(iWebview.getActivity(), str7);
                        str5 = str7;
                    } catch (Exception e3) {
                        e = e3;
                        e.printStackTrace();
                        iWebview.getActivity().startActivityForResult(intent, i2);
                    }
                } else {
                    str5 = null;
                }
                try {
                    intent = getMediaPickerIntent(iWebview.getContext(), str6, i, jSONArrayOptJSONArray, str4, zOptBoolean, str5, jSONObjectOptJSONObject, strOptString, iWebview.obtainApp().convert2LocalFullPath(null, BaseInfo.REL_PRIVATE_DOC_DIR), zOptBoolean2);
                    i2 = f6793e;
                } catch (Exception e4) {
                    e = e4;
                    intent = intent;
                    e.printStackTrace();
                }
            } catch (Exception e5) {
                e = e5;
            }
            iWebview.getActivity().startActivityForResult(intent, i2);
        } catch (Exception e6) {
            e = e6;
            str2 = str3;
            e.printStackTrace();
            Deprecated_JSUtil.execCallback(iWebview, str2, DOMException.toJSON(12, e.getMessage()), JSUtil.ERROR, true, false);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: a */
    private void m7160a(Activity activity, String str) {
        if ((activity instanceof IActivityHandler) && ((IActivityHandler) activity).isMultiProcessMode()) {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("io.dcloud.streamapp.Gallery.onMax." + str);
            C2557d c2557d = new C2557d(activity);
            if (this.f6796h == null) {
                this.f6796h = new ArrayList<>();
            }
            this.f6796h.add(c2557d);
            LocalBroadcastManager.getInstance(activity).registerReceiver(c2557d, intentFilter);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7161a(IApp iApp, IWebview iWebview, String str, String[] strArr, boolean z) {
        String str2;
        boolean z2;
        String strConvert2WebviewFullPath;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("multiple", z);
        } catch (JSONException e) {
            e.printStackTrace();
        }
        JSONArray jSONArray = new JSONArray();
        if (strArr == null || strArr.length <= 0) {
            str2 = "User cancelled";
            z2 = false;
        } else {
            for (String str3 : strArr) {
                if (str3.startsWith("content://")) {
                    strConvert2WebviewFullPath = FileUtil.getPathFromUri(iApp.getActivity(), Uri.parse(str3));
                    if (!TextUtils.isEmpty(strConvert2WebviewFullPath) && !strConvert2WebviewFullPath.startsWith(DeviceInfo.FILE_PROTOCOL)) {
                        strConvert2WebviewFullPath = DeviceInfo.FILE_PROTOCOL + strConvert2WebviewFullPath;
                    }
                } else {
                    strConvert2WebviewFullPath = iApp.convert2WebviewFullPath(null, str3);
                }
                jSONArray.put(strConvert2WebviewFullPath);
            }
            try {
                jSONObject.put("files", jSONArray);
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
            z2 = true;
            str2 = "pickImage path wrong";
        }
        if (z2) {
            JSUtil.execCallback(iWebview, str, jSONObject, JSUtil.f5263OK, false);
        } else {
            Deprecated_JSUtil.execCallback(iWebview, str, DOMException.toJSON(12, str2), JSUtil.ERROR, true, false);
        }
    }
}
