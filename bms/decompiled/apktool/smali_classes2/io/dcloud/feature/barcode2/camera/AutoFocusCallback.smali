.class final Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/hardware/Camera$AutoFocusCallback;


# static fields
.field private static final AUTOFOCUS_INTERVAL_MS:J = 0xc8L

.field private static final TAG:Ljava/lang/String; = "AutoFocusCallback"


# instance fields
.field private autoFocusHandler:Landroid/os/Handler;

.field private autoFocusMessage:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoFocus(ZLandroid/hardware/Camera;)V
    .locals 2

    iget-object p2, p0, Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;->autoFocusHandler:Landroid/os/Handler;

    if-eqz p2, :cond_0

    iget v0, p0, Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;->autoFocusMessage:I

    .line 2
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    iget-object p2, p0, Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;->autoFocusHandler:Landroid/os/Handler;

    const-wide/16 v0, 0xc8

    .line 6
    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;->autoFocusHandler:Landroid/os/Handler;

    goto :goto_0

    :cond_0
    sget-object p1, Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;->TAG:Ljava/lang/String;

    const-string p2, "Got auto-focus callback, but no handler for it"

    .line 9
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method setHandler(Landroid/os/Handler;I)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;->autoFocusHandler:Landroid/os/Handler;

    iput p2, p0, Lio/dcloud/feature/barcode2/camera/AutoFocusCallback;->autoFocusMessage:I

    return-void
.end method
