Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9679A606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjcM8Wre
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30A291139DA;
	Fri, 18 Dec 2026 18:38:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B89E910EAC0
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 18:38:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2D7C56117E;
 Fri, 18 Dec 2026 18:38:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6D0F1F000D9;
 Fri, 18 Dec 2026 18:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619084;
 bh=NMiVM47i5jtJxTJziO8A5lRQjDIGyyjm+DsSHmvdWxQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mjcM8WreWl4Mu5RnFjBt8W8HEg1fz6SUARodqG2cLyEHNtF2JXqlpzsu9N/qi2m1m
 vA8EnitCJf3bDF36/0+dIz0ftyWU4bbErdm56JLspKR+7sb6/2nlvf6PDzSy5/+QUH
 TutIQXAXOIfRO7pBov3DOOaNkO0f4O1pUTGy3hKnR1YUfVTNSt7MknOCXdDDIOvtSf
 Gn5VxujttGHS3MH8F5x9fF8nDNTcONHeqHib0mCL8yYNLz6iZWyM012Mq2i+WaKG8K
 TxnPN3aiXNtoJ34VFJKRXSjAr+w0Z/sIYTT9Oo2kQ2jJLi5tNlYw76ZpnDnQOr1R/L
 UUs3HJS0IBpjQ==
Message-ID: <sashiko-outbox-278406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/amdgpu: Add wait_for_bootloader function to
 psp_v15_0_3_funcs
To: "Alex Deucher" <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261218182615.1351840-1-alexander.deucher@amd.com>
References: <20261218182615.1351840-1-alexander.deucher@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:38:04 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdgpu: psp_v15_0_3_wait_for_bootloader() mask causes
  false ready passes
--

commit 6bf2ead9cc6474f3f7f12ee68893ef5188acc1fa
Author: Frank Min <Frank.Min@amd.com>

drm/amdgpu: Add wait_for_bootloader function to psp_v15_0_3_funcs

This commit wires psp_v15_0_3_wait_for_bootloader() into
psp_v15_0_3_funcs so amdgpu_psp_wait_for_bootloader() invokes it on PSP
v15.0.3 devices.

> diff --git a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c b/drivers/gpu/drm/a=
md/amdgpu/psp_v15_0_3.c
> index 4d494eb5ac3f0..cfb05f1e65a03 100644
> --- a/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
> +++ b/drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c
> @@ -838,6 +838,7 @@ static int psp_v15_0_3_get_fw_type(struct amdgpu_firm=
ware_info *ucode,
>  static const struct psp_funcs psp_v15_0_3_funcs =3D {
>  	.init_microcode =3D psp_v15_0_3_init_microcode,
>  	.is_sos_alive =3D psp_v15_0_3_is_sos_alive,
> +	.wait_for_bootloader =3D psp_v15_0_3_wait_for_bootloader,
>  	.bootloader_load_kdb =3D psp_v15_0_3_bootloader_load_kdb,
>  	.bootloader_load_spl =3D psp_v15_0_3_bootloader_load_spl,
>  	.bootloader_load_sysdrv =3D psp_v15_0_3_bootloader_load_sysdrv,

[Severity: Medium]
Can psp_v15_0_3_wait_for_bootloader() return early with a false ready
status after reset?

drivers/gpu/drm/amd/amdgpu/psp_v15_0_3.c:psp_v15_0_3_wait_for_bootloader() {
	...
	ret =3D psp_wait_for(psp, SOC15_REG_OFFSET(MP0, 0, regMPASP_PCRU0_MPASP_C2=
PMSG_35),
			   0x80000000, 0x80000000, PSP_WAITREG_NOVERBOSE);
	...
}

amdgpu_device_mode1_reset() calls amdgpu_psp_wait_for_bootloader() while
MMIO can still return 0xffffffff.  Since __psp_wait_for() only checks
(val & mask) =3D=3D reg_val, 0xffffffff passes immediately, letting reset
recovery proceed before the bootloader is ready and risking POST failure.

Masking only bit 31 also ignores non-zero bootloader error bits in the
lower bits of C2PMSG_35.  Should psp_v15_0_3_wait_for_bootloader() use a
stricter mask such as 0xffffffff, like psp_v13_0_wait_for_bootloader() in
161c908d6a44 ("drm/amdgpu: Match against exact bootloader status")?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182615.1351=
840-1-alexander.deucher@amd.com?part=3D1
