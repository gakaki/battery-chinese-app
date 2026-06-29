.class Lio/dcloud/h/c/c/f/b/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/api/custom/UniAdCustomAdapter$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/h/c/c/f/b/a;->a(Landroid/app/Activity;Lio/dcloud/api/custom/base/UniAdSlot;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/app/Activity;

.field final synthetic b:Lio/dcloud/api/custom/base/UniAdSlot;

.field final synthetic c:Lio/dcloud/h/c/c/f/b/a;


# direct methods
.method constructor <init>(Lio/dcloud/h/c/c/f/b/a;Landroid/app/Activity;Lio/dcloud/api/custom/base/UniAdSlot;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/h/c/c/f/b/a$a;->c:Lio/dcloud/h/c/c/f/b/a;

    iput-object p2, p0, Lio/dcloud/h/c/c/f/b/a$a;->a:Landroid/app/Activity;

    iput-object p3, p0, Lio/dcloud/h/c/c/f/b/a$a;->b:Lio/dcloud/api/custom/base/UniAdSlot;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/h/c/c/f/b/a$a;->c:Lio/dcloud/h/c/c/f/b/a;

    .line 1
    invoke-static {v0}, Lio/dcloud/h/c/c/f/b/a;->a(Lio/dcloud/h/c/c/f/b/a;)Lio/dcloud/api/custom/type/UniAdCustomBaseLoader;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/h/c/c/f/b/a$a;->a:Landroid/app/Activity;

    iget-object v2, p0, Lio/dcloud/h/c/c/f/b/a$a;->b:Lio/dcloud/api/custom/base/UniAdSlot;

    iget-object v3, p0, Lio/dcloud/h/c/c/f/b/a$a;->c:Lio/dcloud/h/c/c/f/b/a;

    invoke-virtual {v0, v1, v2, v3}, Lio/dcloud/api/custom/type/UniAdCustomBaseLoader;->a(Landroid/app/Activity;Lio/dcloud/api/custom/base/UniAdSlot;Lio/dcloud/h/c/c/f/b/c/a;)V

    iget-object v0, p0, Lio/dcloud/h/c/c/f/b/a$a;->c:Lio/dcloud/h/c/c/f/b/a;

    .line 2
    invoke-static {v0}, Lio/dcloud/h/c/c/f/b/a;->b(Lio/dcloud/h/c/c/f/b/a;)Lio/dcloud/api/custom/UniAdCustomAdapter;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/dcloud/api/custom/UniAdCustomAdapter;->removeInitListener(Lio/dcloud/api/custom/UniAdCustomAdapter$a;)V

    return-void
.end method

.method public a(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/b/a$a;->c:Lio/dcloud/h/c/c/f/b/a;

    .line 3
    invoke-virtual {v0, p1, p2}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->loadFail(ILjava/lang/String;)V

    iget-object p1, p0, Lio/dcloud/h/c/c/f/b/a$a;->c:Lio/dcloud/h/c/c/f/b/a;

    .line 4
    invoke-static {p1}, Lio/dcloud/h/c/c/f/b/a;->b(Lio/dcloud/h/c/c/f/b/a;)Lio/dcloud/api/custom/UniAdCustomAdapter;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/dcloud/api/custom/UniAdCustomAdapter;->removeInitListener(Lio/dcloud/api/custom/UniAdCustomAdapter$a;)V

    return-void
.end method
