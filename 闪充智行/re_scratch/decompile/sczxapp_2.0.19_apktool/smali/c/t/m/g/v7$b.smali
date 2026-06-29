.class public Lc/t/m/g/v7$b;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/v7;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Lc/t/m/g/v7;

.field public c:I

.field public d:Ljava/lang/String;

.field public e:Landroid/location/Location;

.field public f:Landroid/os/Bundle;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "network"

    .line 7
    iput-object v0, p0, Lc/t/m/g/v7$b;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(I)Lc/t/m/g/v7$b;
    .locals 0

    .line 21
    iput p1, p0, Lc/t/m/g/v7$b;->c:I

    return-object p0
.end method

.method public a(Landroid/location/Location;)Lc/t/m/g/v7$b;
    .locals 1

    .line 22
    new-instance v0, Landroid/location/Location;

    invoke-direct {v0, p1}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    iput-object v0, p0, Lc/t/m/g/v7$b;->e:Landroid/location/Location;

    return-object p0
.end method

.method public a(Landroid/os/Bundle;)Lc/t/m/g/v7$b;
    .locals 0

    .line 23
    iput-object p1, p0, Lc/t/m/g/v7$b;->f:Landroid/os/Bundle;

    return-object p0
.end method

.method public a(Lc/t/m/g/v7;)Lc/t/m/g/v7$b;
    .locals 0

    .line 20
    iput-object p1, p0, Lc/t/m/g/v7$b;->b:Lc/t/m/g/v7;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lc/t/m/g/v7$b;
    .locals 0

    .line 19
    iput-object p1, p0, Lc/t/m/g/v7$b;->a:Ljava/lang/String;

    return-object p0
.end method

.method public a()Lc/t/m/g/v7;
    .locals 5

    .line 1
    iget-object v0, p0, Lc/t/m/g/v7$b;->a:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 3
    :try_start_0
    new-instance v0, Lc/t/m/g/v7;

    iget-object v1, p0, Lc/t/m/g/v7$b;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lc/t/m/g/v7;-><init>(Ljava/lang/String;Lc/t/m/g/v7$a;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "TxLocation"

    const-string v2, "build: "

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    :cond_0
    sget-object v0, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    return-object v0

    .line 9
    :cond_1
    iget-object v0, p0, Lc/t/m/g/v7$b;->b:Lc/t/m/g/v7;

    invoke-static {v0}, Lc/t/m/g/v7;->b(Lc/t/m/g/v7;)Lc/t/m/g/v7;

    move-result-object v0

    .line 11
    :goto_0
    iget v1, p0, Lc/t/m/g/v7$b;->c:I

    invoke-static {v0, v1}, Lc/t/m/g/v7;->a(Lc/t/m/g/v7;I)Lc/t/m/g/v7;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/v7$b;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lc/t/m/g/v7;->a(Ljava/lang/String;)Lc/t/m/g/v7;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/v7$b;->e:Landroid/location/Location;

    .line 12
    invoke-static {v1, v2}, Lc/t/m/g/v7;->a(Lc/t/m/g/v7;Landroid/location/Location;)Lc/t/m/g/v7;

    .line 13
    iget-object v1, p0, Lc/t/m/g/v7$b;->f:Landroid/os/Bundle;

    if-eqz v1, :cond_2

    .line 14
    invoke-static {v0}, Lc/t/m/g/v7;->a(Lc/t/m/g/v7;)Landroid/os/Bundle;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/v7$b;->f:Landroid/os/Bundle;

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 16
    :cond_2
    iget-object v1, p0, Lc/t/m/g/v7$b;->e:Landroid/location/Location;

    invoke-static {v0, v1}, Lc/t/m/g/m7;->a(Lcom/tencent/map/geolocation/TencentLocation;Landroid/location/Location;)V

    .line 17
    invoke-static {v0}, Lc/t/m/g/v7;->a(Lc/t/m/g/v7;)Landroid/os/Bundle;

    move-result-object v1

    new-instance v2, Ljava/lang/Long;

    sget-wide v3, Lc/t/m/g/m8;->a:J

    invoke-direct {v2, v3, v4}, Ljava/lang/Long;-><init>(J)V

    const-string v3, "lastNetLocationTimeStampUseWifi"

    const-class v4, Ljava/lang/Long;

    invoke-static {v1, v3, v2, v4}, Lc/t/m/g/u3;->a(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 18
    invoke-static {v0}, Lc/t/m/g/v7;->a(Lc/t/m/g/v7;)Landroid/os/Bundle;

    move-result-object v1

    new-instance v2, Ljava/lang/Long;

    sget-wide v3, Lc/t/m/g/m8;->b:J

    invoke-direct {v2, v3, v4}, Ljava/lang/Long;-><init>(J)V

    const-string v3, "lastNetLocationTimeStampUseCellOnly"

    const-class v4, Ljava/lang/Long;

    invoke-static {v1, v3, v2, v4}, Lc/t/m/g/u3;->a(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;)Lc/t/m/g/v7$b;
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/v7$b;->d:Ljava/lang/String;

    return-object p0
.end method
