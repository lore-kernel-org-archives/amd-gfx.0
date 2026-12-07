Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72375606A33A
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 15:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqDaGLDp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0379610E924;
	Mon,  7 Dec 2026 15:05:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 952CF10E924
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 15:04:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 395F542A58;
 Mon,  7 Dec 2026 15:04:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EAC51F00936;
 Mon,  7 Dec 2026 15:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796655896;
 bh=eSlrQ1JCH8afOHvIyRCxYcZlBb/STauS+YlFyUVibIA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GqDaGLDpZsp/3kKkPixEfJh4wsJ34KtSUgkOy6uIYaOyvd2ssQceP1rOausM7l70J
 rY6xj0dMoaztZpHTR93zQizL7P6Gkg6Xda8N6u5dv1S76raSHEix+jmUNRB+h0Mgfz
 cMlb88wHDSiyonTnDw9qxFxVxfya6bM0fbhf1sV3bSWRO/m5Ye9QXhblRGrx+XQpg1
 T5KinvbmcvRR6ZSGlC7uLiNZKznRi5rRpIohXoVVY7UjsowYZKjD9wm4HQ2mHLcwpe
 zbURjxKWn0uIeYAVrvE3y+RS9RWm3mRlqCMzR9CJ5geFfOPtVPVRXFxEGaGqQ1JxVK
 hMW3bAr1pZEjg==
Message-ID: <sashiko-outbox-254312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amd/ras: tag the SOC PA lookup record with the
 current NPS
To: "Xiang Liu" <xiang.liu@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261207142448.22792-1-xiang.liu@amd.com>
References: <20261207142448.22792-1-xiang.liu@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:04:55 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/amd/ras: missing Fixes tag and malformed Reviewed-by trailer
- [Low] drm/amd/ras: double unlocked NPS query in SOC PA lookup
--

commit 49e89780cbca8b8cf6200312de4e7b3028bec1b2
Author: Xiang Liu <xiang.liu@amd.com>

> drm/amd/ras: tag the SOC PA lookup record with the current NPS
>
> The address check wraps a bare SOC PA in an EEPROM record. Without an
> NPS in retired_row_pfn the record looks like an EEPROM entry with no MCA
> address, so the TA is asked to translate PA 0 and the check fails.
>
> Store the PA and current NPS in retired_row_pfn so the UMC block expands
> the row from the PA itself, using the NPS flip mask on UMC v12.
>
> Signed-off-by: Xiang Liu <xiang.liu@amd.com>
> Reviewed-by: YiPeng Chai YiPeng.Chai@amd.com

[Severity: Low]
This fixes a regression introduced when commit 2103bfff1c60
("drm/amdgpu/ras: use flip-bit mask to generalize bad page address
derivation") switched row expansion to expect both the PA and NPS mode
in retired_row_pfn.  Should this include:

  Fixes: 2103bfff1c60 ("drm/amdgpu/ras: use flip-bit mask to generalize bad=
 page address derivation")

Also, the Reviewed-by trailer is missing angle brackets around the email
address and should be:

  Reviewed-by: YiPeng Chai <YiPeng.Chai@amd.com>

> diff --git a/drivers/gpu/drm/amd/ras/core/core.c b/drivers/gpu/drm/amd/ra=
s/core/core.c
> index 34353ac12b923..68757ce5b2dfd 100644
> --- a/drivers/gpu/drm/amd/ras/core/core.c
> +++ b/drivers/gpu/drm/amd/ras/core/core.c
> @@ -745,7 +745,8 @@ int ras_core_convert_soc_pa_to_cur_nps_pages(struct r=
as_core_context *ras_core,
>  		return -EINVAL;
> =20
>  	memset(&record, 0, sizeof(record));
> -	record.cur_nps_retired_row_pfn =3D RAS_ADDR_TO_PFN(soc_pa);
> +	EEPROM_RECORD_SETUP_UMC_ADDR_AND_NPS(&record, RAS_ADDR_TO_PFN(soc_pa),
> +					     ras_core_get_curr_nps_mode(ras_core));
> =20
>  	return ras_umc_convert_record_to_row_pages(ras_core, &record, page_pfn,=
 max_pages);
>  }

[Severity: Low]
Can leaving record.cur_nps at 0 cause the two ras_core_get_curr_nps_mode()
calls to disagree?

ras_umc_convert_record_to_row_pages() sees !record->cur_nps and calls
ras_core_get_curr_nps_mode() a second time.  From the debugfs check_address
path (amdgpu_ras_debugfs_ctrl_write() -> amdgpu_check_address_validity()),
each call does an unlocked MMIO read of regBIF_BX_PF0_PARTITION_MEM_STATUS
without holding adev->reset_domain->sem or drm_dev_enter().

CPU0 (debugfs check_address)      CPU1 (reset / PCIe disconnect)
ras_core_convert_soc_pa_to_cur_nps_pages()
  ras_core_get_curr_nps_mode()
    RREG32 -> NPS4
  EEPROM_RECORD_SETUP_UMC_ADDR_AND_NPS(..., NPS4)
                                  link down / mode1 reset
ras_umc_convert_record_to_row_pages()
  record->cur_nps =3D=3D 0
  ras_core_get_curr_nps_mode()
    RREG32 -> 0xFFFFFFFF -> NPS1
  umc_v12_0_eeprom_record_to_nps_record(..., NPS1)
    nps !=3D NPS4
    convert_eeprom_record_to_nps_addr()  <-- zeroed MCA fields

Because ffs() maps 0xFFFFFFFF to NPS1, the two reads disagree and
umc_v12_0_eeprom_record_to_nps_record() falls into
convert_eeprom_record_to_nps_addr() with zero-initialized MCA fields.  The
lookup then fails or checks the wrong VRAM pages for MCA address 0.

Reading the NPS mode once in ras_core_convert_soc_pa_to_cur_nps_pages(),
validating it, and setting record.cur_nps avoids both the redundant MMIO
read and the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207142448.2279=
2-1-xiang.liu@amd.com?part=3D1
