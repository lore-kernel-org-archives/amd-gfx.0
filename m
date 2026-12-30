Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23816606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 20:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyBtLfhu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1D5510E566;
	Wed, 30 Dec 2026 20:37:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC91710E566
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 20:37:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B49C160104;
 Wed, 30 Dec 2026 20:37:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5115F1F000DA;
 Wed, 30 Dec 2026 20:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798663051;
 bh=gEIBhCQXKKHBquRElKANGxuqOxR70mo642+77QGkmhg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fyBtLfhud7FLTHJ3ieLQ1LnK4zFcXP/e/QzS7Ew0BNMyPnEfsdRmSnlRhWitVvoPx
 /0YVTw25kOCtGYquHxEFp7ba8W8OHlu6Q1Lget/6LfimIdxO0uBLv900Z9L7zqhysb
 CgIfXSTgmVQjpJf6uoPhvmg9xzLk1MCJw5cEhz5Inbp1xXNxLImQ6FFjm5F1HylU9N
 qqLFz+CFoEk+PF4G0vnFDbtfnaSg5s+GUt+8j7zzuPapUl75pKkz06nu+K3hhdCqD0
 k/ssQB1XavKiWxhbBNhlkJpzEnCACdtpdwP65wNopZ91k9KPZ1WbGVUVrBQuOrl8l9
 jKwM8SUO+IEug==
Message-ID: <sashiko-outbox-293298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdgpu: fix the ISP power domain membership and
 teardown
To: "Pratap Nirujogi" <pratap.nirujogi@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261230202010.2723337-1-pratap.nirujogi@amd.com>
References: <20261230202010.2723337-1-pratap.nirujogi@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:37:30 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/amdgpu: i2c probe leaves ISP genpd powered on across s2idle
- [Medium] drm/amdgpu: isp_early_fini() tears down suspended ISP causing
  MMIO/SMU errors
- [Medium] drm/amdgpu: isp_genpd_remove_device() leaves ispgpd powered
  on at runtime
- [Medium] drm/amdgpu: unbound ISP child left in ispgpd on re_probe
  failure causes UAF
- [Medium] drm/amdgpu: isp_v4_1_1_remove_genpd() reads status unlocked
  before remove
- [Medium] drm/amdgpu: UAF racing isp_genpd_notify() with
  isp_suspend_device()
- [Low] drm/amdgpu: data race on isp->genpd_add_err during ISP device
  binding
--

commit ab646806f15da19d0bf21bd5bd56a4cba739884e
Author: Pratap Nirujogi <pratap.nirujogi@amd.com>

drm/amdgpu: fix the ISP power domain membership and teardown

This commit ties ISP power domain membership to driver binding via a
platform bus notifier and adds power domain teardown in both hw_fini()
and early_fini().

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_isp.c
> index 976b65f90bc12..e7a2d72993b5a 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_isp.c

[ ... ]

> @@ -62,12 +67,34 @@ static int isp_hw_fini(struct amdgpu_ip_block *ip_blo=
ck)
>  {
>  	struct amdgpu_isp *isp =3D &ip_block->adev->isp;
> =20
> +	/* Nothing to undo: hw_init() did not succeed, or was undone already. */
> +	if (!isp->hw_init_done)
> +		return 0;
> +
> +	isp->hw_init_done =3D false;
> +
>  	if (isp->funcs->hw_fini !=3D NULL)
>  		return isp->funcs->hw_fini(isp);
> =20
>  	return -ENODEV;
>  }
> =20
> +/*
> + * amdgpu calls hw_fini() only for a block that is not suspended. After a
> + * failed resume or GPU reset the ISP block stays suspended, and the ISP
> + * devices, the power domain and the platform bus notifier would outlive
> + * struct amdgpu_device. early_fini() runs for every block, so undo
> + * hw_init() from here in that case.
> + */
> +static int isp_early_fini(struct amdgpu_ip_block *ip_block)
> +{
> +	/* The regular hw_fini() call undoes a block that is not suspended. */
> +	if (ip_block->status.hw)
> +		return 0;
> +
> +	return isp_hw_fini(ip_block);
> +}

[Severity: Medium]
Is it safe for isp_early_fini() to tear down the ISP children and power
domain while the block is still suspended?

After a failed resume or GPU reset, isp_v4_1_1_hw_suspend() has left the
children force-suspended with runtime PM disabled.  Calling
mfd_remove_devices() triggers amd_isp_dw_i2c_plat_remove(), where
pm_runtime_get_sync() fails with -EACCES and is ignored, so
i2c_dw_disable() performs MMIO reads and writes against the power-gated
ISP and hits polling timeouts.

In addition, if isp->ispgpd.status is still GENPD_STATE_ON after
smu_suspend() cleared adev->pm.dpm_enabled, isp_v4_1_1_remove_genpd()
calls isp_poweroff() into a suspended SMU, triggering a dev_WARN() stack
trace in smu_dpm_set_power_gate().

[ ... ]

> diff --git a/drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c b/drivers/gpu/drm/am=
d/amdgpu/isp_v4_1_1.c
> index 363266f3e0a3e..18a48c90c7c0d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/isp_v4_1_1.c

[ ... ]

> -static int isp_genpd_remove_device(struct device *dev, void *data)
> +static void isp_genpd_remove_device(struct amdgpu_isp *isp, struct devic=
e *dev)
>  {
> -	struct generic_pm_domain *gpd =3D data;
> -	struct platform_device *pdev =3D container_of(dev, struct platform_devi=
ce, dev);
> -	struct amdgpu_isp *isp =3D container_of(gpd, struct amdgpu_isp, ispgpd);
> -	struct amdgpu_device *adev =3D isp->adev;
>  	int ret;
> =20
> -	if (!pdev)
> -		return -EINVAL;
> -
> -	if (!dev->type || !dev->type->name) {
> -		drm_dbg(&adev->ddev, "Invalid device type to remove\n");
> -		goto exit;
> -	}
> -
> -	if (strcmp(dev->type->name, "mfd_device")) {
> -		drm_dbg(&adev->ddev, "Invalid isp mfd device %s to remove\n",
> -			pdev->mfd_cell->name);
> -		goto exit;
> -	}
> +	if (dev->pm_domain !=3D &isp->ispgpd.domain)
> +		return;
> =20
>  	ret =3D pm_genpd_remove_device(dev);
>  	if (ret) {
> -		drm_err(&adev->ddev, "Failed to remove dev from genpd %d\n", ret);
> -		return -ENODEV;
> +		drm_err(&isp->adev->ddev, "Failed to remove dev %s from genpd %d\n",
> +			to_platform_device(dev)->mfd_cell->name, ret);
> +		return;
>  	}
> +
>  	dev_pm_syscore_device(dev, false);
> +}

[Severity: Medium]
Can isp_genpd_remove_device() leave ispgpd powered on after a runtime
unbind or failed probe?

Unlike genpd_dev_pm_detach(), pm_genpd_remove_device() does not queue
power_off_work or power off the domain when detaching a device.  If
ispgpd is GENPD_STATE_ON when a child unbinds (for example,
amd_isp_dw_i2c_plat_remove() with power/control set to on) or fails probe
after powering on, nothing gates the ISP until amdgpu is unloaded,
blocking s2idle.

[ ... ]

> +static int isp_genpd_notify(struct notifier_block *nb, unsigned long act=
ion,
> +			    void *data)
> +{
> +	struct amdgpu_isp *isp =3D container_of(nb, struct amdgpu_isp, genpd_nb=
);
> +	struct device *dev =3D data;
> +	int r;
> +
> +	if (dev->parent !=3D isp->parent || !isp_genpd_member(dev))
> +		return NOTIFY_DONE;
> +
> +	switch (action) {
> +	case BUS_NOTIFY_BIND_DRIVER:
> +		r =3D isp_genpd_add_device(isp, dev);
> +		/*
> +		 * probe() runs next, whatever the notifier returns. A device
> +		 * that did not join keeps a NULL pm_domain; its probe may fail
> +		 * against the unpowered ISP, and hw_init() then removes the
> +		 * devices.
> +		 */
> +		if (r && !isp->genpd_add_err)
> +			isp->genpd_add_err =3D r;
> +		return NOTIFY_OK;

[Severity: High]
Does attaching amd_isp_i2c_designware before probe still leave ispgpd
powered on across s2idle?

amd_isp_dw_i2c_plat_probe() brackets i2c_dw_probe() with
dev_pm_genpd_resume() and dev_pm_genpd_suspend(), which call
genpd_switch_state().  The resume powers ispgpd on and underflows
suspended_count from 0 to UINT_MAX, and the suspend wraps it back to 0;
genpd_sync_power_off() then returns early because suspended_count (0)
does not equal device_count (>=3D 1).

Probe finishes with pm_runtime_set_suspended() and pm_runtime_enable(),
leaving ispgpd in GENPD_STATE_ON.  During s2idle, dev_pm_syscore_device()
skips genpd_suspend_noirq() and isp_v4_1_1_hw_suspend() calls
pm_runtime_force_suspend(), which returns early for an already
RPM_SUSPENDED device, so the ISP stays powered if no later runtime-PM
transition occurs (or until unload if i2c_dw_probe() fails).

genpd_switch_state() also skips genpd_lock() for non-IRQ-safe domains,
racing with concurrent runtime PM on amd_isp_capture.

> +	case BUS_NOTIFY_DRIVER_NOT_BOUND:
> +	case BUS_NOTIFY_UNBOUND_DRIVER:
> +		isp_genpd_remove_device(isp, dev);
> +		return NOTIFY_OK;
> +	default:
> +		return NOTIFY_DONE;
> +	}
>  }

[Severity: Medium]
Can dynamic pm_genpd_remove_device() on unbind race with
isp_suspend_device() and cause a use-after-free in genpd?

During live GPU recovery (amdgpu_device_pre_asic_reset() ->
isp_suspend()), isp_v4_1_1_hw_suspend() runs pm_runtime_force_suspend()
on each child without taking device_lock(child), while rmmod or sysfs
unbind can detach the child from ispgpd concurrently:

CPU0 (GPU recovery)                CPU1 (driver unbind)
isp_v4_1_1_hw_suspend()
  isp_suspend_device(child)
    pm_runtime_force_suspend()
      cb =3D genpd_runtime_suspend
                                   __device_release_driver(child)
                                     isp_genpd_notify()
                                       pm_genpd_remove_device(child)
                                         genpd_free_dev_data()
                                           domain_data =3D NULL
                                           kfree(gpd_data->td)
                                           kfree(gpd_data)
      genpd_runtime_suspend(child)
        gpd_data =3D dev_gpd_data(child)
        gpd_data->td  <-- NULL deref / use-after-free

The same race applies symmetrically between isp_resume_device() ->
pm_runtime_force_resume() and genpd_runtime_resume().  Acquiring
device_lock(dev) around pm_runtime_force_suspend() and
pm_runtime_force_resume() would serialize against driver unbind.

[ ... ]

> @@ -222,6 +258,26 @@ static int isp_v4_1_1_hw_resume(struct amdgpu_isp *i=
sp)
>  	return r;
>  }
> =20
> +/*
> + * Power the ISP off and remove its power domain. Neither taking the last
> + * device out of the domain nor unregistering the domain gates the hardw=
are,
> + * and the I2C driver powers the ISP on to remove its adapter, so the do=
main
> + * can be left on. Gate it explicitly, so the hardware matches the state=
 that
> + * pm_genpd_init(..., true) and the SMU assume on the next load.
> + */
> +static int isp_v4_1_1_remove_genpd(struct amdgpu_isp *isp)
> +{
> +	int r;
> +
> +	if (isp->ispgpd.status =3D=3D GENPD_STATE_ON) {
> +		r =3D isp_poweroff(&isp->ispgpd);
> +		if (r)
> +			drm_err(&isp->adev->ddev, "failed to power off ISP (%d)\n", r);
> +	}
> +
> +	return pm_genpd_remove(&isp->ispgpd);
> +}

[Severity: Medium]
Does reading isp->ispgpd.status and calling isp_poweroff() before
pm_genpd_remove() race with genpd_power_off_work_fn()?

While ispgpd is still on gpd_list, genpd_power_off_work_fn() can run
concurrently until pm_genpd_remove() drains power_off_work:

CPU0 (teardown)                    kworker
isp_v4_1_1_remove_genpd()
  ispgpd.status =3D=3D GENPD_STATE_ON
                                   genpd_power_off_work_fn()
                                     genpd_lock()
                                     isp_poweroff()
  isp_poweroff()  <-- concurrent SMU power-off
                                     status =3D GENPD_STATE_OFF
                                     genpd_unlock()
  pm_genpd_remove()
    cancel_work_sync(...)

This is also a data race on genpd->status, and if pm_genpd_remove()
fails with -EBUSY the hardware is gated while ispgpd stays registered as
GENPD_STATE_ON.  Calling pm_genpd_remove() first drains power_off_work
while preserving genpd->status, avoiding the race.

[ ... ]

> +	if (isp->genpd_add_err) {
> +		r =3D isp->genpd_add_err;
> +		drm_err(&adev->ddev, "failed to add devices to genpd (%d)\n", r);
> +		goto remove_devices;
>  	}

[Severity: Low]
Is there a data race on isp->genpd_add_err when child drivers bind
concurrently?

blocking_notifier_call_chain() holds only a shared read lock on the
notifier rwsem, and MFD children take distinct per-device locks.  With
driver_async_probe or parallel udev module loading, isp_genpd_notify()
and isp_v4_1_1_hw_init() can concurrently write and read plain int
genpd_add_err.  Making it an atomic_t with atomic_cmpxchg() and
atomic_read() avoids the data race.

[ ... ]

>  static int isp_v4_1_1_hw_fini(struct amdgpu_isp *isp)
>  {
> -	device_for_each_child(isp->parent, NULL,
> -			      isp_genpd_remove_device);
> +	int r;
> +
> +	/*
> +	 * Nothing to undo if hw_init() returned early without the ISP: it
> +	 * never reached pm_genpd_init(), and pm_genpd_remove() would fault on
> +	 * the uninitialized domain.
> +	 */
> +	if (!isp->isp_cell)
> +		return 0;
> =20
> +	/* The capture and I2C devices left the domain as their drivers unbound=
. */
>  	mfd_remove_devices(isp->parent);
> +	bus_unregister_notifier(&platform_bus_type, &isp->genpd_nb);
> +
> +	r =3D isp_v4_1_1_remove_genpd(isp);
> +	if (r)
> +		drm_err(&isp->adev->ddev, "failed to remove genpd (%d)\n", r);

[Severity: Medium]
Can an unbound ISP child stay attached to ispgpd and cause a
use-after-free here under CONFIG_DEBUG_TEST_DRIVER_REMOVE?

After the first probe succeeds and test_remove jumps to re_probe in
really_probe(), a failure in pinctrl_bind_pins() or dma_configure()
jumps to pinctrl_bind_failed and skips BUS_NOTIFY_DRIVER_NOT_BOUND.
The child is left unbound (blocking genpd_power_off()) while still a
member of ispgpd.

On teardown, mfd_remove_devices() unregisters and frees that unbound
child without emitting BUS_NOTIFY_UNBOUND_DRIVER.  Because
isp_genpd_notify() ignores BUS_NOTIFY_DEL_DEVICE and hw_fini() no longer
sweeps children, the freed platform_device stays on ispgpd.dev_list and
pm_genpd_remove() fails with -EBUSY, leaving isp->ispgpd on gpd_list
after struct amdgpu_device is freed.  Detaching on BUS_NOTIFY_DEL_DEVICE
would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230202010.2723=
337-1-pratap.nirujogi@amd.com?part=3D1
