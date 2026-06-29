.class public Lc/t/m/g/v7;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lcom/tencent/map/geolocation/TencentLocation;
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/v7$b;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/tencent/map/geolocation/TencentLocation;",
            ">;"
        }
    .end annotation
.end field

.field public static final q:Lc/t/m/g/v7;


# instance fields
.field public a:Lc/t/m/g/s7;

.field public b:Lc/t/m/g/r7;

.field public c:I

.field public d:I

.field public e:Ljava/lang/String;

.field public f:I

.field public g:Lc/t/m/g/q7;

.field public final h:Landroid/os/Bundle;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Landroid/location/Location;

.field public final l:J

.field public m:J

.field public n:J

.field public o:I

.field public p:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lc/t/m/g/v7$a;

    invoke-direct {v0}, Lc/t/m/g/v7$a;-><init>()V

    sput-object v0, Lc/t/m/g/v7;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 79
    new-instance v0, Lc/t/m/g/v7;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lc/t/m/g/v7;-><init>(I)V

    sput-object v0, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Landroid/os/Bundle;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    const-string v0, "network"

    .line 6
    iput-object v0, p0, Lc/t/m/g/v7;->i:Ljava/lang/String;

    const-string v0, "wifi"

    .line 7
    iput-object v0, p0, Lc/t/m/g/v7;->j:Ljava/lang/String;

    .line 23
    iput p1, p0, Lc/t/m/g/v7;->c:I

    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/v7;->l:J

    .line 25
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/v7;->m:J

    return-void
.end method

.method public synthetic constructor <init>(ILc/t/m/g/v7$a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lc/t/m/g/v7;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "icontrol"

    const-string v1, "TxLocation"

    const-string v2, "TxLocation control:"

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v3, Landroid/os/Bundle;

    const/16 v4, 0x9

    invoke-direct {v3, v4}, Landroid/os/Bundle;-><init>(I)V

    iput-object v3, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    const-string v3, "network"

    .line 29
    iput-object v3, p0, Lc/t/m/g/v7;->i:Ljava/lang/String;

    const-string v3, "wifi"

    .line 30
    iput-object v3, p0, Lc/t/m/g/v7;->j:Ljava/lang/String;

    .line 138
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lc/t/m/g/v7;->l:J

    .line 139
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lc/t/m/g/v7;->m:J

    .line 140
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "location"

    .line 142
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 143
    new-instance v4, Lc/t/m/g/s7;

    invoke-direct {v4, p1}, Lc/t/m/g/s7;-><init>(Lorg/json/JSONObject;)V

    iput-object v4, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    :try_start_0
    const-string p1, "indoorinfo"

    .line 149
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 150
    new-instance v4, Lc/t/m/g/r7;

    invoke-direct {v4, p1}, Lc/t/m/g/r7;-><init>(Lorg/json/JSONObject;)V

    iput-object v4, p0, Lc/t/m/g/v7;->b:Lc/t/m/g/r7;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const-string p1, "bearing"

    .line 154
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/v7;->e:Ljava/lang/String;

    const-string p1, "fackgps"

    const/4 v4, 0x0

    .line 155
    invoke-virtual {v3, p1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lc/t/m/g/v7;->d:I

    .line 156
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string p1, "timestamp"

    invoke-virtual {v3, p1, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, p0, Lc/t/m/g/v7;->n:J

    .line 157
    iput-wide v5, p0, Lc/t/m/g/v7;->m:J

    .line 159
    :try_start_1
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 160
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 161
    iget-object v5, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    const-string v6, ","

    invoke-virtual {p1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    aget-object v4, v6, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v5, v0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 162
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 165
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "parse icontrol failed"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    const-string p1, "details"

    .line 169
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 172
    :try_start_2
    new-instance v0, Lc/t/m/g/q7;

    invoke-direct {v0, p1}, Lc/t/m/g/q7;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 174
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "details object not found"

    invoke-static {v1, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 175
    :cond_1
    throw p1

    :cond_2
    const-string p1, "addrdesp"

    .line 178
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 179
    const-string v0, "detail"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 181
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 188
    new-instance v0, Lc/t/m/g/q7;

    invoke-direct {v0, p1}, Lc/t/m/g/q7;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    .line 192
    :cond_3
    :goto_1
    iget-object p1, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    if-eqz p1, :cond_4

    .line 193
    iget-object v0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    iget-object p1, p1, Lc/t/m/g/u7;->m:Landroid/os/Bundle;

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_4
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lc/t/m/g/v7$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 2
    invoke-direct {p0, p1}, Lc/t/m/g/v7;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/v7;J)J
    .locals 0

    .line 6
    iput-wide p1, p0, Lc/t/m/g/v7;->m:J

    return-wide p1
.end method

.method public static synthetic a(Lc/t/m/g/v7;)Landroid/os/Bundle;
    .locals 0

    .line 7
    iget-object p0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/v7;Lc/t/m/g/q7;)Lc/t/m/g/q7;
    .locals 0

    .line 5
    iput-object p1, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/v7;Lc/t/m/g/s7;)Lc/t/m/g/s7;
    .locals 0

    .line 4
    iput-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/v7;I)Lc/t/m/g/v7;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lc/t/m/g/v7;->b(I)Lc/t/m/g/v7;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/v7;Landroid/location/Location;)Lc/t/m/g/v7;
    .locals 0

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/v7;->a(Landroid/location/Location;)Lc/t/m/g/v7;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lc/t/m/g/v7;Lc/t/m/g/v7;)Lc/t/m/g/v7;
    .locals 3

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 37
    iget-object v0, p1, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_1

    .line 39
    iget-object v1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-nez v1, :cond_0

    .line 41
    new-instance v1, Lc/t/m/g/s7;

    invoke-direct {v1}, Lc/t/m/g/s7;-><init>()V

    .line 43
    :cond_0
    iget-object v2, v0, Lc/t/m/g/s7;->f:Ljava/lang/String;

    iput-object v2, v1, Lc/t/m/g/s7;->f:Ljava/lang/String;

    .line 44
    iget-object v0, v0, Lc/t/m/g/s7;->g:Ljava/lang/String;

    iput-object v0, v1, Lc/t/m/g/s7;->g:Ljava/lang/String;

    .line 45
    iput-object v1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    .line 47
    :cond_1
    iget-object p1, p1, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    invoke-static {p1}, Lc/t/m/g/q7;->a(Lc/t/m/g/q7;)Lc/t/m/g/q7;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    :cond_2
    return-object p0
.end method

.method public static a(Lc/t/m/g/v7;Z)Lc/t/m/g/v7;
    .locals 4

    if-eqz p0, :cond_3

    .line 23
    invoke-virtual {p0}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v0

    const/high16 v1, 0x41f00000    # 30.0f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p0, :cond_3

    .line 26
    iget-object v0, p0, Lc/t/m/g/v7;->e:Ljava/lang/String;

    if-eqz v0, :cond_3

    if-nez p1, :cond_3

    if-eqz v0, :cond_1

    .line 29
    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    .line 30
    invoke-virtual {v0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 32
    :goto_0
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_3

    .line 35
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "hh"

    const-string v2, "fun_r"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    :cond_2
    iget v1, v0, Lc/t/m/g/s7;->d:F

    float-to-double v1, v1

    const/16 v3, -0x46

    invoke-static {v1, v2, p1, v3}, Lcom/tencent/map/geolocation/util/SoUtils;->fun_r(DII)D

    move-result-wide v1

    double-to-float p1, v1

    iput p1, v0, Lc/t/m/g/s7;->d:F
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    :goto_1
    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/v7;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/v7;->i:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic b(Lc/t/m/g/v7;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/v7;->n:J

    return-wide p1
.end method

.method public static synthetic b(Lc/t/m/g/v7;)Lc/t/m/g/v7;
    .locals 0

    .line 3
    invoke-static {p0}, Lc/t/m/g/v7;->d(Lc/t/m/g/v7;)Lc/t/m/g/v7;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lc/t/m/g/v7;I)Lc/t/m/g/v7;
    .locals 0

    .line 16
    iput p1, p0, Lc/t/m/g/v7;->o:I

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/v7;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/v7;->j:Ljava/lang/String;

    return-object p1
.end method

.method public static c(Lc/t/m/g/v7;)Lc/t/m/g/v7;
    .locals 3

    if-nez p0, :cond_0

    goto :goto_0

    .line 10
    :cond_0
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_2

    .line 11
    iget v1, v0, Lc/t/m/g/s7;->e:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_1

    const/4 v2, 0x7

    if-eq v1, v2, :cond_1

    const/16 v2, 0x9

    if-eq v1, v2, :cond_1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_2

    :cond_1
    iget v1, v0, Lc/t/m/g/s7;->d:F

    const/high16 v2, 0x42480000    # 50.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 12
    iput v2, v0, Lc/t/m/g/s7;->d:F

    :cond_2
    :goto_0
    return-object p0
.end method

.method public static d(Lc/t/m/g/v7;)Lc/t/m/g/v7;
    .locals 2

    .line 1
    new-instance v0, Lc/t/m/g/v7;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lc/t/m/g/v7;-><init>(I)V

    if-nez p0, :cond_0

    .line 3
    new-instance p0, Lc/t/m/g/s7;

    invoke-direct {p0}, Lc/t/m/g/s7;-><init>()V

    iput-object p0, v0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    return-object v0

    .line 5
    :cond_0
    iget-object v1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    invoke-static {v1}, Lc/t/m/g/s7;->a(Lc/t/m/g/s7;)Lc/t/m/g/s7;

    move-result-object v1

    iput-object v1, v0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    .line 6
    iget v1, p0, Lc/t/m/g/v7;->c:I

    iput v1, v0, Lc/t/m/g/v7;->c:I

    .line 7
    iget-object v1, p0, Lc/t/m/g/v7;->e:Ljava/lang/String;

    iput-object v1, v0, Lc/t/m/g/v7;->e:Ljava/lang/String;

    .line 8
    iget-object v1, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    invoke-static {v1}, Lc/t/m/g/q7;->a(Lc/t/m/g/q7;)Lc/t/m/g/q7;

    move-result-object v1

    iput-object v1, v0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    .line 9
    iget-object v1, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    invoke-virtual {v1}, Landroid/os/Bundle;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 10
    iget-object v1, v0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    iget-object p0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    invoke-virtual {v1, p0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_1
    return-object v0
.end method

.method public static e(Lc/t/m/g/v7;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 1
    sget-object v0, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    if-eq p0, v0, :cond_0

    return-void

    .line 2
    :cond_0
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "location failed"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static f(Lc/t/m/g/v7;)V
    .locals 14

    if-nez p0, :cond_0

    goto/16 :goto_1

    .line 1
    :cond_0
    iget-object p0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz p0, :cond_19

    .line 3
    iget v0, p0, Lc/t/m/g/s7;->e:I

    const/4 v1, 0x2

    const/high16 v2, 0x437a0000    # 250.0f

    const v3, 0x459c4000    # 5000.0f

    const/high16 v4, 0x43960000    # 300.0f

    const/high16 v5, 0x43480000    # 200.0f

    const v6, 0x44bb8000    # 1500.0f

    const/high16 v7, 0x447a0000    # 1000.0f

    const/high16 v8, 0x42c80000    # 100.0f

    if-ne v0, v1, :cond_5

    .line 4
    iget v0, p0, Lc/t/m/g/s7;->d:F

    const/high16 v1, 0x442f0000    # 700.0f

    cmpg-float v9, v0, v1

    if-gtz v9, :cond_1

    iput v8, p0, Lc/t/m/g/s7;->d:F

    return-void

    :cond_1
    cmpl-float v1, v0, v1

    if-lez v1, :cond_2

    cmpg-float v0, v0, v7

    if-gtz v0, :cond_2

    const/high16 v0, 0x43160000    # 150.0f

    .line 5
    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 6
    :cond_2
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v7

    if-lez v1, :cond_3

    cmpg-float v0, v0, v6

    if-gtz v0, :cond_3

    iput v5, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 7
    :cond_3
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v6

    if-lez v1, :cond_4

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_4

    iput v2, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 8
    :cond_4
    iput v4, p0, Lc/t/m/g/s7;->d:F

    return-void

    :cond_5
    const/4 v1, 0x3

    const/high16 v9, 0x42480000    # 50.0f

    const/4 v10, 0x7

    const/4 v11, 0x4

    const/high16 v12, 0x43fa0000    # 500.0f

    const/high16 v13, 0x41a00000    # 20.0f

    if-eq v0, v1, :cond_c

    if-eq v0, v11, :cond_c

    const/4 v1, 0x5

    if-eq v0, v1, :cond_c

    const/4 v1, 0x6

    if-eq v0, v1, :cond_c

    if-eq v0, v10, :cond_c

    const/16 v1, 0x9

    if-eq v0, v1, :cond_c

    const/16 v1, 0xa

    if-ne v0, v1, :cond_6

    goto :goto_0

    .line 29
    :cond_6
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpg-float v1, v0, v8

    if-gtz v1, :cond_7

    iput v13, p0, Lc/t/m/g/s7;->d:F

    return-void

    :cond_7
    cmpl-float v1, v0, v8

    if-lez v1, :cond_8

    cmpg-float v0, v0, v12

    if-gtz v0, :cond_8

    .line 30
    iput v9, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 31
    :cond_8
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v12

    if-lez v1, :cond_9

    cmpg-float v0, v0, v7

    if-gtz v0, :cond_9

    iput v8, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 32
    :cond_9
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v7

    if-lez v1, :cond_a

    cmpg-float v0, v0, v6

    if-gtz v0, :cond_a

    iput v5, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 33
    :cond_a
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v6

    if-lez v1, :cond_b

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_b

    iput v2, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 34
    :cond_b
    iput v4, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 35
    :cond_c
    :goto_0
    iget v0, p0, Lc/t/m/g/s7;->d:F

    const/high16 v1, 0x41200000    # 10.0f

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_d

    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    :cond_d
    const/high16 v2, 0x41700000    # 15.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_12

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_12

    .line 37
    iget-wide v0, p0, Lc/t/m/g/s7;->b:D

    const-wide v3, 0x408f400000000000L    # 1000.0

    mul-double v0, v0, v3

    mul-double v0, v0, v3

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    rem-double/2addr v0, v3

    double-to-int v0, v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_e

    const/high16 v0, 0x41300000    # 11.0f

    .line 38
    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    :cond_e
    if-gt v0, v11, :cond_f

    const/high16 v0, 0x41400000    # 12.0f

    .line 39
    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    :cond_f
    if-gt v0, v10, :cond_10

    const/high16 v0, 0x41500000    # 13.0f

    .line 40
    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    :cond_10
    const/16 v1, 0x8

    if-gt v0, v1, :cond_11

    const/high16 v0, 0x41600000    # 14.0f

    .line 41
    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 42
    :cond_11
    iput v2, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 44
    :cond_12
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v2

    if-lez v1, :cond_13

    cmpg-float v1, v0, v13

    if-gtz v1, :cond_13

    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 45
    :cond_13
    iget v0, p0, Lc/t/m/g/s7;->d:F

    const/high16 v1, 0x41c80000    # 25.0f

    cmpl-float v2, v0, v13

    if-lez v2, :cond_14

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_14

    const/high16 v0, 0x41880000    # 17.0f

    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 46
    :cond_14
    iget v0, p0, Lc/t/m/g/s7;->d:F

    const/high16 v2, 0x41f00000    # 30.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_15

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_15

    const/high16 v0, 0x41900000    # 18.0f

    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 47
    :cond_15
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v2

    if-lez v1, :cond_16

    cmpg-float v0, v0, v8

    if-gtz v0, :cond_16

    const/high16 v0, 0x41b00000    # 22.0f

    iput v0, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 48
    :cond_16
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v8

    if-lez v1, :cond_17

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_17

    iput v2, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 49
    :cond_17
    iget v0, p0, Lc/t/m/g/s7;->d:F

    cmpl-float v1, v0, v5

    if-lez v1, :cond_18

    cmpg-float v0, v0, v12

    if-gtz v0, :cond_18

    iput v9, p0, Lc/t/m/g/s7;->d:F

    return-void

    .line 50
    :cond_18
    iput v8, p0, Lc/t/m/g/s7;->d:F

    :cond_19
    :goto_1
    return-void
.end method


# virtual methods
.method public final a(Landroid/location/Location;)Lc/t/m/g/v7;
    .locals 0

    .line 21
    iput-object p1, p0, Lc/t/m/g/v7;->k:Landroid/location/Location;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lc/t/m/g/v7;
    .locals 0

    .line 20
    iput-object p1, p0, Lc/t/m/g/v7;->i:Ljava/lang/String;

    return-object p0
.end method

.method public a()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->c:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(DD)V
    .locals 3

    .line 8
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    const-wide v1, 0x412e848000000000L    # 1000000.0

    mul-double p1, p1, v1

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    long-to-double p1, p1

    div-double/2addr p1, v1

    iput-wide p1, v0, Lc/t/m/g/s7;->a:D

    .line 9
    iget-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    mul-double p3, p3, v1

    invoke-static {p3, p4}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    long-to-double p2, p2

    div-double/2addr p2, v1

    iput-wide p2, p1, Lc/t/m/g/s7;->b:D

    return-void
.end method

.method public a(I)V
    .locals 0

    .line 19
    iput p1, p0, Lc/t/m/g/v7;->f:I

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/location/Location;)V
    .locals 2

    .line 10
    iput-object p1, p0, Lc/t/m/g/v7;->i:Ljava/lang/String;

    .line 11
    iget-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-nez p1, :cond_0

    .line 12
    new-instance p1, Lc/t/m/g/s7;

    invoke-direct {p1}, Lc/t/m/g/s7;-><init>()V

    iput-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    .line 14
    :cond_0
    iget-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    iput-wide v0, p1, Lc/t/m/g/s7;->a:D

    .line 15
    iget-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    iput-wide v0, p1, Lc/t/m/g/s7;->b:D

    .line 16
    iget-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    invoke-virtual {p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v0

    iput-wide v0, p1, Lc/t/m/g/s7;->c:D

    .line 17
    iget-object p1, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    invoke-virtual {p2}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    iput v0, p1, Lc/t/m/g/s7;->d:F

    .line 18
    invoke-virtual {p0, p2}, Lc/t/m/g/v7;->a(Landroid/location/Location;)Lc/t/m/g/v7;

    return-void
.end method

.method public b()J
    .locals 2

    .line 15
    iget-wide v0, p0, Lc/t/m/g/v7;->n:J

    return-wide v0
.end method

.method public final b(I)Lc/t/m/g/v7;
    .locals 0

    .line 14
    iput p1, p0, Lc/t/m/g/v7;->c:I

    return-object p0
.end method

.method public b(Landroid/location/Location;)V
    .locals 6

    if-eqz p1, :cond_0

    .line 4
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    .line 6
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    const-wide v4, 0x412e848000000000L    # 1000000.0

    mul-double v0, v0, v4

    .line 7
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v4

    mul-double v2, v2, v4

    .line 8
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v2, v4

    .line 10
    iget-object v4, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    iput-wide v0, v4, Lc/t/m/g/s7;->a:D

    .line 11
    iput-wide v2, v4, Lc/t/m/g/s7;->b:D

    .line 12
    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v0

    iput-wide v0, v4, Lc/t/m/g/s7;->c:D

    .line 13
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result p1

    iput p1, v0, Lc/t/m/g/s7;->d:F

    :cond_0
    return-void
.end method

.method public c()V
    .locals 5

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v0

    const-string v1, "network"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x4062c00000000000L    # 150.0

    cmpg-double v4, v0, v2

    if-gtz v4, :cond_0

    const-string v0, "wifi"

    .line 3
    iput-object v0, p0, Lc/t/m/g/v7;->j:Ljava/lang/String;

    return-void

    :cond_0
    const-string v0, "cell"

    .line 5
    iput-object v0, p0, Lc/t/m/g/v7;->j:Ljava/lang/String;

    return-void

    .line 8
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/v7;->j:Ljava/lang/String;

    return-void
.end method

.method public c(I)V
    .locals 0

    .line 9
    iput p1, p0, Lc/t/m/g/v7;->p:I

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAccuracy()F
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_0

    iget v0, v0, Lc/t/m/g/s7;->d:F

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 3

    .line 1
    iget v0, p0, Lc/t/m/g/v7;->c:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 2
    iget-object v0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    const-string v1, "addrdesp.name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 5
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->l:Ljava/lang/String;

    return-object v0

    :cond_1
    return-object v2

    .line 7
    :cond_2
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lc/t/m/g/s7;->g:Ljava/lang/String;

    return-object v0

    :cond_3
    return-object v2
.end method

.method public getAltitude()D
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_0

    iget-wide v0, v0, Lc/t/m/g/s7;->c:D

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getAreaStat()Ljava/lang/Integer;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget v0, v0, Lc/t/m/g/q7;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getBearing()F
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->k:Landroid/location/Location;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Landroid/location/Location;->getBearing()F

    move-result v0

    return v0
.end method

.method public getCity()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->f:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCityCode()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->c:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCityPhoneCode()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->d:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCoordinateType()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/v7;->o:I

    return v0
.end method

.method public getDirection()D
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    const-string v1, "direction"

    .line 2
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0
.end method

.method public getDistrict()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->g:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getElapsedRealtime()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/v7;->l:J

    return-wide v0
.end method

.method public getExtra()Landroid/os/Bundle;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    return-object v0
.end method

.method public getFakeProbability()F
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/v7;->getFakeReason()I

    move-result v0

    invoke-static {v0}, Lc/t/m/g/e6;->a(I)F

    move-result v0

    return v0
.end method

.method public getFakeReason()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/v7;->p:I

    return v0
.end method

.method public getGPSRssi()I
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->k:Landroid/location/Location;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 4
    :cond_0
    invoke-virtual {v0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const-string v2, "rssi"

    .line 8
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getIndoorBuildingFloor()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->b:Lc/t/m/g/r7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/r7;->b:Ljava/lang/String;

    return-object v0

    :cond_0
    const-string v0, "1000"

    return-object v0
.end method

.method public getIndoorBuildingId()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->b:Lc/t/m/g/r7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/r7;->a:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIndoorLocationType()I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->b:Lc/t/m/g/r7;

    if-eqz v0, :cond_0

    iget v0, v0, Lc/t/m/g/r7;->c:I

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getLatitude()D
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_0

    iget-wide v0, v0, Lc/t/m/g/s7;->a:D

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getLongitude()D
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_0

    iget-wide v0, v0, Lc/t/m/g/s7;->b:D

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .line 1
    iget v0, p0, Lc/t/m/g/v7;->c:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 2
    iget-object v0, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    const-string v1, "addrdesp.name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 5
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->b:Ljava/lang/String;

    return-object v0

    :cond_1
    return-object v2

    .line 7
    :cond_2
    iget-object v0, p0, Lc/t/m/g/v7;->a:Lc/t/m/g/s7;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lc/t/m/g/s7;->f:Ljava/lang/String;

    return-object v0

    :cond_3
    return-object v2
.end method

.method public getNation()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->a:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNationCode()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/v7;->f:I

    return v0
.end method

.method public getPoiList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tencent/map/geolocation/TencentPoi;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    iget-object v1, v1, Lc/t/m/g/q7;->b:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    .line 2
    :cond_0
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0
.end method

.method public getProvider()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getProvince()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->e:Ljava/lang/String;

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getSourceProvider()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getSpeed()F
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->k:Landroid/location/Location;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Landroid/location/Location;->getSpeed()F

    move-result v0

    return v0
.end method

.method public getStreet()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->j:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStreetNo()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->k:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/v7;->m:J

    return-wide v0
.end method

.method public getTown()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->h:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVillage()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->i:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getadCode()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7;->g:Lc/t/m/g/q7;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    iget-object v0, v0, Lc/t/m/g/u7;->c:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public isMockGps()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/v7;->d:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, ","

    .line 1
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TxLocation{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "level="

    .line 2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/v7;->c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "name="

    .line 4
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "address="

    .line 5
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "provider="

    .line 7
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "latitude="

    .line 8
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "longitude="

    .line 9
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "altitude="

    .line 10
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getAltitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "accuracy="

    .line 11
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "speed="

    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getSpeed()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "bearing="

    .line 13
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getBearing()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "time="

    .line 14
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "sourceProvider="

    .line 15
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getSourceProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "fakeReason="

    .line 16
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getFakeReason()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "fakeProbability="

    .line 17
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getFakeProbability()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "nationCode="

    .line 19
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getNationCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "cityCode="

    .line 20
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getCityCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "areaStat="

    .line 21
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getAreaStat()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "nation="

    .line 22
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getNation()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "province="

    .line 23
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getProvince()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "city="

    .line 24
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getCity()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "district="

    .line 25
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getDistrict()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "street="

    .line 26
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getStreet()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "streetNo="

    .line 27
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getStreetNo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "town="

    .line 28
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getTown()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "village="

    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/v7;->getVillage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "poilist=["

    .line 31
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-virtual {p0}, Lc/t/m/g/v7;->getPoiList()Ljava/util/List;

    move-result-object v2

    .line 33
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tencent/map/geolocation/TencentPoi;

    .line 34
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v0, "]"

    .line 36
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    .line 38
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 41
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "TxLocation"

    const-string v2, ""

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    const-string v0, "txloc toString error"

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 1
    iget p2, p0, Lc/t/m/g/v7;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 3
    invoke-virtual {p0}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 4
    invoke-virtual {p0}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 5
    invoke-virtual {p0}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 6
    invoke-virtual {p0}, Lc/t/m/g/v7;->getAccuracy()F

    move-result p2

    float-to-double v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 7
    invoke-virtual {p0}, Lc/t/m/g/v7;->getAltitude()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 8
    invoke-virtual {p0}, Lc/t/m/g/v7;->getAddress()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 9
    invoke-virtual {p0}, Lc/t/m/g/v7;->getSourceProvider()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 11
    invoke-virtual {p0}, Lc/t/m/g/v7;->getNation()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 12
    invoke-virtual {p0}, Lc/t/m/g/v7;->getProvince()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 13
    invoke-virtual {p0}, Lc/t/m/g/v7;->getCity()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 14
    invoke-virtual {p0}, Lc/t/m/g/v7;->getDistrict()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 15
    invoke-virtual {p0}, Lc/t/m/g/v7;->getStreet()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 16
    invoke-virtual {p0}, Lc/t/m/g/v7;->getStreetNo()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/v7;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 18
    invoke-virtual {p0}, Lc/t/m/g/v7;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 20
    iget-wide v0, p0, Lc/t/m/g/v7;->m:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 21
    iget-wide v0, p0, Lc/t/m/g/v7;->n:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 22
    iget-object p2, p0, Lc/t/m/g/v7;->h:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    return-void
.end method
