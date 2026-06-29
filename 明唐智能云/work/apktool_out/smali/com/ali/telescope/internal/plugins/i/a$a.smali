.class Lcom/ali/telescope/internal/plugins/i/a$a;
.super Landroid/os/Handler;
.source "UploadPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/i/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private b:Lcom/ali/telescope/internal/plugins/i/a;


# direct methods
.method public constructor <init>(Landroid/os/Looper;Lcom/ali/telescope/internal/plugins/i/a;)V
    .locals 0

    .line 173
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 174
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/i/a$a;->b:Lcom/ali/telescope/internal/plugins/i/a;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 179
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 180
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 181
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a$a;->b:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lcom/ali/telescope/internal/plugins/i/a;)V

    :cond_0
    return-void
.end method
