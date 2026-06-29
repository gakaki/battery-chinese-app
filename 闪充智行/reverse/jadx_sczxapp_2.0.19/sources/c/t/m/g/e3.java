package c.t.m.g;

import c.t.m.g.g3;
import io.dcloud.WebAppActivity;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class e3 implements g3 {
    public String a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f102c;
    public String d;
    public long e;
    public String f;
    public String g;

    /* JADX INFO: compiled from: TML */
    public static /* synthetic */ class a {
        public static final /* synthetic */ int[] a;

        static {
            int[] iArr = new int[g3.a.values().length];
            a = iArr;
            try {
                iArr[g3.a.CORELOG.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                a[g3.a.PRELOCREQ.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                a[g3.a.FORMALLOCREQ.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                a[g3.a.MONTIOR.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                a[g3.a.CORSSDK.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    public e3(g3.a aVar) {
        int i = a.a[aVar.ordinal()];
        if (i == 1) {
            this.a = d4.f98c;
            this.b = "loc_comm_rsa_pub_key_ver";
            this.f102c = "loc_comm_rsa_pub_key_64";
            this.d = "loc_comm_rsa_key_update_time";
            this.e = WebAppActivity.SPLASH_SECOND;
            this.f = "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDMi0gKCzapHg05OXTOlWf9sT20tJJ8C+h41HJZI+nGU2h4sdirRTUB7wdwRR1w604QZJmn55p4S9xBRVCZWIXX2kWmekr90vvvpQow55PYk1JyGXKz7a+yzQxmyEIsD4mtw+M7G76YQrgrjD42EcGH453xTUTdJGwjrn/eCJng6QIDAQAB";
            this.g = "0000";
            return;
        }
        if (i == 2) {
            this.a = d4.i;
            this.b = "t_req_pre_pub_key_ver";
            this.f102c = "t_req_pre_pub_key_64";
            this.d = "t_req_pre_key_update_time";
            this.e = WebAppActivity.SPLASH_SECOND;
            this.f = "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDN3nnu9opv0d0vBC1S+imIfivpw0Hyntv05y7dr/JnSTcawxYiebZk/BR1alSopjI4kTpNcPo4GbZAGpMy+OUfPrpJIEUxk22x0suMLZ8l5vkLpwiAU91gEYZrRyNQsmZEN7ORtapFlhfrpxSBfbx/s1D7rTd5BbRMPXLdxL0FWQIDAQAB";
            this.g = "0000";
            return;
        }
        if (i == 3) {
            this.a = d4.g;
            this.b = "t_req_formal_pub_key_ver";
            this.f102c = "t_req_formal_pub_key_64";
            this.d = "t_req_formal_key_update_time";
            this.e = WebAppActivity.SPLASH_SECOND;
            this.f = "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDN3nnu9opv0d0vBC1S+imIfivpw0Hyntv05y7dr/JnSTcawxYiebZk/BR1alSopjI4kTpNcPo4GbZAGpMy+OUfPrpJIEUxk22x0suMLZ8l5vkLpwiAU91gEYZrRyNQsmZEN7ORtapFlhfrpxSBfbx/s1D7rTd5BbRMPXLdxL0FWQIDAQAB";
            this.g = "0000";
            return;
        }
        if (i == 4) {
            this.a = d4.j;
            this.b = "t_mointor_pub_key_ver";
            this.f102c = "t_mointor_pub_key_64";
            this.d = "t_mointer_key_update_time";
            this.e = WebAppActivity.SPLASH_SECOND;
            this.f = "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDLCSnM2rZ/Zm/LnTTdDaMkxg7xjTJmn09Dl1Sf0z9l4CrGCsuC5y+6ByK6pYMGB8ia80WlJpvNP8qSgY+EkaZ5axhn+H6YEUua1T0ZR4CYcUKJIXyLypszLJJ3kHur9T0gU4HRctaAqOaTC9xKvT/3BUZBUNVXQk/CY7L8nCtJ4wIDAQAB";
            this.g = "0000";
            return;
        }
        if (i != 5) {
            return;
        }
        this.a = d4.k;
        this.b = "t_corsRsa_pub_key_ver";
        this.f102c = "t_corsRsa_pub_key_64";
        this.d = "t_corsRsa_key_update_time";
        this.e = WebAppActivity.SPLASH_SECOND;
        this.f = "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDrriJ+Bf2olQS5xhU+Uouzyi4dawVe8QJ0w82DlHr/wk1pqMbQEu3O70yd3A/cBSukhuL9r5u3rUL/zmT7N5l70nxy2gyMyIyyd6efx8HtUmuxFukkFfMHTVdnC4tdT+AwayUIxyPxY91GQJ/u1t8bvFDqNyxiX+Puiud2tzOy7QIDAQAB";
        this.g = "0000";
    }

    @Override // c.t.m.g.g3
    public String a() {
        return this.b;
    }

    @Override // c.t.m.g.g3
    public String b() {
        return this.f102c;
    }

    @Override // c.t.m.g.g3
    public String c() {
        return this.d;
    }

    @Override // c.t.m.g.g3
    public String d() {
        return this.f;
    }

    @Override // c.t.m.g.g3
    public String e() {
        return this.g;
    }

    @Override // c.t.m.g.g3
    public String f() {
        return this.a;
    }

    @Override // c.t.m.g.g3
    public long g() {
        return this.e;
    }

    public String toString() {
        return "CommEncryptConfig{urlUpdateRsaPublicKey='" + this.a + "', SP_KEY_VERSION='" + this.b + "', SP_KEY_BASE64='" + this.f102c + "', SP_KEY_UPDATE_TIME='" + this.d + "', requestPubKeyDelayTime=" + this.e + ", defaultPublicKey='" + this.f + "', defaultPublicKeyVersion='" + this.g + "'}";
    }
}
