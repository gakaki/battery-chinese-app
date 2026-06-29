package io.dcloud.p093js.camera;

import android.app.Dialog;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.StrictMode;
import android.text.TextUtils;
import androidtranscoder.MediaTranscoder;
import androidtranscoder.format.MediaFormatStrategyPresets;
import androidx.core.content.FileProvider;
import com.dmcbig.mediapicker.entity.Media;
import com.hjq.permissions.Permission;
import io.dcloud.common.DHInterface.AbsMgr;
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
import io.dcloud.common.util.CompressUtil;
import io.dcloud.common.util.DCFileUriData;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.FileUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.ThreadPool;
import io.dcloud.feature.gallery.imageedit.IMGEditActivity;
import io.dcloud.p093js.camera.C2544a;
import io.dcloud.p093js.camera.CameraFeatureImpl;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class CameraFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    AbsMgr f6693a = null;

    /* JADX INFO: renamed from: b */
    private boolean f6694b = false;

    /* JADX INFO: renamed from: c */
    private final List<PermissionUtil.Request> f6695c = new ArrayList();

    /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$b */
    class C2542b extends PermissionUtil.StreamPermissionRequest {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String[] f6711a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IApp f6712b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6713c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f6714d;

        /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$b$a */
        class a implements ISysEventListener {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ String f6716a;

            /* JADX INFO: renamed from: b */
            final /* synthetic */ C2544a.a f6717b;

            /* JADX INFO: renamed from: c */
            final /* synthetic */ String f6718c;

            /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$b$a$a, reason: collision with other inner class name */
            class C3477a implements MediaTranscoder.Listener {

                /* JADX INFO: renamed from: a */
                final /* synthetic */ Dialog f6720a;

                C3477a(Dialog dialog) {
                    this.f6720a = dialog;
                }

                @Override // androidtranscoder.MediaTranscoder.Listener
                public void onTranscodeCanceled() {
                    this.f6720a.dismiss();
                    a aVar = a.this;
                    CameraFeatureImpl.this.m7115a(aVar.f6717b.f6740h, aVar.f6716a);
                    String json = DOMException.toJSON(-2, DOMException.MSG_USER_CANCEL);
                    C2542b c2542b = C2542b.this;
                    Deprecated_JSUtil.execCallback(c2542b.f6713c, c2542b.f6714d, json, JSUtil.ERROR, true, false);
                }

                @Override // androidtranscoder.MediaTranscoder.Listener
                public void onTranscodeCompleted() {
                    this.f6720a.dismiss();
                    a aVar = a.this;
                    CameraFeatureImpl.this.m7115a(aVar.f6717b.f6740h, aVar.f6716a);
                    a aVar2 = a.this;
                    String strConvert2RelPath = C2542b.this.f6712b.convert2RelPath(aVar2.f6718c);
                    C2542b c2542b = C2542b.this;
                    Deprecated_JSUtil.execCallback(c2542b.f6713c, c2542b.f6714d, strConvert2RelPath, JSUtil.f5263OK, false, false);
                }

                @Override // androidtranscoder.MediaTranscoder.Listener
                public void onTranscodeFailed(Exception exc) {
                    this.f6720a.dismiss();
                    a aVar = a.this;
                    CameraFeatureImpl.this.m7115a(aVar.f6717b.f6740h, aVar.f6716a);
                    String json = DOMException.toJSON(-99, exc.getMessage());
                    C2542b c2542b = C2542b.this;
                    Deprecated_JSUtil.execCallback(c2542b.f6713c, c2542b.f6714d, json, JSUtil.ERROR, true, false);
                }

                @Override // androidtranscoder.MediaTranscoder.Listener
                public void onTranscodeProgress(double d) {
                }
            }

            a(String str, C2544a.a aVar, String str2) {
                this.f6716a = str;
                this.f6717b = aVar;
                this.f6718c = str2;
            }

            @Override // io.dcloud.common.DHInterface.ISysEventListener
            public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
                Object[] objArr = (Object[]) obj;
                int iIntValue = ((Integer) objArr[0]).intValue();
                int iIntValue2 = ((Integer) objArr[1]).intValue();
                if (sysEventType == ISysEventListener.SysEventType.onActivityResult && iIntValue == C2544a.f6727b) {
                    if (iIntValue2 != -1) {
                        C2542b c2542b = C2542b.this;
                        Deprecated_JSUtil.execCallback(c2542b.f6713c, c2542b.f6714d, null, JSUtil.ERROR, false, false);
                    } else {
                        if (!new File(this.f6716a).exists() && DHFile.copyFile(ContentUriUtil.getImageAbsolutePath(C2542b.this.f6712b.getActivity(), ((Intent) objArr[2]).getData()), this.f6716a) != 1) {
                            C2542b c2542b2 = C2542b.this;
                            Deprecated_JSUtil.execCallback(c2542b2.f6713c, c2542b2.f6714d, null, JSUtil.ERROR, false, false);
                            C2542b.this.f6712b.unregisterSysEventListener(this, sysEventType);
                            return false;
                        }
                        Dialog dialogM7129a = null;
                        try {
                            if (this.f6717b.f6740h) {
                                dialogM7129a = C2545b.m7129a(C2542b.this.f6713c.getContext());
                                dialogM7129a.show();
                                MediaTranscoder.getInstance().transcodeVideo(this.f6716a, this.f6718c, MediaFormatStrategyPresets.createAndroid720pStrategy(2, 1.0d), new C3477a(dialogM7129a));
                            } else {
                                String strConvert2RelPath = C2542b.this.f6712b.convert2RelPath(this.f6718c);
                                C2542b c2542b3 = C2542b.this;
                                Deprecated_JSUtil.execCallback(c2542b3.f6713c, c2542b3.f6714d, strConvert2RelPath, JSUtil.f5263OK, false, false);
                            }
                        } catch (IOException e) {
                            if (dialogM7129a != null) {
                                dialogM7129a.dismiss();
                            }
                            CameraFeatureImpl.this.m7115a(this.f6717b.f6740h, this.f6716a);
                            String json = DOMException.toJSON(-99, e.getMessage());
                            C2542b c2542b4 = C2542b.this;
                            Deprecated_JSUtil.execCallback(c2542b4.f6713c, c2542b4.f6714d, json, JSUtil.ERROR, true, false);
                        }
                    }
                    C2542b.this.f6712b.unregisterSysEventListener(this, sysEventType);
                }
                return false;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C2542b(IApp iApp, String[] strArr, IApp iApp2, IWebview iWebview, String str) {
            super(iApp);
            this.f6711a = strArr;
            this.f6712b = iApp2;
            this.f6713c = iWebview;
            this.f6714d = str;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            Deprecated_JSUtil.execCallback(this.f6713c, this.f6714d, DOMException.toJSON(11, DOMException.MSG_NO_PERMISSION), JSUtil.ERROR, true, false);
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            String str2;
            try {
                C2544a.a aVarM7119a = C2544a.m7119a(this.f6711a[1], false);
                String strConvert2AbsFullPath = this.f6712b.convert2AbsFullPath(this.f6713c.obtainFullUrl(), aVarM7119a.m7127a());
                if (JSUtil.checkOperateDirErrorAndCallback(this.f6713c, this.f6714d, strConvert2AbsFullPath)) {
                    Deprecated_JSUtil.execCallback(this.f6713c, this.f6714d, DOMException.toJSON(-5, DOMException.MSG_IO_ERROR), JSUtil.ERROR, true, false);
                    return;
                }
                if (aVarM7119a.f6740h) {
                    str2 = strConvert2AbsFullPath + ".temp";
                } else {
                    str2 = strConvert2AbsFullPath;
                }
                File file = new File(str2);
                File parentFile = file.getParentFile();
                if (!parentFile.exists()) {
                    parentFile.mkdirs();
                }
                this.f6712b.registerSysEventListener(new a(str2, aVarM7119a, strConvert2AbsFullPath), ISysEventListener.SysEventType.onActivityResult);
                Intent intent = new Intent("android.media.action.VIDEO_CAPTURE");
                if (aVarM7119a.m7128b() != 0) {
                    intent.putExtra("android.intent.extra.durationLimit", aVarM7119a.m7128b());
                }
                if (Build.VERSION.SDK_INT >= 29) {
                    intent.putExtra("output", FileProvider.getUriForFile(this.f6713c.getContext(), this.f6713c.getContext().getPackageName() + ".dc.fileprovider", file));
                }
                this.f6713c.getActivity().startActivityForResult(intent, C2544a.f6727b);
            } catch (Exception e) {
                Deprecated_JSUtil.execCallback(this.f6713c, this.f6714d, DOMException.toJSON(11, e.getMessage()), JSUtil.ERROR, true, false);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$c */
    class C2543c extends PermissionUtil.StreamPermissionRequest {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ C2544a f6722a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String[] f6723b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ IWebview f6724c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C2543c(IApp iApp, C2544a c2544a, String[] strArr, IWebview iWebview) {
            super(iApp);
            this.f6722a = c2544a;
            this.f6723b = strArr;
            this.f6724c = iWebview;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            CameraFeatureImpl.this.f6694b = false;
            Iterator it = CameraFeatureImpl.this.f6695c.iterator();
            while (it.hasNext()) {
                ((PermissionUtil.Request) it.next()).onDenied(str);
            }
            CameraFeatureImpl.this.f6695c.clear();
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            this.f6722a.m7126b();
            CameraFeatureImpl.this.f6694b = false;
            Iterator it = CameraFeatureImpl.this.f6695c.iterator();
            while (it.hasNext()) {
                ((PermissionUtil.Request) it.next()).onGranted(str);
            }
            CameraFeatureImpl.this.f6695c.clear();
            String[] strArr = this.f6723b;
            if (strArr.length >= 3) {
                Deprecated_JSUtil.execCallback(this.f6724c, strArr[2], this.f6722a.m7125a(), JSUtil.f5263OK, true, false);
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        IApp iAppObtainApp = iWebview.obtainFrameView().obtainApp();
        AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Camera-" + str);
        String str2 = strArr[0];
        if (Build.VERSION.SDK_INT >= 24) {
            StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().build());
        }
        if (str.equals("captureImage")) {
            C2544a.a aVarM7119a = C2544a.m7119a(strArr[1], true);
            String strConvert2AbsFullPath = iAppObtainApp.convert2AbsFullPath(iWebview.obtainFullUrl(), aVarM7119a.m7127a());
            if (!FileUtil.checkPrivatePath(iWebview.getContext(), strConvert2AbsFullPath) && FileUtil.getPathForPublicType(strConvert2AbsFullPath) == null) {
                Deprecated_JSUtil.execCallback(iWebview, str2, DOMException.toJSON(-5, DOMException.MSG_PATH_NOT_PRIVATE_ERROR), JSUtil.ERROR, true, false);
                return null;
            }
            C2541a c2541a = new C2541a(iAppObtainApp, iWebview, str2, strConvert2AbsFullPath, aVarM7119a, iAppObtainApp);
            if (this.f6694b) {
                this.f6695c.add(c2541a);
            } else if (PermissionUtil.checkSelfPermission(iAppObtainApp.getActivity(), Permission.CAMERA) == 0) {
                c2541a.onGranted(PermissionUtil.PMS_CAMERA);
            } else {
                PermissionUtil.usePermission(iAppObtainApp.getActivity(), "camera", PermissionUtil.PMS_CAMERA, 2, c2541a);
            }
        } else if (str.equals("startVideoCapture")) {
            C2542b c2542b = new C2542b(iAppObtainApp, strArr, iAppObtainApp, iWebview, str2);
            if (this.f6694b) {
                this.f6695c.add(c2542b);
            } else if (PermissionUtil.checkSelfPermission(iAppObtainApp.getActivity(), Permission.CAMERA) == 0) {
                c2542b.onGranted(PermissionUtil.PMS_CAMERA);
            } else {
                PermissionUtil.usePermission(iAppObtainApp.getActivity(), "camera", PermissionUtil.PMS_CAMERA, 2, c2542b);
            }
        } else if (str.equals("getCamera")) {
            C2544a c2544a = new C2544a(PdrUtil.parseInt(strArr[1], 1));
            if (PermissionUtil.checkSelfPermission(iAppObtainApp.getActivity(), Permission.CAMERA) == 0) {
                c2544a.m7126b();
                return c2544a.m7125a();
            }
            if (this.f6694b) {
                return null;
            }
            this.f6694b = true;
            PermissionUtil.usePermission(iAppObtainApp.getActivity(), "camera", PermissionUtil.PMS_CAMERA, 2, new C2543c(iAppObtainApp, c2544a, strArr, iWebview));
        }
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f6693a = absMgr;
    }

    /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a */
    class C2541a extends PermissionUtil.StreamPermissionRequest {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6696a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6697b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f6698c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ C2544a.a f6699d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ IApp f6700e;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C2541a(IApp iApp, IWebview iWebview, String str, String str2, C2544a.a aVar, IApp iApp2) {
            super(iApp);
            this.f6696a = iWebview;
            this.f6697b = str;
            this.f6698c = str2;
            this.f6699d = aVar;
            this.f6700e = iApp2;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            Deprecated_JSUtil.execCallback(this.f6696a, this.f6697b, DOMException.toJSON(11, DOMException.MSG_NO_PERMISSION), JSUtil.ERROR, true, false);
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            try {
                if (JSUtil.checkOperateDirErrorAndCallback(this.f6696a, this.f6697b, this.f6698c)) {
                    Deprecated_JSUtil.execCallback(this.f6696a, this.f6697b, DOMException.toJSON(-5, DOMException.MSG_IO_ERROR), JSUtil.ERROR, true, false);
                    return;
                }
                File file = new File(this.f6698c);
                File parentFile = file.getParentFile();
                if (!parentFile.exists()) {
                    parentFile.mkdirs();
                }
                Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
                DCFileUriData shareImageUri = FileUtil.getShareImageUri(this.f6696a.getContext(), file, this.f6699d.m7127a(), intent);
                this.f6700e.registerSysEventListener(new a(shareImageUri), ISysEventListener.SysEventType.onActivityResult);
                intent.putExtra("output", shareImageUri.fileUri);
                this.f6696a.getActivity().startActivityForResult(intent, C2544a.f6726a);
            } catch (Exception e) {
                Deprecated_JSUtil.execCallback(this.f6696a, this.f6697b, DOMException.toJSON(11, e.getMessage()), JSUtil.ERROR, true, false);
            }
        }

        /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a$a */
        class a implements ISysEventListener {

            /* JADX INFO: renamed from: a */
            final /* synthetic */ DCFileUriData f6702a;

            a(DCFileUriData dCFileUriData) {
                this.f6702a = dCFileUriData;
            }

            @Override // io.dcloud.common.DHInterface.ISysEventListener
            public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
                Object[] objArr = (Object[]) obj;
                int iIntValue = ((Integer) objArr[0]).intValue();
                int iIntValue2 = ((Integer) objArr[1]).intValue();
                if (sysEventType == ISysEventListener.SysEventType.onActivityResult && iIntValue == C2544a.f6726a) {
                    if (iIntValue2 == -1) {
                        ThreadPool.self().addThreadTask(new RunnableC3473a());
                    } else {
                        String json = DOMException.toJSON(11, "resultCode is wrong");
                        C2541a c2541a = C2541a.this;
                        Deprecated_JSUtil.execCallback(c2541a.f6696a, c2541a.f6697b, json, JSUtil.ERROR, true, false);
                    }
                    C2541a.this.f6700e.unregisterSysEventListener(this, sysEventType);
                }
                return false;
            }

            /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a$a$a, reason: collision with other inner class name */
            class RunnableC3473a implements Runnable {

                /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a$a$a$a, reason: collision with other inner class name */
                class RunnableC3474a implements Runnable {
                    RunnableC3474a() {
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        String json = DOMException.toJSON(-5, DOMException.MSG_IO_ERROR);
                        C2541a c2541a = C2541a.this;
                        Deprecated_JSUtil.execCallback(c2541a.f6696a, c2541a.f6697b, json, JSUtil.ERROR, true, false);
                    }
                }

                /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a$a$a$b */
                class b implements Runnable {
                    b() {
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        String json = DOMException.toJSON(-5, DOMException.MSG_IO_ERROR);
                        C2541a c2541a = C2541a.this;
                        Deprecated_JSUtil.execCallback(c2541a.f6696a, c2541a.f6697b, json, JSUtil.ERROR, true, false);
                    }
                }

                /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a$a$a$c */
                class c implements ISysEventListener {

                    /* JADX INFO: renamed from: a */
                    final /* synthetic */ String f6707a;

                    /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a$a$a$c$a, reason: collision with other inner class name */
                    class RunnableC3475a implements Runnable {

                        /* JADX INFO: renamed from: io.dcloud.js.camera.CameraFeatureImpl$a$a$a$c$a$a, reason: collision with other inner class name */
                        class RunnableC3476a implements Runnable {
                            RunnableC3476a() {
                            }

                            @Override // java.lang.Runnable
                            public void run() {
                                c cVar = c.this;
                                C2541a c2541a = C2541a.this;
                                Deprecated_JSUtil.execCallback(c2541a.f6696a, c2541a.f6697b, cVar.f6707a, JSUtil.f5263OK, false, false);
                            }
                        }

                        RunnableC3475a() {
                        }

                        @Override // java.lang.Runnable
                        public void run() {
                            C2541a.this.f6700e.getActivity().runOnUiThread(new RunnableC3476a());
                        }
                    }

                    c(String str) {
                        this.f6707a = str;
                    }

                    @Override // io.dcloud.common.DHInterface.ISysEventListener
                    public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
                        Object[] objArr = (Object[]) obj;
                        int iIntValue = ((Integer) objArr[0]).intValue();
                        int iIntValue2 = ((Integer) objArr[1]).intValue();
                        if (sysEventType == ISysEventListener.SysEventType.onActivityResult && iIntValue == C2544a.f6728c) {
                            if (iIntValue2 == -1) {
                                ThreadPool.self().addThreadTask(new RunnableC3475a());
                            } else {
                                String json = DOMException.toJSON(11, "resultCode is wrong");
                                C2541a c2541a = C2541a.this;
                                Deprecated_JSUtil.execCallback(c2541a.f6696a, c2541a.f6697b, json, JSUtil.ERROR, true, false);
                            }
                            C2541a.this.f6700e.unregisterSysEventListener(this, sysEventType);
                        }
                        return false;
                    }
                }

                RunnableC3473a() {
                }

                /* JADX INFO: Access modifiers changed from: private */
                /* JADX INFO: renamed from: a */
                public static /* synthetic */ void m7118a(C2544a.a aVar, String str, IApp iApp, final IWebview iWebview, final String str2, final String str3) {
                    if (aVar.f6740h) {
                        CompressUtil.compressImage(str, str, false, iApp.getActivity());
                    }
                    iApp.getActivity().runOnUiThread(new Runnable() { // from class: io.dcloud.js.camera.CameraFeatureImpl$a$a$a$$ExternalSyntheticLambda1
                        @Override // java.lang.Runnable
                        public final void run() {
                            CameraFeatureImpl.C2541a.a.RunnableC3473a.m7117a(iWebview, str2, str3);
                        }
                    });
                }

                @Override // java.lang.Runnable
                public void run() {
                    String strConvert2RelPath;
                    String strM7132a;
                    DCFileUriData dCFileUriData = a.this.f6702a;
                    if (dCFileUriData.isReplace) {
                        if (DHFile.copyFile(dCFileUriData.fileReplacePath, dCFileUriData.filePath, true, false) != 1) {
                            C2541a.this.f6700e.getActivity().runOnUiThread(new RunnableC3474a());
                            return;
                        } else {
                            try {
                                DHFile.deleteFile(a.this.f6702a.fileReplacePath);
                            } catch (IOException e) {
                                e.printStackTrace();
                            }
                        }
                    }
                    a aVar = a.this;
                    C2541a c2541a = C2541a.this;
                    if (c2541a.f6699d.f6737e) {
                        strM7132a = C2545b.m7132a(aVar.f6702a.filePath);
                        if (TextUtils.isEmpty(strM7132a)) {
                            C2541a.this.f6700e.getActivity().runOnUiThread(new b());
                            return;
                        }
                        strConvert2RelPath = C2541a.this.f6700e.convert2RelPath(strM7132a);
                    } else {
                        strConvert2RelPath = c2541a.f6700e.convert2RelPath(aVar.f6702a.filePath);
                        strM7132a = a.this.f6702a.filePath;
                    }
                    final String str = strM7132a;
                    final String str2 = strConvert2RelPath;
                    JSONObject jSONObject = C2541a.this.f6699d.f6739g;
                    if (jSONObject == null || !jSONObject.has("width") || !C2541a.this.f6699d.f6739g.has("height")) {
                        a.this.f6702a.clear();
                        ThreadPool threadPoolSelf = ThreadPool.self();
                        C2541a c2541a2 = C2541a.this;
                        final C2544a.a aVar2 = c2541a2.f6699d;
                        final IApp iApp = c2541a2.f6700e;
                        final IWebview iWebview = c2541a2.f6696a;
                        final String str3 = c2541a2.f6697b;
                        threadPoolSelf.addThreadTask(new Runnable() { // from class: io.dcloud.js.camera.CameraFeatureImpl$a$a$a$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                CameraFeatureImpl.C2541a.a.RunnableC3473a.m7118a(aVar2, str, iApp, iWebview, str3, str2);
                            }
                        });
                        return;
                    }
                    Media media = new Media(a.this.f6702a.filePath, "", System.currentTimeMillis(), 1, 1L, -1001, new File(a.this.f6702a.filePath).getParent());
                    Intent intent = new Intent(C2541a.this.f6700e.getActivity(), (Class<?>) IMGEditActivity.class);
                    intent.putExtra("IMAGE_URI", Uri.parse(DeviceInfo.FILE_PROTOCOL + media.path));
                    intent.putExtra("IMAGE_MEDIA_ID", media.f4600id);
                    intent.putExtra("IMAGE_INDEX", 0);
                    intent.putExtra("IMAGE_CROP", C2541a.this.f6699d.f6739g.toString());
                    intent.putExtra("IMAGE_SAVE_PATH", media.path);
                    C2541a.this.f6700e.registerSysEventListener(new c(str2), ISysEventListener.SysEventType.onActivityResult);
                    a.this.f6702a.clear();
                    C2541a.this.f6700e.getActivity().startActivityForResult(intent, C2544a.f6728c);
                    C2541a.this.f6700e.getActivity().overridePendingTransition(0, 0);
                }

                /* JADX INFO: Access modifiers changed from: private */
                /* JADX INFO: renamed from: a */
                public static /* synthetic */ void m7117a(IWebview iWebview, String str, String str2) {
                    Deprecated_JSUtil.execCallback(iWebview, str, str2, JSUtil.f5263OK, false, false);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7115a(boolean z, String str) {
        if (z) {
            try {
                if (str.endsWith(".temp")) {
                    new File(str).delete();
                }
            } catch (Exception unused) {
            }
        }
    }
}
