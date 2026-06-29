.class final Lcom/alibaba/mtl/log/a$1;
.super Ljava/lang/Object;
.source "UTDC.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/mtl/log/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic C:Ljava/lang/String;

.field final synthetic D:Ljava/lang/String;

.field final synthetic E:Ljava/lang/String;

.field final synthetic F:Ljava/lang/String;

.field final synthetic G:Ljava/lang/String;

.field final synthetic a:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/alibaba/mtl/log/a$1;->C:Ljava/lang/String;

    iput-object p2, p0, Lcom/alibaba/mtl/log/a$1;->D:Ljava/lang/String;

    iput-object p3, p0, Lcom/alibaba/mtl/log/a$1;->E:Ljava/lang/String;

    iput-object p4, p0, Lcom/alibaba/mtl/log/a$1;->F:Ljava/lang/String;

    iput-object p5, p0, Lcom/alibaba/mtl/log/a$1;->G:Ljava/lang/String;

    iput-object p6, p0, Lcom/alibaba/mtl/log/a$1;->a:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "[commit] page:"

    aput-object v2, v0, v1

    .line 135
    iget-object v1, p0, Lcom/alibaba/mtl/log/a$1;->C:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v2, "eventId:"

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/alibaba/mtl/log/a$1;->D:Ljava/lang/String;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v1, 0x4

    const-string v2, "arg1:"

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/alibaba/mtl/log/a$1;->E:Ljava/lang/String;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const/4 v1, 0x6

    const-string v2, "arg2:"

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/alibaba/mtl/log/a$1;->F:Ljava/lang/String;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    const/16 v1, 0x8

    const-string v2, "arg3:"

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/alibaba/mtl/log/a$1;->G:Ljava/lang/String;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    const/16 v1, 0xa

    const-string v2, "args:"

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/alibaba/mtl/log/a$1;->a:Ljava/util/HashMap;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    const-string v1, "UTDC"

    invoke-static {v1, v0}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 139
    :try_start_0
    iget-object v0, p0, Lcom/alibaba/mtl/log/a$1;->D:Ljava/lang/String;

    invoke-static {v0}, Lcom/alibaba/mtl/log/b/a;->m(Ljava/lang/String;)V

    .line 140
    new-instance v0, Lcom/alibaba/mtl/log/model/a;

    iget-object v2, p0, Lcom/alibaba/mtl/log/a$1;->C:Ljava/lang/String;

    iget-object v3, p0, Lcom/alibaba/mtl/log/a$1;->D:Ljava/lang/String;

    iget-object v4, p0, Lcom/alibaba/mtl/log/a$1;->E:Ljava/lang/String;

    iget-object v5, p0, Lcom/alibaba/mtl/log/a$1;->F:Ljava/lang/String;

    iget-object v6, p0, Lcom/alibaba/mtl/log/a$1;->G:Ljava/lang/String;

    iget-object v7, p0, Lcom/alibaba/mtl/log/a$1;->a:Ljava/util/HashMap;

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/alibaba/mtl/log/model/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 141
    invoke-static {}, Lcom/alibaba/mtl/log/c/c;->a()Lcom/alibaba/mtl/log/c/c;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/alibaba/mtl/log/c/c;->a(Lcom/alibaba/mtl/log/model/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
