.class final Lcom/autonavi/aps/amapapi/c$a;
.super Ljava/lang/Object;
.source "CollectionManager.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/aps/amapapi/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/autonavi/aps/amapapi/c;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/c;)V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c$a;->a:Lcom/autonavi/aps/amapapi/c;

    return-void
.end method


# virtual methods
.method final a()V
    .locals 1

    const/4 v0, 0x0

    .line 112
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/c$a;->a:Lcom/autonavi/aps/amapapi/c;

    return-void
.end method

.method final a(Lcom/autonavi/aps/amapapi/c;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/c$a;->a:Lcom/autonavi/aps/amapapi/c;

    return-void
.end method

.method public final onLocationChanged(Landroid/location/Location;)V
    .locals 1

    .line 121
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$a;->a:Lcom/autonavi/aps/amapapi/c;

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/c$a;->a:Lcom/autonavi/aps/amapapi/c;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/c;->a(Landroid/location/Location;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public final onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method
