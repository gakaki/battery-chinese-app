.class Lcom/g/gysdk/view/ELoginActivity$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginActivity;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/ELoginActivity;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/ELoginActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$4;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$4;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-virtual {p1}, Lcom/g/gysdk/view/ELoginActivity;->finish()V

    return-void
.end method
