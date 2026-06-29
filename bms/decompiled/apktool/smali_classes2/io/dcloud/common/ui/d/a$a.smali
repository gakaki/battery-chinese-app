.class Lio/dcloud/common/ui/d/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/common/ui/d/a;->b(Ljava/lang/String;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View$OnClickListener;

.field final synthetic b:Lio/dcloud/common/ui/d/a;


# direct methods
.method constructor <init>(Lio/dcloud/common/ui/d/a;Landroid/view/View$OnClickListener;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/common/ui/d/a$a;->b:Lio/dcloud/common/ui/d/a;

    iput-object p2, p0, Lio/dcloud/common/ui/d/a$a;->a:Landroid/view/View$OnClickListener;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/common/ui/d/a$a;->a:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    iget-object p1, p0, Lio/dcloud/common/ui/d/a$a;->b:Lio/dcloud/common/ui/d/a;

    .line 3
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method
