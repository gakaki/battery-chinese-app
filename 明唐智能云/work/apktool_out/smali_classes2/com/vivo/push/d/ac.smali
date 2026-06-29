.class final Lcom/vivo/push/d/ac;
.super Ljava/lang/Object;
.source "OnSetTagsReceiveTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/util/List;

.field final synthetic c:Ljava/util/List;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/vivo/push/d/aa;


# direct methods
.method constructor <init>(Lcom/vivo/push/d/aa;ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/vivo/push/d/ac;->e:Lcom/vivo/push/d/aa;

    iput p2, p0, Lcom/vivo/push/d/ac;->a:I

    iput-object p3, p0, Lcom/vivo/push/d/ac;->b:Ljava/util/List;

    iput-object p4, p0, Lcom/vivo/push/d/ac;->c:Ljava/util/List;

    iput-object p5, p0, Lcom/vivo/push/d/ac;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 79
    iget-object v0, p0, Lcom/vivo/push/d/ac;->e:Lcom/vivo/push/d/aa;

    iget-object v1, v0, Lcom/vivo/push/d/aa;->b:Lcom/vivo/push/sdk/PushMessageCallback;

    iget-object v0, p0, Lcom/vivo/push/d/ac;->e:Lcom/vivo/push/d/aa;

    invoke-static {v0}, Lcom/vivo/push/d/aa;->b(Lcom/vivo/push/d/aa;)Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/vivo/push/d/ac;->a:I

    iget-object v4, p0, Lcom/vivo/push/d/ac;->b:Ljava/util/List;

    iget-object v5, p0, Lcom/vivo/push/d/ac;->c:Ljava/util/List;

    iget-object v6, p0, Lcom/vivo/push/d/ac;->d:Ljava/lang/String;

    invoke-interface/range {v1 .. v6}, Lcom/vivo/push/sdk/PushMessageCallback;->onSetAlias(Landroid/content/Context;ILjava/util/List;Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method
