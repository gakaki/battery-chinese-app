package io.dcloud.feature.audio;

import android.media.AudioManager;
import android.text.TextUtils;
import com.taobao.weex.common.Constants;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.feature.audio.recorder.RecordOption;
import java.util.ArrayList;
import java.util.HashMap;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class AudioFeatureImpl implements IFeature, MessageHandler.IMessages {
    static final String TAG = "AudioFeatureImpl";
    HashMap<String, ArrayList> mAppsAudioObj = null;

    private Object findAppObj(String str, String str2) {
        ArrayList appObjList = getAppObjList(str);
        if (!appObjList.isEmpty()) {
            for (Object obj : appObjList) {
                if ((obj instanceof AbsAudio) && ((AbsAudio) obj).mUuid.equals(str2)) {
                    return obj;
                }
            }
        }
        return null;
    }

    private ArrayList getAppObjList(String str) {
        ArrayList arrayList = this.mAppsAudioObj.get(str);
        if (arrayList != null) {
            return arrayList;
        }
        ArrayList arrayList2 = new ArrayList(2);
        this.mAppsAudioObj.put(str, arrayList2);
        return arrayList2;
    }

    private void putAppObjList(String str, Object obj) {
        getAppObjList(str).add(obj);
    }

    private void removeAppObjFromList(String str, Object obj) {
        ArrayList appObjList = getAppObjList(str);
        if (appObjList != null) {
            appObjList.remove(obj);
        }
    }

    private void setCanPlay(String str, String str2, boolean z) {
        for (Object obj : getAppObjList(str)) {
            if (obj instanceof AudioPlayer) {
                AudioPlayer audioPlayer = (AudioPlayer) obj;
                if (!audioPlayer.mUuid.equals(str2) && !z) {
                    audioPlayer.pause();
                }
                audioPlayer.setCanMix(z);
            }
        }
    }

    private void setSpeakerphoneOn(AudioManager audioManager, boolean z) {
        if (z) {
            audioManager.setSpeakerphoneOn(true);
            audioManager.setMode(1);
        } else {
            audioManager.setSpeakerphoneOn(false);
            audioManager.setRouting(0, 1, -1);
            audioManager.setMode(3);
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:6:0x0044  */
    @Override // io.dcloud.common.DHInterface.IFeature
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String execute(IWebview iWebview, String str, String[] strArr) {
        JSONArray jSONArrayCreateJSONArray;
        String strObtainAppId = iWebview.obtainFrameView().obtainApp().obtainAppId();
        Logger.m5244d(TAG, "execute pJsArgs[0]=" + strArr[0]);
        if (!"AudioSyncExecMethod".equals(str)) {
            MessageHandler.sendMessage(this, new Object[]{iWebview, str, strArr});
            return null;
        }
        String str2 = strArr[0];
        jSONArrayCreateJSONArray = JSONUtil.createJSONArray(strArr[1]);
        str2.hashCode();
        str2.hashCode();
        switch (str2) {
            case "getStyles":
                break;
            case "CreatePlayer":
                String string = JSONUtil.getString(jSONArrayCreateJSONArray, 0);
                AudioPlayer audioPlayerCreateAudioPlayer = AudioPlayer.createAudioPlayer(JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 1), iWebview);
                audioPlayerCreateAudioPlayer.mUuid = string;
                putAppObjList(iWebview.obtainFrameView().obtainApp().obtainAppId(), audioPlayerCreateAudioPlayer);
                break;
        }
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.mAppsAudioObj = new HashMap<>(2);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0164  */
    @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void execute(Object obj) {
        AudioPlayer audioPlayer;
        byte b;
        Object[] objArr = (Object[]) obj;
        IWebview iWebview = (IWebview) objArr[0];
        String strValueOf = String.valueOf(objArr[1]);
        String[] strArr = (String[]) objArr[2];
        IApp iAppObtainApp = iWebview.obtainFrameView().obtainApp();
        String strObtainAppId = iAppObtainApp.obtainAppId();
        String str = strArr[0];
        JSONArray jSONArrayCreateJSONArray = JSONUtil.createJSONArray(strArr[1]);
        String string = JSONUtil.getString(jSONArrayCreateJSONArray, 0);
        if ("RecorderExecMethod".equals(strValueOf)) {
            AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Audio-" + strValueOf);
            try {
                if ("record".equals(str)) {
                    String string2 = JSONUtil.getString(jSONArrayCreateJSONArray, 1);
                    RecordOption recordOption = new RecordOption(iWebview, JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 2));
                    if (JSUtil.checkOperateDirErrorAndCallback(iWebview, string2, recordOption.mFileName)) {
                    }
                    AudioRecorderMgr audioRecorderMgrStartRecorder = AudioRecorderMgr.startRecorder(recordOption, string2);
                    audioRecorderMgrStartRecorder.mUuid = string;
                    putAppObjList(strObtainAppId, audioRecorderMgrStartRecorder);
                } else if ("pause".equals(str)) {
                    ((AudioRecorderMgr) findAppObj(strObtainAppId, string)).pause();
                } else if (Constants.Value.STOP.equals(str)) {
                    AudioRecorderMgr audioRecorderMgr = (AudioRecorderMgr) findAppObj(strObtainAppId, string);
                    audioRecorderMgr.stop();
                    audioRecorderMgr.successCallback();
                    removeAppObjFromList(strObtainAppId, audioRecorderMgr);
                } else if (AbsoluteConst.EVENTS_RESUME.equals(str)) {
                    ((AudioRecorderMgr) findAppObj(strObtainAppId, string)).resume();
                }
                return;
            } catch (Exception e) {
                e.printStackTrace();
                Logger.m5246e("RecorderExecMethod _methodName=" + str + "; e =" + e);
                return;
            }
        }
        if ("AudioExecMethod".equals(strValueOf)) {
            AudioPlayer audioPlayer2 = null;
            try {
                audioPlayer = (AudioPlayer) findAppObj(strObtainAppId, string);
            } catch (Exception e2) {
                e = e2;
            }
            try {
                switch (str.hashCode()) {
                    case -934426579:
                        b = !str.equals(AbsoluteConst.EVENTS_RESUME) ? (byte) -1 : (byte) 2;
                        break;
                    case -906224877:
                        if (str.equals("seekTo")) {
                            b = 5;
                            break;
                        }
                        break;
                    case -625809843:
                        if (str.equals("addEventListener")) {
                            b = 7;
                            break;
                        }
                        break;
                    case -541487286:
                        if (str.equals("removeEventListener")) {
                            b = 8;
                            break;
                        }
                        break;
                    case -388163342:
                        if (str.equals("setSessionCategory")) {
                            b = 10;
                            break;
                        }
                        break;
                    case 3443508:
                        if (str.equals(Constants.Value.PLAY)) {
                            b = 0;
                            break;
                        }
                        break;
                    case 3540994:
                        if (str.equals(Constants.Value.STOP)) {
                            b = 3;
                            break;
                        }
                        break;
                    case 94756344:
                        if (str.equals(AbsoluteConst.EVENTS_CLOSE)) {
                            b = 4;
                            break;
                        }
                        break;
                    case 106440182:
                        if (str.equals("pause")) {
                            b = 1;
                            break;
                        }
                        break;
                    case 589623268:
                        if (str.equals("setStyles")) {
                            b = 9;
                            break;
                        }
                        break;
                    case 1355420059:
                        if (str.equals("playbackRate")) {
                            b = 11;
                            break;
                        }
                        break;
                    case 1403417351:
                        if (str.equals("setRoute")) {
                            b = 6;
                            break;
                        }
                        break;
                    default:
                        break;
                }
                try {
                    switch (b) {
                        case 0:
                            setCanPlay(strObtainAppId, string, audioPlayer.isCanMix());
                            audioPlayer.mFunId = JSONUtil.getString(jSONArrayCreateJSONArray, 1);
                            audioPlayer.play();
                            break;
                        case 1:
                            audioPlayer.pause();
                            break;
                        case 2:
                            setCanPlay(strObtainAppId, string, audioPlayer.isCanMix());
                            if (BaseInfo.isUniAppAppid(iAppObtainApp)) {
                                audioPlayer.mFunId = "";
                                audioPlayer.play();
                            } else {
                                audioPlayer.resume();
                            }
                            break;
                        case 3:
                            audioPlayer.stop();
                            break;
                        case 4:
                            audioPlayer.destory();
                            removeAppObjFromList(strObtainAppId, audioPlayer);
                            break;
                        case 5:
                            try {
                                int i = Integer.parseInt(JSONUtil.getString(jSONArrayCreateJSONArray, 1));
                                if (i >= 0) {
                                    audioPlayer.seekTo(i * 1000);
                                }
                            } catch (Exception unused) {
                                int i2 = (int) (Double.parseDouble(JSONUtil.getString(jSONArrayCreateJSONArray, 1)) * 1000.0d);
                                if (i2 >= 0) {
                                    audioPlayer.seekTo(i2);
                                }
                            }
                            break;
                        case 6:
                            AudioManager audioManager = (AudioManager) iWebview.getContext().getSystemService("audio");
                            if (Integer.parseInt(jSONArrayCreateJSONArray.optString(1)) == 1) {
                                setSpeakerphoneOn(audioManager, false);
                            } else {
                                setSpeakerphoneOn(audioManager, true);
                            }
                            break;
                        case 7:
                            audioPlayer.addEventListener(jSONArrayCreateJSONArray.optString(1), jSONArrayCreateJSONArray.optString(2));
                            break;
                        case 8:
                            audioPlayer.removeEventListener(jSONArrayCreateJSONArray.optString(1));
                            break;
                        case 9:
                            audioPlayer.setStyle(jSONArrayCreateJSONArray.optJSONObject(1));
                            break;
                        case 10:
                            audioPlayer.setSessionCategory(jSONArrayCreateJSONArray.length() > 1 ? JSONUtil.getString(jSONArrayCreateJSONArray, 1) : null);
                            break;
                        case 11:
                            if (jSONArrayCreateJSONArray.length() > 1) {
                                String string3 = JSONUtil.getString(jSONArrayCreateJSONArray, 1);
                                if (!TextUtils.isEmpty(string3)) {
                                    float f = Float.parseFloat(string3);
                                    if (f > 0.0f) {
                                        audioPlayer.playbackRate(f);
                                    }
                                }
                            }
                            break;
                    }
                } catch (Exception unused2) {
                }
            } catch (Exception e3) {
                e = e3;
                audioPlayer2 = audioPlayer;
                e.printStackTrace();
                if (audioPlayer2 != null) {
                    String str2 = DOMException.MSG_PARAMETER_ERROR;
                    audioPlayer2.failCallback(-1, str2);
                    audioPlayer2.execEvents("onError", DOMException.toJSON(-1, str2));
                }
            }
        }
    }
}
