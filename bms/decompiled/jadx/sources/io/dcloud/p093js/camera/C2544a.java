package io.dcloud.p093js.camera;

import android.hardware.Camera;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.js.camera.a */
/* JADX INFO: loaded from: classes2.dex */
class C2544a {

    /* JADX INFO: renamed from: a */
    protected static int f6726a = 501;

    /* JADX INFO: renamed from: b */
    protected static int f6727b = 502;

    /* JADX INFO: renamed from: c */
    protected static int f6728c = 5011;

    /* JADX INFO: renamed from: d */
    List<Camera.Size> f6729d = null;

    /* JADX INFO: renamed from: e */
    List<Integer> f6730e = null;

    /* JADX INFO: renamed from: f */
    List<Camera.Size> f6731f = null;

    /* JADX INFO: renamed from: g */
    int f6732g;

    /* JADX INFO: renamed from: io.dcloud.js.camera.a$a */
    static class a {

        /* JADX INFO: renamed from: a */
        String f6733a;

        /* JADX INFO: renamed from: b */
        String f6734b;

        /* JADX INFO: renamed from: c */
        String f6735c;

        /* JADX INFO: renamed from: d */
        int f6736d;

        /* JADX INFO: renamed from: e */
        boolean f6737e = true;

        /* JADX INFO: renamed from: f */
        int f6738f = 0;

        /* JADX INFO: renamed from: g */
        JSONObject f6739g = null;

        /* JADX INFO: renamed from: h */
        boolean f6740h = false;

        a() {
        }

        /* JADX INFO: renamed from: a */
        public String m7127a() {
            return this.f6733a;
        }

        /* JADX INFO: renamed from: b */
        public int m7128b() {
            return this.f6738f;
        }
    }

    C2544a(int i) {
        this.f6732g = i;
    }

    /* JADX INFO: renamed from: e */
    private String m7124e() {
        List<Camera.Size> list = this.f6729d;
        return (list == null || DeviceInfo.sDeviceSdkVer < 11) ? "[]" : m7121b(list);
    }

    /* JADX INFO: renamed from: a */
    protected String m7125a() {
        String[] strArrM7123d = m7123d();
        return StringUtil.format("(function(){return{supportedImageResolutions : %s,supportedVideoResolutions : %s,supportedImageFormats : %s,supportedVideoFormats : %s};})();", m7122c(), m7124e(), strArrM7123d[0], strArrM7123d[1]);
    }

    /* JADX INFO: renamed from: b */
    public void m7126b() {
        Camera cameraOpen;
        try {
            if (this.f6732g != 2 || DeviceInfo.sDeviceSdkVer < 9) {
                cameraOpen = null;
            } else {
                for (int i = 0; i < Camera.getNumberOfCameras(); i++) {
                    Camera.CameraInfo cameraInfo = new Camera.CameraInfo();
                    Camera.getCameraInfo(i, cameraInfo);
                    if (cameraInfo.facing == 1) {
                        cameraOpen = Camera.open(i);
                        break;
                    }
                }
                cameraOpen = null;
            }
            if (cameraOpen == null) {
                cameraOpen = Camera.open();
            }
            if (DeviceInfo.sDeviceSdkVer >= 11) {
                this.f6729d = cameraOpen.getParameters().getSupportedVideoSizes();
            }
            this.f6731f = cameraOpen.getParameters().getSupportedPictureSizes();
            if (DeviceInfo.sDeviceSdkVer >= 8) {
                this.f6730e = cameraOpen.getParameters().getSupportedPictureFormats();
            }
            cameraOpen.release();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    private String m7122c() {
        List<Camera.Size> list = this.f6731f;
        return list != null ? m7121b(list) : "[]";
    }

    /* JADX INFO: renamed from: d */
    private String[] m7123d() {
        List<Integer> list = this.f6730e;
        String[] strArrM7120a = list != null ? m7120a(list) : null;
        return strArrM7120a == null ? new String[]{"['jpg']", "['mp4']"} : strArrM7120a;
    }

    /* JADX INFO: renamed from: a */
    private String[] m7120a(List<Integer> list) {
        return new String[]{"['jpg']", "['mp4']"};
    }

    /* JADX INFO: renamed from: a */
    static a m7119a(String str, boolean z) {
        JSONObject jSONObject;
        a aVar = new a();
        if (str != null) {
            try {
                jSONObject = new JSONObject(str);
            } catch (JSONException unused) {
                jSONObject = null;
            }
            aVar.f6734b = JSONUtil.getString(jSONObject, "resolution");
            String string = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_FILENAME);
            JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_FORMAT);
            String str2 = z ? "jpg" : "mp4";
            aVar.f6735c = str2;
            aVar.f6733a = PdrUtil.getDefaultPrivateDocPath(string, str2);
            aVar.f6736d = JSONUtil.getInt(jSONObject, "index");
            if (jSONObject != null && jSONObject.has("optimize")) {
                aVar.f6737e = JSONUtil.getBoolean(jSONObject, "optimize");
            }
            if (jSONObject != null && jSONObject.has("videoMaximumDuration")) {
                aVar.f6738f = JSONUtil.getInt(jSONObject, "videoMaximumDuration");
            }
            if (jSONObject != null && jSONObject.has("crop")) {
                aVar.f6739g = jSONObject.optJSONObject("crop");
            }
            if (!z) {
                if (jSONObject != null && jSONObject.has("videoCompress")) {
                    aVar.f6740h = jSONObject.optBoolean("videoCompress", false);
                }
            } else if (jSONObject != null && jSONObject.has("sizeType")) {
                String strOptString = jSONObject.optString("sizeType");
                if (strOptString.contains(Constants.Value.ORIGINAL) && strOptString.contains("compressed")) {
                    aVar.f6740h = true;
                } else {
                    aVar.f6740h = !strOptString.contains(Constants.Value.ORIGINAL);
                }
            }
        }
        return aVar;
    }

    /* JADX INFO: renamed from: b */
    private String m7121b(List<Camera.Size> list) {
        int size = list.size();
        if (size <= 1) {
            return "[]";
        }
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        for (int i = 0; i < size; i++) {
            stringBuffer.append("'" + list.get(i).width + "*" + list.get(i).height + "'");
            if (i != size - 1) {
                stringBuffer.append(",");
            }
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        return stringBuffer.toString();
    }
}
