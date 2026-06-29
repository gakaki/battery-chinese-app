package io.dcloud.feature.audio.recorder;

import com.tencent.map.geolocation.TencentLocationRequest;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.audio.AudioRecorderMgr;
import org.json.JSONObject;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class RecordOption {
    public boolean isRateDeft;
    public String mFileName;
    public String mFormat;
    public int mSamplingRate;
    public IWebview mWebview;

    public RecordOption(IWebview iWebview, JSONObject jSONObject) {
        this.isRateDeft = false;
        this.mWebview = iWebview;
        String string = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_SAMPLERATE);
        String string2 = JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_FORMAT);
        this.mFormat = string2;
        if (PdrUtil.isEmpty(string2)) {
            this.mFormat = "amr";
        }
        int i = AudioRecorderMgr.isPause(this.mFormat) ? 44100 : TencentLocationRequest.ONLY_GPS_TIME_OUT;
        if (PdrUtil.isEmpty(string)) {
            this.isRateDeft = true;
            this.mSamplingRate = i;
        } else {
            this.isRateDeft = false;
            this.mSamplingRate = PdrUtil.parseInt(JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_SAMPLERATE), i);
        }
        this.mFileName = this.mWebview.obtainFrameView().obtainApp().convert2AbsFullPath(this.mWebview.obtainFullUrl(), PdrUtil.getDefaultPrivateDocPath(JSONUtil.getString(jSONObject, AbsoluteConst.JSON_KEY_FILENAME), this.mFormat));
    }
}
