.class public Lcom/legacywearable/library/LwLibraryFragment;
.super Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;
.source "LwLibraryFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LwLibraryFragment"


# instance fields
.field private rootView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryFragment;->rootView:Landroid/view/View;

    invoke-static {p0, v0, p1, p2, p3}, Lcom/legacywearable/library/LwLibraryUi;->onActivityResult(Ljava/lang/Object;Landroid/view/View;IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const-string v0, "LwLibraryFragment"

    const-string v1, "onCreateView Library"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    # Stock toolbar: back arrow + "Library" title, and the Import menu item.
    :try_start_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/legacywearable/library/LwLibraryFragment;->setHasOptionsMenu(Z)V

    const-string v0, "Library"

    invoke-virtual {p0, v0}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->initActionBar(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    invoke-virtual {p0}, Lcom/legacywearable/library/LwLibraryFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/legacywearable/library/LwLibraryFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    :cond_0
    invoke-virtual {p0}, Lcom/legacywearable/library/LwLibraryFragment;->getExtra()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, p3}, Lcom/legacywearable/library/LwLibraryUi;->onCreateView(Ljava/lang/Object;Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/legacywearable/library/LwLibraryFragment;->rootView:Landroid/view/View;

    return-object p1
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 0

    invoke-static {p1}, Lcom/legacywearable/library/LwLibraryUi;->onCreateOptionsMenu(Landroid/view/Menu;)V

    invoke-super {p0, p1, p2}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryFragment;->rootView:Landroid/view/View;

    invoke-static {p0, v0, p1}, Lcom/legacywearable/library/LwLibraryUi;->onOptionsItemSelected(Ljava/lang/Object;Landroid/view/View;Landroid/view/MenuItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onDestroyView()V
    .locals 2

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryFragment;->rootView:Landroid/view/View;

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryUi;->onDestroyView(Ljava/lang/Object;Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/legacywearable/library/LwLibraryFragment;->rootView:Landroid/view/View;

    invoke-super {p0}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onDestroyView()V

    return-void
.end method

.method public onResume()V
    .locals 2

    invoke-super {p0}, Lcom/samsung/android/uhm/framework/ui/base/BaseFragment;->onResume()V

    iget-object v0, p0, Lcom/legacywearable/library/LwLibraryFragment;->rootView:Landroid/view/View;

    invoke-static {p0, v0}, Lcom/legacywearable/library/LwLibraryUi;->onResume(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method
