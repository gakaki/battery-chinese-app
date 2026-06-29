.class public Lc/t/m/g/n5;
.super Lc/t/m/g/y1;
.source "TML"


# static fields
.field public static volatile j:Lc/t/m/g/n5;


# instance fields
.field public volatile e:I

.field public volatile f:Landroid/location/Location;

.field public g:Z

.field public h:Ljava/lang/String;

.field public i:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/y1;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lc/t/m/g/n5;->e:I

    const/4 v1, 0x0

    .line 143
    iput-object v1, p0, Lc/t/m/g/n5;->h:Ljava/lang/String;

    .line 144
    iput-boolean v0, p0, Lc/t/m/g/n5;->i:Z

    return-void
.end method

.method public static j()Lc/t/m/g/n5;
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/n5;->j:Lc/t/m/g/n5;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lc/t/m/g/n5;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lc/t/m/g/n5;->j:Lc/t/m/g/n5;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lc/t/m/g/n5;

    invoke-direct {v1}, Lc/t/m/g/n5;-><init>()V

    sput-object v1, Lc/t/m/g/n5;->j:Lc/t/m/g/n5;

    .line 6
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 8
    :cond_1
    :goto_0
    sget-object v0, Lc/t/m/g/n5;->j:Lc/t/m/g/n5;

    return-object v0
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    .line 1
    iput p1, p0, Lc/t/m/g/n5;->e:I

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mAllowRecord: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Gmsbf"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public a(ILjava/lang/String;)V
    .locals 2

    const-string v0, "isout: "

    .line 51
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p0, p2}, Lc/t/m/g/n5;->c(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 57
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p2, :cond_1

    const-string p2, "Gmsbf"

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lc/t/m/g/n5;->g:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", indoorLocationTye: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    :cond_1
    iget-boolean p2, p0, Lc/t/m/g/n5;->g:Z

    if-nez p2, :cond_2

    const/16 p2, 0xa

    if-ne p1, p2, :cond_3

    :cond_2
    const/4 p1, 0x1

    const/4 p2, 0x4

    .line 59
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/n5;->a(ZI)V

    return-void

    :cond_3
    const/4 p1, 0x0

    .line 63
    invoke-virtual {p0, p1, p1}, Lc/t/m/g/n5;->a(ZI)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 65
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-virtual {p0}, Lc/t/m/g/y1;->a()Ljava/lang/String;

    move-result-object p2

    const-string v0, ""

    invoke-static {p2, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public a(Landroid/location/GnssMeasurementsEvent;)V
    .locals 3

    const-string v0, "meas len: "

    .line 22
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 25
    :cond_0
    iget v1, p0, Lc/t/m/g/n5;->e:I

    if-lez v1, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_2

    .line 26
    invoke-static {p1}, Lc/t/m/g/e8;->a(Landroid/location/GnssMeasurementsEvent;)Ljava/lang/String;

    move-result-object p1

    .line 27
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lc/t/m/g/y1;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    .line 28
    invoke-virtual {p0, p1, v0}, Lc/t/m/g/n5;->a(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 34
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lc/t/m/g/y1;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Landroid/location/Location;)V
    .locals 1

    .line 47
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 50
    :cond_0
    iput-object p1, p0, Lc/t/m/g/n5;->f:Landroid/location/Location;

    return-void
.end method

.method public a(Ljava/lang/Object;)V
    .locals 4

    const-string v0, "GnssStatus len: "

    .line 35
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    iget-object v1, p0, Lc/t/m/g/n5;->f:Landroid/location/Location;

    if-eqz v1, :cond_2

    .line 39
    iget v2, p0, Lc/t/m/g/n5;->e:I

    if-lez v2, :cond_2

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_2

    .line 40
    invoke-static {p1}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/location/GnssStatus;

    move-result-object p1

    .line 41
    invoke-static {v1, p1}, Lc/t/m/g/e8;->a(Landroid/location/Location;Landroid/location/GnssStatus;)Ljava/lang/String;

    move-result-object p1

    .line 42
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lc/t/m/g/y1;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    .line 43
    invoke-virtual {p0, p1, v0}, Lc/t/m/g/n5;->a(Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 46
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lc/t/m/g/y1;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .locals 3

    const-string v0, "\n"

    .line 3
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 6
    :cond_0
    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 9
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 10
    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object v1

    invoke-virtual {v1}, Lc/t/m/g/z1;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 13
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 14
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object v1

    invoke-virtual {v1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lc/t/m/g/v1;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_3

    .line 18
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object p1

    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object p2

    invoke-virtual {p2}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lc/t/m/g/w1$a;->b:Lc/t/m/g/w1$a;

    const-wide/16 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v2}, Lc/t/m/g/v1;->a(Ljava/lang/String;Lc/t/m/g/w1$a;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 21
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lc/t/m/g/y1;->a()Ljava/lang/String;

    move-result-object p2

    const-string v0, ""

    invoke-static {p2, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public a(Z)V
    .locals 0

    .line 66
    iput-boolean p1, p0, Lc/t/m/g/n5;->g:Z

    return-void
.end method

.method public final a(ZI)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    neg-int p2, p2

    .line 67
    :goto_0
    invoke-virtual {p0, p2}, Lc/t/m/g/n5;->a(I)V

    return-void
.end method

.method public final a(Ljava/lang/String;)Z
    .locals 5

    .line 68
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v1, "enable_gnss_upload_adcode"

    invoke-virtual {v0, v1}, Lc/t/m/g/r0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 69
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    if-nez p1, :cond_0

    return v1

    :cond_0
    const-string v2, ","

    .line 74
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 76
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 77
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public final b(Ljava/lang/String;)Z
    .locals 3

    .line 1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/n5;->h:Ljava/lang/String;

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 6
    iput-object p1, p0, Lc/t/m/g/n5;->h:Ljava/lang/String;

    return v2

    .line 9
    :cond_1
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 12
    :cond_2
    iput-object p1, p0, Lc/t/m/g/n5;->h:Ljava/lang/String;

    return v2
.end method

.method public final c(Ljava/lang/String;)Z
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lc/t/m/g/n5;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/n5;->a(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lc/t/m/g/n5;->i:Z

    .line 5
    :cond_0
    iget-boolean p1, p0, Lc/t/m/g/n5;->i:Z

    return p1
.end method

.method public g()Lc/t/m/g/z1;
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/m5;

    invoke-direct {v0}, Lc/t/m/g/m5;-><init>()V

    return-object v0
.end method
