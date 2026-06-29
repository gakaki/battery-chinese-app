package io.dcloud.feature.weex.config;

import com.taobao.weex.p023el.parse.Operators;
import java.util.Arrays;
import java.util.Objects;

/* JADX INFO: loaded from: classes2.dex */
public class AndroidTlsConfig {

    /* JADX INFO: renamed from: ca */
    private String[] f6251ca;
    private String keystore;
    private String storePass;

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        AndroidTlsConfig androidTlsConfig = (AndroidTlsConfig) obj;
        return this.keystore.equals(androidTlsConfig.keystore) && this.storePass.equals(androidTlsConfig.storePass) && Arrays.toString(this.f6251ca).equals(Arrays.toString(androidTlsConfig.f6251ca));
    }

    public String[] getCa() {
        return this.f6251ca;
    }

    public String getKeystore() {
        return this.keystore;
    }

    public String getStorePass() {
        return this.storePass;
    }

    public int hashCode() {
        return (Objects.hash(this.keystore, this.storePass, Arrays.toString(this.f6251ca)) * 31) + Arrays.hashCode(this.f6251ca);
    }

    public void setCa(String[] strArr) {
        if (strArr == null) {
            strArr = new String[0];
        }
        this.f6251ca = strArr;
    }

    public void setKeystore(String str) {
        if (str == null) {
            str = "";
        }
        this.keystore = str;
    }

    public void setStorePass(String str) {
        if (str == null) {
            str = "";
        }
        this.storePass = str;
    }

    public String toString() {
        return "AndroidTlsConfig{keystore='" + this.keystore + "', storePass='" + this.storePass + "', ca=" + Arrays.toString(this.f6251ca) + Operators.BLOCK_END;
    }
}
