.class public final LOooO0o0/OooO0O0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LOooO0OO/OooO00o;


# instance fields
.field public final synthetic OooO00o:LOooO0o0/OooO0o0;


# direct methods
.method public constructor <init>(LOooO0o0/OooO0o0;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0o0/OooO0O0;->OooO00o:LOooO0o0/OooO0o0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 4

    iget-object v0, p0, LOooO0o0/OooO0O0;->OooO00o:LOooO0o0/OooO0o0;

    .line 1
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooOOO0:LOooO0oo/OooO00o;

    .line 2
    monitor-enter v0

    .line 3
    :try_start_0
    iget-boolean v1, v0, LOooO0oo/OooO00o;->OooO0Oo:Z

    if-eqz v1, :cond_0

    iget-object v1, v0, LOooO0oo/OooO00o;->OooO0O0:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    :cond_0
    iget-boolean v1, v0, LOooO0oo/OooO00o;->OooO0o0:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, LOooO0oo/OooO00o;->OooO0OO:Landroid/os/Vibrator;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit v0

    .line 4
    iget-object v0, p0, LOooO0o0/OooO0O0;->OooO00o:LOooO0o0/OooO0o0;

    .line 5
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooOO0O:LOooO0OO/OooO00o;

    if-eqz v0, :cond_2

    .line 6
    invoke-interface {v0, p1, p2}, LOooO0OO/OooO00o;->OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method
