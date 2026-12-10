Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088E0606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 20:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmp8Ixdc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DFB010E143;
	Thu, 10 Dec 2026 20:25:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FCDE10E143
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 20:25:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AEF5242342;
 Thu, 10 Dec 2026 20:25:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA321F0092B;
 Thu, 10 Dec 2026 20:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796934321;
 bh=qcRdMGVOGclWaDYtlT7E3RLmbeKnaa74hNIl1gBYoh0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Mmp8IxdcCaeb2ZveLfFppTgOv+iEAaGP5v/eD/frIlg6GXtt5TDrFGiAWhILAJq5o
 D0OVr/9RNjTsjZfeXfY1AEtX08gKWdLBe/EgNG2jNwbFBZ8dl4FROWX9OfJ3X1lpei
 OpAXBN4bBeFCtRSej/hgF6syiRrKDqCfcDGJTgETi5K2tNbJlb6YlAOK2lmd0C6uzX
 OXTsRI6T6/m/TnYHq9wZw+1DXoeEio7sP6ak2vplFuRnxLQPwcxS8S+kZMSl0b3CUG
 4sIUpiuN//dgrkBPf3h52pmJc44JR5gIcr9njNv9qg0Qz/HI8TE8lCLgmyeHxkttdL
 rCuCPKeMWb/bg==
Message-ID: <sashiko-outbox-262021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/amdkfd: gfx12.1 trap handler tensor op save PC
 workaround
To: "Siwei He" <siwei.he@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261210200236.1149105-1-siwei.he@amd.com>
References: <20261210200236.1149105-1-siwei.he@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:25:21 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/amdkfd: fixup_tdm_save_pc() skips page-straddling tensor
  ops
--

commit ee8d15a4481eaa07c8f217dcb3145d8646e9c2d4
Author: Siwei He <siwei.he@amd.com>

drm/amdkfd: gfx12.1 trap handler tensor op save PC workaround

This commit adds a context-save workaround to the gfx12.1 CWSR trap
handler that rewinds the saved PC by 4 or 8 bytes when a tensor load or
store instruction is dropped during preemption.

> diff --git a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm b/dri=
vers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> index 89844d08f3ce2..1789deda46f9a 100644
> --- a/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm
> +++ b/drivers/gpu/drm/amd/amdkfd/cwsr_trap_handler_gfx12.asm

[ ... ]

> @@ -1518,6 +1523,60 @@ L_BARRIER_RESTORE_LOOP:
>  L_BARRIER_RESTORE_DONE:
>  end
> =20
> +#if HAVE_TDM_SAVE_PC_FIXUP
> +function fixup_tdm_save_pc

[ ... ]

> +	s_and_b32	ttmp13, ttmp0, 0xfff					// PC-4 may be on an unmapped page
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE

[ ... ]

> +L_TDM_SAVE_PC_8:
> +	// DW1 at PC-4, DW2 at PC, V_NOP at PC+4 and the op itself at PC-8.
> +	s_and_b32	ttmp14, ttmp14, 0xff83feff
> +	s_cmp_eq_u32	ttmp14, 0x7c000000
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE
> +	s_and_b32	ttmp15, ttmp15, 0x80808080				// DW2: D# groups 0-3, SGPRs or=
 NULL
> +	s_cbranch_scc1	L_TDM_SAVE_PC_DONE
> +	s_and_b32	ttmp13, ttmp0, 0xff8					// PC-8 may be on an unmapped page
> +	s_cbranch_scc0	L_TDM_SAVE_PC_DONE

[Severity: Medium]
Can these page-offset guards skip rewinding the PC when a 12-byte tensor
op straddles a 4 KiB page boundary?

In a multi-page kernel, a tensor_load_to_lds or tensor_store_from_lds
starting at offset 0xffc leaves the saved PC at 0x000 on the next page
(or 0x004 when v_nop co-issues), and an op at 0xff8 with a co-issued
v_nop also lands at 0x000.

Even though the preceding page is mapped (the wave just fetched the op
from it), the 0xfff and 0xff8 checks bail out to L_TDM_SAVE_PC_DONE.  On
restore the dropped tensor op is never re-issued and the wave resumes
mid-instruction, leaving stale LDS data or missing tile stores.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210200236.1149=
105-1-siwei.he@amd.com?part=3D1
