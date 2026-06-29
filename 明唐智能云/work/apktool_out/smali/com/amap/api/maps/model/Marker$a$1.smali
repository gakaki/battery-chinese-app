.class final Lcom/amap/api/maps/model/Marker$a$1;
.super Lcom/amap/api/col/3l/je;
.source "Marker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/maps/model/Marker$a;-><init>(Lcom/amap/api/maps/model/Marker;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/model/Marker;

.field final synthetic b:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

.field final synthetic c:Lcom/amap/api/maps/model/Marker$a;


# direct methods
.method constructor <init>(Lcom/amap/api/maps/model/Marker$a;Lcom/amap/api/maps/model/Marker;Lcom/amap/api/maps/model/animation/Animation$AnimationListener;)V
    .locals 0

    .line 1050
    iput-object p1, p0, Lcom/amap/api/maps/model/Marker$a$1;->c:Lcom/amap/api/maps/model/Marker$a;

    iput-object p2, p0, Lcom/amap/api/maps/model/Marker$a$1;->a:Lcom/amap/api/maps/model/Marker;

    iput-object p3, p0, Lcom/amap/api/maps/model/Marker$a$1;->b:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 1

    .line 1054
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker$a$1;->b:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    if-eqz v0, :cond_0

    .line 1055
    iget-object v0, p0, Lcom/amap/api/maps/model/Marker$a$1;->b:Lcom/amap/api/maps/model/animation/Animation$AnimationListener;

    invoke-interface {v0}, Lcom/amap/api/maps/model/animation/Animation$AnimationListener;->onAnimationStart()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 1058
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
