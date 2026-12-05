Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0CD606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 17:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbSYNdWK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC83B10E225;
	Sat,  5 Dec 2026 17:28:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1428410E225
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 17:28:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23EBC60108;
 Sat,  5 Dec 2026 17:28:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05241F00936;
 Sat,  5 Dec 2026 17:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796491716;
 bh=zciP3adGS5jlZJF0+YgnQgbjRGnGAd0a9Ic8Cpdc6cs=;
 h=Date:From:To:Cc:Subject:In-Reply-To;
 b=kbSYNdWKsNUsb6z5hEq4OqmuDB2B8eT6ABiOV1ITRa1sFECbmLMts1VIKHspN2Jx/
 68mcvsRcD2pKAmGOAOcFMhn2+fHSe144x5kwIyABxQHnBswQ2tNp3QxsTkWSpStpzI
 PTLVaB40QR1jdDblINcepZ68qRtUcCYnLWOCUWz5GnkDyJ+wGmHSdU8Dnu6GLZY3hb
 fdPU26YDWKSUIYICdOe7YaIhdreHti2aDadKixA8wMnS7Xc/7s23vHc6VeUbki9sB7
 i4X0CxbQul5uwtEeY+O39Aqzm73kxH8DeptrndTx/nZ/E2yGg9MVQpfKgX2XAgydgC
 oTk6eZRR0u9Tw==
Date: Sat, 5 Dec 2026 11:28:35 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Yifan Zhang <yifan1.zhang@amd.com>
Cc: bhelgaas@google.com, Alexander.Deucher@amd.com,
 amd-gfx@lists.freedesktop.org, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Message-ID: <20261205172835.GA974792@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203021508.3231344-1-yifan1.zhang@amd.com>
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:15:08AM +0800, Yifan Zhang wrote:
> Do not put the upstream link on gfx v12 cards to D3 at runtime due to hardware
> limitation. It can still runtime suspend, but then stays in D0.  System
> suspend is not affected and still uses D3.
> 
> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
> ---
>  drivers/pci/quirks.c | 50 ++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 50 insertions(+)
> 
> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index b09f27f7846f..5f87606bf7a2 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -2085,6 +2085,56 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0, quirk_ryzen_xhci_d3hot);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1, quirk_ryzen_xhci_d3hot);
>  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1639, quirk_ryzen_xhci_d3hot);
>  
> +/*
> + * Do not put the upstream link on gfx v12 cards to D3 at runtime due to hardware
> + * limitation. It can still runtime suspend, but then stays in D0.  System
> + * suspend is not affected and still uses D3.

D3 is a power management state of a device, not of a link.  I guess
there's an integrated switch [1002:1478], and we can't put that device
into D3?

Can we say anything more about the hardware limitation?  Is there some
published erratum about it that we can reference?  What happens if we
*do* put it in D3?

I'm guessing "It can still runtime suspend, but then stays in D0"
basically means runtime suspend won't do anything with this device,
except maybe save the config state in pci_pm_runtime_suspend()?

Wrap this to fit in 80 columns like the rest of the file.

Pick either one or two spaces after period and use it consistently
(also in commit log).

> + *
> + * The switch has the same device ID on all Navi cards, so the affected ones
> + * are identified by the major and minor revision of the port, which are the
> + * upper and lower nibble of the PCI Revision ID.
> + */
> +#define AMD_NAVI_SWUS_REV_MAJOR		GENMASK(7, 4)
> +#define AMD_NAVI_SWUS_REV_MINOR		GENMASK(3, 0)
> +
> +static bool amd_gfx12_swus_no_runtime_d3(struct pci_dev *pdev)
> +{
> +	u8 major = FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
> +	u8 minor = FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
> +
> +	/* gfx v12 sw.us revision id 2.4 - 2.5 */
> +	return major == 2 && minor >= 4 && minor <= 5;
> +}
> +
> +/* Only log that the quirk applies, the suspend fixup below handles the flag */
> +static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev)
> +{
> +	if (!amd_gfx12_swus_no_runtime_d3(pdev))
> +		return;

I think it's needlessly confusing to negate a function called
"no_runtime_d3".

> +	pci_info(pdev, "PCIe switch upstream port (rev %lu.%lu), disabling D3 for runtime PM\n",
> +		 FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> +		 FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision));
> +}
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_no_d3);
> +
> +/*
> + * pci_fixup_suspend runs before the PCI core selects the power state, for
> + * runtime suspend as well as for system suspend.  Keep the port out of D3
> + * only for the former.
> + */
> +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
> +{
> +	if (!amd_gfx12_swus_no_runtime_d3(pdev))
> +		return;
> +
> +	if (pm_suspend_in_progress())
> +		pdev->dev_flags &= ~PCI_DEV_FLAGS_NO_D3;
> +	else
> +		pdev->dev_flags |= PCI_DEV_FLAGS_NO_D3;
> +}
> +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_suspend);
> +
>  #ifdef CONFIG_X86_IO_APIC
>  static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
>  {
> -- 
> 2.53.0
> 
