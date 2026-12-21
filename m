Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405CD606A645
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 18:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRGtcWfS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D38F10F973;
	Mon, 21 Dec 2026 18:07:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 232E010F970;
 Mon, 21 Dec 2026 18:06:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 214536241B;
 Mon, 21 Dec 2026 18:06:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC0C61F000D9;
 Mon, 21 Dec 2026 18:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797876416;
 bh=FdUzgjh0vEyuGal4iE0nq9nEUdIqUDZ1vV6k1Rj+EnY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QRGtcWfSkXSn8oWWxzksAIMxzl3BwXvEl68Yw3qLlUEz1ehOPQ1lb6olrTarIPwTY
 MRPgpYQ8kHNX5/LpslaUYzDUZGBhmybEklbElwL0C5AKoR6c3gqF8aaSaurqjxUDfw
 Q9sNAqmLq6Ee6H5dNf8fOzJG0076sle+EyX0vsqEWJ3T/Gvj4eqxPFKoy/lZp5gZ4J
 WtC2XbeEYmYp1sRHn789qF1sBIn5KI9fBYjlhpNSM0j5NgDjxjHs8Z4AHR17Uzy60z
 XhyUz2KAn+df1uA4jKjoF2EwMAOV0le5ywyMQLIzRbfutYnEffGD4ROgmB066banAk
 W+dXyFEK2S/dw==
Message-ID: <sashiko-outbox-282274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] drm/amd/ras: skip poison banks read through
 the UE channel
To: "Sasha Levin" <sashal@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221171316.1184659-238-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-238-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 18:06:56 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amd/ras: aca_banks_update() creates empty batch IDs on UE
  poison skip
--

commit 5d37a6db7e2d29ac981afc3e2b7cdfc4bfea8956
Author: Xiang Liu <xiang.liu@amd.com>

drm/amd/ras: skip poison banks read through the UE channel

This backport skips non-UMC ACA banks with the poison bit set when
processing uncorrectable error queries in aca_banks_update().

> diff --git a/drivers/gpu/drm/amd/ras/core/aca.c b/drivers/gpu/drm/amd/ras=
/core/aca.c
> index fa7cb32775786..51da5310b0058 100644
> --- a/drivers/gpu/drm/amd/ras/core/aca.c
> +++ b/drivers/gpu/drm/amd/ras/core/aca.c
> @@ -390,6 +390,13 @@ static int aca_banks_update(struct ras_core_context =
*ras_core,
> =20
>  		memset(&bank_ecc, 0, sizeof(bank_ecc));
>  		aca_blk =3D aca_get_bank_aca_block(ras_core, &bank);
> +
> +		/* Outside of UMC a poison bank is a consumption, not a new error. */
> +		if (ecc_type =3D=3D RAS_ERR_TYPE__UE &&
> +		    ACA_REG_STATUS_POISON(bank.regs[ACA_REG_IDX__STATUS]) &&
> +		    (!aca_blk || aca_blk->blk_info->ras_block_id !=3D RAS_BLOCK_ID__UM=
C))
> +			continue;

[Severity: Medium]
Can this leave an empty batch ID in log_ring->mono_upward_batch_id when a
UE query returns only non-UMC poison banks?

Unlike upstream commit 004ffd7af49e ("drm/amd/ras: skip poison banks read
through the UE channel"), aca_banks_update() in this tree calls
ras_log_ring_create_batch_tag() before the loop for UE queries, advancing
mono_upward_batch_id without reclaiming it on destroy.

If every bank hits continue before aca_log_bank_data(), the empty batch ID
is still counted by ras_log_ring_get_batch_overview().  In
ras_cmd_get_cper_records(), rsp->real_cper_num still increments for that
batch even though no CPER data is emitted.

Because logged_ecc_count is never incremented for these empty batches, they
can accumulate without triggering eviction and later force
ras_log_ring_delete_data() and ras_log_ring_clear_log_tree() to scan 32
radix-tree slots per empty batch under spin_lock_irqsave().

Creating batch_tag lazily inside the loop after the poison-bank check
(before aca_log_bank_data() when !batch_tag) would avoid allocating empty
batch IDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-238-sashal@kernel.org?part=3D1
