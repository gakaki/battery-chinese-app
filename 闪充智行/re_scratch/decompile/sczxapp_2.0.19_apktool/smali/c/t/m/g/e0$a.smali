.class public Lc/t/m/g/e0$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/e0;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/e0;


# direct methods
.method public constructor <init>(Lc/t/m/g/e0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    invoke-static {v0}, Lc/t/m/g/e0;->a(Lc/t/m/g/e0;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    invoke-static {v0}, Lc/t/m/g/e0;->b(Lc/t/m/g/e0;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    invoke-static {v0}, Lc/t/m/g/e0;->b(Lc/t/m/g/e0;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "gps"

    :goto_0
    move-object v2, v0

    goto :goto_1

    .line 5
    :cond_0
    :try_start_1
    iget-object v0, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    invoke-static {v0}, Lc/t/m/g/e0;->b(Lc/t/m/g/e0;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v0, "passive"

    goto :goto_0

    .line 8
    :goto_1
    :try_start_2
    iget-object v0, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    invoke-static {v0}, Lc/t/m/g/e0;->c(Lc/t/m/g/e0;)Landroid/location/LocationManager;

    move-result-object v1

    iget-object v0, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    iget-object v6, v0, Lc/t/m/g/e0;->h:Landroid/location/LocationListener;

    iget-object v0, p0, Lc/t/m/g/e0$a;->a:Lc/t/m/g/e0;

    .line 9
    invoke-static {v0}, Lc/t/m/g/e0;->a(Lc/t/m/g/e0;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v7

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    .line 10
    invoke-virtual/range {v1 .. v7}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ArGpsProvider"

    const-string v2, "No Permission,can not add location listener"

    .line 14
    invoke-static {v1, v2, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
