.class Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout;


# direct methods
.method constructor <init>(Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout$a;->a:Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x14

    if-lt p1, p2, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout$a;->a:Lio/dcloud/feature/gallery/imageedit/view/WindowInsertLinearLayout;

    .line 2
    invoke-static {p1}, Lkotlin/io/path/PathTreeWalk$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/LinearLayout;)V

    :cond_0
    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    return-void
.end method
