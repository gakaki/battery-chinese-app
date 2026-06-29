.class Lcom/ali/telescope/internal/plugins/i/a$6;
.super Ljava/lang/Object;
.source "UploadPlugin.java"

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/i/a;->a()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/i/a;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/i/a;)V
    .locals 0

    .line 436
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a$6;->a:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .locals 6

    .line 439
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 440
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/i/a$6;->a:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lcom/ali/telescope/internal/plugins/i/a;Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
