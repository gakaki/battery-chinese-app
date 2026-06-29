package anetwork.channel.aidl;

import android.os.Parcel;
import android.os.Parcelable;
import anet.channel.util.ALog;
import anet.channel.util.ErrorConstant;
import anetwork.channel.Response;
import anetwork.channel.statist.StatisticData;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class NetworkResponse implements Parcelable, Response {
    public static final Parcelable.Creator<NetworkResponse> CREATOR = new c();
    int a;
    byte[] b;
    private String c;
    private Map<String, List<String>> d;
    private Throwable e;
    private StatisticData f;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public void setStatusCode(int i) {
        this.a = i;
        this.c = ErrorConstant.getErrMsg(i);
    }

    @Override // anetwork.channel.Response
    public byte[] getBytedata() {
        return this.b;
    }

    public void setBytedata(byte[] bArr) {
        this.b = bArr;
    }

    public void setConnHeadFields(Map<String, List<String>> map) {
        this.d = map;
    }

    @Override // anetwork.channel.Response
    public Map<String, List<String>> getConnHeadFields() {
        return this.d;
    }

    public void setDesc(String str) {
        this.c = str;
    }

    @Override // anetwork.channel.Response
    public String getDesc() {
        return this.c;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder("NetworkResponse [");
        sb.append("statusCode=");
        sb.append(this.a);
        sb.append(", desc=");
        sb.append(this.c);
        sb.append(", connHeadFields=");
        sb.append(this.d);
        sb.append(", bytedata=");
        sb.append(this.b != null ? new String(this.b) : "");
        sb.append(", error=");
        sb.append(this.e);
        sb.append(", statisticData=");
        sb.append(this.f);
        sb.append("]");
        return sb.toString();
    }

    public NetworkResponse() {
    }

    public NetworkResponse(int i) {
        this.a = i;
        this.c = ErrorConstant.getErrMsg(i);
    }

    @Override // anetwork.channel.Response
    public int getStatusCode() {
        return this.a;
    }

    @Override // anetwork.channel.Response
    public Throwable getError() {
        return this.e;
    }

    public void setError(Throwable th) {
        this.e = th;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.a);
        parcel.writeString(this.c);
        byte[] bArr = this.b;
        int length = bArr != null ? bArr.length : 0;
        parcel.writeInt(length);
        if (length > 0) {
            parcel.writeByteArray(this.b);
        }
        parcel.writeMap(this.d);
        StatisticData statisticData = this.f;
        if (statisticData != null) {
            parcel.writeSerializable(statisticData);
        }
    }

    public static NetworkResponse readFromParcel(Parcel parcel) {
        NetworkResponse networkResponse = new NetworkResponse();
        try {
            networkResponse.a = parcel.readInt();
            networkResponse.c = parcel.readString();
            int i = parcel.readInt();
            if (i > 0) {
                byte[] bArr = new byte[i];
                networkResponse.b = bArr;
                parcel.readByteArray(bArr);
            }
            networkResponse.d = parcel.readHashMap(NetworkResponse.class.getClassLoader());
            try {
                networkResponse.f = (StatisticData) parcel.readSerializable();
            } catch (Throwable unused) {
                ALog.i("anet.NetworkResponse", "[readFromParcel] source.readSerializable() error", null, new Object[0]);
            }
        } catch (Exception e) {
            ALog.w("anet.NetworkResponse", "[readFromParcel]", null, e, new Object[0]);
        }
        return networkResponse;
    }

    public void setStatisticData(StatisticData statisticData) {
        this.f = statisticData;
    }

    @Override // anetwork.channel.Response
    public StatisticData getStatisticData() {
        return this.f;
    }
}
