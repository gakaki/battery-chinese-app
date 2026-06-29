.class public Lc/t/m/g/e3;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/g3;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:J

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lc/t/m/g/g3$a;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget-object v0, Lc/t/m/g/e3$a;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const-string v1, "0000"

    const-wide/16 v2, 0x1388

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    const-string v4, "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDN3nnu9opv0d0vBC1S+imIfivpw0Hyntv05y7dr/JnSTcawxYiebZk/BR1alSopjI4kTpNcPo4GbZAGpMy+OUfPrpJIEUxk22x0suMLZ8l5vkLpwiAU91gEYZrRyNQsmZEN7ORtapFlhfrpxSBfbx/s1D7rTd5BbRMPXLdxL0FWQIDAQAB"

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    return-void

    .line 44
    :cond_0
    sget-object p1, Lc/t/m/g/d4;->k:Ljava/lang/String;

    iput-object p1, p0, Lc/t/m/g/e3;->a:Ljava/lang/String;

    const-string p1, "t_corsRsa_pub_key_ver"

    .line 45
    iput-object p1, p0, Lc/t/m/g/e3;->b:Ljava/lang/String;

    const-string p1, "t_corsRsa_pub_key_64"

    .line 46
    iput-object p1, p0, Lc/t/m/g/e3;->c:Ljava/lang/String;

    const-string p1, "t_corsRsa_key_update_time"

    .line 47
    iput-object p1, p0, Lc/t/m/g/e3;->d:Ljava/lang/String;

    .line 48
    iput-wide v2, p0, Lc/t/m/g/e3;->e:J

    const-string p1, "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDrriJ+Bf2olQS5xhU+Uouzyi4dawVe8QJ0w82DlHr/wk1pqMbQEu3O70yd3A/cBSukhuL9r5u3rUL/zmT7N5l70nxy2gyMyIyyd6efx8HtUmuxFukkFfMHTVdnC4tdT+AwayUIxyPxY91GQJ/u1t8bvFDqNyxiX+Puiud2tzOy7QIDAQAB"

    .line 49
    iput-object p1, p0, Lc/t/m/g/e3;->f:Ljava/lang/String;

    .line 50
    iput-object v1, p0, Lc/t/m/g/e3;->g:Ljava/lang/String;

    return-void

    .line 51
    :cond_1
    sget-object p1, Lc/t/m/g/d4;->j:Ljava/lang/String;

    iput-object p1, p0, Lc/t/m/g/e3;->a:Ljava/lang/String;

    const-string p1, "t_mointor_pub_key_ver"

    .line 52
    iput-object p1, p0, Lc/t/m/g/e3;->b:Ljava/lang/String;

    const-string p1, "t_mointor_pub_key_64"

    .line 53
    iput-object p1, p0, Lc/t/m/g/e3;->c:Ljava/lang/String;

    const-string p1, "t_mointer_key_update_time"

    .line 54
    iput-object p1, p0, Lc/t/m/g/e3;->d:Ljava/lang/String;

    .line 55
    iput-wide v2, p0, Lc/t/m/g/e3;->e:J

    const-string p1, "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDLCSnM2rZ/Zm/LnTTdDaMkxg7xjTJmn09Dl1Sf0z9l4CrGCsuC5y+6ByK6pYMGB8ia80WlJpvNP8qSgY+EkaZ5axhn+H6YEUua1T0ZR4CYcUKJIXyLypszLJJ3kHur9T0gU4HRctaAqOaTC9xKvT/3BUZBUNVXQk/CY7L8nCtJ4wIDAQAB"

    .line 56
    iput-object p1, p0, Lc/t/m/g/e3;->f:Ljava/lang/String;

    .line 57
    iput-object v1, p0, Lc/t/m/g/e3;->g:Ljava/lang/String;

    return-void

    .line 58
    :cond_2
    sget-object p1, Lc/t/m/g/d4;->g:Ljava/lang/String;

    iput-object p1, p0, Lc/t/m/g/e3;->a:Ljava/lang/String;

    const-string p1, "t_req_formal_pub_key_ver"

    .line 59
    iput-object p1, p0, Lc/t/m/g/e3;->b:Ljava/lang/String;

    const-string p1, "t_req_formal_pub_key_64"

    .line 60
    iput-object p1, p0, Lc/t/m/g/e3;->c:Ljava/lang/String;

    const-string p1, "t_req_formal_key_update_time"

    .line 61
    iput-object p1, p0, Lc/t/m/g/e3;->d:Ljava/lang/String;

    .line 62
    iput-wide v2, p0, Lc/t/m/g/e3;->e:J

    .line 63
    iput-object v4, p0, Lc/t/m/g/e3;->f:Ljava/lang/String;

    .line 64
    iput-object v1, p0, Lc/t/m/g/e3;->g:Ljava/lang/String;

    return-void

    .line 65
    :cond_3
    sget-object p1, Lc/t/m/g/d4;->i:Ljava/lang/String;

    iput-object p1, p0, Lc/t/m/g/e3;->a:Ljava/lang/String;

    const-string p1, "t_req_pre_pub_key_ver"

    .line 66
    iput-object p1, p0, Lc/t/m/g/e3;->b:Ljava/lang/String;

    const-string p1, "t_req_pre_pub_key_64"

    .line 67
    iput-object p1, p0, Lc/t/m/g/e3;->c:Ljava/lang/String;

    const-string p1, "t_req_pre_key_update_time"

    .line 68
    iput-object p1, p0, Lc/t/m/g/e3;->d:Ljava/lang/String;

    .line 69
    iput-wide v2, p0, Lc/t/m/g/e3;->e:J

    .line 70
    iput-object v4, p0, Lc/t/m/g/e3;->f:Ljava/lang/String;

    .line 71
    iput-object v1, p0, Lc/t/m/g/e3;->g:Ljava/lang/String;

    return-void

    .line 72
    :cond_4
    sget-object p1, Lc/t/m/g/d4;->c:Ljava/lang/String;

    iput-object p1, p0, Lc/t/m/g/e3;->a:Ljava/lang/String;

    const-string p1, "loc_comm_rsa_pub_key_ver"

    .line 73
    iput-object p1, p0, Lc/t/m/g/e3;->b:Ljava/lang/String;

    const-string p1, "loc_comm_rsa_pub_key_64"

    .line 74
    iput-object p1, p0, Lc/t/m/g/e3;->c:Ljava/lang/String;

    const-string p1, "loc_comm_rsa_key_update_time"

    .line 75
    iput-object p1, p0, Lc/t/m/g/e3;->d:Ljava/lang/String;

    .line 76
    iput-wide v2, p0, Lc/t/m/g/e3;->e:J

    const-string p1, "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDMi0gKCzapHg05OXTOlWf9sT20tJJ8C+h41HJZI+nGU2h4sdirRTUB7wdwRR1w604QZJmn55p4S9xBRVCZWIXX2kWmekr90vvvpQow55PYk1JyGXKz7a+yzQxmyEIsD4mtw+M7G76YQrgrjD42EcGH453xTUTdJGwjrn/eCJng6QIDAQAB"

    .line 77
    iput-object p1, p0, Lc/t/m/g/e3;->f:Ljava/lang/String;

    .line 78
    iput-object v1, p0, Lc/t/m/g/e3;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/e3;->b:Ljava/lang/String;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/e3;->c:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/e3;->d:Ljava/lang/String;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/e3;->f:Ljava/lang/String;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/e3;->g:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/e3;->a:Ljava/lang/String;

    return-object v0
.end method

.method public g()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/e3;->e:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CommEncryptConfig{urlUpdateRsaPublicKey=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/e3;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', SP_KEY_VERSION=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/t/m/g/e3;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', SP_KEY_BASE64=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/t/m/g/e3;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', SP_KEY_UPDATE_TIME=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/t/m/g/e3;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', requestPubKeyDelayTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/t/m/g/e3;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", defaultPublicKey=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/t/m/g/e3;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', defaultPublicKeyVersion=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/t/m/g/e3;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
