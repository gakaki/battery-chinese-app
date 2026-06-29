.class Lio/dcloud/b$d$a;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/common/DHInterface/ICallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/b$d;->onCallBack(ILjava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[Landroid/widget/TextView;

.field final synthetic b:Lio/dcloud/b$d;


# direct methods
.method constructor <init>(Lio/dcloud/b$d;[Landroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/b$d$a;->b:Lio/dcloud/b$d;

    iput-object p2, p0, Lio/dcloud/b$d$a;->a:[Landroid/widget/TextView;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallBack(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 p1, 0x0

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    iget-object v0, p0, Lio/dcloud/b$d$a;->a:[Landroid/widget/TextView;

    .line 1
    check-cast p2, Landroid/widget/TextView;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    return-object p1
.end method
