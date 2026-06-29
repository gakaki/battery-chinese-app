.class public Lc/t/m/g/v0$b;
.super Landroid/location/GnssNavigationMessage$Callback;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/v0;->a(Landroid/os/Looper;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/v0;


# direct methods
.method public constructor <init>(Lc/t/m/g/v0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/v0$b;->a:Lc/t/m/g/v0;

    invoke-direct {p0}, Landroid/location/GnssNavigationMessage$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onGnssNavigationMessageReceived(Landroid/location/GnssNavigationMessage;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v0$b;->a:Lc/t/m/g/v0;

    invoke-static {v0}, Lc/t/m/g/v0;->a(Lc/t/m/g/v0;)Lc/t/m/g/v0$g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lc/t/m/g/v0$g;->b(Ljava/lang/Object;)V

    return-void
.end method

.method public onStatusChanged(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/v0$b;->a:Lc/t/m/g/v0;

    invoke-static {v0}, Lc/t/m/g/v0;->a(Lc/t/m/g/v0;)Lc/t/m/g/v0$g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lc/t/m/g/v0$g;->b(I)V

    return-void
.end method
