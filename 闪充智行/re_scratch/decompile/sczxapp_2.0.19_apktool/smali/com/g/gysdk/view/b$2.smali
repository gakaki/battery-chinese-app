.class Lcom/g/gysdk/view/b$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/b;->f()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/b;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/b;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/b$2;->a:Lcom/g/gysdk/view/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    iget-object p1, p0, Lcom/g/gysdk/view/b$2;->a:Lcom/g/gysdk/view/b;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/g/gysdk/view/b;->b(Lcom/g/gysdk/view/b;Z)Z

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
