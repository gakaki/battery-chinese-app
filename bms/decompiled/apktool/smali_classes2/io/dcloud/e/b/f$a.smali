.class Lio/dcloud/e/b/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/common/adapter/util/MessageHandler$IMessages;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/e/b/f;->setRequestedOrientation(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lio/dcloud/e/b/f;


# direct methods
.method constructor <init>(Lio/dcloud/e/b/f;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    iput-object p2, p0, Lio/dcloud/e/b/f$a;->a:Ljava/lang/String;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Object;)V
    .locals 1

    iget-object p1, p0, Lio/dcloud/e/b/f$a;->a:Ljava/lang/String;

    const-string v0, "landscape"

    .line 1
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    .line 2
    iget-object p1, p1, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/e/b/f$a;->a:Ljava/lang/String;

    const-string v0, "landscape-primary"

    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    .line 4
    iget-object p1, p1, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/dcloud/e/b/f$a;->a:Ljava/lang/String;

    const-string v0, "landscape-secondary"

    .line 5
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    .line 6
    iget-object p1, p1, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lio/dcloud/e/b/f$a;->a:Ljava/lang/String;

    const-string v0, "portrait"

    .line 7
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    .line 8
    iget-object p1, p1, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lio/dcloud/e/b/f$a;->a:Ljava/lang/String;

    const-string v0, "portrait-primary"

    .line 9
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    .line 10
    iget-object p1, p1, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lio/dcloud/e/b/f$a;->a:Ljava/lang/String;

    const-string v0, "portrait-secondary"

    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    .line 12
    iget-object p1, p1, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const/16 v0, 0x9

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_5
    iget-object p1, p0, Lio/dcloud/e/b/f$a;->b:Lio/dcloud/e/b/f;

    .line 14
    iget-object p1, p1, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :goto_0
    return-void
.end method
